# Changelog

## 1.3.0-beta.2 — 2026-12-30 (beta)

**A real music player, progress photos that line up, and every night of sleep**

- **Music, rebuilt**: plays in the background with lock-screen and
  notification controls, and pauses when headphones come out. Browse the
  songs on your phone by song, album, artist or folder, search, and
  shuffle all. Make playlists. The full-screen player is lit in the
  cover's colour: swipe the cover to skip, plus a queue to reorder,
  equalizer, bass and loudness, a sleep timer, speed and skip silence.
- **Progress photos**: a guided camera with a ghost of your last photo
  and a self-timer. A daily photo routine with a reminder. A gallery
  with Then and Now. Compare side by side, with a slider, fade or
  timeline, line photos up by pinching, and save the comparison. Make a
  transformation video on the phone, offline.
- **Automatic sleep finds every night**: notifications and checking the
  time no longer split a night, phones without a lock screen work, and
  nights are pieced together over up to 7 days.
- **Fibre, sugar and sodium** for the built-in foods and any food you
  add. The Food page shows today against daily guides, with the week's
  average.
- **Your own measures**: give any food a "1 katori" or "1 scoop" and
  pick it when logging.
- **Heart-rate strap**: pair any Bluetooth strap or watch that shares
  heart rate (Settings → Workouts). You see live bpm in a workout, and
  workouts and rides keep their average and peak. Smart scales aren't
  supported: nearly every brand uses its own private connection.
- **Habit strength** on Progress, scored like Loop. Training, steps,
  food, sleep, water and protein each grow the days you keep them and
  fade slowly when you miss.
- **Year in review**: your year in FITNS, story by story, with a card to
  save or share.
- **Export**: CSV spreadsheets of workouts, food, body, steps, sleep,
  water and rides, and GPX of any ride for Strava or a map app.
- **Where you ride**: every route on one glowing map, offline.
- **kcal or kJ**: show energy in either (Settings → You).

## 1.3.0-beta.1 — 2026-12-29 (beta)

**Fasting, voice cues, supersets, weight forecast and repeating food**

- **Fasting timer**: start a 12:12 to 24-hour fast from the Food page.
  A ring shows the time gone and left, Today shows it while you fast,
  and a notification says when the hours are done. The Fasting page
  moves the start ("I last ate at 8"), keeps every fast, and counts
  your streak, average and longest.
- **Voice cues**: turn on in Settings → Workouts, or from a workout's
  ⋮ menu. FITNS says the rest and your next set, "10 seconds" before
  the rest ends, and each kilometre with your time and pace on a ride.
  It uses the phone's own voice, offline, and music goes quiet while it
  speaks.
- **Supersets**: in a workout's ⋮ menu, "Superset with the next" pairs
  exercises as A1, A2. You do a set of each in turn and rest only after
  the last. Routines keep supersets too.
- **Last time**: each exercise shows your whole previous session and
  its date above the sets.
- **Weight forecast**: the Body trend says when you'll reach your goal
  at your recent pace and on your plan, with the next few kilos and
  their dates. A sudden jump gets a calm note that it's water, not fat.
- **Plan ahead and repeat food**: the Food page goes up to 14 days ahead,
  and planned food counts once the day comes. Any logged food can repeat
  by itself every day, on weekdays, or on the days you pick.

## 1.2.0 — 2026-12-25

**A coach, three looks, and your AI apps can log for you**

- **Coach**, a new tab. One thing worth doing now (train, eat, walk, take
  it easy or sleep) and why, how ready you are for a hard session, a
  workout that suits today, and food that fits what's left of your day and
  your diet. Worked out on the phone from what you've logged.
- **Today, rebuilt**: what's waiting for a yes or no comes first, then the
  coach's call, then a box to log anything ("2 roti, dal, 500 ml water,
  slept 7h"), your day in numbers and a workout to do next.
- **What logged itself is on Today**: walks, runs and bike rides FITNS
  found are listed for a day under "Logged by itself". The cross takes out
  one that wasn't a workout.
- **Three looks, as in XPENC**: Classic, Noir and Glass. Classic and Noir
  come in light and dark; Glass is black. They replace the older themes and
  Glass's wallpapers, and your old choice moves to the nearest one. Fonts
  and accent colours stay.
- **CONECTR** (Settings → CONECTR): FITNS still has no internet access, but
  ExoSynk's companion app can go online for it. Three switches, all off
  until you turn them on:
  - **AI suggestions**: tell Claude, ChatGPT or Gemini "I had ice cream" and
    it turns up on Today. One tap adds it, for the day you said it: there,
    or on CONECTR's notification. Nothing is logged until you say yes.
  - **Back up online**: a fresh backup each time you leave FITNS, and
    restoring it on another phone.
  - **Routes from ExoMaps**: walks and rides you record there log themselves
    here, drawn and coloured by speed, with how fast you were in each area.
    The way you went stays on the phone.

  This needs a CONECTR that knows FITNS, and an ExoMaps that shares its
  trips; the page says so if yours doesn't yet.
- **From the betas, now stable**: walks, runs and bike rides that log
  themselves, Moments, ride routes, freestyle, guided breathing, the new
  first launch, a Sleep page in Settings, Settings at the end of the tab
  bar, and rides that count every pedal turn.
- Fixed: a backup made by an older FITNS could be refused as damaged. They
  all restore now.
- Fixed: **Delete all data** left bike rides, their routes and logged
  activities behind. It removes everything now.
- Fixed: a walk or run found while FITNS was closed counted its calories for
  70 kg, whatever you weigh.
- Fixed: a ride or a freestyle session you started could count twice when
  the same time had already logged itself. Yours is the one that stays.
- Fixed: white text on bright accent colours was hard to read in the dark.
- Fixed: with large text or on a small phone, the weekly check-in's buttons
  ran off the edge and Today's title slid under the calories burned.

## 0.1.41-beta.1 — 2026-12-23 (beta)

**Walks, runs and bike rides log themselves**
- **Walks and runs**: the all-day step counter watches your pace minute
  by minute. Ten minutes or more at a walking pace is logged as a walk,
  five minutes or more at a running pace (140+ steps a minute) as a run,
  with its time, steps and distance. Pottering about the house isn't
  logged. The steps already count toward the day's burn, so a found walk
  or run only adds what it burned beyond them.
- **Bike rides**: when the phone starts moving, FITNS listens for 45
  seconds with the Cycling page's own pedal counter. Pedalling starts a
  ride, which counts until you've stopped for 5 minutes and is then saved
  like any ride. Walking, buses and cars aren't counted, and checks that
  find nothing wait longer before the next, to save battery. No GPS:
  distance comes from the pedal turns.
- **Nothing twice**: a found walk is skipped when a ride, a workout or
  an activity you logged is already there; a ride you start by hand
  takes over from a found one.
- **A quiet notification** says what was logged, and found walks and
  runs show under Calories burned on Today, marked auto.
- **Switches**: Settings → Steps & activity → Detect automatically turns
  walks, runs, bike rides and sleep on or off. It needs Count all day.

