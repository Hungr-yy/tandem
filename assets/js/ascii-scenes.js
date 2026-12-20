// Artwork changes only when requested; preserve each scene's original ASCII text.
document.querySelectorAll('[data-ascii-gallery]').forEach((gallery) => {
  const scenes = [...gallery.querySelectorAll('[data-ascii-scene]')];
  const nextButton = gallery.querySelector('[data-next-ascii]');
  const status = gallery.querySelector('[data-ascii-status]');

  if (scenes.length < 2 || !nextButton || !status) return;

  let currentIndex = scenes.findIndex((scene) => !scene.hidden);
  if (currentIndex < 0) currentIndex = 0;
  scenes.forEach((scene, index) => {
    scene.hidden = index !== currentIndex;
  });

  nextButton.addEventListener('click', () => {
    scenes[currentIndex].hidden = true;
    currentIndex = (currentIndex + 1) % scenes.length;
    scenes[currentIndex].hidden = false;
    const sceneName = scenes[currentIndex].dataset.sceneName?.trim() || 'Artwork';
    status.textContent = `${sceneName} (${currentIndex + 1} of ${scenes.length})`;
  });

  nextButton.hidden = false;
});
