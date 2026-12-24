// Finding things on the exercises and foods pages. Without this file both
// pages are still whole, just long.
(function () {
  'use strict';
  var tools = document.getElementById('tools');
  tools.hidden = false;
  var find = document.getElementById('find'), count = document.getElementById('count');
  var items = [].slice.call(document.querySelectorAll('[data-find]'));
  var groups = [].slice.call(document.querySelectorAll('[data-group]'));

  function filter() {
    var words = find.value.toLowerCase().split(/\s+/).filter(Boolean);
    var pick = tools.elements.pick ? tools.elements.pick.value : '';
    var n = 0;
    items.forEach(function (i) {
      var hit = words.every(function (w) { return (' ' + i.dataset.find).indexOf(' ' + w) >= 0; })
        && (!pick || i.dataset.pick === pick);
      i.hidden = !hit;
      if (hit) n++;
    });
    groups.forEach(function (g) { g.hidden = !g.querySelector('[data-find]:not([hidden])'); });
    count.textContent = n ? n + ' of ' + items.length
      : 'Nothing called that here. In the app you can add your own.';
  }
  tools.addEventListener('input', filter);
  tools.addEventListener('submit', function (e) { e.preventDefault(); find.blur(); });

  // Foods: by shelf, or the most protein or calories first.
  var table = document.getElementById('foods'), sort = document.getElementById('sort');
  if (sort) {
    var rows = items.slice(), home = rows.map(function (r) { return r.parentNode; });
    var one = document.createElement('tbody');
    one.dataset.group = '';
    groups.push(one);
    sort.addEventListener('change', function () {
      var by = sort.value;
      if (!by) {
        rows.forEach(function (r, i) { home[i].append(r); });
        one.remove();
      } else {
        table.append(one);
        rows.slice().sort(function (a, b) { return b.dataset[by] - a.dataset[by]; })
          .forEach(function (r) { one.append(r); });
      }
      filter();
    });
  }

  // A link to one exercise opens it.
  function open() {
    var it = location.hash.length > 1 && document.getElementById(location.hash.slice(1));
    if (!it || it.tagName !== 'DETAILS') return;
    if (it.hidden) { tools.reset(); filter(); }
    it.open = true;
    it.scrollIntoView();
  }
  addEventListener('hashchange', open);
  open();
})();