## 0.1.40-beta.1 — 2026-12-14 (beta)

**Cycling and walking track again**
- **Rides count pedal turns again**: many phones report "steps" with
  every pedal stroke, and rough roads jolt like footsteps, so FITNS took
  the ride for walking and could count no turns at all. When GPS shows
  the bike moving faster than walking pace, turns keep counting.
- **Every stopped ride is saved**: a ride stopped from the notification,
  the widget or the Quick Settings tile is saved as soon as FITNS opens,
  not only on the Cycling page. Starting the next ride before opening
  FITNS no longer wipes the last one.
- **Short walks count**: a few steps to the kitchen were held back until
  the next step, sometimes for hours. They now count once the walk is
  over. Steps still being checked when Android closed FITNS count too,
  instead of being lost.

## 0.1.39-beta.4 — 2026-12-12 (beta)

**A new first launch, Settings in the tab bar, a sleep switch, and three themes**
- **Settings has its own place**: it is now the last item in the tab
  bar, floating or classic, as well as behind the gear on Today and in
  the FITNS menu.
- **Sleep tracking on or off any time**: a new Sleep page in Settings
  and a switch on the sleep card turn automatic tracking on or off. It
  no longer shows only on first launch.
- **Three themes**: Classic, Noir and Glass. Classic and Noir come in
  light, dark or system. Noir has heavy type, ink-outlined cards and a
  coral accent. Glass keeps six wallpapers: Aurora, White, Black,
  Ocean, Sunset and Nebula. Older themes move to the nearest one.
- **A new first launch**: three welcome slides to swipe, then one
  question a screen with big choices to tap, a year wheel, sliders for
  height, weight and target, a progress bar, and your daily plan
  counting up before you save it. Every step can be skipped.
- **Smoother new features**: breathing and freestyle redraw only the
  circle and the clock, ride routes are decoded once and drawn on
  their own layer, and moment photos open at screen size.

## 0.1.38-beta.3 — 2026-12-12 (beta)

**Moments, ride routes, freestyle and guided breathing**
- **Moments**: after a workout, a ride or a freestyle session, take or
  pick a photo and give it a title, like "50 Push-ups". They gather in
  a Moments gallery by month, open full screen, and delete with Undo.
- **Ride routes**: a ride with GPS on now keeps its route and shows it
  as a drawn path on the ride and in the ride list. No map is loaded,
  so FITNS stays fully offline.
- **Freestyle**: a stopwatch for anything without a plan, with an
  optional "What are you doing?" line. It logs as an activity with its
  calories.
- **Guided breathing**: box (4-4-4-4), calm (5-5), recover (4-6) and
  sleep (4-7-8), for 1 to 10 minutes, with a breathing circle and a
  tap on each change. It logs as an activity.

## 1.0.0 — 2026-12-09

**FITNS 1.0: the first release for Google Play**

Everything from the 0.1.38 betas, now stable:
- **Dream body**: a manga-style pencil fighter fading in behind the
  Workouts title, with your goal, a nudge and how far you've come.
- **Art on every tab**: Today, Food, Water and Body each have their own
  illustration fading into the header.
- **Glass themes**: Forest, Lava, Dusk, Rose, Mint and Gold, twelve in all.
- **Music**: seek bar, song covers and artists, drag to reorder, undo on
  remove, remembered shuffle, repeat and volume, a mini player in workouts,
  and skip or pause Spotify or any app from FITNS.

## 0.1.38-beta.2 — 2026-12-06 (beta)

**A dream body in pencil, and music that does more**
- **Dream body, drawn again**: a manga-style pencil fighter (head down,
  hair over his eyes, shoulders and abs shaded) fades in behind the
  Workouts title, the way every tab's art does.
- **Music**:
  - A seek bar with the time gone and left.
  - The song's own title, artist and cover, read from the file.
  - Drag songs into any order, and remove one with Undo.
  - Shuffle, repeat and volume are remembered.
  - A mini player above the workout's bottom edge.
  - Skip or pause Spotify, YouTube Music or any app playing, from
    FITNS.

## 0.1.38-beta.1 — 2026-12-06 (beta)

**A fighter to chase, art on every tab, and Glass themes**
- **Dream body, redrawn**: FITNS's own comic-style fighter, in a front
  double biceps, fading into the dark of the card. No photo to pick, nothing
  moving.
- **Art on every tab**: Today, Workouts, Food, Water and Body each have
  their own illustration fading into the header behind the big title. Food
  gets a whole thali spread with fruit, eggs and a lassi. Nothing to set up.
- **Glass themes**: six more for Glass (Forest, Lava, Dusk, Rose, Mint and
  Gold), now right under the theme picker in Settings → Themes & appearance.

## 0.1.37 — 2026-12-06

**Dream body, sleep that really tracks, and a premium look**
- **Dream body** at the top of Workouts: a glowing figure of the body
  you're working towards (broad and muscled to gain, lean to lose), or
  your own photo (tap it), how far you've come, and a **Let's go** button.
  With cheeky nudges, food-app style: "Workout kar le bhai, biceps miss kar
  rahe hain 💪". Workout reminders now say a different one each day.
- **Automatic sleep, fixed.** It now also reads Android's own screen
  history, so it works even when the phone's battery saver stops FITNS in
  the background. The Sleep card on Today shows whether tonight will track
  itself, and a **Track sleep automatically** button if not (allow FITNS
  under Usage access). Nights logged by themselves are marked Auto.
- **New themes**: Midnight, Forest, Sand and Rose. **New fonts**: Outfit,
  Space Grotesk, Sora, Manrope and Plus Jakarta, besides Inter (Settings →
  Themes & appearance).
- **Premium feel**: capsule buttons with a soft glow, cards that sink a
  little when pressed, a night-sky Sleep card.
- **Undo on every delete**: workouts (with all their sets), routines,
  programs, saved foods, places, body logs, sleep nights, period starts and
  progress photos.
- **Widgets**: a new **Hype** widget with the day's nudge and Let's go;
  richer backgrounds on the others.

## 0.1.36 — 2026-12-05

**Sleep by itself, and a livelier look**
- **Automatic sleep.** When the phone goes dark at night (screen off or
  switched off) and you unlock it in the morning, FITNS logs that as your
  sleep. A quick look at the time in the night still counts as one
  night. A night you logged yourself is left alone. Needs step counting
  all day (on by default); turn it off in Settings → Steps & activity →
  Log sleep by itself.
- **New page titles**: bigger and bolder, with an orange full stop. They
  rise into place when a page opens, spring when tapped (and take you
  back to the top), and shrink into the bar as you scroll.
- Cards flow in one after another when a page first opens; the FITNS
  button pops in.
- **Tab bar**: a compact capsule in the middle instead of the full width.
  Holding it no longer asks: it draws itself into the FITNS button in the
  corner, with an animation.
- **Hold menu**: the pages now spread evenly over the outer ring, with no
  gap where Settings used to be.

## 0.1.35 — 2026-12-05

