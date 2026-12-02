document.addEventListener('DOMContentLoaded', () => {
    const workspace = document.querySelector('[data-pageant-draft-user]');
    if (!workspace) return;
    const forms = [...document.querySelectorAll('[data-pageant-score-form]')];
    const prefix = `pageant-draft:${workspace.dataset.pageantDraftUser}:`;
    const inputs = form => [...form.querySelectorAll('input[name^="scores["]')];
    const key = form => prefix + form.dataset.pageantScoreForm;
    const version = form => form.querySelector('input[name="sheet_version"]').value;
    const initial = new Map(forms.map(form => [form, inputs(form).map(input => input.value)]));

    forms.forEach(form => {
        let draft;
        try { draft = JSON.parse(sessionStorage.getItem(key(form)) || 'null'); } catch (_) { return; }
        if (!draft) return;
        const fields = inputs(form);
        if (form.hasAttribute('data-pageant-restored')) return;
        if (draft.version !== version(form) || JSON.stringify(draft.names) !== JSON.stringify(fields.map(input => input.name))) {
            const warning = document.createElement('p');
            warning.setAttribute('role', 'alert');
            warning.textContent = 'A previous unsaved draft could not be restored because this sheet changed. Contact the administrator before re-entering scores.';
            form.prepend(warning);
            return;
        }
        fields.forEach((input, index) => { input.value = draft.values[index]; });
        form.setAttribute('data-pageant-restored', '');
        const notice = document.createElement('p');
        notice.setAttribute('role', 'status');
        notice.textContent = 'Unsaved scores restored from this browser tab. Review and save this sheet.';
        form.prepend(notice);
        try { sessionStorage.removeItem(key(form)); } catch (_) { /* The draft remains available in this tab. */ }
    });

    document.addEventListener('submit', event => {
        if (event.defaultPrevented || !event.target.matches('[data-pageant-score-form], [data-pageant-lock-form]')) return;
        const submitting = event.target;
        try {
            forms.forEach(form => {
                if (form === submitting) return;
                const fields = inputs(form);
                if (form.hasAttribute('data-pageant-restored') || fields.some((input, index) => input.value !== initial.get(form)[index])) {
                    sessionStorage.setItem(key(form), JSON.stringify({version: version(form), names: fields.map(input => input.name), values: fields.map(input => input.value)}));
                }
            });
        } catch (_) {
            event.preventDefault();
            alert('Unable to preserve unsaved scores in the other sheets. Save or copy those scores before continuing.');
        }
    });
});