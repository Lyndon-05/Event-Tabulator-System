document.addEventListener('DOMContentLoaded', () => {
    const background = document.querySelector('[data-slideshow]');
    if (!background) return;
    const hero = background.closest('.hero');
    const preference = window.matchMedia('(prefers-reduced-motion: reduce)');
    if (hero) {
        let frame = 0, previous = -1;
        const draw = () => {
            frame = 0;
            const box = hero.getBoundingClientRect();
            const progress = preference.matches ? 0 : Math.max(0, Math.min(1, -box.top / Math.max(1, box.height)));
            if (progress !== previous) hero.style.setProperty('--poster-progress', String(progress));
            previous = progress;
        };
        const queue = () => { if (!frame && !preference.matches) frame = requestAnimationFrame(draw); };
        window.addEventListener('scroll', queue, { passive: true });
        window.addEventListener('resize', queue);
        window.addEventListener('pageshow', queue);
        preference.addEventListener('change', draw);
        draw();
    }
    const slides = [...background.querySelectorAll('.hero-background-slide')];
    if (slides.length < 2) return;

    let index = 0;
    let timer = null;
    let visible = true;
    const schedule = () => {
        clearInterval(timer);
        timer = null;
        if (visible && !preference.matches && !document.hidden) {
            timer = setInterval(() => {
                slides[index].classList.remove('is-active');
                index = (index + 1) % slides.length;
                slides[index].classList.add('is-active');
            }, 5000);
        }
    };
    if ('IntersectionObserver' in window) {
        new IntersectionObserver(([entry]) => { visible = entry.isIntersecting; schedule(); }).observe(background);
    }
    preference.addEventListener('change', schedule);
    document.addEventListener('visibilitychange', schedule);
    schedule();
});