**AI button in the corner, ride fixes**
- A round **Add with AI** button in the bottom-right corner of the Food
  page, just above the FITNS button.
- **Start ride from the notification bar asks for location.** Start ride
  in the notification, widget or Quick Settings tile now checks at the
  moment you tap it: if FITNS may not use location (for example it was
  allowed "only this time") or location is switched off, FITNS opens and
  asks first, then starts the ride. When all is set, the ride starts
  straight away as before.
- **Delete a ride**: a bin on the right of every ride, with Undo.
- Stopping a ride says **Ride saved**, with Delete for a ride started by
  mistake (or that it was too short to save).

## 0.1.34 — 2026-12-05

**Add with AI, easier and for whole thalis**
- **Add with AI** is now right on the Food page (top card) and in the
  FITNS button's tap menu (**Food with AI**), not only inside Add food.
- A whole thali or plate goes in at once: every item the AI finds is
  ticked, pick the meal (Breakfast, Lunch, …) and tap **Add all**. No
  more adding item by item. A reply pasted with its line breaks lost is
  still read item by item.
- Optional: **Also save the whole plate as one food** — the thali is
  logged as one item with everything summed, and is there to add in one
  tap next time.
- Any item not in your food list is created and kept in Your foods; the
  page says how many will be new, and the message after says how many
  were saved.

## 0.1.33 — 2026-12-05

**Add food with AI**
- New on the Add food page: **Add with AI**. Tap ChatGPT, Gemini or
  Other app, and FITNS hands it a ready prompt: every food FITNS knows
  (your foods and the built-in list) and the exact reply format. Take a
  photo of your plate there and send it.
- Copy the AI's answer, paste it back in FITNS: it shows each food it
  found with its calories, protein, carbs and fat. Tick the ones you want
  and tap Add. New foods are saved to Your foods like any other; a food
  you already have is reused, not duplicated. They're logged to the meal
  too, as much as was on the plate (switch it off to only save them).
- FITNS itself sends nothing anywhere: you choose the AI app, and the
  prompt is copied in case the app opens empty.

## 0.1.32 — 2026-12-05

**Start ride asks for location first**
- Tapping Start ride now explains why FITNS wants location (GPS distance
  and speed, only while riding), asks for it, and then starts the ride.
- If location was refused for good, it offers to open Settings; if the
  phone's location switch is off, it offers to turn it on. "Ride without
  GPS" still works: the ride counts pedal turns and time.
- Start ride from the notification bar, the widget or the Quick Settings
  tile opens FITNS to ask first when location isn't allowed yet, then
  starts the ride. Once allowed, they start it straight away as before.

**Hold menu**
- Settings is off the hold menu again. It stays on the tap sheet and
  behind the gear on Today.

## 0.1.31 — 2026-12-05

**Settings on the FITNS button**
- As in XPENC: tap (or hold) the FITNS button and Settings sits with the
  pages. It opens the Settings page; it isn't a tab, so swiping still
  moves between Today, Workouts, Food and Body. The gear on Today stays.

**Reminders, made simple**
- New "Daily reminders" switch (Settings → Notifications, and the setup
  guide): one tap turns on reminders to train, drink water and log meals.
- New meal reminders: "Log your breakfast / lunch / dinner" at 8:30,
  13:00 and 20:00, with a Log food button.
- Workout reminders get a Start workout button and open Workouts.
- Each reminder stays quiet once it's done that day: the meal is logged,
  you've trained, or you've reached your water goal.

**Also**
- Button and chip labels now use Inter like the rest of the app.
- A walkthrough video of the app is attached to this release.

## 0.1.30 — 2026-12-05

**Bike ride in the notification bar**
- New switch in Settings → Cycling (and Notifications): "Bike ride in
  notification bar". On, a Start ride button stays in the notification
  bar; while you ride the same place shows the time and Stop ride. It
  comes back after a reboot. (It replaces the button on the step-counting
  notification.)
- The Bike ride widget now also comes square (2x2 and up): a big clock and
  a full-width Start / Stop button.

**Settings, sorted**
- Settings is no longer a tab or on the FITNS button: open it from the
  gear at the top of Today.
- It's sorted by topic like a phone's own settings: You, Steps & activity,
  Workouts, Cycling, Navigation, Goal, food & water, Notifications, Your
  data, and More info and support, each on its own page with what it's set
  to shown underneath.
- A search box at the top finds any setting.

## 0.1.29 — 2026-12-05

**Start a bike ride without opening FITNS**
- **Notification bar:** the step-counting notification has a "Start bike
  ride" button; the ride's own notification has Stop.
- **Quick Settings tile:** add "Bike ride" to your Quick Settings and tap it
  to start or stop a ride. On Android 13+ the Cycling page adds it in one
  tap.
- **Home-screen widget:** "FITNS bike ride" shows Start, or the ride's
  running clock and Stop.
- Rides started or stopped this way are saved like any other.

## 0.1.28 — 2026-12-04

**Fixes**
- **Glass, switching pages:** the coloured strip down the side of a page
  is gone. Every wallpaper now checks where it is after each frame and
  repaints if anything moved it, so it can't be left out of place.
- **Sheets above the tab bar:** Log body, a food's servings, water and every
  other sheet now open over the tab bar instead of under it (Save was
  hidden), and under Glass they are solid, with nothing showing through.

**Gaining doesn't mean burning**
- Only losing weight has a burn target. Gaining (and keeping) shows what
  your calorie goal already covers for activity; burn more than that and
  FITNS tells you how much to **eat back** to keep your surplus.
- Plans follow the guide more closely: lose with a 350 or 500 kcal deficit
  (never below 1,200 / 1,500 kcal), gain with a 300 or 500 kcal surplus,
  fat 0.9 g per kg, carbs the rest. Under 18, no deficit at all. Open Your
  goal & plan and save it again to get the new numbers.

**Progress photos, rebuilt**
- Body tab: a strip of your latest photos with an Add tile, and one tap to
  compare the first and latest.
- Gallery: hold a photo (or tap Select) to pick several, then delete them
  together or compare two.
- Viewer: pinch or double-tap to zoom and drag around; swipe or tap a
  thumbnail for the next; Compare, Date, Pose and Delete buttons always in
  view.

## 0.1.27 — 2026-12-04

**Steps count properly**
- The filter that keeps bike and bus vibration out of your steps was far too
  strict: short walks (a few steps to the kitchen) and uneven walking were
  thrown away, and on phones that pause the step detector while asleep, real
  steps were taken off. Now short and uneven walks count, and whenever the
  detector misses steps the phone's own step counter is trusted instead.
- **Battery saver warning:** on phones whose battery saver stops background
  apps (ColorOS, MIUI, One UI…), Today and Settings offer one tap to let
  FITNS keep counting with the app closed.

**Fixes**
- **Glass:** no more black strip down the side of a page after opening a
  page or switching from the FITNS button — the wallpaper now follows every
  page transition, and can never show black at an edge.
- **FITNS button:** the "Set up" tag no longer sticks to the button while a
  workout waits to be started; only a running workout shows its clock.

