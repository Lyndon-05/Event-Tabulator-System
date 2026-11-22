<link rel="stylesheet" href="{{ asset('event-archive.css') }}?v={{ filemtime(public_path('event-archive.css')) }}">
<details class="event-archive-panel" id="event-archive-panel">
    <summary><span class="event-archive-icon" aria-hidden="true">▣</span><span class="event-archive-heading"><strong>Archive &amp; delete events</strong><small>Manage archived events and permanent deletion</small></span><span class="event-archive-count">{{ $events->count() }} events</span><span class="event-archive-chevron" aria-hidden="true">⌄</span></summary>
    <div class="event-archive-content">
        @if(!$archivesAvailable)
            <p class="event-archive-empty" role="status">Archive storage is unavailable. Contact the administrator.</p>
        @else
            <p class="event-archive-intro">Archiving removes an event from public view while keeping its records. Restored events remain unpublished.</p>
            <div class="event-archive-list">
            @forelse($events as $event)
                <details class="event-archive-row" id="event-archive-{{ $event->event_id }}" data-save-anchor>
                    <summary><span class="event-archive-row-name"><strong>{{ $event->event_name }}</strong><small>{{ $event->event_category }} · {{ $event->event_date ?: 'Date not announced' }}</small></span><span class="event-archive-state {{ in_array($event->event_id,$archivedEventIds) ? 'is-archived' : '' }}">{{ in_array($event->event_id,$archivedEventIds) ? 'Archived' : 'Active' }}</span><span class="event-archive-manage">Manage <span aria-hidden="true">⌄</span></span></summary>
                    <div class="event-archive-actions">
                        @if(in_array($event->event_id,$archivedEventIds))
                            <p>This event is archived and unpublished.</p><form method="POST" action="{{ route('admin.events.restore',$event->event_id) }}" data-confirm-message="Restore this event as unpublished?">@csrf<button class="btn-secondary" type="submit">Restore event</button></form>
                        @else
                            <p>Archive this event to remove it from public view without deleting its records.</p><form method="POST" action="{{ route('admin.events.archive',$event->event_id) }}" data-confirm-message="Archive this event and remove it from public view? Its records will be retained.">@csrf<button class="btn-secondary" type="submit">Archive event</button></form>
                        @endif
                        <details class="event-delete-panel"><summary>Permanent deletion</summary><div><p>This permanently deletes the event and its event-owned registrations, scores, results and assignments. Shared students, participants, teams and users are retained. Withdraw or archive the event first.</p><form method="POST" action="{{ route('admin.events.destroy-permanent',$event->event_id) }}" data-confirm-message="Permanently delete this event and its event-owned records? This cannot be undone.">@csrf @method('DELETE')<label>Type the exact event name to confirm<input name="confirmation" required maxlength="150" autocomplete="off"></label><button class="event-delete-button" type="submit">Delete permanently</button></form></div></details>
                    </div>
                </details>
            @empty<p class="event-archive-empty">No events to manage.</p>@endforelse
            </div>
        @endif
    </div>
</details>