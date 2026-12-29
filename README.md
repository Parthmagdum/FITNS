<div align="center">

<img src="branding/fitns_banner.png" width="720" alt="FITNS — Fitness, tracked offline.">

[![Release](https://img.shields.io/github/v/release/Parthmagdum/FITNS?label=release&color=white&labelColor=black)](https://github.com/Parthmagdum/FITNS/releases/latest)
[![CI](https://github.com/Parthmagdum/FITNS/actions/workflows/ci.yml/badge.svg)](https://github.com/Parthmagdum/FITNS/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-white?labelColor=black)](LICENSE)
[![Downloads](https://img.shields.io/github/downloads/Parthmagdum/FITNS/total?color=white&labelColor=black)](https://github.com/Parthmagdum/FITNS/releases)
[![Built with Flutter](https://img.shields.io/badge/built%20with-Flutter-white?logo=flutter&logoColor=02569B&labelColor=black)](https://flutter.dev)
[![Powered by ExoSynk Labs](https://img.shields.io/badge/powered%20by-ExoSynk%20Labs-white?labelColor=black)](https://github.com/ExoSynkLabs)

### Offline-first fitness tracker for Android.
Workouts, steps, food, water, sleep, bike rides and body progress — all on your phone, and yours alone.

[<img src="https://play.google.com/intl/en_us/badges/static/images/badges/en_badge_web_generic.png" alt="Get it on Google Play" height="62">](https://play.google.com/store/apps/details?id=com.trakvrs.fitns)

[🌐 Website](https://fitns.exosynk.com) · [⬇️ Download APK](https://github.com/Parthmagdum/FITNS/releases/latest) · [🐛 Report a bug](../../issues/new?template=bug_report.yml) · [✨ Request a feature](../../issues/new?template=feature_request.yml) · [🔒 Report a security problem](../../security/advisories/new)

</div>

> **No internet permission. At all.** FITNS can't send your data anywhere,
> because Android never lets it reach the network. Steps come from the phone's
> own counter, rides from its own GPS, and everything you log lives in one
> private on-device database. Want online backups, or an AI app that logs your
> lunch? That's [CONECTR](https://github.com/PATILYASHH/CONECTR)'s job, a
> separate app, and only for what you switch on.

## Highlights

- 🧭 **Coach** — one thing worth doing now, train or eat, and why: from your sleep, training, food and steps, with a workout and food ideas to match. Worked out on the phone
- 🏃 **Walks, runs and bike rides log themselves** — with FITNS closed and your phone in your pocket. Today lists them, and one tap takes out one that wasn't a workout ([how it works](docs/AUTO_DETECT.md))
- ✍️ **Log anything** — type *"2 roti, dal, 500 ml water, slept 7h"* and it's in
- 💪 **Workouts** — exercises, sets, reps, weight and effort, a rest timer that rings on a locked phone, and rep counting for push-ups, squats and jumps
- 🗓️ **Routines & programs** — ready-made or your own, programs that cycle through your training days, and **Places** that swap exercises to the equipment you have
- 🔥 **Dream body** — a manga-style fighter behind the Workouts title, your goal's progress, and cheeky nudges: *"Workout kar le bhai, biceps miss kar rahe hain 💪"*
- 👣 **Steps** & 🚴 **Bike rides** — daily, weekly and monthly steps from the phone's counter; rides from the app, notification, Quick Settings or a widget, screen off
- 🍛 **Food & water** — calories and macros, an Indian food list, offline barcode scanning, and **Add with AI**: snap a thali in ChatGPT or Gemini and every item goes in at once
- 😴 **Sleep**, tracked by itself · ⚖️ **Body** — weight, BMI, measurements, body fat, progress photos, optional cycle tracking · 🎯 **Goal & plan** with a weekly check-in
- 🏆 **Progress** — streaks, monthly summaries, muscle balance, personal records and badges
- 🎵 **Music** — your own songs with a seek bar and mini player, or skip and pause Spotify or any app mid-workout
- 🎨 **Three looks** — Classic, Noir and Glass, with fonts and accent colours · 📱 **home-screen widgets** · ↩️ **undo on every delete** · 🔔 **reminders**
- 💾 **Backup & restore** — one file you keep wherever you like
- 🔗 **CONECTR** (optional) — online backups; *"I had ice cream"* told to Claude, ChatGPT or Gemini, waiting on Today for your yes; and walks and rides recorded in ExoMaps, logged for you and coloured by how fast you were in each area

Full history of every release: [CHANGELOG.md](CHANGELOG.md)

## Download

**[Google Play](https://play.google.com/store/apps/details?id=com.trakvrs.fitns)** — the easiest install, with automatic updates.

Or grab an APK from [Releases](https://github.com/Parthmagdum/FITNS/releases/latest) ([`arm64-v8a`](https://github.com/Parthmagdum/FITNS/releases/latest/download/fitns-arm64-v8a.apk) for most phones since ~2017). Every release ships `SHA256SUMS.txt`.

> Switching between Google Play and a direct APK? They're signed differently, so Android won't update one with the other — **Settings → Back up**, uninstall, reinstall, restore.

## Privacy

FITNS collects nothing: no accounts, no ads, no analytics or trackers, and no internet permission. Location is used only while you record a bike ride. Data leaves the app only through a backup you make, or through CONECTR once you switch it on. [PRIVACY.md](PRIVACY.md) · [fitns.exosynk.com/privacy](https://fitns.exosynk.com/privacy.html) · [SECURITY.md](SECURITY.md)

## Contributing

Contributions are welcome — bug reports, exercise and food additions, translations and code.

📖 [CONTRIBUTING.md](CONTRIBUTING.md) (setup & PR checklist) · 🤝 [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) · 📦 [docs/RELEASING.md](docs/RELEASING.md) · 🙏 [CREDITS.md](CREDITS.md)

## Support FITNS

FITNS is free, open source, and has no ads, trackers or paid tier.

A ⭐, a bug report, or a food or exercise you add helps keep it going.

---

<div align="center">

**[MIT](LICENSE) © 2026 Parth Magdum** — GitHub [@Parthmagdum](https://github.com/Parthmagdum)

Powered by **[ExoSynk Labs](https://github.com/ExoSynkLabs)** · Also from us: **[XPENC](https://github.com/PATILYASHH/XPENC)** — money, tracked honestly

<sub>If FITNS keeps you moving, a ⭐ keeps the project alive.</sub>

</div>
