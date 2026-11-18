document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('[data-sports-create]').forEach(form => {
        const event = form.querySelector('[name="event_id"]');
        const entries = [form.querySelector('[name="entry_a_id"]'), form.querySelector('[name="entry_b_id"]')];
        const help = form.querySelector('[data-entry-help]');

        function filterEntries() {
            let count = 0;
            entries.forEach((select, index) => {
                Array.from(select.options).slice(1).forEach(option => {
                    const matches = !!event.value && option.dataset.eventId === event.value;
                    option.hidden = !matches;
                    option.disabled = !matches;
                    if (!matches && option.selected) select.value = '';
                    if (index === 0 && matches) count++;
                });
                select.disabled = !event.value || count === 0;
            });
            help.textContent = !event.value ? 'Choose an event to see its registered entries.' :
                count === 0 ? 'No registered entries are available for this event.' :
                count === 1 ? 'Only one registered entry is available; two are required.' :
                'Choose two different registered entries for this event.';
        }

        event.addEventListener('change', filterEntries);
        filterEntries();
    });
});