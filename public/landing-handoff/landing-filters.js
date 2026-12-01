document.addEventListener('DOMContentLoaded', () => {
    function setup(section, control, selector, cards, attribute, empty) {
        const root = document.querySelector(section);
        if (!root) return;
        const controls = root.querySelector(control);
        const select = root.querySelector(selector);
        const items = [...root.querySelectorAll(cards)];
        const message = root.querySelector(empty);
        if (!controls || !select || !message) return;
        controls.hidden = false;
        const update = () => {
            let visible = 0;
            items.forEach(item => {
                item.hidden = Boolean(select.value && item.getAttribute(attribute) !== select.value);
                if (!item.hidden) visible++;
            });
            message.hidden = visible !== 0;
        };
        select.addEventListener('change', update);
        update();
    }
    setup('#sports', '[data-filter-controls]', '[data-filter-select]', '[data-sport]', 'data-sport', '[data-filter-empty]');
    setup('#participants', '[data-event-controls]', '[data-event-select]', '[data-event]', 'data-event', '[data-event-empty]');
    document.querySelectorAll('[data-public-photo]').forEach(image => {
        const fallback = () => { image.hidden = true; image.nextElementSibling.hidden = false; };
        image.addEventListener('error', fallback);
        if (image.complete && image.naturalWidth === 0) fallback();
    });
});