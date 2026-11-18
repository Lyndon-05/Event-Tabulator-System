document.addEventListener('DOMContentLoaded', () => {
    const targets = [...document.querySelectorAll('.public-grid > .public-card, .intro-grid, .feature-card')];
    const motion = window.matchMedia('(prefers-reduced-motion: reduce)');
    if (!targets.length || motion.matches || !('IntersectionObserver' in window)) return;

    let observer;
    const reveal = target => {
        target.classList.remove('reveal-pending');
        if (observer) observer.unobserve(target);
    };

    try {
        observer = new IntersectionObserver(entries => {
            entries.forEach(entry => {
                if (entry.isIntersecting) reveal(entry.target);
            });
        }, { threshold: 0, rootMargin: '0px 0px -32px 0px' });

        targets.forEach(target => {
            // Do not hide content already visible on initial load or after anchor navigation.
            if (target.getBoundingClientRect().top < window.innerHeight) return;
            observer.observe(target);
            target.classList.add('reveal-pending');
            target.addEventListener('focusin', () => reveal(target), { once: true });
        });
    } catch (error) {
        targets.forEach(reveal);
        if (observer) observer.disconnect();
        return;
    }

    motion.addEventListener('change', event => {
        if (!event.matches) return;
        targets.forEach(reveal);
        observer.disconnect();
    });
});