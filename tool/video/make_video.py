"""Turns the shots from capture_test.dart into the FITNS walkthrough MP4.

    flutter test --dart-define=NAV=button tool/video/capture_test.dart
    flutter test --dart-define=LOOK=noir --dart-define=MODE=dark \\
      --dart-define=OUT=build/video_shots/noir tool/video/capture_test.dart
    flutter test --dart-define=LOOK=glass \\
      --dart-define=OUT=build/video_shots/glass tool/video/capture_test.dart
    python tool/video/make_video.py [version]

Reads build/video_shots/ and writes build/fitns-walkthrough.mp4
(1920x1080, 30 fps) through ffmpeg, which must be on PATH. With a Piper
voice at build/voices/en_US-lessac-high.onnx (pip install piper-tts;
python -m piper.download_voices en_US-lessac-high) each scene is narrated,
and stays up until its line is spoken.
"""
import array
import os
import subprocess
import sys
import wave

from PIL import Image, ImageDraw, ImageFilter, ImageFont

VERSION = sys.argv[1] if len(sys.argv) > 1 else ''
W, H, FPS = 1920, 1080, 30
SCENE, FADE = 4.2, 0.5
SHOTS = 'build/video_shots'
FONT = 'assets/fonts/Inter-Variable.ttf'
ORANGE = (234, 88, 12)
INK = (20, 20, 24)
MUTED = (96, 96, 104)


def font(size, weight):
    f = ImageFont.truetype(FONT, size)
    f.set_variation_by_name(weight)
    return f


TITLE = font(76, 'ExtraBold')
BODY = font(38, 'Regular')
SMALL = font(28, 'Medium')
STEP = font(26, 'SemiBold')

# (shot, title, line) — the order of the walkthrough.
SCENES = [
    ('01_today', 'Today, at a glance', "What's waiting for you, what to do now, and a box to log anything."),
    ('06_coach', 'Your coach', 'Train, eat, walk or rest, and why: from your sleep, training, food and steps.'),
    ('07_coach_more', 'Ideas that fit your day', "Food for what's left of your calories and protein, in your diet."),
    ('09_quick_log', 'Log anything', 'Type "2 roti, dal, 500 ml water, slept 7h" and check it before it goes in.'),
    ('04_menu', 'Tap the FITNS button', 'Every page and Quick add in one sheet, with Settings right there too.'),
    ('05_hold', 'Or hold it and slide', 'Let go on a bubble to start a workout, log food, add water and more.'),
    ('14_workouts', 'Workouts', 'Calories burned today, what to burn for your goal, and where it came from.'),
    ('31_workout_live', 'Train with a guide', "Photos and how-to for every exercise, last time's numbers and a rest timer."),
    ('15_workout_detail', 'Every workout saved', 'Time, sets, volume lifted and the muscles you worked.'),
    ('16_food', 'Food', 'Calories, protein, carbs and fat against your daily goal.'),
    ('17_food_add', 'Log a meal in seconds', 'Search, scan a barcode, or pick a combo you eat often.'),
    ('18_water', 'Water', 'One-tap glasses, your pace through the day, and reminders.'),
    ('19_body', 'Body', 'Weight, BMI and the trend line, not the day-to-day noise.'),
    ('23_plan', 'A plan made for you', 'Lose, keep or gain: calories and protein worked out from your body.'),
    ('20_steps', 'Steps', 'Counted all day in the background. Brisk walks and runs get noticed.'),
    ('21_cycling', 'Cycling', 'GPS distance and pedal turns. Start from the notification bar, a tile or a widget.'),
    ('10_trip', 'How fast, area by area', 'Walks and rides from ExoMaps, coloured by speed.'),
    ('22_progress', 'Progress', 'Streaks, monthly totals and how evenly you train each muscle.'),
    ('26_reminders', 'Daily reminders, one switch', "Train, drink water, log meals. Each one stays quiet once it's done."),
    ('13_conectr', 'Your AI apps can help', 'Through CONECTR, a separate app. Off until you turn it on.'),
    ('24_settings', 'Settings, sorted', 'Open it from the FITNS button or the gear on Today.'),
    ('29_appearance', 'Three looks', 'Classic, Noir and Glass, with fonts and seven accent colours.'),
    ('noir/01_today', 'Noir', 'Bold headings, ink outlines, sharp icons.'),
    ('glass/01_today', 'Glass', 'Frosted cards on black.'),
]


