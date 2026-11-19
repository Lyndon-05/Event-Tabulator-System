<x-staff-shell :user="$user" :title="$event->event_name" active="events">
<link rel="stylesheet" href="{{ asset('organizer-workspace.css') }}?v={{ filemtime(public_path('organizer-workspace.css')) }}">
@php
    $category = strtolower(trim((string) $event->event_category));
    $participantLabel = $category === 'pageant' ? 'Candidates' : 'Participants';
@endphp
<div class="staff-event-detail">
<a class="staff-event-back" href="{{ route('staff.events.index') }}">← Back to published events</a>
<header class="staff-event-header"><div><span class="staff-kicker">PUBLISHED EVENT</span><h1>{{ $event->event_name }}</h1><p>{{ $event->event_category ?: 'Category not announced' }} <span aria-hidden="true">·</span> {{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</p></div><span class="staff-event-badge">{{ $event->status }}</span></header>
<section class="staff-card staff-event-about"><span class="staff-kicker">SCHEDULE</span><h2>Time and venue</h2><p>@if(!empty($event->start_time)){{ \Carbon\Carbon::parse($event->start_time)->format('g:i A') }}@if(!empty($event->end_time)) – {{ \Carbon\Carbon::parse($event->end_time)->format('g:i A') }}@endif @else Time to be announced @endif · {{ $event->venue ?? 'Venue to be announced' }}</p></section>
@if($event->description)<section class="staff-card staff-event-about"><span class="staff-kicker">EVENT INFORMATION</span><h2>About this event</h2><p>{{ $event->description }}</p></section>@endif
<div class="staff-event-grid">
<section class="staff-card staff-event-section"><div class="staff-event-section-heading"><div><span class="staff-kicker">PEOPLE</span><h2>{{ $participantLabel }}</h2></div>@if($participantsAvailable)<span class="staff-event-count">{{ $participants->count() }}</span>@endif</div>
@if(!$participantsAvailable)<p class="staff-event-empty" role="status">Participant information is currently unavailable.</p>
@elseif($participants->isEmpty())<p class="staff-event-empty">No {{ strtolower($participantLabel) }} are available for this event.</p>
@else<ul class="staff-event-list">@foreach($participants as $participant)<li><span class="staff-event-code">{{ $participant->entry_code }}</span><strong>{{ $participant->first_name }} {{ $participant->last_name }}</strong></li>@endforeach</ul>@endif</section>
<section class="staff-card staff-event-section"><div class="staff-event-section-heading"><div><span class="staff-kicker">OFFICIAL OUTCOME</span><h2>Final results</h2></div>@if($resultsAvailable)<span class="staff-event-count">{{ $results->count() }}</span>@endif</div>
@if(!$resultsAvailable)<p class="staff-event-empty" role="status">Final results are currently unavailable.</p>
@elseif($results->isEmpty())<p class="staff-event-empty">No final results are available for this event.</p>
@else<ul class="staff-event-list">@foreach($results as $result)<li><span class="staff-event-rank">{{ $result->rank_position ?? '—' }}</span><div><strong>{{ $result->team_name ?: (trim(($result->first_name ?? '').' '.($result->last_name ?? '')) ?: $result->entry_code) }}</strong><small>Rank: {{ $result->rank_position ?? 'Not available' }} · Score: {{ $result->total_score ?? 'Not available' }}</small></div></li>@endforeach</ul>@endif</section>
<section class="staff-card staff-event-section staff-event-matches"><div class="staff-event-section-heading"><div><span class="staff-kicker">MATCHES</span><h2>Sports scoreboards</h2><p>Showing up to 100 recent matches. Refresh for updated scores.</p></div></div>
@if(!$matchesAvailable)<p class="staff-event-empty" role="status">Sports match information is currently unavailable.</p>
@elseif($matches->isEmpty())<p class="staff-event-empty">No sports matches are available for this event.</p>
@else<div class="staff-event-match-grid">@foreach($matches as $match)<article class="staff-event-match"><div class="staff-event-match-title"><strong>{{ $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport) }}</strong><span>{{ ucfirst($match->status) }}</span></div><dl><div><dt>{{ $match->team_a ?: (trim(($match->first_a ?? '').' '.($match->last_a ?? '')) ?: $match->code_a) }}</dt><dd>{{ $match->score_a ?? '—' }}</dd></div><div><dt>{{ $match->team_b ?: (trim(($match->first_b ?? '').' '.($match->last_b ?? '')) ?: $match->code_b) }}</dt><dd>{{ $match->score_b ?? '—' }}</dd></div></dl><p>Period: {{ $match->period ?? 'Not available' }}</p></article>@endforeach</div>@endif</section>
</div></div></x-staff-shell>