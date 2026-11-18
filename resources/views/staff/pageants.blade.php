<x-staff-shell :user="$user" title="Pageants" active="pageants">
<div class="staff-page-heading"><div><span class="staff-kicker">TABULATOR WORKSPACE</span><h1>Pageants</h1><p>Review pageant events assigned to you and their recorded results.</p></div></div>
<section class="staff-card"><p>Enter scores from the assigned judge's paper sheet. Only first-round entry is available; advancement and automatic rankings are not yet implemented.</p></section>
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if($errors->any())<div class="feedback error" role="alert"><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
@foreach($pairs as $pair)
<section class="staff-card"><h2>{{ $pair->event_name }} — Judge {{ $pair->judge_name }}</h2>
@php($firstRound = $rounds->where('event_id', $pair->event_id)->first())
@if($firstRound)
<h3>{{ $firstRound->name }}</h3>
@forelse($candidates->where('event_id', $pair->event_id) as $candidate)
<details><summary>{{ $candidate->entry_code }} — {{ $candidate->first_name }} {{ $candidate->last_name }}</summary>
@if($submitted->where('assignment_id', $pair->assignment_id)->where('round_id', $firstRound->id)->where('entry_id', $candidate->entry_id)->isNotEmpty())<p>Scores already recorded.</p>
@else<form method="POST" action="{{ route('pageant.scores.store', $firstRound->id) }}">@csrf<input type="hidden" name="assignment_id" value="{{ $pair->assignment_id }}"><input type="hidden" name="entry_id" value="{{ $candidate->entry_id }}">
@foreach($criteria->where('round_id', $firstRound->id) as $criterion)<label>{{ $criterion->name }} (maximum {{ $criterion->maximum_score }}) <input type="number" name="scores[{{ $criterion->id }}]" min="0" max="{{ $criterion->maximum_score }}" step="0.01" required></label>@endforeach
<div class="form-actions"><button type="submit">Record scores</button></div></form>@endif</details>
@empty<p>No registered student candidates.</p>@endforelse
@else<p>No round configured.</p>@endif</section>
@endforeach
<div class="staff-overview-grid">
@forelse($events as $event)
<section class="staff-card"><h2>{{ $event->event_name }}</h2><p>{{ $event->status }} · {{ $event->is_published ? 'Published' : 'Unpublished' }} · {{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</p>
<h3>Entries and results</h3>
@forelse($entries->where('event_id', $event->event_id) as $entry)
<p><strong>{{ $entry->team_name ?: (trim(($entry->first_name ?? '').' '.($entry->last_name ?? '')) ?: $entry->entry_code) }}</strong> — {{ $entry->entry_code }} ({{ $entry->status }})<br>@if($entry->result_status){{ $entry->result_status }} result · Score: {{ $entry->total_score ?? 'Not available' }} · Rank: {{ $entry->rank_position ?? 'Not available' }}@else No recorded result @endif</p>
@empty<p>No entries are registered for this event.</p>@endforelse
</section>
@empty<div class="staff-card">No pageant events are assigned to you.</div>@endforelse
</div>
</x-staff-shell>