**Settings and themes**
- A **settings button** on Today, top right.
- **Themes & appearance** is Settings' first card: one page with every
  theme (previewed), Glass's wallpaper, the accent colour and navigation.

**Progress photos, redone**
- **Before / Now** on the Body tab: your first and newest photo of the same
  pose, how far apart they are and your weight change. Tap to compare.
- **Compare** two photos side by side, with a **slider** across them, or
  **fading** one into the other — and pick any two photos.
- **Poses:** tag photos front, side or back; photos compare pose with pose.
- **Real dates:** a photo from the gallery keeps the day it was taken (not
  the day you added it), and any date can be changed.
- **All photos** by month, filtered by pose, and a full-screen viewer:
  pinch to zoom, swipe through, weight on that day, change date or pose,
  delete.

## 0.1.26 — 2026-11-28

**Fixes**
- **Glass while swiping:** the wallpaper now holds still while the pages
  slide over it — no more seams or jumps between tabs.
- **Glass header:** a tab's title sits on the wallpaper itself and frosts as
  you scroll; the grey band with content showing through is gone.
- **Buttons under the tab bar:** a page's button (Log on Body, and others)
  now sits above the floating tab bar, not behind it.
- **Hold menu:** the pages always get the outer ring of their own, so with
  only a few shortcuts their names no longer hide under other bubbles.
- **Steps widgets** keep up while the screen is on — readings come every
  couple of seconds instead of in batches of up to five minutes — and
  catch up the moment you turn the screen on.
- **The rest timer rings:** when rest is over FITNS plays your alarm sound
  for a few seconds, on the alarm volume, so it's heard even with the phone
  on silent — and buzzes. Turn the sound off in Settings → Activity.

**More precise calories** — following the weight guide
- Losing or gaining uses the guide's moderate gap: 300 kcal a day (gentle)
  or 500 (steady), about 0.25 or 0.5 kg a week. Never below 1,200 kcal
  (women) or 1,500 (men).
- Check-ins come every two weeks and suggest the guide's steps: 150–200
  kcal less when losing stalls, 200–250 more when gaining does.
- Workouts, logged activities and steps count **active** calories — what
  they add beyond resting, which the plan already counts — the way a watch
  shows them. Steps use your height for stride length.

**New**
- **Weight guide:** how weight change works, losing, gaining and tracking —
  with your own maintenance, deficit, surplus and protein numbers. From
  Body, Your goal & plan, or Settings.
- **Accent colours:** orange, blue, green, purple, pink, teal or red, in
  every theme (Settings → Appearance).
- **Two new home-screen widgets:** Burn (active calories against today's
  burn target) and Weight (latest weigh-in and the way to your target).

## 0.1.25 — 2026-11-23

**Make it yours** — Settings → Navigation → Customize, after XPENC
- **Tab bar:** a new **floating** bar (the default) — a capsule over the
  page with a droplet that slides to your tab — or the **classic** one.
  Labels on or off.
- **FITNS button:** pick which shortcuts the hold menu fans out, drag them
  into your order (the first sit closest to your thumb), and choose
  whether the pages are in it too. A live preview shows the result.
- **Bottom spacing** for phones whose own buttons cover the bar or button.

**Glass, the way XPENC does it**
- Glass now sits on a **wallpaper**: Aurora (new default), White, Black,
  Ocean, Sunset or Nebula — light glass on the bright ones, dark on the
  dark ones. Pick it under Settings → Appearance.
- Cards glow softly with the colour behind them; the tab bar is real
  Liquid Glass; the top bar frosts as the page scrolls under it.

## 0.1.24 — 2026-11-23

**The tab bar first**
- New installs start with the **tab bar** along the bottom. The FITNS
  button is one switch away in **Settings → Navigation**. If you already
  picked one, nothing changes.
- The first-run tips follow along: **swipe between pages** first, then
  **tap a tab**, then where to find the FITNS button (tap for every page,
  hold and slide for shortcuts) and that there's more to explore in
  Settings. With the FITNS button on, the tips still show it off.
- The tab bar is a little slimmer.

**Fixes**
- Holding the FITNS button: the "Tab bar" switch no longer runs into the
  Settings bubble — it's smaller and sits lower.
- Choosing a tab while the page was doing its first-time "peek" could pull
  you back to the page you were on.

## 0.1.23 — 2026-11-23

**Prefer a tab bar? Have one.**
- Hold the FITNS button and a **Tab bar** switch appears at the bottom
  left: slide to it and let go, and a normal tab bar (Today, Workouts,
  Food, Body, Settings) replaces the button.
- To get the button back, **long-press the tab bar**, or pick it in
  **Settings → Navigation** (FITNS button or Tab bar).

**Today at a glance**
- Today now opens with six tiles, so nothing needs scrolling for: steps,
  food (calories left), water, last night's sleep, your weight, and this
  week's workouts. Each opens its page.

**Smaller things**
- The FITNS button's fan sits a little higher on the left, clear of the
  new Tab bar switch.
- Messages at the bottom of the screen now float above the FITNS button
  instead of covering it.

## 0.1.22 — 2026-11-23

**The Lift-off logo**
- FITNS's logo is now **Lift-off**: a slanted F whose top bar turns into an
  arrow, climbing up and away. On the app icon (themed icons too), the
  store icon and banner, the splash screen, the FITNS button, the tips and
  the workout widget.

**Log a run, a swim, a game**
- Did something without FITNS, like a 60-minute run on your watch? Tap
  **Log activity** in the burn section on Workouts: pick what it was
  (running, brisk walk, cycling, swimming, skipping rope, HIIT, sports,
  badminton or tennis, dancing, hiking, yoga, other), how long, and the
  calories. FITNS fills in an estimate for your weight; type over it with
  what your watch says. Distance is optional.
- It counts toward today's burn straight away, is listed under "Where it
  came from" (remove it with its ✕, with an undo), and is in backups.

**Fold the burn away**
- "Where it came from", "How your target is worked out" and "Burn the
  rest" each fold away with the arrow by their title. They start open.

## 0.1.21 — 2026-11-23

**Your burn, up front**
- Top right of Today: a small ring with **burned / to burn** ("640 /
  1,150 kcal burned"), so it's the first thing you see. Tap it to go to
  Workouts.
- The **Workouts** tab now opens with the burn in full:
  - burned, target and still to go, big, with a progress bar;
  - where today's burn came from: workouts, steps and cycling;
  - how your target is worked out, in your own numbers;
  - what the rest would take: minutes of brisk walking, steps, minutes
    of cycling or running, or a strength workout.

## 0.1.20 — 2026-11-23

**A new FITNS logo**
- The dumbbell is gone. FITNS's own mark is a forward-leaning **F** whose
  top bar reaches up and ahead, with a dot above it: an F that is also a
  figure in stride. White on FITNS orange.
- It's on the app icon (including Android 13's themed icons), the store
  icon and banner, the FITNS button, the tips and the workout widget.