VOICE = 'build/voices/en_US-lessac-high.onnx'

# Spoken over each clip: the intro, every scene in SCENES order, the outro.
# "Fitness" is how the name is said.
INTRO_SAY = ("Meet Fitness. Your training, food, water, steps and body, all in "
             "one app. Here's how it works.")
OUTRO_SAY = ("Fitness is free and open source, and your data stays on your "
             "phone. Get it from the GitHub releases page.")
SAY = {
    '01_today': "Today starts with what's waiting for you, then the one thing worth doing now, and a box to log anything.",
    '06_coach': 'The coach looks at your sleep, your training, your food and your steps, and tells you whether to train, eat, walk or rest. It all runs on your phone.',
    '07_coach_more': "It picks food that fits what's left of your calories and protein, and your diet.",
    '09_quick_log': 'In a hurry? Type what you ate, drank and did in one line. Check it, and it is all logged.',
    '04_menu': 'Tap the Fitness button in the corner. Every page and every quick action is right here, and so is Settings.',
    '05_hold': 'Or hold the button and slide. Let go on a bubble to start a workout, log food, or add water, in one move.',
    '14_workouts': "Workouts shows the calories you've burned today, what's left to burn for your goal, and where it all came from.",
    '31_workout_live': "Start a workout, and the app guides you, with photos and instructions for every exercise, last time's numbers, and a rest timer.",
    '15_workout_detail': 'Every workout is saved: your time, sets, volume lifted, and the muscles you worked.',
    '16_food': 'In Food, you see your calories, protein, carbs and fat against your daily goal.',
    '17_food_add': 'Logging a meal takes seconds. Search, scan a barcode, or pick a combo you eat often.',
    '18_water': 'Water is one tap per glass. The app keeps track of your pace through the day, and can remind you to drink.',
    '19_body': 'Body tracks your weight and B M I, with a trend line that ignores the day to day noise.',
    '23_plan': 'Your plan is made for you. Whether you want to lose, keep, or gain weight, it works out your calories and protein from your body.',
    '20_steps': 'Steps are counted all day in the background, and a brisk walk or a run is noticed by itself. One tap adds it.',
    '21_cycling': 'For cycling, it measures distance with GPS and counts your pedal turns. Start a ride from the notification bar, a quick settings tile, or a home screen widget.',
    '10_trip': 'If you record a walk or a ride in Exo Maps, you can see how fast you were in each area.',
    '22_progress': 'Progress shows your streaks, your monthly totals, and how evenly you train each muscle.',
    '26_reminders': 'Turn on daily reminders with a single switch. You will be reminded to train, drink water, and log your meals, and each reminder stays quiet once it is done.',
    '13_conectr': 'Fitness has no internet access. A separate app, Connector, can back it up online, and let your A I apps suggest things to log. Everything is off until you turn it on.',
    '24_settings': 'Settings is sorted by topic. Open it from the Fitness button, or the gear on Today.',
    '29_appearance': 'Make it yours, with three looks, your choice of font, and seven accent colours.',
    'noir/01_today': 'Noir is bold, with ink outlines.',
    'glass/01_today': 'And Glass gives you frosted cards on black.',
}
LEAD = 0.45  # seconds of quiet before each line
TAIL = 0.9   # and after it, before the next clip fades in


