# Automatic walks, runs, bike rides and sleep

FITNS notices walks, runs, bike rides and sleep on its own and logs them
without a tap. Everything happens on the phone: no internet, no Google
services, nothing leaves the device.

Walks, runs and rides that logged themselves are on Today for a day, under
*Logged by itself*. There's nothing to confirm; the cross takes out one that
wasn't a workout.

## Turning it on (once)

1. **Allow Physical activity.** Today → Steps card → *Turn on*, or
   Settings → Steps & activity → Step counting → *Turn on*. Android asks
   for "Physical activity": tap *Allow*.
2. **Turn on Count all day.** Settings → Steps & activity → *Count all
   day*. A silent "Counting steps" notification stays in the notification
   bar: that is the part of FITNS that notices activities with the app
   closed.
3. **Let FITNS run in the background.** If the Steps card or Settings
   says the battery saver may stop counting, tap it and choose *Allow*
   (or set FITNS to *Unrestricted* in Android's battery settings). On
   Xiaomi, Oppo, Vivo, Realme, OnePlus and Samsung phones also turn on
   *Autostart* for FITNS if the phone has that setting.
4. **Allow notifications** (Android 13+), so FITNS can say "Walk logged"
   or "Bike ride logged". Optional: everything is logged either way.
5. **For sleep:** Settings → Sleep → *Usage access* → allow FITNS. This
   lets FITNS see when the phone was locked overnight.
6. **Pick what to detect:** Settings → Steps & activity → *Detect
   automatically*. Walks, Runs, Bike rides and Sleep each have a switch;
   all are on to start with.

## How each one works

| Activity | Logged when | Where it shows |
|---|---|---|
| Walk | 10+ minutes at a walking pace (60+ steps a minute); pauses up to 2 minutes are fine | Today, and in Calories burned, marked *auto* |
| Run | 5+ minutes at a running pace (140+ steps a minute), at least half the bout | Today, and in Calories burned, marked *auto* |
| Bike ride | Steady pedalling found in a 45-second check, then counted until you've stopped for 5 minutes; kept if you pedalled 5+ minutes | Today, and on the Cycling page like any ride |
| Sleep | The phone left locked overnight for 3–14 hours | Sleep card |

- A walk or run is logged a few minutes after it ends (the step counter
  reports in batches to save battery). Opening FITNS or unlocking the
  phone brings it in sooner.
- **Bike rides** work best with the phone in a trouser pocket, as with a
  ride started by hand. Distance comes from pedal turns (no GPS). For the
  way you went, start the ride by hand as before; a hand-started ride
  always takes over.
- **ExoMaps**: with *Routes from ExoMaps* on (Settings → CONECTR), a walk or
  ride recorded there logs itself too, from its GPS. If FITNS found the same
  one, that one takes the GPS distance and, for a ride, the way.
- **Nothing counts twice**: one that logs itself is skipped if a workout, a
  ride or an activity is already logged at that time, and makes way when you
  stop a ride or a freestyle session you started yourself. A found walk's
  steps already count toward the day's burn, so it only adds what it
  burned beyond them.
- **Battery**: walks and runs cost nothing extra (the step counter was
  already running). For rides, Android's low-power *significant motion*
  sensor wakes FITNS when the phone starts moving; a check that finds no
  pedalling waits longer before the next (4 minutes, up to 30), so a long
  car or bus trip costs little.

## Not right?

- **A walk wasn't logged**: check Count all day is on and the battery
  saver isn't stopping FITNS (step 3). Walks under 10 minutes aren't
  logged on purpose.
- **Something was logged that wasn't**: tap the cross next to it on Today,
  under *Logged by itself* (an older ride: on the Cycling page), and turn
  that kind off if it keeps happening.
