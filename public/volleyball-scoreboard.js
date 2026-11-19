document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.volleyball-board').forEach(board => {
        const availability = board.querySelector('[data-volley-enabled]');
        if (!availability || availability.dataset.volleyEnabled !== '1') return;
        const a = board.querySelector('[data-current-score="a"]');
        const b = board.querySelector('[data-current-score="b"]');
        const finish = board.querySelector('[data-finish-set]');
        const save = board.querySelector('[data-volley-save]');
        const message = board.querySelector('[data-set-message]');
        const form = board.closest('form');
        const sets = [];
        let current = 1, dirty = false;
        a.disabled = b.disabled = finish.disabled = false;
        const update = () => {
            board.querySelector('[data-volley-set]').textContent = current <= 5 ? `Set ${current}` : 'All 5 sets finished';
            board.querySelector('[data-volley-won-a]').textContent = String(sets.filter(set => set.a > set.b).length);
            board.querySelector('[data-volley-won-b]').textContent = String(sets.filter(set => set.b > set.a).length);
            save.disabled = sets.length === 0 || dirty;
            a.disabled = b.disabled = finish.disabled = current > 5;
        };
        [a, b].forEach(input => input.addEventListener('input', () => { dirty = true; message.textContent = 'Finish the current set before saving.'; update(); }));
        finish.addEventListener('click', () => {
            const valid = value => /^\d+$/.test(value) && Number.isSafeInteger(Number(value)) && Number(value) <= 4294967295;
            if (!valid(a.value) || !valid(b.value) || Number(a.value) === Number(b.value)) { message.textContent = 'Enter two different non-negative whole-number scores.'; return; }
            const result = {a: Number(a.value), b: Number(b.value)};
            sets.push(result);
            board.querySelector(`[data-set-number="${current}"][data-set-side="a"]`).value = String(result.a);
            board.querySelector(`[data-set-number="${current}"][data-set-side="b"]`).value = String(result.b);
            board.querySelector(`[data-set-display="${current}"]`).textContent = `${result.a} : ${result.b}`;
            current++; a.value = b.value = '0'; dirty = false;
            message.textContent = current <= 5 ? `Set ${current - 1} finished. Set ${current} is ready.` : 'All five sets are finished.';
            update();
        });
        form.addEventListener('submit', event => { if (dirty || !sets.length) { event.preventDefault(); message.textContent = 'Finish the current set before saving.'; } });
        window.addEventListener('beforeunload', event => { if (sets.length || dirty) { event.preventDefault(); event.returnValue = ''; } });
        update();
    });
});