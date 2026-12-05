"""Turns the shots from capture_test.dart into the FITNS walkthrough MP4.

    python tool/video/make_video.py [version]

Reads build/video_shots/*.png and writes build/fitns-walkthrough.mp4
(1920x1080, 30 fps) through ffmpeg, which must be on PATH.
"""
import subprocess
import sys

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
    ('01_today', 'Today, at a glance', 'Steps, food, water, sleep, weight and workouts. Tap any card to open it.'),
    ('02_today_more', 'Everything adds up', 'Your last workout, your goal and plan, and your steps through the week.'),
    ('03_menu', 'Tap the FITNS button', 'Every page and Quick add in one sheet, with Settings right there too.'),
    ('04_hold', 'Or hold it and slide', 'Let go on a bubble to start a workout, log food, add water and more.'),
    ('05_workouts', 'Workouts', 'Calories burned today, what to burn for your goal, and where it came from.'),
    ('22_workout_live', 'Train with a guide', "Photos and how-to for every exercise, last time's numbers and a rest timer."),
    ('06_workout_detail', 'Every workout saved', 'Time, sets, volume lifted and the muscles you worked.'),
    ('07_food', 'Food', 'Calories, protein, carbs and fat against your daily goal.'),
    ('08_food_add', 'Log a meal in seconds', 'Search, scan a barcode, or pick a combo you eat often.'),
    ('09_water', 'Water', 'One-tap glasses, your pace through the day, and reminders.'),
    ('10_body', 'Body', 'Weight, BMI and the trend line, not the day-to-day noise.'),
    ('14_plan', 'A plan made for you', 'Lose, keep or gain: calories and protein worked out from your body.'),
    ('11_steps', 'Steps', 'Counted all day in the background, by the hour, week and month.'),
    ('12_cycling', 'Cycling', 'GPS distance and pedal turns. Start from the notification bar, a tile or a widget.'),
    ('13_progress', 'Progress', 'Streaks, monthly totals and how evenly you train each muscle.'),
    ('17_reminders', 'Daily reminders, one switch', "Train, drink water, log meals. Each one stays quiet once it's done."),
    ('15_settings', 'Settings, sorted', 'Open it from the FITNS button or the gear on Today.'),
    ('16_search', 'Find any setting', 'Type a word and tap the result.'),
    ('19_appearance', 'Make it yours', 'Light, Dark, System or Glass, and seven accent colours.'),
    ('20_glass_today', 'Liquid Glass', 'Frosted cards that glow with the wallpaper you pick.'),
    ('21_glass_menu', 'Same app, new look', 'Every page and button follows the theme.'),
]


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
    clips = [('card', intro, 3.5)]
    clips += [('scene', i, SCENE) for i in range(len(SCENES))]
    clips += [('card', outro, 4.0)]
    phones = {i: phone(f'{SHOTS}/{s}.png') for i, (s, _, _) in enumerate(SCENES)}

    def render(clip, t):
        kind, what, _ = clip
        if kind == 'card':
            return card(what, t, icon)
        s, title, line = SCENES[what]
        return scene_frame(what, phones[what], title, line, t)

    total = sum(c[2] for c in clips) - FADE * (len(clips) - 1)
    ff = subprocess.Popen(
        ['ffmpeg', '-y', '-loglevel', 'error', '-f', 'rawvideo', '-pix_fmt', 'rgb24',
         '-s', f'{W}x{H}', '-r', str(FPS), '-i', '-', '-c:v', 'libx264',
         '-preset', 'medium', '-crf', '20', '-pix_fmt', 'yuv420p',
         '-movflags', '+faststart', 'build/fitns-walkthrough.mp4'],
        stdin=subprocess.PIPE)
    starts, at = [], 0.0
    for c in clips:
        starts.append(at)
        at += c[2] - FADE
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
