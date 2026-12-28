const menu = document.querySelector('.menu');
const nav = document.querySelector('#navigation');
const mobile = matchMedia('(max-width: 850px)');

function setMenu(open) {
  menu.hidden = !mobile.matches;
  menu.setAttribute('aria-expanded', String(open));
  menu.textContent = open ? 'Close' : 'Menu';
  nav.hidden = mobile.matches && !open;
}

setMenu(false);
mobile.addEventListener('change', () => setMenu(false));
menu.addEventListener('click', () => setMenu(nav.hidden));
document.addEventListener('click', event => {
  if (!menu.hidden && !nav.hidden && !menu.contains(event.target)) setMenu(false);
});
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && !menu.hidden && !nav.hidden) {
    setMenu(false);
    menu.focus();
  }
});
nav.addEventListener('focusout', event => {
  if (!menu.hidden && event.relatedTarget !== menu && !nav.contains(event.relatedTarget)) setMenu(false);
});

const motion = document.querySelector('.motion');
if (motion) {
  motion.hidden = false;
  motion.addEventListener('click', () => {
    const paused = motion.classList.toggle('paused');
    motion.setAttribute('aria-label', paused ? 'Resume orbit animation' : 'Pause orbit animation');
  });
}

const gallery = document.querySelector('dialog');
if (gallery) {
  const title = gallery.querySelector('h2');
  const image = gallery.querySelector('img');
  const status = gallery.querySelector('[role="status"]');
  const counter = gallery.querySelector('.controls span');
  const prev = gallery.querySelector('.prev');
  const next = gallery.querySelector('.next');
  let files;
  let index;

  function show(position) {
    index = (position + files.length) % files.length;
    counter.textContent = (index + 1) + ' / ' + files.length;
    image.alt = title.textContent + ', screenshot ' + (index + 1);
    image.hidden = true;
    status.textContent = 'Loading screenshot…';
    image.src = files[index];
  }

  image.onload = () => {
    status.textContent = '';
    image.hidden = false;
  };
  image.onerror = () => {
    status.textContent = 'Screenshot unavailable. Close and reopen the gallery to retry.';
  };

  document.querySelectorAll('.preview').forEach(button => {
    button.addEventListener('click', () => {
      title.textContent = button.closest('article').querySelector('h2').textContent;
      const source = button.querySelector('img').src;
      files = button.dataset.images.split(',').map(file => new URL(file, source).href);
      prev.hidden = next.hidden = files.length === 1;
      show(0);
      gallery.showModal();
    });
  });

  gallery.querySelector('.close').onclick = () => gallery.close();
  gallery.onclick = event => {
    if (event.target === gallery) gallery.close();
  };
  prev.onclick = () => show(index - 1);
  next.onclick = () => show(index + 1);
  gallery.onkeydown = event => {
    if (files.length < 2) return;
    if (event.key === 'ArrowLeft') show(index - 1);
    if (event.key === 'ArrowRight') show(index + 1);
  };
}
