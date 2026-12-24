# Security Policy

## Supported versions

Only the latest release (on Google Play or
[GitHub Releases](https://github.com/Parthmagdum/FITNS/releases/latest)) gets
fixes. Betas marked **Pre-release** are for testing.

## What FITNS protects

FITNS has **no internet permission**: everything stays in the app's private
database on the phone. The main risks are therefore on the device:

- the backup file you export (it holds everything you logged — keep it
  somewhere private),
- data reaching other apps through widgets, notifications or shared files,
- what's handed to CONECTR, ExoSynk's companion app: only what's switched on
  in Settings → CONECTR, and only to the app with CONECTR's package name,
- permissions used for more than they're declared for (step counter,
  location during a ride, usage access for sleep).

## Reporting a vulnerability

Please **don't open a public issue**. Report it privately through
[GitHub Security Advisories](https://github.com/Parthmagdum/FITNS/security/advisories/new).
Say what you found, the FITNS version and Android version, and how to
reproduce it. You'll get a reply within a week, and credit in the
changelog if you'd like.
