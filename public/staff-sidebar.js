document.addEventListener('DOMContentLoaded', () => {
    const toggle = document.querySelector('.staff-sidebar-toggle');
    const nav = document.getElementById('staff-navigation');
    const layout = document.querySelector('.staff-layout');
    if (!toggle || !nav || !layout) return;

    function setExpanded(expanded) {
        if (!expanded && nav.contains(document.activeElement)) toggle.focus();
        nav.hidden = !expanded;
        layout.classList.toggle('staff-sidebar-collapsed', !expanded);
        toggle.setAttribute('aria-expanded', String(expanded));
        toggle.setAttribute('aria-label', expanded ? 'Collapse sidebar' : 'Expand sidebar');
        toggle.title = expanded ? 'Collapse sidebar' : 'Expand sidebar';
    }

    toggle.hidden = false;
    setExpanded(true);
    toggle.addEventListener('click', () => setExpanded(toggle.getAttribute('aria-expanded') !== 'true'));
});