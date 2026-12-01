document.addEventListener('DOMContentLoaded', () => {
    const dialog = document.querySelector('[data-photo-dialog]');
    if (!dialog || typeof dialog.showModal !== 'function') return;
    const title = dialog.querySelector('[data-photo-title]');
    const image = dialog.querySelector('[data-photo-image]');
    const error = dialog.querySelector('[data-photo-error]');
    const close = dialog.querySelector('[data-photo-close]');
    let opener = null;

    document.querySelectorAll('[data-candidate-photo]').forEach(link => {
        link.addEventListener('click', event => {
            if (event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
            event.preventDefault();
            opener = link;
            title.textContent = link.dataset.candidateName;
            image.alt = `Photo of ${link.dataset.candidateName}`;
            image.hidden = false;
            error.hidden = true;
            image.src = link.href;
            dialog.showModal();
            close.focus();
        });
    });
    image.addEventListener('error', () => { image.hidden = true; error.hidden = false; });
    close.addEventListener('click', () => dialog.close());
    dialog.addEventListener('close', () => {
        image.removeAttribute('src');
        if (opener && opener.isConnected && !opener.hidden) opener.focus();
        opener = null;
    });
});