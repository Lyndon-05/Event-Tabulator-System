document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('[data-pageant-score-form]').forEach(form => {
        const key = form.dataset.pageantScoreForm;
        const lock = [...document.querySelectorAll('[data-pageant-lock-form]')].find(item => item.dataset.pageantLockForm === key);
        if (!lock) return;
        const button = lock.querySelector('button[type="submit"]');
        const help = lock.querySelector('[data-pageant-lock-help]');
        const inputs = [...form.querySelectorAll('input[name^="scores["]')];
        const initial = inputs.map(input => input.value);
        let dirty = false;
        const changed = () => inputs.some((input, index) => input.value !== initial[index]);
        const update = () => {
            dirty = dirty || changed();
            button.disabled = dirty;
            help.textContent = dirty ? 'This sheet was edited. Save all scores and reload before locking.' : 'Locking applies to the saved scores shown above.';
        };
        inputs.forEach(input => input.addEventListener('input', update));
        lock.addEventListener('submit', event => { if (dirty) { event.preventDefault(); update(); } });
        update();
    });
});