document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.scoreboard-side').forEach(side => {
        const input = side.querySelector('input');
        const controls = side.querySelector('.scoreboard-controls');
        controls.hidden = false;
        controls.addEventListener('click', event => {
            const button = event.target.closest('[data-score-change]');
            if (!button || input.disabled || input.matches(':disabled')) return;
            const value = input.value === '' ? 0 : Number(input.value);
            if (!Number.isInteger(value) || value < 0 || value > 4294967295) return;
            input.value = Math.max(0, Math.min(4294967295, value + Number(button.dataset.scoreChange)));
            input.dispatchEvent(new Event('input', { bubbles: true }));
        });
    });

    document.querySelectorAll('[data-local-clocks]').forEach(board => {
        const input = board.querySelector('[data-clock-input]');
        if (!input) return;
        const shotDisplay = board.querySelector('[data-shot-display]');
        const message = board.querySelector('[data-clock-message]');
        const gameToggle = board.querySelector('[data-clock-toggle]');
        const shotToggle = board.querySelector('[data-shot-toggle]');
        let gameSeconds = 600, shotSeconds = 24, gameEnd = null, shotEnd = null;
        input.disabled = false;
        board.querySelectorAll('[data-clock-actions]').forEach(actions => { actions.hidden = false; });
        let editing = false;
        const render = () => {
            if (gameEnd !== null) {
                gameSeconds = Math.max(0, Math.ceil((gameEnd - Date.now()) / 1000));
                if (!gameSeconds) gameEnd = null;
            }
            if (shotEnd !== null) {
                shotSeconds = Math.max(0, Math.ceil((shotEnd - Date.now()) / 1000));
                if (!shotSeconds) shotEnd = null;
            }
            if (!editing || gameEnd !== null) input.value = `${Math.floor(gameSeconds / 60)}:${String(gameSeconds % 60).padStart(2, '0')}`;
            shotDisplay.textContent = String(shotSeconds).padStart(2, '0');
            const gameLabel = gameEnd === null ? 'Start game clock' : 'Pause game clock';
            const shotLabel = shotEnd === null ? 'Start shot clock' : 'Pause shot clock';
            gameToggle.setAttribute('aria-label', gameLabel); gameToggle.title = gameLabel;
            shotToggle.setAttribute('aria-label', shotLabel); shotToggle.title = shotLabel;
            gameToggle.querySelector('[data-clock-icon]').textContent = gameEnd === null ? '▶' : '❚❚';
            shotToggle.querySelector('[data-shot-icon]').textContent = shotEnd === null ? '▶' : '❚❚';
            input.readOnly = gameEnd !== null;
        };
        const readInput = () => {
            const match = /^(\d{1,3}):([0-5]\d)$/.exec(input.value.trim());
            if (!match) { message.textContent = 'Enter a time in minutes:seconds, such as 10:00.'; return false; }
            gameSeconds = Number(match[1]) * 60 + Number(match[2]); message.textContent = ''; return true;
        };
        input.addEventListener('input', () => { editing = true; });
        input.addEventListener('change', () => { if (readInput()) { editing = false; render(); } });
        board.querySelector('[data-clock-reset]').addEventListener('click', () => {
            gameSeconds = 600; gameEnd = null; editing = false; input.value = '10:00'; message.textContent = ''; render();
        });
        gameToggle.addEventListener('click', () => {
            if (gameEnd !== null) { render(); gameEnd = null; }
            else if (readInput()) {
                if (gameSeconds > 0) { editing = false; message.textContent = ''; gameEnd = Date.now() + gameSeconds * 1000; }
                else message.textContent = 'Set a game clock time greater than zero first.';
            }
            render();
        });
        board.querySelector('[data-shot-reset]').addEventListener('click', () => {
            shotSeconds = 24; shotEnd = null; message.textContent = ''; render();
        });
        shotToggle.addEventListener('click', () => {
            render();
            if (shotEnd !== null) shotEnd = null;
            else if (shotSeconds > 0) { message.textContent = ''; shotEnd = Date.now() + shotSeconds * 1000; }
            else message.textContent = 'Reset the shot clock before starting it.';
            render();
        });
        render();
        setInterval(render, 250);
    });
});