document.addEventListener('DOMContentLoaded', () => {
    const loading = document.querySelector('[data-navigation-loading]');
    if (!loading) return;

    let timeout;
    const hide = () => {
        clearTimeout(timeout);
        loading.hidden = true;
    };

    document.addEventListener('click', event => {
        if (event.defaultPrevented || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
        const link = event.target.closest('a[href]');
        if (!link || link.hasAttribute('download') || (link.target && link.target.toLowerCase() !== '_self')) return;

        const destination = new URL(link.href, window.location.href);
        if (destination.origin !== window.location.origin || !['http:', 'https:'].includes(destination.protocol)) return;
        if (destination.pathname === window.location.pathname && destination.search === window.location.search) return;

        // Other click handlers may cancel navigation later in the same event dispatch.
        setTimeout(() => {
            if (event.defaultPrevented) return;
            loading.hidden = false;
            // Restore the current page if navigation fails or is cancelled.
            timeout = setTimeout(hide, 15000);
        }, 0);
    });

    window.addEventListener('pagehide', hide);
    window.addEventListener('pageshow', hide);
});