document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('[data-directory-photo]').forEach(image => {
        const fallback = () => {
            const link = image.parentElement;
            link.hidden = true;
            link.nextElementSibling.hidden = false;
        };
        image.addEventListener('error', fallback);
        if (image.complete && image.naturalWidth === 0) fallback();
    });
});