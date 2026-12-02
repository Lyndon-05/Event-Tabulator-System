document.addEventListener('DOMContentLoaded', () => {
    const sheets = [...document.querySelectorAll('[data-category-watch]')];
    if (!sheets.length) return;
    const dirtyForms = new Set();
    if (document.querySelector('[data-pageant-restored]')) document.querySelectorAll('[data-pageant-restored]').forEach(form => dirtyForms.add(form));
    let saving = false;
    document.querySelectorAll('[data-pageant-score-form]').forEach(form => {
        const inputs = [...form.querySelectorAll('input[name^="scores["]')];
        const initial = inputs.map(input => input.value);
        inputs.forEach(input => input.addEventListener('input', () => {
            if (form.hasAttribute('data-pageant-restored') || inputs.some((item, index) => item.value !== initial[index])) dirtyForms.add(form);
            else dirtyForms.delete(form);
        }));
        form.addEventListener('submit', event => { if (!event.defaultPrevented) saving = true; });
    });
    document.querySelectorAll('[data-pageant-lock-form]').forEach(form => form.addEventListener('submit', event => { if (!event.defaultPrevented) saving = true; }));
    let pending = false, stopped = false;
    const check = async () => {
        if (pending || stopped || document.hidden || saving) return;
        pending = true;
        try {
            for (const sheet of sheets) {
                const response = await fetch(sheet.dataset.watchUrl, {headers:{Accept:'application/json'}, credentials:'same-origin', cache:'no-store', redirect:'error'});
                if (!response.ok) throw new Error('Category check failed');
                const data = await response.json();
                if (!Object.hasOwn(data, 'category_id') || typeof data.ready !== 'boolean' || (data.category_id !== null && (!Number.isInteger(data.category_id) || data.category_id <= 0))) throw new Error('Invalid category');
                if (String(data.category_id ?? '') !== sheet.dataset.categoryId || String(data.ready) !== sheet.dataset.categoryReady) {
                    if (dirtyForms.size) {
                        sheets.forEach(item => { item.querySelector('[data-category-watch-status]').textContent = 'The category has changed. Your unsaved edits cannot be submitted to the closed category. Copy them if needed, then reload to see the current category.'; });
                    } else {
                        stopped = true;
                        window.location.reload();
                    }
                    return;
                }
                sheet.querySelector('[data-category-watch-status]').textContent = '';
            }
        } catch (error) {
            sheets.forEach(item => { item.querySelector('[data-category-watch-status]').textContent = 'Unable to check for category updates. Retrying automatically.'; });
        } finally { pending = false; }
    };
    setInterval(check, 5000);
    document.addEventListener('visibilitychange', () => { if (!document.hidden) check(); });
    check();
});