// Artwork changes only when requested; preserve each drawing's original Unicode text.
document.querySelectorAll('[data-ascii-gallery]').forEach((gallery) => {
  const scenes = [...gallery.querySelectorAll('[data-ascii-scene]')];
  const nextButton = gallery.querySelector('[data-next-ascii]');
  const status = gallery.querySelector('[data-ascii-status]');
  const stage = gallery.querySelector('.pokemon-scenes');

  if (scenes.length < 2 || !nextButton || !status) return;

  let currentIndex = scenes.findIndex((scene) => !scene.hidden);
  if (currentIndex < 0) currentIndex = 0;
  scenes.forEach((scene, index) => {
    scene.hidden = index !== currentIndex;
  });

  const fitCurrentScene = () => {
    if (!stage) return;
    const art = scenes[currentIndex].querySelector('.pokemon-ascii');
    if (!art) return;

    // Measure real glyph dimensions after font changes, without a previous scale.
    art.style.transform = 'none';
    const { width, height } = art.getBoundingClientRect();
    if (!width || !height || !stage.clientWidth || !stage.clientHeight) return;

    const scale = Math.min(1, stage.clientWidth / width, stage.clientHeight / height);
    art.style.transform = `scale(${scale})`;
  };

  nextButton.addEventListener('click', () => {
    scenes[currentIndex].hidden = true;
    currentIndex = (currentIndex + 1) % scenes.length;
    scenes[currentIndex].hidden = false;
    fitCurrentScene();
    const sceneName = scenes[currentIndex].dataset.sceneName?.trim() || 'Artwork';
    status.textContent = `${sceneName} (${currentIndex + 1} of ${scenes.length})`;
  });

  nextButton.hidden = false;
  fitCurrentScene();

  if (stage) {
    if (typeof ResizeObserver === 'function') {
      const resizeObserver = new ResizeObserver(fitCurrentScene);
      resizeObserver.observe(stage);
    } else {
      window.addEventListener('resize', fitCurrentScene);
    }
    document.fonts?.ready.then(fitCurrentScene);
  }
});
