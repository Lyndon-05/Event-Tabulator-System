<x-staff-shell :user="$user" title="{{ $event->event_name }}" active="events">
<p><a class="staff-button staff-button-secondary" href="{{ route('staff.events.index') }}">← Back to published events</a></p>
<div class="staff-page-heading"><div><span class="staff-kicker">PUBLISHED EVENT</span><h1>{{ $event->event_name }}</h1><p>{{ $event->event_category ?: 'Category not announced' }} · {{ $event->status }} · {{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</p></div></div>
@if($event->description)<section class="staff-card"><h2>About this event</h2><p>{{ $event->description }}</p></section>@endif
<div class="staff-overview-grid">
<section class="staff-card"><h2>Participants</h2>
@if(!$participantsAvailable)<p>Participant information is currently unavailable.</p>
@forelse($participants as $participant)
<p>{{ $participant->first_name }} {{ $participant->last_name }} — {{ $participant->entry_code }}</p>
@empty<p>No participants are available for this event.</p>@endforelse @endif
</section>
<section class="staff-card"><h2>Final results</h2>
@if(!$resultsAvailable)<p>Final results are currently unavailable.</p>
@forelse($results as $result)
<p>{{ $result->team_name ?: (trim(($result->first_name ?? '').' '.($result->last_name ?? '')) ?: $result->entry_code) }} — Rank: {{ $result->rank_position ?? 'Not available' }}, Score: {{ $result->total_score ?? 'Not available' }}</p>
@empty<p>No final results are available for this event.</p>@endforelse @endif
</section>
<section class="staff-card"><h2>Sports scoreboards</h2><p>Showing up to 100 recent matches. Refresh for updated scores.</p>
@if(!$matchesAvailable)<p>Sports match information is currently unavailable.</p>
@forelse($matches as $match)
<p><strong>{{ $match->sport === 'other' && $match->sport_label ? $match->sport_label : ucfirst($match->sport) }}</strong> — {{ ucfirst($match->status) }}<br>{{ $match->team_a ?: (trim(($match->first_a ?? '').' '.($match->last_a ?? '')) ?: $match->code_a) }}: {{ $match->score_a ?? 'Not available' }} · {{ $match->team_b ?: (trim(($match->first_b ?? '').' '.($match->last_b ?? '')) ?: $match->code_b) }}: {{ $match->score_b ?? 'Not available' }}<br>Period: {{ $match->period ?? 'Not available' }}</p>
@empty<p>No sports matches are available for this event.</p>@endforelse @endif
</section>
</div>
</x-staff-shell>