// On every page: light or dark, and a copy of the site that opens offline.
(function () {
  var root = document.documentElement, choice = null;
  root.classList.add('js');
  // Before the first paint, so the page never flashes the wrong way. With no
  // choice made, styles.css follows the phone or computer.
  try { choice = localStorage.getItem('fitns-theme'); } catch (e) {}
  if (choice === 'light' || choice === 'dark') root.dataset.theme = choice;

  document.addEventListener('DOMContentLoaded', function () {
    var button = document.getElementById('theme');
    button.hidden = false;
    button.addEventListener('click', function () {
      var dark = root.dataset.theme
        ? root.dataset.theme === 'dark'
        : matchMedia('(prefers-color-scheme: dark)').matches;
      root.dataset.theme = dark ? 'light' : 'dark';
      try { localStorage.setItem('fitns-theme', root.dataset.theme); } catch (e) {}
    });
  });

  if ('serviceWorker' in navigator && self.isSecureContext) {
    addEventListener('load', function () {
      navigator.serviceWorker.register('sw.js').then(function () {
        return navigator.serviceWorker.ready;
      }).then(function () {
        var note = document.getElementById('flight');
        if (note) note.hidden = false;
      }).catch(function () {});
    });
  }
})();
