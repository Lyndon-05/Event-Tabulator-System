document.querySelectorAll('input[type="password"]').forEach((input, index) => {
    if (!input.id) {
        let id = `password-visibility-${index}`;
        while (document.getElementById(id)) id += '-field';
        input.id = id;
    }
    const fieldName = input.labels?.[0]?.textContent.trim() || 'password';
    const wrapper = document.createElement('span');
    wrapper.className = 'password-field';
    input.parentNode.insertBefore(wrapper, input);
    wrapper.appendChild(input);

    const button = document.createElement('button');
    button.type = 'button';
    button.className = 'password-toggle';
    button.setAttribute('aria-controls', input.id);
    button.setAttribute('aria-label', `Show ${fieldName}`);
    button.setAttribute('aria-pressed', 'false');
    button.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"></path><circle cx="12" cy="12" r="3"></circle><path class="password-toggle-slash" d="M4 4l16 16"></path></svg>';
    button.addEventListener('click', event => {
        event.preventDefault();
        const visible = input.type === 'password';
        input.type = visible ? 'text' : 'password';
        button.setAttribute('aria-label', `${visible ? 'Hide' : 'Show'} ${fieldName}`);
        button.setAttribute('aria-pressed', String(visible));
    });
    wrapper.appendChild(button);
    input.form?.addEventListener('reset', () => {
        input.type = 'password';
        button.setAttribute('aria-label', `Show ${fieldName}`);
        button.setAttribute('aria-pressed', 'false');
    });
});