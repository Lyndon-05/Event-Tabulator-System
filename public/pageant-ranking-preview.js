(() => {
    document.querySelectorAll('[data-ranking-preview]').forEach(section => {
        const inputs = [...section.querySelectorAll('[data-portion-order]')];
        const status = section.querySelector('[data-ranking-status]');
        const results = section.querySelector('[data-ranking-results]');
        const table = section.querySelector('[data-candidate-rows]');
        const render = () => {
            const orders = inputs.map(input => input.value.trim().split(',').map(id => id.trim()));
            const expected = orders[0] && [...orders[0]].sort().join(',');
            if (!inputs.length || orders.some(order => !order.length || order.some(id => !id) || new Set(order).size !== order.length || [...order].sort().join(',') !== expected)) {
                status.textContent = 'Enter each candidate number exactly once in every portion to preview placement counts.';
                results.replaceChildren(); return;
            }
            const rows = orders[0].map(id => ({id, counts: Array(orders[0].length).fill(0)}));
            const byId = new Map(rows.map(row => [row.id, row]));
            orders.forEach(order => order.forEach((id, position) => byId.get(id).counts[position]++));
            rows.sort((a, b) => { for (let i = 0; i < a.counts.length; i++) if (a.counts[i] !== b.counts[i]) return b.counts[i] - a.counts[i]; return a.id.localeCompare(b.id); });
            const candidateRows = new Map([...table.querySelectorAll('[data-candidate-label]')].map(row => [row.dataset.candidateLabel, row]));
            if (rows.length === candidateRows.size && rows.every(row => candidateRows.has(row.id))) rows.forEach(row => table.appendChild(candidateRows.get(row.id)));
            status.textContent = 'Provisional placement counts (first place, second place, and so on). Equal counts require a manual order and reason.';
            const list = document.createElement('ol');
            rows.forEach(row => { const item = document.createElement('li'); item.textContent = `${row.id}: ${row.counts.join(' / ')}`; list.appendChild(item); });
            results.replaceChildren(list);
        };
        inputs.forEach(input => input.addEventListener('input', render));
        render();
    });
})();