def speak(text, path):
    """[text] as a WAV by Piper; returns (samples, rate) as 16-bit mono."""
    if not os.path.exists(path):
        subprocess.run(
            [sys.executable, '-m', 'piper', '-m', VOICE, '-f', path,
             '--length-scale', '1.06', '--sentence-silence', '0.25'],
            input=text.encode('utf-8'), check=True,
            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    with wave.open(path) as w:
        data = array.array('h', w.readframes(w.getnframes()))
        return data, w.getframerate()


def background():
    bg = Image.new('RGB', (W, H), (247, 243, 240))
    glow = Image.new('RGB', (W, H), (247, 243, 240))
    d = ImageDraw.Draw(glow)
    d.ellipse((1050, 80, 1750, 1000), fill=(255, 196, 160))
    d.ellipse((-300, 700, 500, 1400), fill=(255, 225, 205))
    return Image.blend(bg, glow.filter(ImageFilter.GaussianBlur(160)), 0.9)


BG = background()


def phone(path):
    """The screenshot in a black phone, with a soft shadow, ready to paste."""
    shot = Image.open(path).convert('RGB')
    sh = 900
    sw = round(shot.width * sh / shot.height)
    shot = shot.resize((sw, sh), Image.LANCZOS)
    pad, r = 16, 54
    pw, ph = sw + pad * 2, sh + pad * 2
    out = Image.new('RGBA', (pw + 120, ph + 120), (0, 0, 0, 0))
    shadow = Image.new('RGBA', out.size, (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        (60, 80, 60 + pw, 80 + ph), r, fill=(60, 30, 10, 110))
    out.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(28)))
    body = Image.new('RGBA', (pw, ph), (0, 0, 0, 0))
    ImageDraw.Draw(body).rounded_rectangle((0, 0, pw - 1, ph - 1), r, fill=(18, 18, 20, 255))
    mask = Image.new('L', (sw, sh), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, sw - 1, sh - 1), r - pad, fill=255)
    body.paste(shot, (pad, pad), mask)
    out.alpha_composite(body, (60, 60))
    return out


def wrap(draw, text, f, width):
    words, lines, line = text.split(), [], ''
    for w in words:
        test = f'{line} {w}'.strip()
        if draw.textlength(test, font=f) <= width:
            line = test
        else:
            lines.append(line)
            line = w
    return lines + [line]


def ease(t):
    t = max(0.0, min(1.0, t))
    return 1 - (1 - t) ** 3


def scene_frame(i, ph, title, line, t):
    """Scene [i] at [t] seconds in: the phone rises in, the words fade in."""
    img = BG.copy().convert('RGBA')
    a = ease(t / 0.7)
    x = 1180
    y = round(H / 2 - ph.height / 2 + 10 + (1 - a) * 60)
    img.alpha_composite(ph, (x, y))
    text = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(text)
    left, top = 150, 330
    d.text((left, top - 70), f'{i + 1:02d} / {len(SCENES)}', font=STEP, fill=ORANGE)
    d.rounded_rectangle((left, top - 20, left + 70, top - 12), 4, fill=ORANGE)
    yy = top + 10
    for l in wrap(d, title, TITLE, 900):
        d.text((left, yy), l, font=TITLE, fill=INK)
        yy += 92
    yy += 18
    for l in wrap(d, line, BODY, 860):
        d.text((left, yy), l, font=BODY, fill=MUTED)
        yy += 54
    ta = ease((t - 0.15) / 0.6)
    text.putalpha(text.getchannel('A').point(lambda v: int(v * ta)))
    img.alpha_composite(text)
    return img.convert('RGB')


