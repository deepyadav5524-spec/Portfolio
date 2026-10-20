// Mobile navigation
const toggle = document.querySelector('.nav__toggle');
const links = document.querySelector('.nav__links');
toggle.addEventListener('click', () => {
  const open = links.classList.toggle('is-open');
  toggle.setAttribute('aria-expanded', open);
});
links.addEventListener('click', (e) => {
  if (e.target.tagName === 'A') {
    links.classList.remove('is-open');
    toggle.setAttribute('aria-expanded', 'false');
  }
});

// Theme toggle (dark by default, preference remembered per browser)
document.querySelector('.theme-toggle').addEventListener('click', () => {
  const root = document.documentElement;
  const next = root.dataset.theme === 'light' ? 'dark' : 'light';
  root.dataset.theme = next;
  try { localStorage.setItem('theme', next); } catch (e) {}
});

// Project filtering
const chips = document.querySelectorAll('.chip');
const projects = document.querySelectorAll('.project');
chips.forEach((chip) => {
  chip.addEventListener('click', () => {
    chips.forEach((c) => c.classList.toggle('is-active', c === chip));
    const f = chip.dataset.filter;
    projects.forEach((p) => p.classList.toggle('is-hidden', f !== 'all' && p.dataset.cat !== f));
  });
});

// Hide images that haven't been added to assets/ yet (and their empty containers)
function markMissing(img) {
  const fig = img.closest('figure') || img;
  const group = fig.parentElement;
  fig.remove();
  if (group.matches('.gallery, .quad') && !group.querySelector('figure')) {
    group.closest('.project')?.classList.add('no-media');
    group.remove();
  }
}
document.querySelectorAll('main img').forEach((img) => {
  if (img.complete && img.naturalWidth === 0) markMissing(img);
  else img.addEventListener('error', () => markMissing(img), { once: true });
});

// Lightbox for gallery images
const box = document.querySelector('.lightbox');
const boxImg = box.querySelector('img');
const boxCap = box.querySelector('.lightbox__cap');
document.addEventListener('click', (e) => {
  const img = e.target.closest('.gallery img, .quad img, .project__thumb img, .split__fig img');
  if (!img) return;
  boxImg.src = img.src;
  boxImg.alt = img.alt;
  const cap = img.closest('figure')?.querySelector('figcaption');
  boxCap.textContent = cap ? cap.textContent : img.alt;
  box.showModal();
});
box.querySelector('.lightbox__close').addEventListener('click', () => box.close());
box.addEventListener('click', (e) => { if (e.target === box) box.close(); });

// Reveal on scroll
const revealEls = document.querySelectorAll('.section__head, .project, .case, .job, .skill, .edu__item');
if ('IntersectionObserver' in window) {
  const io = new IntersectionObserver((entries) => {
    entries.forEach((en) => {
      if (en.isIntersecting) { en.target.classList.add('is-in'); io.unobserve(en.target); }
    });
  }, { rootMargin: '0px 0px -40px 0px' });
  revealEls.forEach((el) => { el.classList.add('reveal'); io.observe(el); });
}
