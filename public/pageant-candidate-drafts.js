(() => {
    document.querySelectorAll('[data-candidate-photo-input]').forEach(input => {
        const form = input.form;
        const preview = form.querySelector('[data-candidate-photo-preview]');
        const savedPhoto = form.querySelector('[data-candidate-photo-saved]');
        const message = form.querySelector('[data-candidate-photo-message]');
        const initialMessage = message.textContent;
        let url = null;
        input.addEventListener('change', () => {
            if (url) URL.revokeObjectURL(url);
            url = null; preview.hidden = true; preview.removeAttribute('src');
            if (savedPhoto) savedPhoto.hidden = false;
            const file = input.files[0];
            if (!file) { message.textContent = initialMessage; return; }
            if (!['image/jpeg', 'image/png', 'image/webp'].includes(file.type) || file.size > 2 * 1024 * 1024) { message.textContent = 'Choose a JPG, PNG or WebP image up to 2 MB.'; return; }
            url = URL.createObjectURL(file); preview.src = url; preview.hidden = false;
            if (savedPhoto) savedPhoto.hidden = true;
            message.textContent = 'Preview only — save the candidate to upload this photo.';
        });
    });
    const sections = document.querySelectorAll('[data-candidate-settings]');
    let storage;
    try { storage = window.sessionStorage; } catch (_) { return; }
    sections.forEach(section => {
        const key = `pageant-candidate-drafts:${location.pathname}:${section.dataset.eventId}`;
        const forms = [...section.querySelectorAll('[data-candidate-profile]')];
        const fields = form => [form.querySelector('[name="production_number"]'), form.querySelector('[name="display_name"]')];
        let saved;
        try { saved = JSON.parse(storage.getItem(key) || 'null'); storage.removeItem(key); } catch (_) { saved = null; }
        if (saved && Date.now() - saved.time < 120000) {
            section.open = true;
            forms.forEach(form => {
                const draft = saved.forms[form.dataset.candidateProfile];
                if (!draft || (saved.submitted === form.dataset.candidateProfile && !form.hasAttribute('data-profile-error'))) return;
                const [number, name] = fields(form);
                number.value = draft.number;
                if (!name.options || [...name.options].some(option => option.value === draft.name)) name.value = draft.name;
            });
        }
        forms.forEach(form => form.addEventListener('submit', event => {
            if (event.defaultPrevented) return;
            const drafts = {};
            forms.forEach(item => {
                const [number, name] = fields(item);
                const defaultName = name.options ? (([...name.options].find(option => option.defaultSelected) || name.options[0])?.value || '') : name.defaultValue;
                if (item === form || number.value !== number.defaultValue || name.value !== defaultName) {
                    drafts[item.dataset.candidateProfile] = {number: number.value, name: name.value};
                }
            });
            try { storage.setItem(key, JSON.stringify({time: Date.now(), submitted: form.dataset.candidateProfile, forms: drafts})); } catch (_) {}
            queueMicrotask(() => { if (event.defaultPrevented) { try { storage.removeItem(key); } catch (_) {} } });
        }));
    });
})();