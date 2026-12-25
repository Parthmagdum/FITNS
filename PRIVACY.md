# FITNS privacy policy

_Last updated: 25 December 2026_

FITNS is an offline fitness tracker made by Parth Magdum (TRAKVRS). This
policy covers the FITNS Android app.

## The short version

FITNS has no internet access and collects nothing: nothing you enter ever
reaches us. Everything stays on your phone, unless you make a backup, or
switch on a connection to CONECTR, a separate app that goes online for
FITNS. Every one of those switches is off until you turn it on.

## What the app stores, and where

Your workouts, routines, steps, bike rides and their routes, food and water
logs, body measurements, progress photos, sleep logs, cycle dates and
settings are stored in the app's private storage on your phone. Other apps
can't read them.

FITNS has no internet permission, so it can't send this data anywhere
itself. There are no accounts, ads, analytics, crash reporting or
third-party trackers.

The Coach's advice, the workouts FITNS notices and the "log anything" box
are worked out on your phone by FITNS itself. No AI service is involved.

To notice bike rides, FITNS uses your phone's motion sensors, which need no
permission: for 45 seconds when the phone starts moving and, if you're
pedalling, until the ride ends. The readings are counted as they come in and
not kept. This works only while **Count all day** is on, and has its own
switch: Settings → Steps & activity → Detect automatically.

## Permissions

FITNS asks for each of these only when you use the feature that needs it:

- **Physical activity** — to read your phone's step counter, to notice
  walks and runs in it, and to tell walking from pedalling on a bike ride.
- **Location** (optional) — only while a bike ride is being tracked, between
  Start and Stop, to measure its distance and speed with your phone's GPS
  and draw the way you went. No internet is used. The ride's route is kept
  with the ride, on your phone and in the backups you make; deleting the
  ride deletes it. Rides work without location; distance is then estimated
  from your pedal turns.
- **Camera** — to scan barcodes on food packets. Images are not saved.
- **Notifications** — for the rest timer, step counting and reminders.
- **Alarms & reminders** — so the rest timer alert arrives on time.
- **Run at startup** — to restart step counting and reminders after the
  phone restarts.
- **Usage access** (optional) — to log your sleep by itself, from when the
  screen went off and on. FITNS looks only for those moments, not at which
  apps you use.
- **Unrestricted battery use** (optional) — so phones that close apps to
  save power keep counting your steps.

Progress photos are taken with your camera app or picked from your
gallery through Android's own picker; FITNS keeps a copy in its private
storage.

## Backups

If you make a backup, FITNS saves it as a file wherever you choose
(for example, your Downloads folder or a cloud drive app). Where that
file goes after that is up to you and the app you saved it with. A backup
holds everything in FITNS except your photos.

## CONECTR (optional)

[CONECTR](https://github.com/PATILYASHH/CONECTR) is a separate app by
ExoSynk Labs, with its own
[privacy policy](https://github.com/PATILYASHH/CONECTR/blob/main/PRIVACY.md).
FITNS can hand it data on your phone, and only what you switch on in
Settings → CONECTR. All three switches start off:

- **AI suggestions.** CONECTR gets a summary: your goals, the last 30 days
  of steps, food, water, sleep, weight, workouts and activities, two weeks
  of meals, your routines, and the distance, time and speed of walks and
  rides. It uploads that summary so the AI apps **you** connect to CONECTR
  (such as Claude, ChatGPT or Gemini) can read it and suggest things to
  log. What they do with it is covered by their own privacy policies.
  Photos, cycle dates, notes and where you went are never part of it.
  Nothing an AI app suggests is logged until you accept it. Switching this
  off tells CONECTR to delete the summary.
- **Back up online.** FITNS writes a backup to `Download/BACKUP FITNS` on
  your phone each time you leave the app, and CONECTR uploads it to the
  place you chose there. It holds everything in FITNS except your photos:
  that includes ride routes and cycle dates. Files in Download can be read
  by apps you've given access to all files. Switching this off stops new
  backups; the files already there are yours to delete.
- **Routes from ExoMaps.** FITNS reads the walks and rides recorded by
  ExoMaps, ExoSynk's offline map app, handed over on your phone, and logs the recent ones. Where you went is
  kept in FITNS and in the backups you make, and never goes to AI apps. You
  can delete all of it in Settings → CONECTR.

## Deleting your data

Settings → Your data → **Delete all data** erases everything from the app,
and tells CONECTR to delete the summary for AI apps if you shared one.
Uninstalling FITNS also removes all of its data from your phone. Backup
files you saved outside the app stay where you put them, and anything you
sent through CONECTR is deleted there.

## Children

FITNS is not directed at children under 13 and collects no data from
anyone.

## Changes

If this policy changes, the new version will be published here with a
new date.

## Contact

Questions: open an issue at <https://github.com/Parthmagdum/FITNS/issues>.
