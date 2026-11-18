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
        const controls = board.querySelector('.local-clock-controls');
        if (!controls) return;
        const gameDisplay = board.querySelector('[data-game-display]');
        const shotDisplay = board.querySelector('[data-shot-display]');
        const input = controls.querySelector('[data-clock-input]');
        const message = controls.querySelector('[data-clock-message]');
        const gameToggle = controls.querySelector('[data-clock-toggle]');
        const shotToggle = controls.querySelector('[data-shot-toggle]');
        let gameSeconds = null, shotSeconds = 24, gameEnd = null, shotEnd = null;
        controls.hidden = false;
        const render = () => {
            if (gameEnd !== null) {
                gameSeconds = Math.max(0, Math.ceil((gameEnd - Date.now()) / 1000));
                if (!gameSeconds) gameEnd = null;
            }
            if (shotEnd !== null) {
                shotSeconds = Math.max(0, Math.ceil((shotEnd - Date.now()) / 1000));
                if (!shotSeconds) shotEnd = null;
            }
            gameDisplay.textContent = gameSeconds === null ? '—:—' : `${Math.floor(gameSeconds / 60)}:${String(gameSeconds % 60).padStart(2, '0')}`;
            shotDisplay.textContent = String(shotSeconds).padStart(2, '0');
            gameToggle.textContent = gameEnd === null ? 'Start game clock' : 'Pause game clock';
            shotToggle.textContent = shotEnd === null ? 'Start shot clock' : 'Pause shot clock';
        };
        controls.querySelector('[data-clock-set]').addEventListener('click', () => {
            const match = /^(\d{1,3}):([0-5]\d)$/.exec(input.value.trim());
            if (!match) { message.textContent = 'Enter a time in minutes:seconds, such as 10:00.'; return; }
            gameSeconds = Number(match[1]) * 60 + Number(match[2]);
            gameEnd = null; message.textContent = ''; render();
        });
        gameToggle.addEventListener('click', () => {
            render();
            if (gameEnd !== null) gameEnd = null;
            else if (gameSeconds > 0) { message.textContent = ''; gameEnd = Date.now() + gameSeconds * 1000; }
            else message.textContent = 'Set a game clock time greater than zero first.';
            render();
        });
        controls.querySelector('[data-shot-reset]').addEventListener('click', () => {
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