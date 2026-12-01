(() => {
    const key = 'adfc-save-position';
    const storage = (() => { try { return window.sessionStorage; } catch (_) { return null; } })();
    document.addEventListener('invalid', event => {
        const form = event.target.form;
        if (!form || (form.method || 'get').toLowerCase() === 'get') return;
        let notice = form.querySelector('[data-invalid-feedback]');
        if (!notice) {
            notice = document.createElement('p');
            notice.setAttribute('data-invalid-feedback', '');
            notice.setAttribute('role', 'alert');
            notice.className = 'save-invalid-feedback';
            notice.textContent = 'Not saved. Please complete or correct the highlighted fields and try again.';
            form.prepend(notice);
        }
    }, true);
    document.addEventListener('submit', event => {
        if (event.defaultPrevented || !(event.target instanceof HTMLFormElement)) return;
        const form = event.target;
        if ((form.method || 'get').toLowerCase() === 'get' || form.target && form.target !== '_self') return;
        let action;
        try { action = new URL(form.action, location.href); } catch (_) { return; }
        if (action.origin !== location.origin || action.pathname === '/logout') return;
        const openDetails = [...document.querySelectorAll('details[open]')].map(item => item.id).filter(Boolean);
        const anchor = form.closest('[data-save-anchor]');
        const record = {path:location.pathname, search:location.search, y:window.scrollY, anchor:anchor?.id || null, offset:anchor ? anchor.getBoundingClientRect().top : null, details:openDetails, time:Date.now()};
        try { storage?.setItem(key, JSON.stringify(record)); } catch (_) {}
        queueMicrotask(() => { if (event.defaultPrevented) { try { storage?.removeItem(key); } catch (_) {} } });
    });
    document.addEventListener('DOMContentLoaded', () => {
        const feedback = document.querySelector('[data-save-feedback]');
        document.querySelector('[data-server-save-error]')?.focus();
        let saved = null;
        try { saved = JSON.parse(storage?.getItem(key) || 'null'); storage?.removeItem(key); } catch (_) {}
        if (feedback) {
            const params = search => new URLSearchParams(search);
            const oldParams = saved ? params(saved.search || '') : null;
            const newParams = params(location.search);
            const sameContext = oldParams && ['pageant', 'event', 'sport', 'section'].every(name => !oldParams.has(name) || !newParams.has(name) || oldParams.get(name) === newParams.get(name));
            if (saved && saved.path === location.pathname && sameContext && Date.now() - saved.time < 120000 && Number.isFinite(saved.y)) {
                (saved.details || []).forEach(id => { const element = document.getElementById(id); if (element && element.tagName === 'DETAILS') element.open = true; });
                requestAnimationFrame(() => requestAnimationFrame(() => {
                    const anchor = saved.anchor && document.getElementById(saved.anchor);
                    const y = anchor && Number.isFinite(saved.offset) ? window.scrollY + anchor.getBoundingClientRect().top - saved.offset : saved.y;
                    window.scrollTo(0, Math.max(0, y));
                }));
            }
            const dismiss = () => { feedback.hidden = true; };
            feedback.querySelector('[data-dismiss-feedback]')?.addEventListener('click', dismiss);
        }
    });
})();