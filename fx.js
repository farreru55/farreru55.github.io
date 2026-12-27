(() => {
  if (matchMedia('(prefers-reduced-motion: reduce)').matches || !matchMedia('(hover: hover)').matches) return;

  function follow(area, apply) {
    let frame = 0;
    let x = 0;
    let y = 0;
    const reset = () => {
      cancelAnimationFrame(frame);
      frame = 0;
      apply(0, 0);
    };
    area.addEventListener('pointermove', e => {
      const r = area.getBoundingClientRect();
      x = Math.max(-0.5, Math.min(0.5, (e.clientX - r.left) / r.width - 0.5));
      y = Math.max(-0.5, Math.min(0.5, (e.clientY - r.top) / r.height - 0.5));
      if (!frame) frame = requestAnimationFrame(() => { frame = 0; apply(x, y); });
    });
    area.addEventListener('pointerleave', reset);
    window.addEventListener('blur', reset);
    document.addEventListener('visibilitychange', reset);
  }

  const stage = document.querySelector('.stage');
  if (stage) {
    const layers = stage.querySelectorAll('[data-depth]:not(.photo)');
    follow(stage, (x, y) => layers.forEach(el => {
      el.style.translate = `${x * el.dataset.depth}px ${y * el.dataset.depth}px`;
    }));
  }
})();
