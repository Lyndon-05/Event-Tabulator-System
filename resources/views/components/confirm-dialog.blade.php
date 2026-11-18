@props(['name', 'title', 'message', 'confirmLabel', 'cancelLabel' => 'Cancel', 'action'])
<div x-data="{ opener: null }" x-cloak x-show="modal === @js($name)" class="modal-layer confirm-layer" @keydown.escape.window="if (modal === @js($name)) modal = ''" x-effect="if (modal === @js($name)) { opener = document.activeElement; setTimeout(() => { if (modal === @js($name)) $refs.cancel.focus() }, 50) } else if (opener) { const previous = opener; opener = null; setTimeout(() => previous.focus(), 0) }">
    <div class="modal-backdrop" @click="modal = ''"></div>
    <div class="modal-box confirm-box" role="dialog" aria-modal="true" aria-labelledby="confirm-title-{{ $name }}" aria-describedby="confirm-message-{{ $name }}" @keydown.tab="if ($event.shiftKey && document.activeElement === $refs.cancel) { $event.preventDefault(); $refs.confirm.focus() } else if (!$event.shiftKey && document.activeElement === $refs.confirm) { $event.preventDefault(); $refs.cancel.focus() }">
        <span class="confirm-icon" aria-hidden="true"><i data-lucide="circle-help"></i></span>
        <h2 id="confirm-title-{{ $name }}">{{ $title }}</h2><p id="confirm-message-{{ $name }}">{{ $message }}</p>
        <form method="post" action="{{ $action }}">@csrf<div class="confirm-actions"><x-button variant="secondary" x-ref="cancel" @click="modal = ''">{{ $cancelLabel }}</x-button><x-button variant="danger" type="submit" x-ref="confirm">{{ $confirmLabel }}</x-button></div></form>
    </div>
</div>