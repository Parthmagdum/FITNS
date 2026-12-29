// Keeps a copy of the site on the device, so it opens in flight mode like
// the app does. Online, the newest page always wins.
const NAME = 'fitns-site-2';
const FILES = [
  './', 'exercises.html', 'foods.html', 'privacy.html', '404.html',
  'styles.css', 'base.js', 'live.js', 'site.js', 'lists.js', 'favicon.svg',
  'fonts/dela-gothic-one.woff2', 'fonts/anek-latin.woff2',
  ...['fighter', 'sun', 'thali', 'shoe', 'moon', 'whistle', 'walk-logged',
    'workout', 'suggestion', 'ride', 'areas', 'look-classic', 'look-noir',
    'look-glass',
  ].map((n) => `img/${n}.webp`),
];

addEventListener('install', (e) => {
  skipWaiting();
  e.waitUntil(caches.open(NAME).then((c) => c.addAll(FILES)));
});

addEventListener('activate', (e) => {
  e.waitUntil((async () => {
    for (const k of await caches.keys()) if (k !== NAME) await caches.delete(k);
    await clients.claim();
  })());
});

addEventListener('fetch', (e) => {
  const {request} = e;
  if (request.method !== 'GET' || !request.url.startsWith(location.origin)) return;
  e.respondWith((async () => {
    const kept = await caches.open(NAME);
    try {
      const page = await fetch(request);
      if (page.status === 200) e.waitUntil(kept.put(request, page.clone()));
      return page;
    } catch (_) {
      return await kept.match(request, {ignoreSearch: true})
        ?? (request.mode === 'navigate' ? await kept.match('404.html') : null)
        ?? Response.error();
    }
  })());
});
