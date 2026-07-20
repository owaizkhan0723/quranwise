/* QuranWise PWA — service worker registration + install prompt */
(function(){

  // ── Service Worker ──────────────────────────────────────────────────────────
  if ('serviceWorker' in navigator) {
    window.addEventListener('load', () => {
      navigator.serviceWorker.register('/sw.js').then(reg => {

        // Detect new version available
        reg.addEventListener('updatefound', () => {
          const nw = reg.installing;
          nw.addEventListener('statechange', () => {
            if (nw.state === 'installed' && navigator.serviceWorker.controller) {
              showUpdateBanner();
            }
          });
        });

      }).catch(() => {}); // silently ignore if SW fails
    });

    // When user taps "Update" we tell the waiting SW to take control
    window.addEventListener('message', e => {
      if (e.data === 'qw-skip-waiting') {
        navigator.serviceWorker.getRegistration().then(reg => {
          if (reg && reg.waiting) {
            reg.waiting.postMessage({ type: 'SKIP_WAITING' });
            window.location.reload();
          }
        });
      }
    });
  }

  // ── Install Prompt ──────────────────────────────────────────────────────────
  let deferredPrompt = null;

  window.addEventListener('beforeinstallprompt', e => {
    e.preventDefault();
    deferredPrompt = e;

    // Only show banner if user hasn't dismissed it recently
    const dismissed = localStorage.getItem('qw_install_dismissed');
    if (dismissed && Date.now() - parseInt(dismissed) < 7 * 86400000) return;

    showInstallBanner();
  });

  window.addEventListener('appinstalled', () => {
    hideInstallBanner();
    localStorage.removeItem('qw_install_dismissed');
    deferredPrompt = null;
  });

  function showInstallBanner() {
    const b = document.getElementById('qw-install-banner');
    if (b) b.classList.add('visible');
  }

  function hideInstallBanner() {
    const b = document.getElementById('qw-install-banner');
    if (b) b.classList.remove('visible');
  }

  window.qwInstall = function() {
    if (!deferredPrompt) return;
    deferredPrompt.prompt();
    deferredPrompt.userChoice.then(r => {
      deferredPrompt = null;
      hideInstallBanner();
    });
  };

  window.qwDismissInstall = function() {
    hideInstallBanner();
    localStorage.setItem('qw_install_dismissed', Date.now());
  };

  // ── Update Banner ───────────────────────────────────────────────────────────
  function showUpdateBanner() {
    let b = document.getElementById('qw-update-banner');
    if (!b) {
      b = document.createElement('div');
      b.id = 'qw-update-banner';
      b.innerHTML = `
        <span>New version available</span>
        <button onclick="window.postMessage('qw-skip-waiting','*')">Update</button>
        <button onclick="this.parentElement.remove()">✕</button>
      `;
      b.style.cssText = 'position:fixed;bottom:0;left:0;right:0;z-index:9999;background:#1E1208;color:#D4A853;font-family:Plus Jakarta Sans,sans-serif;font-size:13px;padding:12px 20px;display:flex;align-items:center;gap:12px;border-top:1px solid rgba(212,168,83,0.3);';
      b.querySelector('button').style.cssText = 'background:#D4A853;color:#1A0F00;border:none;padding:6px 14px;border-radius:10px;font-weight:600;cursor:pointer;font-family:inherit;font-size:12px;';
      b.querySelectorAll('button')[1].style.cssText = 'background:none;border:none;color:#8B7A58;cursor:pointer;margin-left:auto;font-size:16px;padding:0 4px;';
      document.body.appendChild(b);
    }
  }

})();