**Calories burned, and how much to burn**
- Today has a new **Calories burned** card: everything activity burned
  today (finished workouts, steps and bike rides) with where it came from.
- It also shows **how much you need to burn today** for your goal, worked
  out for you: your body's resting energy (from your weight, height, age
  and sex) plus everyday living, the calorie gap your goal asks for (0.5
  kg a week is about 550 kcal a day), and what you've actually eaten. Eat
  more and the target goes up; eat less and it goes down.
- What's left is shown as minutes of brisk walking, steps and minutes of
  cycling for your weight. Tap the card to see the sum in your own
  numbers.
- Without a plan yet, it asks for your height, age and goal to work the
  target out.

## 0.1.19 — 2026-11-23

**Meal combos: a whole meal in one tap**
- Adding food to breakfast, lunch, dinner or snacks now starts with
  **combos** for that meal: everyday meals like poha & chai, idli sambar,
  dal chawal, a veg thali, roti-sabzi-dal, khichdi & kadhi, chai &
  biscuits, a fruit bowl, a protein shake and more.
- Each card shows its foods' photos, what's in it, the calories and
  protein, and a veg / egg / non-veg mark. Tap **+** to add every food of
  it at once, or tap the card to see the amounts first.
- **Your usual:** eat the same foods in a meal on two or more days and
  FITNS offers it back as "Your usual breakfast" (or lunch, dinner,
  snacks), with the amounts you had last time.
- Each food is added on its own, so you can still change or remove one.

**Fixes**
- Tapping the calories widget opens the Food tab instead of jumping
  straight into adding food.

## 0.1.18 — 2026-11-23

**Learn the app where you use it**
- No more digging through Settings to find out how FITNS works: hints now
  show up right where they apply, and go away once you've done the thing
  they teach.
- **Swiping:** until you first swipe between pages, the page gently peeks
  at the next one when FITNS opens, with a "Swipe to change page" pill.
- **The FITNS button:** until you first use the hold menu, the button
  pulses, with a bubble saying "Hold & slide for shortcuts · tap for all
  pages".
- Either hint can also be closed with its ✕.
- The FITNS button's sheet has a **Show me how** link that replays the
  animated tips any time.

## 0.1.17 — 2026-11-23

**Redesigned widgets**
- All widgets are redrawn: gradient rings with rounded ends, round icon
  badges, big numbers with their goal beside them ("5,240 /8,000"), on a
  frosted-glass card that follows your phone's light or dark mode.
- Each one comes in sizes, and changes layout as you resize it:
  - **Activity** (was Today): three rings, for steps, water and calories.
    As a 2×1 pill, a 2×2 square, or 4×2 with a row of small rings for
    each of the last 7 days.
  - **Steps:** one ring, as a pill or a square.
  - **Water:** a glass that fills as you drink, with + buttons to log a
    drink from the home screen.
  - **Calories:** a ring of calories left; 4×2 adds protein, carbs and fat.
  - **Workout** (was Streak): today's training on a card with contour
    lines: "Training day" or "Done today", your next workout with its
    exercises and time, this week's workouts as a progress bar, your
    streak, and a Start button.

## 0.1.16 — 2026-11-23

