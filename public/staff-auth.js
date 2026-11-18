document.addEventListener('DOMContentLoaded', () => {
    const card = document.querySelector('[data-auth-slider]');
    if (!card) return;
    const panels = [...card.querySelectorAll('[data-auth-panel]')];
    card.addEventListener('click', (event) => {
        const link = event.target.closest('[data-switch-panel]');
        if (!link || event.button !== 0 || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
        const next = panels.find(panel => panel.dataset.authPanel === link.dataset.switchPanel);
        if (!next) return;
        event.preventDefault();
        panels.forEach(panel => { panel.hidden = panel !== next; panel.classList.remove('is-entering'); });
        next.classList.add('is-entering');
        card.dataset.initialPanel = link.dataset.switchPanel;
        card.querySelectorAll('[data-welcome-for]').forEach(action => {
            action.hidden = action.dataset.welcomeFor !== link.dataset.switchPanel;
        });
        history.replaceState(null, '', link.href);
        card.querySelectorAll('.auth-message').forEach(message => { message.hidden = true; });
        next.querySelector('h2').focus();
    });
});