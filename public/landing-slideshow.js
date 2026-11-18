document.addEventListener('DOMContentLoaded', () => {
    const background = document.querySelector('[data-slideshow]');
    if (!background) return;
    const slides = [...background.querySelectorAll('.hero-background-slide')];
    if (slides.length < 2) return;

    const reducedMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
    let index = 0;
    let timer = null;
    const schedule = () => {
        clearInterval(timer);
        timer = null;
        if (!reducedMotion.matches && !document.hidden) {
            timer = setInterval(() => {
                slides[index].classList.remove('is-active');
                index = (index + 1) % slides.length;
                slides[index].classList.add('is-active');
            }, 5000);
        }
    };
    reducedMotion.addEventListener('change', schedule);
    document.addEventListener('visibilitychange', schedule);
    schedule();
});