import java.io.FileInputStream
import java.util.Base64
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing, the same scheme as XPENC. The real keystore config lives in
// android/key.properties (gitignored); CI writes one from repository secrets
// (.github/workflows/release.yml). Every release must be signed with the same
// key, or Android refuses to install it over the previous one. When the file
// is absent (contributors), release builds fall back to debug signing so
// `flutter run --release` still works — those builds can't be published.
// What `flutter build … --dart-define=K=V` passed. Flutter hands them to
// Gradle base64-encoded and comma-separated, as the `dart-defines` property.
val dartDefines: Map<String, String> =
    (project.findProperty("dart-defines") as String?)
        ?.split(",")
        ?.mapNotNull { encoded ->
            val decoded = try {
                String(Base64.getDecoder().decode(encoded))
            } catch (e: IllegalArgumentException) {
                return@mapNotNull null
            }
            val parts = decoded.split("=", limit = 2)
            if (parts.size == 2) parts[0] to parts[1] else null
        }
        ?.toMap()
        ?: emptyMap()

// "FITNS Beta", the separate beta app (.github/workflows/beta-sep-release.yml),
// the same scheme as XPENC Beta: with `--dart-define=FITNS_SEP=on` a release
// build gets its own applicationId, com.trakvrs.fitns.beta, and the launcher
// name "FITNS Beta", so it installs next to the Play/stable app instead of
// over it, with its own data. The Kotlin namespace stays com.trakvrs.fitns.
val separateBeta = dartDefines["FITNS_SEP"] == "on"

val keystorePropertiesFile = rootProject.file("key.properties")
val hasReleaseKeystore = keystorePropertiesFile.exists()
val keystoreProperties = Properties().apply {
    if (hasReleaseKeystore) load(FileInputStream(keystorePropertiesFile))
}

android {
    namespace = "com.trakvrs.fitns"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // The app's permanent identity on Android. Play Store listings are keyed
        // on it, so it can never change after the first upload — to a device a
        // new applicationId is a different app with its own empty data.
        // AppInfo.packageId mirrors it (test/branding_test.dart checks).
        applicationId = "com.trakvrs.fitns"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // The launcher name (AndroidManifest.xml's android:label).
        manifestPlaceholders["appLabel"] = "FITNS"
    }

    // AGP embeds an opaque "Dependency metadata" block in every APK by default.
    // F-Droid's scanner rejects it (XPENC learned this in review), so leave it
    // out from the start. No effect on the app itself.
    dependenciesInfo {
        includeInApk = false
        includeInBundle = false
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                keyAlias = keystoreProperties["keyAlias"] as String
                keyPassword = keystoreProperties["keyPassword"] as String
                storeFile = file(keystoreProperties["storeFile"] as String)
                storePassword = keystoreProperties["storePassword"] as String
            }
        }
    }

    buildTypes {
        release {
            if (separateBeta) {
                applicationIdSuffix = ".beta"
                manifestPlaceholders["appLabel"] = "FITNS Beta"
            }
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Barcode scanning for food packets. ZXing is open source (Apache 2.0)
    // and works offline — chosen over Google's ML Kit, which is closed and
    // would keep FITNS out of F-Droid.
    implementation("com.journeyapps:zxing-android-embedded:4.3.0")
    // Health Connect (AndroidX, Apache 2.0): steps and weight in, workouts
    // out — only after the user connects it in Settings. Android 8+.
    implementation("androidx.health.connect:connect-client:1.1.0")
    implementation("org.jetbrains.kotlinx:kotlinx-coroutines-android:1.9.0")
    // The progress-photo camera with the last photo as a guide (CameraX,
    // AndroidX, Apache 2.0) — offline, no Google services.
    implementation("androidx.camera:camera-camera2:1.4.2")
    implementation("androidx.camera:camera-lifecycle:1.4.2")
    implementation("androidx.camera:camera-view:1.4.2")
    implementation("androidx.activity:activity-ktx:1.9.3")
    // Music: ExoPlayer and the media session (AndroidX Media3, Apache 2.0) —
    // background play, the media notification, lock screen and headset.
    implementation("androidx.media3:media3-exoplayer:1.5.1")
    implementation("androidx.media3:media3-session:1.5.1")
}
