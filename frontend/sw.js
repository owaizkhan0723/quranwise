const SHELL_CACHE = 'qw-shell-v2';
const API_CACHE   = 'qw-api-v2';

const SHELL = ['/quran.html', '/quran-surah.html', '/index.html', '/duas.html', '/chat.html'];

self.addEventListener('install', e => {
  e.waitUntil(
    caches.open(SHELL_CACHE)
      .then(c => c.addAll(SHELL))
      .catch(() => {}) // don't block install if some shells fail
  );
  self.skipWaiting();
});

self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys().then(keys =>
      Promise.all(
        keys.filter(k => k !== SHELL_CACHE && k !== API_CACHE).map(k => caches.delete(k))
      )
    )
  );
  self.clients.claim();
});

self.addEventListener('fetch', e => {
  const url = new URL(e.request.url);
  if (e.request.method !== 'GET') return;

  // API: cache-first for surah list (static); network-first for individual surahs
  if (url.pathname.startsWith('/api/')) {
    const action = url.searchParams.get('action');
    if (action === 'surahs') {
      e.respondWith(
        caches.open(API_CACHE).then(async c => {
          const hit = await c.match(e.request);
          if (hit) return hit;
          return fetch(e.request).then(r => { if (r.ok) c.put(e.request, r.clone()); return r; });
        })
      );
    } else {
      // network-first, cache fallback for offline
      e.respondWith(
        fetch(e.request)
          .then(r => {
            if (r.ok) caches.open(API_CACHE).then(c => c.put(e.request, r.clone()));
            return r;
          })
          .catch(() => caches.match(e.request))
      );
    }
    return;
  }

  // Skip cross-origin (fonts, audio CDN)
  if (url.origin !== self.location.origin) return;

  // HTML pages: network-first, shell cache fallback
  if (e.request.destination === 'document') {
    e.respondWith(
      fetch(e.request)
        .then(r => { caches.open(SHELL_CACHE).then(c => c.put(e.request, r.clone())); return r; })
        .catch(() => caches.match(e.request))
    );
    return;
  }

  // Static assets: cache-first
  e.respondWith(
    caches.match(e.request).then(hit => hit || fetch(e.request))
  );
});
