const CACHE_VER  = 'qw-v5';
const SHELL_CACHE = CACHE_VER + '-shell';
const API_CACHE   = CACHE_VER + '-api';

const SHELL = [
  '/', '/index.html',
  '/quran.html', '/quran-surah.html',
  '/duas.html', '/chat.html', '/search.html', '/journey-detail.html', '/hadith.html',
  '/learn.html', '/journey.html',
  '/prayers.html', '/dhikr.html',
  '/calendar.html', '/profile.html',
  '/404.html',
  '/js/pwa.js',
  '/manifest.json',
  '/assets/icons/icon-192.png',
  '/assets/icons/icon-512.png',
  'https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;500;600&family=Plus+Jakarta+Sans:wght@400;500;600&family=Amiri:wght@400;700&family=Aref+Ruqaa:wght@400;700&display=swap',
  'https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/tabler-icons.min.css',
];

// ── Install ──────────────────────────────────────────────────────────────────
self.addEventListener('install', e => {
  e.waitUntil(
    caches.open(SHELL_CACHE)
      .then(c => Promise.allSettled(SHELL.map(url => c.add(url).catch(() => null))))
  );
  self.skipWaiting();
});

// ── Activate: evict old caches ────────────────────────────────────────────────
self.addEventListener('activate', e => {
  e.waitUntil(
    caches.keys().then(keys =>
      Promise.all(
        keys.filter(k => k !== SHELL_CACHE && k !== API_CACHE)
            .map(k => caches.delete(k))
      )
    )
  );
  self.clients.claim();
});

// ── Fetch ─────────────────────────────────────────────────────────────────────
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET') return;
  const url = new URL(e.request.url);

  // ── API requests ──
  if (url.pathname.startsWith('/api/')) {
    const action = url.searchParams.get('action');

    // Cache-first for stable data (book list, noor of day, hadith of day)
    if (['surahs','books','daily','noor'].includes(action)) {
      e.respondWith(
        caches.open(API_CACHE).then(async c => {
          const hit = await c.match(e.request);
          if (hit) return hit;
          const res = await fetch(e.request);
          if (res.ok) c.put(e.request, res.clone());
          return res;
        })
      );
      return;
    }

    // Network-first for dynamic data (prayer times, Qibla, surah content)
    e.respondWith(
      fetch(e.request)
        .then(res => {
          if (res.ok) caches.open(API_CACHE).then(c => c.put(e.request, res.clone()));
          return res;
        })
        .catch(() => caches.match(e.request))
    );
    return;
  }

  // ── External third-party (fonts, CDN) ── stale-while-revalidate ──
  if (url.origin !== self.location.origin) {
    e.respondWith(
      caches.open(SHELL_CACHE).then(async c => {
        const hit = await c.match(e.request);
        const fetchP = fetch(e.request).then(res => {
          if (res.ok) c.put(e.request, res.clone());
          return res;
        }).catch(() => null);
        return hit || fetchP;
      })
    );
    return;
  }

  // ── HTML pages ── network-first with shell fallback ──
  if (e.request.destination === 'document') {
    e.respondWith(
      fetch(e.request)
        .then(res => {
          caches.open(SHELL_CACHE).then(c => c.put(e.request, res.clone()));
          return res;
        })
        .catch(() => caches.match(e.request).then(hit => hit || caches.match('/404.html')))
    );
    return;
  }

  // ── Images & static assets ── cache-first ──
  if (['image','style','script','font'].includes(e.request.destination)) {
    e.respondWith(
      caches.match(e.request).then(hit => hit ||
        fetch(e.request).then(res => {
          if (res.ok) caches.open(SHELL_CACHE).then(c => c.put(e.request, res.clone()));
          return res;
        })
      )
    );
    return;
  }

  // Default: network
  e.respondWith(fetch(e.request).catch(() => caches.match(e.request)));
});

// ── Push notifications ────────────────────────────────────────────────────────
self.addEventListener('push', e => {
  if (!e.data) return;
  const d = e.data.json();
  e.waitUntil(
    self.registration.showNotification(d.title || 'QuranWise', {
      body: d.body || '',
      icon: '/assets/icons/icon-192.png',
      badge: '/assets/icons/icon-192.png',
      data: { url: d.url || '/' },
      vibrate: [200, 100, 200],
    })
  );
});

self.addEventListener('notificationclick', e => {
  e.notification.close();
  const url = (e.notification.data && e.notification.data.url) || '/';
  e.waitUntil(
    clients.matchAll({ type: 'window', includeUncontrolled: true }).then(list => {
      const found = list.find(c => c.url === self.location.origin + url);
      return found ? found.focus() : clients.openWindow(url);
    })
  );
});
