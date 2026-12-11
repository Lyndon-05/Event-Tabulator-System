(() => {
    const tables = document.querySelectorAll('[data-live-score-table]');
    tables.forEach(table => {
        const section = table.closest('section');
        const status = section.querySelector('[data-score-status]');
        const close = section.querySelector('[data-category-close] button');
        let pending = false;
        let stopped = false;
        let locksChanged = false;
        let timer;
        const update = async () => {
            if (pending || stopped || document.hidden) return;
            pending = true;
            try {
                const response = await fetch(table.dataset.liveUrl, { headers: { Accept: 'application/json' }, credentials: 'same-origin', cache: 'no-store', redirect: 'error' });
                if (!response.ok) throw new Error('Request failed');
                const data = await response.json();
                if (!data || typeof data.current !== 'boolean' || !Array.isArray(data.scores) || !Array.isArray(data.judge_ids) || !Array.isArray(data.entry_ids) || typeof data.locks_available !== 'boolean' || !Array.isArray(data.locked_judge_ids)) throw new Error('Invalid response');
                if (!data.current) {
                    stopped = true;
                    clearInterval(timer);
                    if (close) close.disabled = true;
                    status.textContent = 'This category has changed. Reload the page to see the current category.';
                    return;
                }
                const sorted = ids => ids.map(String).sort().join(',');
                const displayedEntries = table.dataset.candidateIds ? table.dataset.candidateIds.split(',') : [];
                const displayedJudges = table.dataset.judgeIds ? table.dataset.judgeIds.split(',') : [];
                if (sorted(displayedEntries) !== sorted(data.entry_ids) || sorted(displayedJudges) !== sorted(data.judge_ids)) {
                    stopped = true; clearInterval(timer);
                    if (close) close.disabled = true;
                    status.textContent = 'The candidate or judge list has changed. Reload the page to review the current roster.';
                    return;
                }
                if (table.dataset.divisionAssignments !== undefined && JSON.stringify(JSON.parse(table.dataset.divisionAssignments).sort()) !== JSON.stringify((data.division_assignments || []).map(item => `${item.entry_id}:${item.division}`).sort())) {
                    stopped = true; clearInterval(timer);
                    if (close) close.disabled = true;
                    status.textContent = 'Candidate divisions changed. Reload the page to review the score tables.';
                    return;
                }
                const values = new Map(data.scores.map(score => [`${score.entry_id}:${score.judge_id}`, String(score.score)]));
                table.querySelectorAll('[data-score-entry][data-score-judge]').forEach(cell => {
                    const value = values.get(`${cell.dataset.scoreEntry}:${cell.dataset.scoreJudge}`);
                    cell.textContent = value === undefined ? 'Not submitted' : value;
                });
                section.querySelectorAll('[data-progress-judge]').forEach(row => {
                    const count = displayedEntries.filter(id => values.has(`${id}:${row.dataset.progressJudge}`)).length;
                    row.querySelector('[data-progress-count]').textContent = `${count} / ${displayedEntries.length} scores`;
                    row.querySelector('[data-progress-state]').textContent = displayedEntries.length && count === displayedEntries.length ? 'Complete' : 'Incomplete';
                    const locked = data.locks_available && data.locked_judge_ids.map(String).includes(row.dataset.progressJudge);
                    const lockState = row.querySelector('[data-lock-state]');
                    if (lockState.dataset.locked !== undefined && lockState.dataset.locked !== String(locked)) {
                        if (table.dataset.allowLockUpdates === undefined) {
                            stopped = true; clearInterval(timer);
                            if (close) close.disabled = true;
                            status.textContent = 'A score sheet lock changed. Reload to review or unlock it.';
                            return;
                        }
                        locksChanged = true;
                    }
                    if (lockState.dataset.locked !== undefined) lockState.dataset.locked = String(locked);
                    lockState.textContent = !data.locks_available ? 'Lock status unavailable' : locked ? 'Sheet locked' : 'Sheet not locked';
                });
                if (!stopped) status.textContent = locksChanged ? 'Scores update automatically. Reload to update the sheet unlock controls.' : 'Scores update automatically every 5 seconds.';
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