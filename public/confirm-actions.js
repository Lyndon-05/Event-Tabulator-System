(() => {
    const approved = new WeakSet();
    let pending = null;
    const dialog = document.createElement('dialog');
    dialog.className = 'action-confirm-dialog';
    dialog.setAttribute('aria-labelledby', 'action-confirm-title');
    dialog.setAttribute('aria-describedby', 'action-confirm-message');
    dialog.innerHTML = '<h2 id="action-confirm-title">Please confirm</h2><p id="action-confirm-message"></p><div class="action-confirm-buttons"><button type="button" data-cancel>Cancel</button><button type="button" data-confirm>Confirm</button></div>';
    document.body.appendChild(dialog);
    const message = dialog.querySelector('#action-confirm-message');
    const cancel = dialog.querySelector('[data-cancel]');
    const confirmButton = dialog.querySelector('[data-confirm]');

    function closeDialog() {
        const opener = pending?.opener;
        pending = null;
        dialog.close();
        if (opener?.isConnected) opener.focus();
    }

    cancel.addEventListener('click', closeDialog);
    dialog.addEventListener('cancel', event => { event.preventDefault(); closeDialog(); });
    dialog.addEventListener('keydown', event => {
        if (event.key === 'Escape') event.stopPropagation();
    });
    confirmButton.addEventListener('click', () => {
        if (!pending) return;
        const { form, submitter } = pending;
        pending = null;
        dialog.close();
        approved.add(form);
        try {
            if (submitter && submitter.form === form && !submitter.disabled) form.requestSubmit(submitter);
            else form.requestSubmit();
        } finally {
            approved.delete(form);
        }
    });

    document.addEventListener('submit', event => {
        const form = event.target;
        if (!(form instanceof HTMLFormElement) || !form.hasAttribute('data-confirm-message') || approved.has(form)) return;
        event.preventDefault();
        event.stopImmediatePropagation();
        if (dialog.open) return;
        const submitter = event.submitter;
        pending = { form, submitter, opener: document.activeElement };
        message.textContent = submitter?.dataset.confirmMessage || form.dataset.confirmMessage;
        confirmButton.textContent = submitter?.dataset.confirmLabel || form.dataset.confirmLabel || 'Confirm';
        dialog.showModal();
        cancel.focus();
    }, true);
})();