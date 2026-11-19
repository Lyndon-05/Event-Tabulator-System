<div class="notice"><strong>Who can see scores?</strong><p>Everyone can see saved scores for published events. Check each update before saving. Winners and standings are not calculated from these scores.</p></div>
@if($staffUser->role !== 'Administrator' && session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if($staffUser->role !== 'Administrator' && $errors->any())<div class="feedback error" role="alert"><strong>Could not save your changes.</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul><p>Review the form and try again. If a match was updated elsewhere, reload it before resubmitting.</p></div>@endif
<section class="panel tabulator-create-panel" aria-labelledby="create-heading"><span class="tabulator-section-kicker">MATCH SETUP</span><h2 id="create-heading">Create a match</h2><p class="muted">Choose a Sports-category event and two entries from that event. All fields marked required must be completed.</p>
<form method="POST" action="{{ route('sports.store', $sportFilter ? ['sport' => $sportFilter] : []) }}" class="form-grid sports-create-form" data-sports-create data-confirm-message="Create this match? Its details may be visible to everyone if the event is published.">@csrf
<label>Event <span>(required)</span><select name="event_id" required><option value="">Select an event</option>@foreach($events as $event)<option value="{{ $event->event_id }}" @selected(old('event_id') == $event->event_id)>{{ $event->event_name }}</option>@endforeach</select></label>
@if($sportFilter)
<div class="tabulator-sport-field"><strong>Sport</strong><p>{{ $sportFilter === 'other' ? 'Other sports' : ucfirst($sportFilter) }}</p><input type="hidden" name="sport" value="{{ $sportFilter }}"></div>
@else
<label>Sport <span>(required)</span><select name="sport" required>@foreach(['basketball' => 'Basketball', 'volleyball' => 'Volleyball', 'other' => 'Other'] as $value => $label)<option value="{{ $value }}" @selected(old('sport') === $value)>{{ $label }}</option>@endforeach</select></label>
@endif
@foreach(['a' => 'A', 'b' => 'B'] as $side => $label)
<label>Entry {{ $label }} <span>(required)</span><select name="entry_{{ $side }}_id" required aria-describedby="sports-entry-help"><option value="">Select entry {{ $label }}</option>@foreach($entries->where('status', 'Registered') as $entry)<option value="{{ $entry->entry_id }}" data-event-id="{{ $entry->event_id }}" @selected(old('entry_'.$side.'_id') == $entry->entry_id)>{{ $entry->team_name ?: (trim(($entry->first_name ?? '').' '.($entry->last_name ?? '')) ?: $entry->entry_code) }} — {{ $events->firstWhere('event_id', $entry->event_id)->event_name ?? ('Event #'.$entry->event_id) }}</option>@endforeach</select></label>
@endforeach
<p id="sports-entry-help" class="muted" data-entry-help aria-live="polite">Choose an event to see its registered entries.</p>
@if(!$sportFilter || $sportFilter === 'other')<label>Sport name <span>(required if you choose Other)</span><input name="sport_label" value="{{ old('sport_label') }}" maxlength="100" @required($sportFilter === 'other')></label>@endif
<p class="muted">New matches start as Ongoing. Saving the scoreboard completes and locks the match.</p>
<div class="form-actions"><button type="submit">Create match</button></div></form></section>
<section aria-labelledby="matches-heading"><div class="section-heading"><span class="tabulator-section-kicker">SCOREBOARD</span><h2 id="matches-heading">Matches</h2><p class="muted">Save updates individually. Reload if another staff member has changed a match.</p></div><div class="match-list">
@forelse($matches as $match)
@php
$event = collect($events)->firstWhere('event_id', $match->event_id);
$entryA = collect($entries)->firstWhere('entry_id', $match->entry_a_id);
$entryB = collect($entries)->firstWhere('entry_id', $match->entry_b_id);
$nameA = $entryA->team_name ?? (trim(($entryA->first_name ?? '').' '.($entryA->last_name ?? '')) ?: ($entryA->entry_code ?? ('Entry #'.$match->entry_a_id)));
$nameB = $entryB->team_name ?? (trim(($entryB->first_name ?? '').' '.($entryB->last_name ?? '')) ?: ($entryB->entry_code ?? ('Entry #'.$match->entry_b_id)));
$inactiveEntries = collect([$entryA, $entryB])->filter(fn ($entry) => ! $entry || $entry->status !== 'Registered');
@endphp
<article class="panel match-card"><div class="match-heading"><div><p class="eyebrow">{{ $event->event_name ?? ('Event #'.$match->event_id) }} · {{ $match->sport }}</p><h3>{{ $entryA->entry_name ?? $entryA->team_name ?? $entryA->entry_code ?? ('Entry #'.$match->entry_a_id) }} <span class="muted">vs</span> {{ $entryB->entry_name ?? $entryB->team_name ?? $entryB->entry_code ?? ('Entry #'.$match->entry_b_id) }}</h3></div>@if($match->sport !== 'volleyball')<span class="status">{{ $match->status }}</span>@endif</div>
@if($inactiveEntries->isNotEmpty() && $match->status !== 'completed')<div class="feedback error" role="alert"><strong>This match cannot be updated.</strong> Both entries must be registered. @foreach(['A' => $entryA, 'B' => $entryB] as $side => $entry)@if(!$entry || $entry->status !== 'Registered') Entry {{ $side }}: {{ $entry->entry_code ?? ('Entry #'.($side === 'A' ? $match->entry_a_id : $match->entry_b_id)) }} ({{ $entry->status ?? 'Unavailable' }}). @endif @endforeach</div>@endif
@if($match->status !== 'completed')<form method="POST" action="{{ route('sports.update', $match->match_id) }}" class="match-update" data-confirm-message="Save the scores and complete this match? Completed matches cannot be edited. Scores may be public if the event is published.">@csrf @method('PUT')<input type="hidden" name="version" value="{{ $match->version }}"><input type="hidden" name="event_id" value="{{ $match->event_id }}"><input type="hidden" name="entry_a_id" value="{{ $match->entry_a_id }}"><input type="hidden" name="entry_b_id" value="{{ $match->entry_b_id }}"><input type="hidden" name="sport" value="{{ $match->sport }}"><input type="hidden" name="sport_label" value="{{ $match->sport_label }}">@endif
@if($match->sport === 'volleyball')
@include('sports.volleyball-scoreboard')
@elseif($match->sport === 'basketball')
<div class="saved-scoreboard basketball-board" aria-label="Basketball scoreboard for match {{ $match->match_id }}">
<div class="basketball-board-header"><span>BASKETBALL SCOREBOARD</span><strong>Match #{{ $match->match_id }}</strong></div>
<div class="saved-scoreboard-teams">
@foreach(['a' => $nameA, 'b' => $nameB] as $side => $name)
<div class="saved-scoreboard-team {{ $side === 'b' ? 'saved-scoreboard-team-b' : '' }}"><div><span>Entry {{ strtoupper($side) }}</span><strong>{{ $name }}</strong></div>
@if($match->status === 'completed')<b aria-label="{{ ($side === 'a' ? $match->score_a : $match->score_b) === null ? 'Score not entered' : 'Score '.($side === 'a' ? $match->score_a : $match->score_b) }}">{{ ($side === 'a' ? $match->score_a : $match->score_b) ?? '—' }}</b>
@else <div class="basketball-score-control"><label class="basketball-input-label" for="basketball-score-{{ $match->match_id }}-{{ $side }}">Score</label><input id="basketball-score-{{ $match->match_id }}-{{ $side }}" class="main-score-input" type="number" name="score_{{ $side }}" aria-label="Score for {{ $name }}" min="0" max="4294967295" step="1" inputmode="numeric" value="{{ $side === 'a' ? $match->score_a : $match->score_b }}" placeholder="—" @disabled($inactiveEntries->isNotEmpty())></div>@endif
</div>@endforeach
</div>
<div class="saved-scoreboard-details" data-local-clocks>
<div class="basketball-period"><span>Period</span>@if($match->status === 'completed')<strong>{{ $match->period ?: 'Not specified' }}</strong>@else<label class="scoreboard-period-label" for="period-{{ $match->match_id }}">Select period</label><select id="period-{{ $match->match_id }}" name="period" @disabled($inactiveEntries->isNotEmpty())><option value="">Not specified</option>@if($match->period && !in_array($match->period, ['1st','2nd','3rd','4th','OT','All quarters'], true))<option value="{{ $match->period }}" selected>{{ $match->period }} (previously saved)</option>@endif @foreach(['1st','2nd','3rd','4th','OT','All quarters'] as $period)<option value="{{ $period }}" @selected($match->period === $period)>{{ $period }}</option>@endforeach</select>@endif</div>
<div class="basketball-clock"><span>Game clock</span>@if($match->status !== 'completed')<input class="basketball-clock-input" data-clock-input type="text" value="10:00" inputmode="numeric" aria-label="Game clock time, minutes and seconds" aria-describedby="clock-note-{{ $match->match_id }}" disabled><div class="basketball-clock-actions" data-clock-actions hidden><button type="button" data-clock-toggle aria-label="Start game clock" title="Start game clock"><span data-clock-icon aria-hidden="true">▶</span></button><button type="button" data-clock-reset aria-label="Reset game clock to 10 minutes" title="Reset game clock to 10 minutes"><span aria-hidden="true">↺</span></button></div>@else<strong>Not saved</strong>@endif</div>
<div class="basketball-clock"><span>Shot clock</span><strong data-shot-display>{{ $match->status === 'completed' ? 'Not saved' : '24' }}</strong>@if($match->status !== 'completed')<div class="basketball-clock-actions" data-clock-actions hidden><button type="button" data-shot-toggle aria-label="Start shot clock" title="Start shot clock"><span data-shot-icon aria-hidden="true">▶</span></button><button type="button" data-shot-reset aria-label="Reset shot clock to 24 seconds" title="Reset shot clock to 24 seconds"><span aria-hidden="true">↺</span></button></div>@endif</div>
@if($match->status !== 'completed')<p class="basketball-clock-note" id="clock-note-{{ $match->match_id }}">Clocks run only on this device. They are not saved or shared and reset when the page reloads.</p><span class="basketball-clock-message" data-clock-message role="status"></span>@endif
</div>
@if($match->status !== 'completed')<div class="scoreboard-save basketball-finalize"><div><strong>Ready to finish?</strong><p>Saving completes this match. Completed matches cannot be edited.</p></div><button type="submit" @disabled($inactiveEntries->isNotEmpty())>Save and complete match #{{ $match->match_id }}</button></div>@endif
</div>
@else
@include('sports.generic-scoreboard')
@endif
@if($match->status === 'completed')<div class="notice" role="status"><strong>Match completed</strong><p>This match is read-only and cannot be updated.</p></div>@else</form>@endif
</article>
@empty <div class="panel empty"><h3>No matches yet</h3><p>Create a match above when event entries are ready.</p></div> @endforelse
</div></section>
<script defer src="{{ asset('sports-entry-filter.js') }}?v={{ filemtime(public_path('sports-entry-filter.js')) }}"></script>
<script defer src="{{ asset('sports-scoreboard.js') }}?v={{ filemtime(public_path('sports-scoreboard.js')) }}"></script>
<script defer src="{{ asset('volleyball-scoreboard.js') }}?v={{ filemtime(public_path('volleyball-scoreboard.js')) }}"></script>