def card(lines, t, icon=None):
    """A title card: the FITNS icon and a few centred lines."""
    img = BG.copy().convert('RGBA')
    d = ImageDraw.Draw(img)
    a = ease(t / 0.8)
    y = 300
    if icon is not None:
        size = 180
        ic = icon.resize((size, size), Image.LANCZOS)
        mask = Image.new('L', (size, size), 0)
        ImageDraw.Draw(mask).rounded_rectangle((0, 0, size - 1, size - 1), 44, fill=round(255 * a))
        img.paste(ic, ((W - size) // 2, y - round((1 - a) * 30)), mask)
        y += size + 50
    for text, f, color in lines:
        w = d.textlength(text, font=f)
        layer = Image.new('RGBA', (W, H), (0, 0, 0, 0))
        ImageDraw.Draw(layer).text(((W - w) / 2, y), text, font=f, fill=color + (round(255 * a),))
        img.alpha_composite(layer)
        y += f.size + 30
    return img.convert('RGB')


def main():
    icon = Image.open('fastlane/metadata/android/en-US/images/icon.png').convert('RGB')
    intro = [
        ('FITNS', font(110, 'Black'), INK),
        ('Training, food, water, steps and body, in one app', font(42, 'Medium'), MUTED),
        ('How to use it, and everything it does', font(34, 'SemiBold'), ORANGE),
    ]
    outro = [
        (f'FITNS {VERSION}'.strip(), font(96, 'Black'), INK),
        ('Free and open source. Your data stays on your phone.', font(40, 'Medium'), MUTED),
        ('Get it from the GitHub releases page', font(34, 'SemiBold'), ORANGE),
    ]
    lines = [INTRO_SAY] + [SAY[s] for s, _, _ in SCENES] + [OUTRO_SAY]
    voiced = os.path.exists(VOICE)
    speech = []
    if voiced:
        os.makedirs('build/voice_lines', exist_ok=True)
        for i, text in enumerate(lines):
            speech.append(speak(text, f'build/voice_lines/{i:02d}.wav'))
            print('voice', i, flush=True)

    def length(i, base):
        if not voiced:
            return base
        data, rate = speech[i]
        return max(base, LEAD + len(data) / rate + TAIL + FADE)

    clips = [('card', intro, length(0, 3.5))]
    clips += [('scene', i, length(i + 1, SCENE)) for i in range(len(SCENES))]
    clips += [('card', outro, length(len(lines) - 1, 4.5))]
    phones = {i: phone(f'{SHOTS}/{s}.png') for i, (s, _, _) in enumerate(SCENES)}

    def render(clip, t):
        kind, what, _ = clip
        if kind == 'card':
            return card(what, t, icon)
        s, title, line = SCENES[what]
        return scene_frame(what, phones[what], title, line, t)

    total = sum(c[2] for c in clips) - FADE * (len(clips) - 1)
    starts, at = [], 0.0
    for c in clips:
        starts.append(at)
        at += c[2] - FADE
    audio = []
    if voiced:
        # Every line on one track, each a moment after its clip begins.
        rate = speech[0][1]
        track = array.array('h', bytes(2 * (round(total * rate) + rate)))
        for (data, _), start in zip(speech, starts):
            o = round((start + LEAD + (FADE if start > 0 else 0)) * rate)
            track[o:o + len(data)] = data
        with wave.open('build/voice_track.wav', 'wb') as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(rate)
            w.writeframes(track.tobytes())
        audio = ['-i', 'build/voice_track.wav', '-c:a', 'aac', '-b:a', '160k',
                 '-af', 'loudnorm=I=-16:TP=-1.5:LRA=11,aresample=48000',
                 '-shortest']
    ff = subprocess.Popen(
        ['ffmpeg', '-y', '-loglevel', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24',
         '-s', f'{W}x{H}', '-r', str(FPS), '-i', '-', *audio[:2],
         '-c:v', 'libx264', '-preset', 'medium', '-crf', '20',
         '-pix_fmt', 'yuv420p', *audio[2:], '-movflags', '+faststart',
         'build/fitns-walkthrough.mp4'],
        stdin=subprocess.PIPE)
    n = round(total * FPS)
    for f in range(n):
        t = f / FPS
        k = max(i for i, s in enumerate(starts) if s <= t)
        frame = render(clips[k], t - starts[k])
        # Each clip fades in over the end of the one before.
        if k > 0 and t - starts[k] < FADE:
            prev = render(clips[k - 1], t - starts[k - 1])
            frame = Image.blend(prev, frame, (t - starts[k]) / FADE)
        bar = ImageDraw.Draw(frame)
        bar.rectangle((0, H - 8, round(W * t / total), H), fill=ORANGE)
        ff.stdin.write(frame.tobytes())
        if f % 150 == 0:
            print(f'{f}/{n}', flush=True)
    ff.stdin.close()
    ff.wait()
    print('done', total, 'seconds')


main()
