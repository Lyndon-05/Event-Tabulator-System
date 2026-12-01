document.addEventListener('DOMContentLoaded', () => {
    const links = [...document.querySelectorAll('.desktop-nav a[href^="#"], .mobile-menu nav a[href^="#"]')];
    const sections = [...new Set(links.map(link => link.getAttribute('href').slice(1)))]
        .map(id => document.getElementById(id)).filter(Boolean);
    const setActive = id => links.forEach(link => {
        if (link.getAttribute('href') === `#${id}`) link.setAttribute('aria-current', 'location');
        else link.removeAttribute('aria-current');
    });
    const backToTop = document.querySelector('.back-to-top');
    backToTop?.addEventListener('click', () => {
        document.getElementById('main-content')?.focus({ preventScroll: true });
        window.scrollTo({ top: 0, behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'instant' : 'smooth' });
    });
    const updateActive = () => {
        if (backToTop) backToTop.hidden = window.scrollY < 320;
        const header = document.querySelector('.site-header');
        const line = (header ? header.getBoundingClientRect().bottom : 0) + 24;
        let current = '';
        for (const section of sections) {
            if (section.getBoundingClientRect().top <= line) current = section.id;
            else break;
        }
        if (sections.length && window.scrollY > 0 && window.innerHeight + window.scrollY >= document.documentElement.scrollHeight - 2) current = sections[sections.length - 1].id;
        setActive(current);
    };
    links.forEach(link => link.addEventListener('click', () => setActive(link.getAttribute('href').slice(1))));
    let scrollScheduled = false;
    window.addEventListener('scroll', () => {
        if (scrollScheduled) return;
        scrollScheduled = true;
        window.requestAnimationFrame(() => { updateActive(); scrollScheduled = false; });
    }, { passive: true });
    window.addEventListener('resize', updateActive);
    window.addEventListener('hashchange', updateActive);
    updateActive();

    const menu = document.querySelector('details.mobile-menu');
    if (!menu) return;

    const summary = menu.querySelector('summary');

    menu.addEventListener('click', (event) => {
        if (event.target.closest('nav a')) menu.open = false;
    });

    document.addEventListener('keydown', (event) => {
        if (event.key !== 'Escape' || !menu.open) return;
        const focusWasInside = menu.contains(document.activeElement);
        menu.open = false;
        if (focusWasInside && summary) summary.focus();
    });

    document.addEventListener('click', (event) => {
        if (menu.open && !menu.contains(event.target)) menu.open = false;
    });

    const roles = document.querySelector('details.role-login-menu');
    if (!roles) return;
    const roleSummary = roles.querySelector('summary');
    roles.addEventListener('toggle', () => {
        if (roles.open) menu.open = false;
    });
    menu.addEventListener('toggle', () => {
        if (menu.open) roles.open = false;
    });
    document.addEventListener('click', (event) => {
        if (roles.open && !roles.contains(event.target)) roles.open = false;
    });
    document.addEventListener('keydown', (event) => {
        if (event.key !== 'Escape' || !roles.open) return;
        const focusWasInside = roles.contains(document.activeElement);
        roles.open = false;
        if (focusWasInside && roleSummary) roleSummary.focus();
    });
});
