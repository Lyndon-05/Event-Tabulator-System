(() => {
    const tables = document.querySelectorAll('[data-live-score-table]');
    tables.forEach(table => {
        const section = table.closest('section');
        const status = section.querySelector('[data-score-status]');
        const close = section.querySelector('[data-category-close] button');
        let pending = false;
        let stopped = false;
        let timer;
        const update = async () => {
            if (pending || stopped || document.hidden) return;
            pending = true;
            try {
                const response = await fetch(table.dataset.liveUrl, { headers: { Accept: 'application/json' }, credentials: 'same-origin', cache: 'no-store', redirect: 'error' });
                if (!response.ok) throw new Error('Request failed');
                const data = await response.json();
                if (!data || typeof data.current !== 'boolean' || !Array.isArray(data.scores)) throw new Error('Invalid response');
                if (!data.current) {
                    stopped = true;
                    clearInterval(timer);
                    if (close) close.disabled = true;
                    status.textContent = 'This category has changed. Reload the page to see the current category.';
                    return;
                }
                const values = new Map(data.scores.map(score => [`${score.entry_id}:${score.judge_id}`, String(score.score)]));
                table.querySelectorAll('[data-score-entry][data-score-judge]').forEach(cell => {
                    const value = values.get(`${cell.dataset.scoreEntry}:${cell.dataset.scoreJudge}`);
                    cell.textContent = value === undefined ? 'Not submitted' : value;
                });
                status.textContent = 'Scores update automatically every 5 seconds.';
            } catch (error) {
                status.textContent = 'Automatic updates unavailable. Showing the last loaded scores; retrying.';
            } finally {
                pending = false;
            }
        };
        timer = setInterval(update, 5000);
        document.addEventListener('visibilitychange', () => { if (!document.hidden) update(); });
        update();
    });
})();