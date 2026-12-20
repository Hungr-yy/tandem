// The website only shares a URL. Playback and synchronization stay in Syncplay + VLC.
document.querySelectorAll('[data-watch-share]').forEach((share) => {
  const trigger = share.querySelector('summary');
  const input = share.querySelector('input');
  const status = share.querySelector('[role="status"]');

  input.addEventListener('focus', () => input.select());
  trigger.addEventListener('click', async () => {
    if (share.open) return;
    status.textContent = 'Use this URL in Syncplay + VLC.';
    try {
      await navigator.clipboard.writeText(input.value);
      status.textContent = 'Link copied. Paste it into Syncplay + VLC.';
    } catch {
      status.textContent = 'Copy the URL below for Syncplay + VLC.';
      // The native disclosure and selectable field work even without Clipboard API or JS.
      if (share.open) {
        input.focus();
        input.select();
      }
    }
  });
});
