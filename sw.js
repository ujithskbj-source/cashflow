// The cash flow system moved to https://cyroxnaturalextracts.github.io/cashflow/
// This replaces the old offline copy and then removes itself. Other apps at this address are not touched.
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', e => { e.waitUntil(caches.keys()
  .then(ks => Promise.all(ks.filter(k => k.startsWith('cyrox-cashflow-')).map(k => caches.delete(k))))
  .then(() => self.registration.unregister())); });
