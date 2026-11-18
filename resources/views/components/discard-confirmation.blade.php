@props(['name'])
<div x-cloak x-show="confirmDiscard" class="modal-layer confirm-layer discard-layer" @keydown.escape.stop="keepEditing()">
    <div class="modal-backdrop" @click="keepEditing()"></div>
    <div class="modal-box confirm-box" role="alertdialog" aria-modal="true" aria-labelledby="discard-title-{{ $name }}" aria-describedby="discard-message-{{ $name }}" @keydown.tab.stop="if ($event.shiftKey && document.activeElement === $refs.keepEditing) { $event.preventDefault(); $refs.discard.focus() } else if (!$event.shiftKey && document.activeElement === $refs.discard) { $event.preventDefault(); $refs.keepEditing.focus() }">
        <span class="confirm-icon" aria-hidden="true"><i data-lucide="circle-help"></i></span><h2 id="discard-title-{{ $name }}">Unsaved changes</h2><p id="discard-message-{{ $name }}">You have changes that have not been saved. Do you want to leave without saving?</p>
        <div class="confirm-actions"><x-button variant="secondary" x-ref="keepEditing" @click="keepEditing()">Keep editing</x-button><x-button variant="danger" x-ref="discard" @click="discardChanges()">Leave without saving</x-button></div>
    </div>
</div>