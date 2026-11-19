document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.volleyball-board').forEach(board => {
        const fields = [...board.querySelectorAll('[data-set-number][data-set-side]')];
        if (!fields.length) return;
        const update = () => {
            let wonA = 0, wonB = 0, latest = null;
            for (let n = 1; n <= 5; n++) {
                const a = fields.find(field => field.dataset.setNumber === String(n) && field.dataset.setSide === 'a');
                const b = fields.find(field => field.dataset.setNumber === String(n) && field.dataset.setSide === 'b');
                if (a.value !== '' || b.value !== '') latest = {n, a: a.value, b: b.value};
                if (a.value !== '' && b.value !== '' && Number.isInteger(Number(a.value)) && Number.isInteger(Number(b.value)) && Number(a.value) >= 0 && Number(b.value) >= 0) {
                    if (Number(a.value) > Number(b.value)) wonA++;
                    if (Number(b.value) > Number(a.value)) wonB++;
                }
            }
            board.querySelector('[data-volley-current-a]').textContent = latest && latest.a !== '' ? latest.a : '—';
            board.querySelector('[data-volley-current-b]').textContent = latest && latest.b !== '' ? latest.b : '—';
            board.querySelector('[data-volley-won-a]').textContent = String(wonA);
            board.querySelector('[data-volley-won-b]').textContent = String(wonB);
            board.querySelector('[data-volley-set]').textContent = latest ? `Set ${latest.n}` : 'Not specified';
        };
        fields.forEach(field => field.addEventListener('input', update));
        update();
    });
});