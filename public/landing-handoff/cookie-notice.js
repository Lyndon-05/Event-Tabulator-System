function initializeCookieNotice() {
    const notice = document.querySelector('[data-cookie-notice]');
    const settings = document.querySelector('[data-cookie-settings]');
    if (!notice) return;

    const key = 'adfc_optional_cookie_preference';
    const error = notice.querySelector('[data-cookie-error]');
    let openedFromSettings = false;
    const show = () => { notice.hidden = false; };
    const hide = () => { notice.hidden = true; };
    try {
        if (!['accepted', 'rejected'].includes(localStorage.getItem(key))) show();
    } catch (exception) {
        show();
    }

    notice.addEventListener('click', event => {
        const button = event.target.closest('[data-cookie-choice]');
        if (!button) return;
        try {
            localStorage.setItem(key, button.dataset.cookieChoice);
            error.hidden = true;
            hide();
            if (openedFromSettings && settings) settings.focus();
            openedFromSettings = false;
        } catch (exception) {
            error.hidden = false;
        }
    });

    if (settings) settings.addEventListener('click', () => {
        openedFromSettings = true;
        error.hidden = true;
        show();
        notice.querySelector('[data-cookie-choice]').focus();
    });
}

if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initializeCookieNotice, { once: true });
} else {
    initializeCookieNotice();
}