<x-staff-shell :user="$user" title="Published events" active="events">
<div class="staff-page-heading"><div><span class="staff-kicker">YOUR WORKSPACE</span><h1>Published events</h1><p>Browse events available to the ADFC community.</p></div></div>
@if(!$eventsAvailable)
    <div class="staff-card" role="status">Event information is unavailable. Please try again later.</div>
@elseif($events->isEmpty())
    <div class="staff-card">No published events are available yet.</div>
@else
    <div class="staff-overview-grid">
    @foreach($events as $event)
        <article class="staff-card"><h2>{{ $event->event_name }}</h2><p>{{ $event->event_category ?: 'Category not announced' }} · {{ $event->status }}</p><p>{{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</p><a class="staff-button staff-button-secondary" href="{{ route('staff.events.show', $event->event_id) }}">View event details</a></article>
    @endforeach
    </div>
@endif
</x-staff-shell>