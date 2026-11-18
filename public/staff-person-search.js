document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('[data-person-picker]').forEach(form => {
        const role = form.querySelector('[name="role"]');
        const fallback = form.querySelector('[data-person-fallback]');
        const select = fallback.querySelector('select');
        const enhanced = form.querySelector('[data-person-enhanced]');
        const input = form.querySelector('[data-person-search]');
        const id = form.querySelector('[data-person-id]');
        const list = form.querySelector('#person-options');
        const people = Array.from(select.options).slice(1).map(option => ({id: option.value, text: option.textContent.trim(), kind: option.dataset.kind}));
        const eligible = () => people.filter(person => role.value === 'Tabulator' || person.kind === 'employee');
        function sync() {
            const match = eligible().find(person => person.text === input.value);
            id.value = match ? match.id : '';
            input.setCustomValidity(match ? '' : 'Select a person from the suggestions.');
        }
        function populate() {
            form.querySelectorAll('[data-person-label]').forEach(label => {
                label.textContent = role.value === 'Tabulator' ? 'Employee or student' : 'Employee';
            });
            list.replaceChildren();
            eligible().forEach(person => {
                const option = document.createElement('option');
                option.value = person.text;
                list.appendChild(option);
            });
            sync();
        }
        const previous = people.find(person => person.id === select.value && (role.value === 'Tabulator' || person.kind === 'employee'));
        if (previous) input.value = previous.text;
        populate();
        select.disabled = true;
        select.required = false;
        fallback.hidden = true;
        id.disabled = false;
        input.required = true;
        enhanced.hidden = false;
        input.addEventListener('input', sync);
        role.addEventListener('change', () => { input.value = ''; populate(); });
    });
});
