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

A version with a dash — `1.1.0-beta.1+51`, tagged `v1.1.0-beta.1` — is
published as a **Pre-release** and never becomes "Latest".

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
