// What the home page does. The logging and the coach are the app's own code,
// compiled into live.js; this file only shows what they answer.
(function () {
  'use strict';
  var $ = function (id) { return document.getElementById(id); };
  var app = self.fitns;
  var still = matchMedia('(prefers-reduced-motion: reduce)');

  function el(tag, text, cls) {
    var e = document.createElement(tag);
    if (text != null) e.textContent = text;
    if (cls) e.className = cls;
    return e;
  }

  // ── Type it, and it's logged ────────────────────────────────────────────

  function time(min) {
    var h = Math.floor(min / 60), m = Math.round(min % 60);
    return [h ? h + ' h' : '', m || !h ? m + ' min' : ''].join(' ').trim();
  }
  function amount(row) {
    switch (row.unit) {
      case 'ml': return row.amount >= 1000 ? +(row.amount / 1000).toFixed(2) + ' l' : row.amount + ' ml';
      case 'min': return time(row.amount);
      case 'kg': return +row.amount.toFixed(1) + ' kg';
      case 'kcal': return row.amount.toLocaleString('en-IN') + ' kcal';
    }
    return '';
  }

  var line = $('line'), read = $('read'), grow = line.parentNode, waiting;

  function show(text) {
    var log = app.log(text);
    read.replaceChildren.apply(read, log.rows.map(function (row) {
      var known = row.kind !== 'unknown', li = el('li', null, known ? '' : 'none'), what = el('span');
      var detail = row.kind === 'food' ? row.detail + ', in ' + log.meal : row.detail;
      what.append(el('b', row.name));
      if (detail || !known) what.append(el('span', detail));
      li.append(what, ' ');
      if (known) li.append(el('strong', amount(row)));
      return li;
    }));
    if (!log.rows.length) {
      read.append(el('li', 'Something you ate, drank or did, like “2 roti, dal”.', 'none'));
    }
    grow.dataset.text = text;
    // Say what it doesn't know only once the typing stops.
    clearTimeout(waiting);
    waiting = setTimeout(function () {
      read.querySelectorAll('.none span span').forEach(function (s) {
        s.textContent = "Not one FITNS knows, so it won't be logged";
      });
    }, 700);
  }

  if (app) {
    var typing, first = line.value;
    var stop = function () {
      if (!typing) return;
      clearTimeout(typing);
      typing = null;
      line.value = first;
      read.querySelectorAll('.wait').forEach(function (li) { li.classList.remove('wait'); });
    };
    show(first);
    // The page says its line once; after that the box is the visitor's.
    if (!still.matches && document.visibilityState === 'visible') {
      var rows = [].slice.call(read.children), n = 0;
      rows.forEach(function (li) { li.classList.add('wait'); });
      line.value = '';
      var tick = function () {
        n++;
        line.value = first.slice(0, n);
        var done = first.slice(0, n).split(',').length - (n < first.length ? 1 : 0);
        rows.forEach(function (li, i) { li.classList.toggle('wait', i >= done); });
        typing = n < first.length ? setTimeout(tick, first[n - 1] === ',' ? 300 : 46) : null;
      };
      typing = setTimeout(tick, 500);
    }
    line.addEventListener('focus', function () { stop(); line.select(); });
    line.addEventListener('input', function () {
      read.setAttribute('aria-live', 'polite');
      show(line.value);
    });
    line.addEventListener('keydown', function (e) {
      if (e.key === 'Enter') { e.preventDefault(); line.blur(); }
    });
    $('say').addEventListener('submit', function (e) { e.preventDefault(); });
    var tries = $('tries');
    tries.hidden = false;
    tries.addEventListener('click', function (e) {
      if (e.target.tagName !== 'BUTTON') return;
      stop();
      line.value = e.target.textContent;
      read.setAttribute('aria-live', 'polite');
      show(line.value);
    });
  } else {
    line.readOnly = true;
  }

  // ── Coach ───────────────────────────────────────────────────────────────

  var dials = $('dials'), balloon = $('balloon'), shape = $('shape');

  // Speech balloons say how it's said: a shout to train, a cloud to sleep.
  function outline(kind, w, h) {
    var cx = w / 2, cy = h / 2, rx = w / 2 - 5, ry = h / 2 - 5, d = '', i, n, p;
    // A point on a rounded box `k` of the way out, `a` round it.
    function at(a, k) {
      var c = Math.cos(a), s = Math.sin(a), e = 0.72;
      return [
        cx + Math.sign(c) * Math.pow(Math.abs(c), e) * rx * k,
        cy + Math.sign(s) * Math.pow(Math.abs(s), e) * ry * k,
      ].map(function (v) { return v.toFixed(1); }).join(' ');
    }
    var tail = 0.78;
    if (kind === 'shout') {
      n = 30;
      for (i = 0; i < n; i++) {
        var a = i / n * 2 * Math.PI, isTail = i === Math.round(tail / (2 * Math.PI) * n);
        var out = isTail ? 1.24 : 0.94 + 0.06 * Math.abs(Math.sin(i * 7.3));
        d += (i ? 'L' : 'M') + at(a, out) + 'L' + at(a + Math.PI / n, 0.83);
      }
      return d + 'z';
    }
    if (kind === 'dream') {
      n = 13;
      for (i = 0; i <= n; i++) {
        p = at(i / n * 2 * Math.PI, 0.9);
        d += i ? 'A' + (w / 9).toFixed(1) + ' ' + (w / 9).toFixed(1) + ' 0 0 1 ' + p : 'M' + p;
      }
      var dot = function (k, r) {
        var q = at(tail, k).split(' ');
        return 'M' + (q[0] - r) + ' ' + q[1] + 'a' + r + ' ' + r + ' 0 1 0 ' + 2 * r + ' 0a' + r + ' ' + r + ' 0 1 0 ' + -2 * r + ' 0z';
      };
      return d + 'z' + dot(1.13, 13) + dot(1.3, 7);
    }
    n = 72;
    for (i = 0; i <= n; i++) {
      var b = tail + 0.13 + i / n * (2 * Math.PI - 0.26);
      d += (i ? 'L' : 'M') + at(b, 0.95);
    }
    return d + 'L' + at(tail, 1.26) + 'z';
  }
  var said = {train: 'shout', finish: 'shout', sleep: 'dream'};
  function draw() {
    var w = balloon.offsetWidth, h = balloon.offsetHeight;
    if (!w) return;
    shape.setAttribute('viewBox', '0 0 ' + w + ' ' + h);
    shape.firstElementChild.setAttribute('d', outline(said[balloon.dataset.move] || 'say', w, h));
  }

  function clock(h) {
    return (h % 12 || 12) + (h < 12 ? ' am' : ' pm');
  }
  function ask() {
    var slept = +$('slept').value, hour = +$('hour').value, meal = +$('meal').value;
    $('slept-out').textContent = time(slept * 60);
    $('hour-out').textContent = clock(hour);
    $('meal-out').textContent = meal ? meal + (meal === 1 ? ' hour ago' : ' hours ago') : 'Just now';
    dials.querySelectorAll('input[type=range]').forEach(function (r) {
      r.style.setProperty('--at', (r.value - r.min) / (r.max - r.min) * 100 + '%');
    });
    if (!app) return;
    var c = app.coach({
      hour: hour, slept: slept, lastMeal: meal,
      trained: dials.elements.trained.value === 'yes',
      diet: +dials.elements.diet.value,
    });
    var call = $('call');
    call.querySelector('.call').textContent = c.title;
    call.querySelector('.why').textContent = c.why;
    balloon.dataset.move = c.move;
    $('ready').textContent = c.ready;
    $('ready-word').textContent = c.readyWord;
    $('ideas').replaceChildren.apply($('ideas'), c.ideas.map(function (f) {
      var li = el('li');
      li.append(el('b', f.name), ' ', el('span', f.serving), ' ',
        el('strong', f.kcal + ' kcal, ' + Math.round(f.protein) + ' g protein'));
      return li;
    }));
    draw();
  }
  dials.addEventListener('input', ask);
  dials.addEventListener('submit', function (e) { e.preventDefault(); });
  ask();
  new ResizeObserver(draw).observe(balloon);

  // ── Looks ───────────────────────────────────────────────────────────────

  $('pick').addEventListener('click', function (e) {
    var b = e.target.closest('button');
    if (!b) return;
    var on = b.getAttribute('aria-pressed') !== 'true';
    this.querySelectorAll('button').forEach(function (o) {
      o.setAttribute('aria-pressed', String(on && o === b));
    });
    $('slices').dataset.look = on ? b.dataset.look : 'all';
  });

  // ── What's out now ──────────────────────────────────────────────────────

  function newer(a, b) {
    a = a.replace(/^v/, '').split(/[.+-]/).map(Number);
    b = b.split('.').map(Number);
    for (var i = 0; i < 3; i++) if (a[i] !== b[i]) return a[i] > b[i];
    return true;
  }
  function latest(repo) {
    return fetch('https://api.github.com/repos/' + repo + '/releases/latest', {
      headers: {Accept: 'application/vnd.github+json'},
    }).then(function (r) { return r.ok ? r.json() : Promise.reject(); });
  }
  latest('Parthmagdum/FITNS').then(function (r) {
    var version = r.tag_name.replace(/^v/, '');
    var day = new Date(r.published_at).toLocaleDateString('en-GB', {day: 'numeric', month: 'long', year: 'numeric'});
    document.querySelectorAll('[data-size]').forEach(function (s) {
      var file = r.assets.find(function (a) { return a.name === s.dataset.size; });
      if (file) s.textContent = Math.round(file.size / 1e6) + ' MB';
    });
    if (newer(version, '1.2.0')) {
      $('release').textContent = 'Version ' + version + ', from ' + day + '. Free, with no account to make.';
    } else {
      $('release').textContent = "Today's download is " + version + ', from ' + day + ', with workouts, food, '
        + 'steps, sleep and rides. This page shows 1.2, which is nearly ready: typing what you ate, the Coach, '
        + 'the three looks, walks that log themselves, ride routes and CONECTR come with it, and it installs over the top.';
      $('soon').textContent = 'Today that gets you ' + version + '. Version 1.2, shown here, is nearly ready.';
    }
  }).catch(function () {});
  latest('PATILYASHH/CONECTR').then(function (r) {
    if (!newer(r.tag_name, '1.8.0')) {
      $('conectr-note').textContent = "CONECTR 1.8 isn't out yet: today's version is " + r.tag_name.replace(/^v/, '') + '.';
    }
  }).catch(function () {});
})();
