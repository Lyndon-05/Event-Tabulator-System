<x-layout title="Judging & Assignments" subtitle="Manage which tabulators are assigned to events." :sports-styles="true">
<div class="assignment-workspace">
@include('admin.assignment-sections')
<div class="sports-content">
<section class="panel" aria-labelledby="assign-heading"><h2 id="assign-heading">{{ $section === 'sports' ? 'Sports' : 'Other events' }}: assign a tabulator</h2><p class="muted">Select an event and a tabulator. Pageant assignments are managed separately.</p><form action="{{ route('assignments.store') }}" method="POST" class="form-grid" data-confirm-message="Assign this tabulator to the selected event?">@csrf
<label>Event <span>(required)</span><select name="event_id" required><option value="">Select an event</option>@foreach($events as $event)<option value="{{ $event->event_id }}" @selected(old('event_id') == $event->event_id)>{{ $event->event_name }}</option>@endforeach</select></label>
<label>Tabulator <span>(required)</span><select name="user_id" required><option value="">Select a tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}" @selected(old('user_id') == $tabulator->user_id)>{{ $tabulator->full_name }}</option>@endforeach</select></label><div class="form-actions"><button type="submit">Assign tabulator</button></div></form></section>
<section aria-labelledby="current-heading"><div class="section-heading"><h2 id="current-heading">Current assignments</h2></div><div class="match-list">@forelse($assignments as $assignment)
<article class="panel assignment"><div><h3>{{ $assignment->event_name }}</h3><p>{{ $assignment->full_name }}</p></div><form method="POST" action="{{ route('assignments.destroy', $assignment->record_uuid) }}" data-confirm-message="Remove this tabulator assignment?">@csrf @method('DELETE')<button class="danger" type="submit" aria-label="Remove {{ $assignment->full_name }} from {{ $assignment->event_name }}">Remove assignment</button></form></article>
@empty<div class="panel empty"><h3>No assignments yet</h3><p>Assign a tabulator to an event to get started.</p></div>@endforelse</div></section>

</div></div>
</x-layout>
