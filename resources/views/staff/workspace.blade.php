<x-staff-shell :user="$user" title="{{ $user->role }} workspace">
<div class="staff-page-heading"><div><span class="staff-kicker">{{ strtoupper($user->role) }} WORKSPACE</span><h1>Welcome, {{ $user->full_name }}</h1></div><span class="staff-status">Active account</span></div>
@if($user->role === 'Event Organizer')
<section class="staff-hero"><div><span class="staff-hero-label">ADFC EVENT TABULATION</span><h2>Manage your events.</h2><p>Create and update competitions. An administrator controls publication.</p></div></section>
<p><a class="staff-button staff-button-secondary" href="{{ route('pageant.pairs.index') }}">Manage pageant judge and tabulator pairs</a></p>
<div class="staff-sports organizer-events">
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if(isset($errors) && $errors->any())<div class="feedback error" role="alert"><strong>Please review your input:</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
<details class="panel" @if(old('_organizer_form') === 'new') open @endif><summary>Create event</summary>
<form method="POST" action="{{ route('organizer.events.store') }}">@csrf<input type="hidden" name="_organizer_form" value="new">@include('staff.organizer-event-fields', ['item' => null, 'formKey' => 'new'])<div class="form-actions"><button type="submit">Create event</button></div></form></details>
<section class="organizer-events" aria-labelledby="events-heading"><div class="organizer-events-heading"><h2 id="events-heading">All events</h2><p>Published and unpublished events are visible to organizers.</p></div>
@if(!$eventsAvailable)<div class="staff-card" role="status">Event information is unavailable. Please try again later.</div>
@elseif($events->isEmpty())<div class="staff-card">No events yet. Create an event to get started.</div>
@else @foreach($events as $event)<details class="panel" @if(old('_organizer_form') === (string) $event->event_id) open @endif><summary><strong>{{ $event->event_name }}</strong> — {{ $event->status }} · {{ $event->is_published ? 'Published' : 'Unpublished' }}</summary>
<form method="POST" action="{{ route('organizer.events.update', $event->event_id) }}">@csrf @method('PUT')<input type="hidden" name="_organizer_form" value="{{ $event->event_id }}">@include('staff.organizer-event-fields', ['item' => $event, 'formKey' => (string) $event->event_id])<div class="form-actions"><button type="submit">Save event changes</button></div></form>
@if(strtolower(trim($event->event_category)) === 'pageant')
<h3>Register a student candidate</h3>
<p>Choose an active participant linked to a student with a confirmed enrollment. An administrator can add student participants first.</p>
<form method="POST" action="{{ route('organizer.pageants.candidates.store', $event->event_id) }}">@csrf
<label>Student <select name="participant_id" required><option value="">Select student</option>@foreach($pageantCandidates as $candidate)<option value="{{ $candidate->participant_id }}">{{ $candidate->last_name }}, {{ $candidate->first_name }} — {{ $candidate->student_number }}</option>@endforeach</select></label>
<label>Candidate entry code <input name="entry_code" maxlength="30" required></label>
<div class="form-actions"><button type="submit">Register candidate</button></div></form>
@endif
@if($event->is_published)<p><a class="staff-button staff-button-secondary" href="{{ route('staff.events.show', $event->event_id) }}">View public details</a></p>@endif</details>@endforeach @endif</section></div>
@else
<section class="staff-hero"><div><span class="staff-hero-label">ADFC EVENT TABULATION</span><h2>Your judging workspace</h2><p>Assigned events and score submission are not available yet.</p></div></section>
<section class="staff-card"><h2>Follow public events</h2><p>View events and published results available to the ADFC community.</p><a class="staff-button staff-button-secondary" href="{{ route('staff.events.index') }}">View public events</a></section>
@endif
<p class="staff-help">Need help with your account? Contact your event administrator.</p>
</x-staff-shell>
