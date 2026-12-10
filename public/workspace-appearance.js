(function () {
    const key = 'adfc-workspace-appearance';
    let theme = 'light';
    try { theme = localStorage.getItem(key) === 'dark' ? 'dark' : 'light'; } catch (_) { /* Default to light when storage is unavailable. */ }
    function apply() {
        document.documentElement.dataset.workspaceTheme = theme;
        document.querySelectorAll('[data-workspace-theme-toggle]').forEach(button => {
            button.setAttribute('aria-pressed', String(theme === 'dark'));
            button.setAttribute('aria-label', theme === 'dark' ? 'Switch to light mode' : 'Switch to dark mode');
            const label = button.querySelector('[data-theme-label]');
            if (label) label.textContent = theme === 'dark' ? 'Light mode' : 'Dark mode';
        });
    }
    apply();
    document.addEventListener('DOMContentLoaded', () => {
        apply();
        document.querySelectorAll('[data-workspace-theme-toggle]').forEach(button => button.addEventListener('click', () => {
            theme = theme === 'dark' ? 'light' : 'dark';
            try { localStorage.setItem(key, theme); } catch (_) { /* Appearance still works for this page. */ }
            apply();
        }));
    });
})();