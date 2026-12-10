document.querySelectorAll('[data-staff-list]').forEach((list) => {
    const items = Array.from(list.querySelectorAll('[data-staff-item]'));
    const toggle = list.querySelector('[data-staff-toggle]');
    const search = list.querySelector('[data-staff-search]');
    const noResults = list.querySelector('[data-staff-no-results]');
    let expanded = false;

    function render() {
        const query = search ? search.value.trim().toLocaleLowerCase() : '';
        let matched = 0;
        items.forEach((item) => {
            const matches = !query || [item.dataset.name || '', item.dataset.username || ''].some((value) => value.toLocaleLowerCase().includes(query));
            if (matches) matched++;
            item.hidden = !matches || (!expanded && matched > 5);
        });
        toggle.hidden = matched <= 5;
        toggle.textContent = expanded ? 'Show less' : `View all (${matched})`;
        toggle.setAttribute('aria-expanded', String(expanded && matched > 5));
        if (noResults) noResults.hidden = !query || matched !== 0;
    }

    toggle.addEventListener('click', () => { expanded = !expanded; render(); });
    if (search) search.addEventListener('input', () => { expanded = false; render(); });
    render();
});