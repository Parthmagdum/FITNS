# Releasing FITNS

Releases are built, signed and published by the **Release APK** workflow
(`.github/workflows/release.yml`) when a `v*` tag is pushed.

## Steps

1. Bump the version in **three** places (`test/branding_test.dart` checks
   they agree):
   - `pubspec.yaml` — `version: 1.0.1+50` (the build number must always go
     up: Google Play refuses a number it has seen)
   - `lib/core/branding/app_info.dart` — `version` and `buildNumber`
   - `CHANGELOG.md` — a new section at the top
2. Add the store's short notes:
   `fastlane/metadata/android/en-US/changelogs/<build>.txt` (under 500
   characters).
3. Run `flutter analyze` and `flutter test`.
4. Commit, then tag and push:
   ```sh
   git tag v1.0.1
   git push origin <branch> v1.0.1
   ```
5. Watch the run: `gh run watch` (about 8 minutes). It analyzes, tests,
   builds one APK per ABI and the Play bundle, checks every file carries
   the release signature, and publishes a GitHub Release with
   `SHA256SUMS.txt`.

## Betas

Betas work the way XPENC's do: **every push to the `BETA` branch publishes
one rolling pre-release**. Nothing to tag.

- **Beta Release APK** (`.github/workflows/beta-release.yml`): analyzes,
  tests, builds and republishes the pre-release tagged `beta`, named
  `FITNS <version> BETA (<commit>)`. Same app id and key as stable, so it
  installs over a GitHub stable APK and over the last beta. Its assets
  (`fitns-beta-arm64-v8a.apk`, …, `fitns-beta-play.aab`) keep their names,
  so `releases/download/beta/<file>` always points at the newest beta.
- **Beta (separate app) Release** (`.github/workflows/beta-sep-release.yml`):
  the same build with `--dart-define=FITNS_SEP=on`, which gives it its own
  app id, `com.trakvrs.fitns.beta`, and the name **FITNS Beta**, so it
  installs next to the stable app with its own data. Tagged `beta-sep`.
  CONECTR only talks to `com.trakvrs.fitns`, so online backups, AI
  suggestions and ExoMaps' routes don't work in this one.

`<version>` is `pubspec.yaml`'s version without its `-beta.N` part. The
build number is `pubspec.yaml`'s plus the workflow's run number, so every
beta is newer than the last. Before the next **stable** release, raise
`pubspec.yaml`'s build number above the last beta's (shown in the beta's
release notes), or the stable APK won't install over the beta.

Both also run by hand: Actions → the workflow → Run workflow, on `BETA`.

A version with a dash pushed as a `v*` tag (e.g. `v1.1.0-beta.1`) still goes
through release.yml as a versioned **Pre-release**, but the rolling `beta`
release replaces that.

## Google Play

Download `fitns-play.aab` from the release
(`gh release download v1.0.1 -p fitns-play.aab`) and upload it in Play
Console → Production (or a testing track) → Create new release. Paste the
build's changelog text as the release notes, inside `<en-US>…</en-US>`.

## Signing

Every build must be signed with the same FITNS release key, or Android
won't update over the previous one. `tool/setup_release_signing.py` created
it once and stored it in the repository's secrets; never replace it.

## Gotchas

- CI's Flutter (pinned in the workflows) treats analyzer **infos** as
  failures, and is newer than many local installs: a deprecation it knows
  about can fail the release even when local analysis is clean.
- If a run dies on "NDK … Error reading Zip content", it's the runner:
  `gh run rerun <id> --failed`.
- To fix a failed release, commit the fix and move the tag
  (`git tag -f vX && git push -f origin vX`) — only before anyone has
  downloaded it.
