<div class="connection-notice" role="status" aria-live="polite" hidden>
    <strong>Your device appears to be offline.</strong>
    <span>Check your connection before saving or reloading. Your changes may not be saved.</span>
</div>
<script>
    (() => {
        const notice = document.currentScript.previousElementSibling;
        const updateConnectionNotice = () => { notice.hidden = navigator.onLine !== false; };
        window.addEventListener('offline', updateConnectionNotice);
        window.addEventListener('online', updateConnectionNotice);
        updateConnectionNotice();
    })();
</script>