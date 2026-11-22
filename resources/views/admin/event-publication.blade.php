@if(!property_exists($event, 'is_published') || $event->is_published === null || !property_exists($event, 'publication_version') || $event->publication_version === null)
    <p>We can't show whether this event is public right now. Please contact your system administrator.</p>
@elseif(isset($archivedEventIds) && in_array($event->event_id, $archivedEventIds))
    <p>Archived events cannot be published. Restore this event first.</p>
@else
    <p>Publication: <strong>{{ $event->is_published ? 'Published' : 'Not published' }}</strong></p>
        <form method="POST" action="{{ route($event->is_published ? 'admin.events.withdraw' : 'admin.events.publish', $event->event_id) }}" data-confirm-message="{{ $event->is_published ? 'Withdraw this event from public view? Its public event details, matches, results and eligible team points will no longer be visible.' : 'Publish this event? Its event details, matches, finalized results and eligible team points may be visible to everyone.' }}">
            @csrf
            <input type="hidden" name="publication_version" value="{{ $event->publication_version }}">
            <button type="submit" class="btn-secondary" aria-label="{{ $event->is_published ? 'Withdraw' : 'Publish' }} {{ $event->event_name }}">
                {{ $event->is_published ? 'Withdraw event' : 'Publish event' }}
            </button>
        </form>
@endif
