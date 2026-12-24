# Contributing to FITNS

Thanks for helping! FITNS is an offline fitness tracker for Android, built
with Flutter and Drift. Bug reports, ideas, new exercises and foods, and
code are all welcome.

## Reporting

- **Bugs**: [open a bug report](../../issues/new?template=bug_report.yml)
  with your FITNS version (Settings → About) and phone model. Steps to make
  it happen again help most.
- **Ideas**: [request a feature](../../issues/new?template=feature_request.yml).
- **Security problems**: please don't open a public issue — see
  [SECURITY.md](SECURITY.md).

## Setting up

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (stable;
   CI uses the version in `.github/workflows/ci.yml`) and the Android SDK.
2. `flutter pub get`
3. `flutter run` on a phone or emulator.

The database code is generated: after changing `lib/data/tables.dart`, run
`dart run build_runner build`, bump the schema version in
`lib/data/database.dart`, add a migration, and extend
`test/database_test.dart`.

The website is in [`website/`](website/README.md). Its exercises, foods and
privacy pages are written from the app: after changing those, run
`dart run website/src/build.dart`.

## Before you open a pull request

- [ ] `flutter analyze` shows no new issues (CI fails on infos too).
- [ ] `flutter test` passes, with tests for what you changed.
- [ ] `dart format lib test`
- [ ] Nothing reaches the internet. FITNS has no `INTERNET` permission,
      and that is the point: no analytics, no network libraries, no
      online-only features.
- [ ] New permissions are explained in `AndroidManifest.xml` and
      [PRIVACY.md](PRIVACY.md).
- [ ] Images, fonts and data you add are free to ship, and credited in
      [CREDITS.md](CREDITS.md).
- [ ] A line in [CHANGELOG.md](CHANGELOG.md) under the next version, in plain
      words a user would understand.

## Code style

- Small widgets with a doc comment saying what they're for.
- Words on screen are short and friendly; say what happens, not how.
- Keep it working with the screen off and the phone offline — that's where
  people work out.

By taking part you agree to the [Code of Conduct](CODE_OF_CONDUCT.md).