**Five home-screen widgets** ([#9](https://github.com/Parthmagdum/FITNS/issues/9))
- **Steps:** a ring filling toward your daily goal. With all-day step
  counting on, it keeps counting while FITNS is closed.
- **Water:** today's water against your goal, with **+250 ml** and
  **+500 ml** buttons (your own quick-add sizes) that log a drink straight
  from the home screen.
- **Calories:** a ring of calories left, with protein, carbs and fat bars
  against your goals. Tap it to log food for the meal of the hour.
- **Today:** steps, calories and water side by side, with one-tap
  buttons: start your next workout, log food, add a glass of water.
- **Streak:** your weeks in a row with a workout, bigger and bolder.
- All of them follow your phone's light or dark mode, and each part opens
  the right page in FITNS when tapped.

**Fixes**
- Widgets no longer get stuck on "Open FITNS" or yesterday's numbers: a new
  day starts from zero at midnight, and they update between app opens.

## 0.1.15 — 2026-11-23

**Cycling that actually tracks**
- **Fixed: rides counted nothing.** Pedal turns were read from how hard the
  phone shook, but in a pocket the thigh mostly *tilts* the phone, which
  barely changes that. FITNS now reads the **gyroscope** (the thigh's
  turning), or on phones without one the tilt itself, along whichever
  direction it swings most, so it works however the phone sits in the
  pocket.
- **GPS distance and speed.** Allow location when starting a ride and FITNS
  measures the real distance, live speed and top speed with the phone's
  own GPS (no internet), with the phone anywhere: pocket, bag or
  handlebar. Without it, distance is still estimated from pedal turns.
- The ride card shows what's working, live: GPS found or still searching,
  and a spinning "Pedalling" badge as your pedal strokes are counted.
- Calories use your speed when GPS measured it.
- Fixed: on Android 14 and newer a ride could fail to start if "Physical
  activity" had been refused.

**Softer menu zones**
- The orange and pale zones behind the FITNS button's bubbles now fade into
  the background, with no hard edges.

## 0.1.14 — 2026-11-22

**Adding a food looks the part**
- Picking a food (roti, rice, dal…) now opens with its **photo**, big, with
  its name over it. Foods without a photo show their emoji on orange.
- The calories are big and count up or down as you change the servings.
- Protein, carbs and fat each get a coloured tile, with a bar for their
  share of the calories.
- A bigger servings stepper, with ½, 1, 1½, 2 and 3 a tap away.

**Clearer FITNS button menu**
- Holding the FITNS button now blurs and darkens the page behind in every
  theme, not just Glass, so the bubbles stand out.
- Fixed: the tab names under the Go to bubbles showed a yellow underline.
- The "Go to" dot in the legend now shows on the white label.

## 0.1.13 — 2026-11-22

**Bigger titles, like XPENC**
- The big title on each tab (Today, Workouts, Food, Body, Settings) is now
  larger, heavier and tighter, in XPENC's style.

**Light by default**
- A new install starts in the Light theme. If you already picked a theme,
  nothing changes.

**Learn the app as you open it**
- The first time FITNS opens (right after the setup guide), short animated
  tips show how to get around:
  1. **Swipe** left or right to move between pages.
  2. **Tap** the FITNS button for every page and Quick add.
  3. **Hold** the button and slide to a bubble.
- They play once. Skip them any time, or watch them again from
  Settings → Show the tips again. If you're updating from an earlier
  version, you'll see them once too.

## 0.1.12 — 2026-11-22

**XPENC's font**
- All text in FITNS is now set in **Inter**, the typeface XPENC uses, in
  every theme. Headlines are bold and tight, like XPENC's.

**Clearer FITNS button menu**
- Holding the button now shows two clearly different zones: **Quick add**
  (the inner rings: orange bubbles on an orange band) and **Go to** (the
  outer ring: pale bubbles on a pale band, each with its tab's name under
  it, the tab you're on ringed in orange). A legend above the fan names
  them, and the name of what's under your thumb starts with "Quick add"
  or "Go to".

**Fixes**
- **Add water** from the FITNS button now asks how much: tap one of your
  quick-add sizes or type an amount. It no longer adds 250 ml straight
  away.
- A running workout no longer puts a bar to the left of the FITNS button,
  over the page. Its clock (or the rest countdown) now sits as a small
  badge on the button, and **Resume workout** replaces Start workout in
  the button's menu.

## 0.1.11 — 2026-11-22

**One button to get around**
- The tab bar is gone. A **FITNS logo button** now sits in the bottom-right
  corner in every theme, and everything is in it.
- **Tap** it for a sheet with the five tabs and all the quick actions.
- **Hold** it and slide: quick actions fan out on the inner rings, the tabs
  on the outer one (the tab you're on is filled in). Let go on one to open
  it, or back on the ✕ to cancel. Swiping between tabs still works.
- Pages opened from the button **grow out of it**, in a circle that swells
  from the corner to fill the screen.
- Buttons that used to sit bottom-right on a page (like Body's Log) moved
  to the bottom left.

**Cycling**
- A new **Cycling** page, on Today and in the FITNS button. Tap Start
  ride, put your phone in your trouser pocket and pedal: FITNS counts every
  turn of the pedals from the motion of your leg, with the screen off. No
  GPS and no internet.
- Each ride shows its distance, time spent pedalling (stops left out),
  cadence, speed and calories, with totals for today, this week and this
  month. Swipe a ride away to delete it.
- Distance assumes 5 m per pedal turn (a middle gear) and calories use your
  latest weigh-in, so both are estimates. Rides are included in backups.
- Stop a ride from FITNS or from its notification.

## 0.1.10 — 2026-11-21

**Hold ➕ for quick actions**
- A new ➕ in the tab bar, as in XPENC: in the middle of the bar, or under
  Glass a glass disc beside the tabs.
- **Tap** it for Quick add: start a workout, log food (for the meal of the
  hour), add a glass of water, log your weight or sleep, or see your steps.
- **Hold** it and the same actions fan out around your thumb: slide to one
  and let go to do it, or slide back onto the ✕ to cancel.

## 0.1.9 — 2026-11-21

**Ready-made workouts for every body part**
- No time to plan a workout? The Workouts tab now has ready-made ones:
  chest, back, shoulders, arms, legs & glutes, core & abs, full body, and
  cardio & HIIT — each with a gym version and one that needs no gym.
- **Picked for you**: the body part you trained longest ago, at the gym or
  at home to suit where you train.
- Start one in a tap, or open it to see its exercises and save it as your
  own routine to change.

**Fixes**
- **Steps**: riding a motorbike, a bus or a bumpy road no longer adds
  steps. Phone step counters count any rhythmic jolt as a step; FITNS now
  checks the rhythm of every step and only counts steady walking and
  running. A few steps across a room (fewer than ten) aren't counted
  either.

## 0.1.8 — 2026-11-21

**Liquid Glass theme**
- New **Glass** look under Settings → Appearance, the same as XPENC's:
  frosted cards lit along their top edge on pure black, a floating glass
  tab bar with a droplet that slides to the selected tab and bends what
  scrolls beneath it, glass back buttons, capsule buttons and iOS-style
  page transitions with swipe-back.

## 0.1.7 — 2026-11-19

**Water from the notification bar**
- Water reminders now have buttons: log a glass, or snooze for 30 minutes,
  without opening FITNS. Tapping one opens the new Water page.
- New **Show in notification bar** option: today's water, your goal and
  the next reminder stay in the notification bar, with buttons to log a
  drink and an Edit button to change your reminders.
- A new **Water page** (the bell on the water card) holds today's drinks,
  the week, and every water reminder setting.

## 0.1.6 — 2026-11-11

**A proper finish to a workout**
- The finished-workout screen now opens with the calories you burned, worked
  out from your logged weight, how long you trained and what you did
  (lifting, bodyweight moves, jumps, holds).
- It also shows duration, exercises, sets, total reps, volume lifted,
  personal records and the muscles you worked.

**Fixes**
- **Music**: songs picked with "Add songs" now really get added. Before, the
  pick was lost on its way back to FITNS.

## 0.1.5 — 2026-11-11

**A fresh, picture-led look**
- **Routines and programs are big photo cards**: the routine's best
  exercise photo, a bold title, the muscles it trains, how long it takes,
  and a play button. Today shows them as a row to start with one tap.
- **Bigger exercise pictures everywhere**: each exercise in a workout opens
  with a large picture (tap it for the guide), and the exercise picker,
  routine editor and history show large photos.
- **Food**: each meal opens with a photo of what you ate (or a typical
  dish), and logged foods show their pictures.
- **Body**: your weight, big and bright on the FITNS orange.

**Workout music**
- **Your own songs, offline**: add music files from your phone and play
  them in FITNS, with play/pause, next, previous, shuffle, repeat and
  volume. They pause for calls and keep playing while you switch apps.
- **Shortcuts to your music apps**: Spotify, YouTube Music, JioSaavn,
  Gaana, Wynk, Apple Music, Amazon Music, SoundCloud and Deezer, when
  installed, or your phone's own music app.
- The music button is on Today and in every workout.

## 0.1.4 — 2026-11-11

**Training with what you have**
- **Pairs or singles**: each weight at a place is now a pair or just one.
  Exercises with a dumbbell in each hand use only the weights you have
  two of, and swap for a one-dumbbell move when there's no pair.
- **Too light? Something harder**: once you've logged an exercise, if
  even the heaviest weight at a place would take over 30 reps, FITNS
  swaps in a harder move for the same muscle (goblet squat to Bulgarian
  split squat). At 30 reps with nothing heavier, it suggests a slow
  tempo instead.
- **First time**: an exercise you've never logged suggests a light
  starting weight, from what the place has.
- **Rest isn't exercise time**: the next exercise's clock now starts when
  your rest ends. Skip or change the rest and it follows.

**Easier to use**
- **Quick actions** at the top of Today: start or continue a workout,
  log food, add water, weigh in — one tap each.
- **Swipe between tabs**, as well as tapping them.
- **The rest countdown** shows in the workout bar on every tab.
- **Setup guide** on first launch: units, goal, where you train, steps,
  reminders. Every step can be skipped; it's in Settings too.

**From issue #8**
- **Drawn, animated guides** for the 18 exercises without photos —
  burpees, jumping jacks, wall sits, band moves and more. Every built-in
  exercise now shows its movement.
- **Exercise animations** can be turned off (Settings → Appearance); the
  guide then waits for you to tap play.
- **Water reminders your way**: every 30 minutes to 4 hours, between the
  times you choose.
- **Bedtime reminder**, at the time you pick.
- **Streak widgets**: the FITNS widget shows your training streak, and a
  new small widget shows just the streak.

## 0.1.3 — 2026-11-10

- **Real food photos**: every one of the 123 built-in foods now has a
  photo, in the Popular row and the food list. Your own foods keep their
  emoji.
- **Exercise guides with photos**: 93 built-in exercises show their start
  and finish positions, playing in turn like a short clip. Tap to pause,
  or tap Start or Finish to hold one. It doesn't play by itself when the
  phone asks for less motion. The written steps and tips stay below.
- **Exercise photos in lists**: the exercise picker and workouts show a
  small photo of each move, ringed in its muscle group's colour.
- **Picture credits** (About → Picture credits, and CREDITS.md): every
  photo is freely licensed. Exercise photos are from free-exercise-db
  (public domain), food photos from Wikimedia Commons (CC0, CC BY and
  CC BY-SA). All are stored in the app, so it still works offline.

## 0.1.2 — 2026-11-10

- **The weights you own** ([#6](https://github.com/Parthmagdum/FITNS/issues/6)):
  each place can now list its exact dumbbell, kettlebell and barbell
  weights (Workouts → Edit places), say a pair of 4 kg dumbbells at home.
  Leave them out and any weight still goes.
- **Suggestions that fit them**: the "try a heavier weight" hint uses the
  next weight you actually have. If there's nothing heavier, or the jump
  is too big, it asks for 2 more reps instead (4 when every set felt
  easy), up to 30. It suggests the jump once your reps show you're ready
  for it.
- **Weights from somewhere else**: did 10 kg at the gym, but home only has
  8 kg? It suggests 8 kg and about how many reps match the work you did
  last time. One tap sets the weight and the reps.

## 0.1.1 — 2026-11-10

- **Food suggestions with pictures**: the food picker now shows popular
  foods and category shelves before you type, and every food — saved
  ones too — gets a picture.
- **How to do it**: a step-by-step guide with tips for every built-in
  exercise (general steps for your own). Tap ⓘ in the exercise picker,
  or an exercise's icon during and after a workout.
- **A fresh look**: orange main buttons, cards that lift off the page,
  bolder headings, exercise icons coloured by muscle group, and a new
  Today header with a greeting and a bold "Ready to train?" card.

## 0.1.0 — 2026-11-09

The first release for Google Play and F-Droid.

- **A real icon**: a white dumbbell on FITNS orange, with Android 13's
  themed-icon support, and a matching launch screen in light and dark.
- **Delete all data** (Settings → Your data): erases everything, photos
  included, and starts FITNS over as if just installed. Asks twice.
- **Privacy** on the About screen, and a full policy in PRIVACY.md:
  FITNS collects nothing.
- **Health Connect is paused** for now and will come back in a later
  update. Its permissions are gone from the app until then; your steps
  and weigh-ins already brought in stay.
- Releases now include an app bundle for Google Play, and store listing
  text for F-Droid.

## 0.0.8 — 2026-11-06

**Your plan, kept on track**
- **Weekly check-in.** Once a week while a goal is set, Today compares your
  real weight trend with the plan's pace and offers a calorie change to
  apply in one tap — small steps (at most 250 kcal), never below the floor.
- **Food search.** 123 common foods — Indian staples and everyday basics —
  with typical calories and macros, found as you type in any meal. Pick one
  and it's saved to your foods (editable) and logged.

**Training**
- **How hard was that set?** After ticking a set, an optional "reps left in
  the tank" (0–4+). Taken to failure, the next session holds the weight;
  easy every set, it suggests a double step.
- **Lighter week.** After every 6 weeks of training in a row, the Workouts
  tab suggests a deload week.
- **Short on time?** While setting up, see roughly how long the workout
  will take and trim it to 20, 30, 45 or 60 minutes — sets come off evenly
  first, whole exercises from the end last.
- **Warm-up and cool-down** in one tap while setting up, with 8 new warm-up
  and stretch exercises.
- **4 more ready-made routines**: Push day, Pull day, Home full body (no
  equipment) and a 20-minute express.
- Today's quick-start buttons put your recent and your own routines first.

**Progress** (the chart button on Today)
- **Streaks**: weeks trained in a row, days at your step goal, days with
  food logged.
- **Any month at a glance**: workouts, time, volume, average calories,
  steps and sleep, and weight change.
- **Muscle balance**: sets per muscle over the last week against the usual
  10–20, with the gaps named.
- **12 badges** to earn.

**Body & sleep**
- **Sleep logging**: bedtime, wake time and how it felt; Today shows last
  night and the week's average.
- **Body-fat estimate** from your waist and neck (and hips) measurements —
  the US Navy method, a better guide than BMI if you lift.

**On your phone**
- **Reminders** (Settings): a workout reminder at your time on your days,
  water every two hours from 9 to 9, and a weekly weigh-in. Restored after
  a reboot; no extra permission.
- **Home-screen widget**: today's steps against your goal, calories left
  and your next program workout.
- **Progress photos** (Body tab): take one or pick from your gallery, see
  it beside your first. Kept privately on the phone, shrunk to save space —
  not in backups, so keep copies if you switch phones. No camera or storage
  permission needed.
- **Barcode scanning** in the food picker: scan a packet, enter its label
  once, and it's one scan from then on. Uses the open-source ZXing scanner
  and works offline; asks for the camera on first scan only.
- **Health Connect** (Settings, Android 8+): bring in steps and weight from
  your watch or scale, and share workouts. Off until you connect it; steps
  only ever go up when imported, weigh-ins aren't doubled.
- **Cycle-aware plans** (Settings, optional, off by default): log period
  starts to see your cycle day and phase on Today with training and food
  notes; the weekly check-in won't cut calories when the scale is likely
  high from water. Kept only on the phone.

**Under the hood**
- Schema v9 and backup format 6 (sleep, cycle, effort per set, reminder
  and cycle settings). Older backups still restore.
- New permissions: camera (barcode scanning only, asked on first use) and
  Health Connect's steps, weight and exercise (asked only when you
  connect). FITNS still has no internet access.
- Release builds use actions/setup-java@v5.

## 0.0.7 — 2026-11-06

- **Your goal & plan.** FITNS now asks what you're aiming for — on Today
  and Body, and pointedly when your BMI is under or over the healthy range.
  Choose lose, stay or gain, your target weight (one is suggested from the
  healthy range for your height) and how fast, and get:
  - **Daily targets** from your weight, height, age, sex and activity:
    calories, protein, carbs, fat, water and steps — with when you'll reach
    your target. Saving the plan sets all your daily goals to match.
  - **Safety limits**: losing is capped at 1 % of body weight a week and
    never below 1,200 / 1,500 kcal; gaining at 0.5 kg a week. It warns about
    targets outside the healthy range, and under-18s.
  - **A day of eating** sized to your calories — vegetarian, veg + eggs or
    non-veg, Indian-friendly meals — with another day a tap away. Save any
    meal to your foods to log it.
  - **A training program** for your goal and the days you can train (full
    body, upper/lower or push/pull/legs), set up on the Workouts tab in one
    tap.
  - **Progress** on Today and Body: how far you've come and what's left.
- **A ready-made Leg day routine**: Squat, Romanian Deadlift, Leg Press,
  Walking Lunge, Leg Curl and Calf Raise, with sets, reps and rest filled
  in. Added once — edit it, rename it or delete it like your own.
- **9 more leg exercises**: Hack Squat, Walking Lunge, Cossack Squat, Box
  Jump (high impact), Sumo Deadlift, Hip Abduction, Seated Leg Curl,
  Nordic Curl and Dumbbell Calf Raise.
- **A timer for each exercise**, alongside the workout's overall clock. The
  first exercise's timer starts with the workout; ticking off an
  exercise's last set stops it and starts the next one from zero. Jump to
  another exercise and the timer follows you there. Tap a timer to pause
  or carry on, or Start to begin an exercise by hand. Finished workouts
  show how long each exercise took.

## 0.0.6 — 2026-11-06

**Train anywhere, your way**
- **Programs.** Put routines in a cycle of days — Push, Pull, Legs, Rest —
  and the Workouts tab always shows what's up next, picking up after the
  last day you trained. Edit a routine and every program using it follows.
- **Places.** Say what equipment each place has (Gym, Home and Park or
  hotel to start with). Pick where you're training once on the Workouts
  tab; it stays until you change it.
- **Automatic swaps.** Start a routine somewhere without a barbell and
  Bench Press (Barbell) becomes Bench Press (Dumbbell) — same muscle, the
  closest movement, the same kind of sets. The routine itself never
  changes, and each swap shows "Instead of …".
- **Low-impact only.** One switch skips jumps and hard landings (burpees,
  jump squats, jumping jacks, jump rope) for gentler moves that train the
  same muscles. Custom exercises can be marked high impact.
- **Swap by hand.** Any exercise in a workout in progress can be swapped
  for a ranked list of alternatives, or back to the routine's own.
- **Add exercises** filters to what fits where you are, and labels high
  impact ones.
- 24 new built-in exercises for home, travel and low-impact days — bands,
  bodyweight and dumbbell alternatives.
- Backups include places and programs (format 4).

**Fixed**
- **The clock no longer runs while you set up.** A new workout — empty or
  from a routine or program — opens in setup: add, swap and pre-fill
  exercises with no clock, ticks or rest timer running. Tap **Start
  workout** when you're ready; the workout's time counts from then.

## 0.0.5 — 2026-11-02

**Smarter tracking**
- **Steps — where today is heading.** From your usual day over the last
  two weeks, the Steps card and page say whether you'll reach your goal at
  your normal pace, and if not, how long a walk would close the gap.
- **Workouts — personal records.** A finished workout marks each
  exercise's new heaviest weight, best estimated 1-rep max, or most reps
  (bodyweight), and counts them at the top.
- **Workouts — when to add weight.** If you hit every set last time, the
  exercise suggests the next step up (+2.5 kg / +5 lb); "Use" fills it into
  the sets you haven't done yet.
- **Body — weight trend.** A 90-day chart of weigh-ins with a 7-day average
  line, and how fast you're losing or gaining per week (from the last 4
  weeks, so daily water-weight swings don't fool it).
- **Water — pace.** Today's water card says whether you're on pace for
  your goal through the waking day, or how far behind.
- **Food — same as yesterday.** An empty meal offers the day before's
  same meal in one tap, with undo.

**Faster**
- Database indexes on every link between workouts, exercises, sets,
  routines, water and food (schema v6), so history, "previous" sets and the
  food list stay quick after years of logging.
- Walking with the app open now writes steps at most every 3 seconds
  instead of on nearly every step — less battery and fewer screen redraws.
  No steps are lost.
- Today shows your last workout from a one-row query, instead of
  recounting your whole history every time you tick off a set.
- The Steps page stops watching your step history once you leave it.

**Easier**
- **Undo** after deleting a food log, a set, or an exercise in a workout.
- **Jump to any day** — tap the date on the Food tab or the Steps page to
  pick one from a calendar.
- **Workout history by month**, with how many workouts each month had.

## 0.0.4 — 2026-11-02

- **Steps page** — tap the Steps card on Today to open a full page, like
  Samsung Health's:
  - **Day** — a goal ring, then steps by the hour; tap or drag across the
    chart to see any hour, and see your most active hour.
  - **Week / Month** — steps by the day against your goal line, daily
    average, total and how many days you hit the goal. Tap a bar and
    "View day" to jump to it. Step back through earlier days, weeks and months.
  - **Distance, calories and active time** — estimated from your height and
    latest weigh-in, in km or miles.
  - **Records** — current and longest goal streaks, best day and all-time
    steps.
  - Change the daily step goal right from the page.
- Steps are now also kept per hour (from this update on). Backups include
  them; older backups still restore.

## 0.0.3 — 2026-10-29

- **Food tab** — log what you eat by meal (breakfast, lunch, dinner,
  snacks) with calories, protein, carbs and fat. Move between days to fill
  in one you missed.
- **Saved foods** — save the foods you eat often with their serving and
  macros, then log them in one tap (or pick 0.5, 1.5, 2 servings). Editing
  or deleting a saved food never changes what you already logged.
- **Quick add** — log just the calories when you don't know the rest.
- **Daily goals** — calorie and macro targets, typed in or worked out from
  your weight, height, age and activity (Mifflin-St Jeor).
- **Water** — a daily goal, one-tap glass sizes you choose, undo, and the
  last 7 days. On Today and the Food tab.
- Backups now include food and water. Older backups still restore.

## 0.0.2 — 2026-10-29

- **Exercise icons** — every exercise shows an icon for its kind of movement
  (weights, bodyweight, core, holds, jumps, cardio…), in the picker, workout,
  routines and history. Pick one for your own exercises.
- **Edit finished workouts** — fix a mistyped set, add or remove sets and
  exercises, rename, or move the workout to another date and time.
- **Backup & restore** — save everything to one file wherever you like
  (Downloads, Drive…), and restore it on this or another phone. Restoring
  shows what's in the backup first and replaces everything only once you
  confirm.
- **Rest timer alerts** — with the phone locked or FITNS in the background,
  a countdown shows on the lock screen and the phone buzzes when rest is
  over. Settings shows whether alerts can arrive on time.

## 0.0.1 — 2026-10-28

The first release. Android only, fully offline — the app has no internet
permission, and everything stays on the phone.

- **Workouts** — log sets as weight × reps, reps, or time, with last
  session's numbers alongside. A rest timer starts each time you tick a set.
  A workout in progress survives the app being closed.
- **Routines** — reusable plans with target sets, reps and rest per exercise.
- **Exercise library** — 68 built-in exercises, plus your own.
- **Sensor rep counting** — push-ups (proximity sensor), squats, sit-ups,
  crunches and hanging leg raises (tilt), jumping jacks, jump rope, burpees
  and jump squats (jump detection). Fix the count before it's saved.
- **Steps** — today against your goal, and the last 7 days. Counts all day
  in the background, through reboots; can be switched off.
- **Body** — weight, body fat and tape measurements, with BMI.
- **Settings** — metric or imperial, light or dark, step goal, default rest.
