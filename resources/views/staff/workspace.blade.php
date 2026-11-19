<x-staff-shell :user="$user" title="{{ $user->role }} workspace">
<div class="staff-page-heading"><div><span class="staff-kicker">{{ strtoupper($user->role) }} WORKSPACE</span><h1>Welcome, {{ $user->full_name }}</h1></div><span class="staff-status">Active account</span></div>
@if($user->role === 'Event Organizer')
<link rel="stylesheet" href="{{ asset('organizer-workspace.css') }}?v={{ filemtime(public_path('organizer-workspace.css')) }}">
<section class="staff-hero organizer-workspace-hero"><div><span class="staff-hero-label">EVENT ORGANIZER</span><h2>Bring every event together.</h2><p>Create and update competitions, register pageant candidates, and keep track of your events. An administrator controls publication.</p><a class="organizer-hero-link" href="{{ route('organizer.pageants.index') }}">Explore pageant overview <span aria-hidden="true">→</span></a></div><div class="organizer-hero-symbol" aria-hidden="true">✦</div></section>
@if($eventsAvailable)<div class="organizer-workspace-stats" aria-label="Event overview"><div><span>ALL EVENTS</span><strong>{{ $events->count() }}</strong><small>In your workspace</small></div><div><span>ONGOING</span><strong>{{ $events->where('status', 'Ongoing')->count() }}</strong><small>Currently in progress</small></div><div><span>PUBLISHED</span><strong>{{ $events->where('is_published', true)->count() }}</strong><small>Visible to everyone</small></div></div>@endif
<div class="staff-sports organizer-workspace-content">
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if(isset($errors) && $errors->any())<div class="feedback error" role="alert"><strong>Please review your input:</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
<details class="panel organizer-create-event" @if(old('_organizer_form') === 'new') open @endif><summary><span class="organizer-create-icon" aria-hidden="true">+</span><span><strong>Create event</strong><small>Add a competition to your workspace</small></span><span class="organizer-expand" aria-hidden="true">⌄</span></summary>
<form method="POST" action="{{ route('organizer.events.store') }}">@csrf<input type="hidden" name="_organizer_form" value="new">@include('staff.organizer-event-fields', ['item' => null, 'formKey' => 'new'])<div class="form-actions"><button type="submit">Create event</button></div></form></details>
<section class="organizer-events organizer-event-section" aria-labelledby="events-heading"><div class="organizer-events-heading"><span class="organizer-section-kicker">YOUR COMPETITIONS</span><h2 id="events-heading">All events</h2><p>Published and unpublished events are visible to organizers. Select an event to update its details.</p></div>
@if(!$eventsAvailable)<div class="staff-card" role="status">Event information is unavailable. Please try again later.</div>
@elseif($events->isEmpty())<div class="staff-card">No events yet. Create an event to get started.</div>
@else @foreach($events as $event)<details class="panel organizer-event-detail" @if(old('_organizer_form') === (string) $event->event_id) open @endif><summary><span class="organizer-event-icon" aria-hidden="true">{{ mb_strtoupper(mb_substr($event->event_name, 0, 1)) }}</span><span class="organizer-event-identity"><strong>{{ $event->event_name }}</strong><small>{{ $event->event_category ?: 'Category not announced' }} · {{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</small></span><span class="organizer-event-badges"><span>{{ $event->status }}</span><span>{{ $event->is_published ? 'Published' : 'Unpublished' }}</span></span><span class="organizer-expand" aria-hidden="true">⌄</span></summary>
<form method="POST" action="{{ route('organizer.events.update', $event->event_id) }}">@csrf @method('PUT')<input type="hidden" name="_organizer_form" value="{{ $event->event_id }}">@include('staff.organizer-event-fields', ['item' => $event, 'formKey' => (string) $event->event_id])<div class="form-actions"><button type="submit">Save event changes</button></div></form>
@if(strtolower(trim($event->event_category)) === 'pageant')
<section class="organizer-candidate-section" aria-labelledby="candidate-heading-{{ $event->event_id }}">
<h3 id="candidate-heading-{{ $event->event_id }}">Register a student candidate</h3>
<p>Choose an active participant linked to a student with a confirmed enrollment. An administrator can add student participants first.</p>
<form class="organizer-candidate-form" method="POST" action="{{ route('organizer.pageants.candidates.store', $event->event_id) }}">@csrf
<label>Student <select name="participant_id" required><option value="">Select student</option>@foreach($pageantCandidates as $candidate)<option value="{{ $candidate->participant_id }}">{{ $candidate->last_name }}, {{ $candidate->first_name }} — {{ $candidate->student_number }}</option>@endforeach</select></label>
<label>Candidate entry code <input name="entry_code" maxlength="30" required></label>
<div class="form-actions"><button type="submit">Register candidate</button></div></form>
</section>
@endif
@if($event->is_published)<p class="organizer-public-details"><a class="staff-button staff-button-secondary" href="{{ route('staff.events.show', $event->event_id) }}">View public details</a></p>@endif</details>@endforeach @endif</section></div>
@else
<section class="staff-hero"><div><span class="staff-hero-label">ADFC EVENT TABULATION</span><h2>Your judging workspace</h2><p>Assigned events and score submission are not available yet.</p></div></section>
<section class="staff-card"><h2>Follow public events</h2><p>View events and published results available to the ADFC community.</p><a class="staff-button staff-button-secondary" href="{{ route('staff.events.index') }}">View public events</a></section>
@endif
<p class="staff-help">Need help with your account? Contact your event administrator.</p>
</x-staff-shell>
