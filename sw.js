// Khorcha Split Service Worker — basic offline + asset cache
const CACHE_NAME = "khorchasplit-v2";
const CORE_ASSETS = [
  "./",
  "./index.html",
  "./manifest.json",
  "./icon.svg",
];

self.addEventListener("install", (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(CORE_ASSETS).catch(() => null))
  );
  self.skipWaiting();
});

self.addEventListener("activate", (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (event) => {
  const { request } = event;
  // Network-first for Supabase API calls
  if (request.url.includes("supabase.co")) {
    return; // let the browser handle it
  }
  // Cache-first for static assets, network fallback
  event.respondWith(
    caches.match(request).then((cached) => {
      if (cached) return cached;
      return fetch(request)
        .then((resp) => {
          // Cache CDN responses opportunistically
          if (resp.ok && (request.url.includes("unpkg.com") || request.url.includes("jsdelivr.net") || request.url.includes("cdn.tailwindcss.com"))) {
            const clone = resp.clone();
            caches.open(CACHE_NAME).then((c) => c.put(request, clone));
          }
          return resp;
        })
        .catch(() => caches.match("./index.html"));
    })
  );
});
