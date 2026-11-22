<x-layout title="Pageants" subtitle="Manage pageant judges, tabulators and category scoring.">
<link rel="stylesheet" href="{{ asset('pageant-panel.css') }}?v={{ filemtime(public_path('pageant-panel.css')) }}">
<div class="pageant-admin">
<nav aria-label="Choose a pageant" class="workspace-actions-buttons">@foreach($names as $key => $label)<a class="{{ $selected === $key ? 'btn-primary' : 'btn-secondary' }}" href="{{ route('admin.pageant-panel.index', ['pageant'=>$key]) }}" @if($selected === $key) aria-current="page" @endif>{{ $label }}</a>@endforeach</nav>
@if($editions->count() > 1)<form method="GET" action="{{ route('admin.pageant-panel.index') }}" class="pageant-edition-picker"><input type="hidden" name="pageant" value="{{ $selected }}"><label>Choose an event edition<select name="event" required><option value="">Select an edition</option>@foreach($editions as $option)<option value="{{ $option->event_id }}" @selected($edition && $edition->event_id == $option->event_id)>{{ $option->event_name }} · {{ $option->event_date ?: 'Date not announced' }} · #{{ $option->event_id }}</option>@endforeach</select></label><button type="submit" class="btn-secondary">Open edition</button></form>@endif
@if($editions->isEmpty())<div class="notice">No matching {{ $names[$selected] }} event exists. Create it in Event Management and use the Pageant category.</div>@elseif(!$edition)<div class="notice">Choose an edition to manage its judges and scores.</div>@endif
<div class="notice"><p>Judges do not need accounts. Each judge has one primary tabulator and one backup. Categories are scored in order; scores are not final results.</p></div>
<x-card title="Add judge">
@if($events->count() === 1)
<form method="POST" action="{{ route('admin.pageant-panel.store', ['pageant'=>$selected]) }}" class="form-grid">@csrf
<label>Pageant<input type="text" value="{{ $events->first()->event_name }}" readonly aria-readonly="true"><input type="hidden" name="event_id" value="{{ $events->first()->event_id }}"></label>
<label>Judge label<input name="label" maxlength="100" placeholder="Judge 1" required></label>
<label>Primary tabulator<select name="primary_user_id" required><option value="">Choose tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<label>Backup tabulator<select name="backup_user_id" required><option value="">Choose tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<button class="btn-primary" type="submit">Add judge</button></form>
@else<p class="pageant-help">Select an event edition before adding judges.</p>@endif
</x-card>
<x-card title="Pageant panel">
<p class="pageant-help">Select a judge to manage their label or tabulator assignment.</p>
<div class="pageant-judge-list">
@forelse($judges as $judge)<details id="pageant-judge-{{ $judge->id }}" data-save-anchor class="pageant-judge">
<summary class="pageant-judge-summary"><span class="pageant-judge-identity"><strong>{{ $judge->label }}</strong><span>{{ $judge->event_name }}</span></span><span class="pageant-judge-assignments"><span>Primary: {{ $judge->primary_name }}</span><span>Backup: {{ $judge->backup_name }}@if($judge->active_user_id != $judge->primary_user_id) <strong>(active)</strong>@endif</span></span><span class="pageant-judge-toggle">Manage <span aria-hidden="true">▾</span></span></summary>
<div class="pageant-judge-actions">
<form method="POST" action="{{ route('admin.pageant-panel.update', $judge->id) }}">@csrf @method('PUT')<label>Judge label <input name="label" value="{{ $judge->label }}" maxlength="100" required></label><button class="btn-secondary" type="submit">Save label</button></form>
@if($judge->active_user_id == $judge->primary_user_id)<form method="POST" action="{{ route('admin.pageant-panel.activate', $judge->id) }}" data-confirm-message="Activate the backup for the remainder of the pageant?">@csrf<label>Emergency reason <input name="reason" required maxlength="1000"></label><button class="btn-secondary" type="submit">Activate backup</button></form>@else<p>Backup active for the remainder of the pageant.</p>@endif
<form method="POST" action="{{ route('admin.pageant-panel.destroy', $judge->id) }}" data-confirm-message="Remove this judge from the panel?">@csrf @method('DELETE')<button class="btn-secondary" type="submit">Remove judge</button></form></div></details>
@empty<p>No pageant judges have been added.</p>@endforelse
</div>
</x-card>
<x-card title="Pageant categories and scores">
@foreach($events as $event)
<section id="pageant-event-{{ $event->event_id }}" data-save-anchor class="record-card pageant-event-review"><div class="pageant-review-heading"><div><span class="pageant-review-kicker">PAGEANT</span><h3>{{ $event->event_name }}</h3><p>Review saved category scores and individual judge records.</p></div><a class="btn-secondary pageant-report-link" href="{{ route('admin.pageant.report', $event->event_id) }}">Printable score report <span aria-hidden="true">↗</span></a></div>
@if($selected === 'mr-ms-adfc' && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->exists())<p><a class="btn-secondary" href="{{ route('admin.pageant.top-six.report', $event->event_id) }}">Print Top 6 announcement sheets <span aria-hidden="true">↗</span></a></p>@endif
@if($selected === 'mr-ms-adfc')<p><a class="btn-secondary" href="{{ route('admin.pageant.top-six.preview', $event->event_id) }}">Preview sample Top 6 print layout <span aria-hidden="true">↗</span></a></p>@endif
@if($selected === 'mr-ms-adfc')
@php $divisionCandidates = $candidates->where('event_id', $event->event_id); @endphp
@if(!$divisionsAvailable)<div class="notice">Candidate division storage is unavailable. The administrator must provision the division table.</div>
@elseif($divisionCandidates->isNotEmpty())<details class="pageant-divisions"><summary>Assign Mr. and Ms. divisions</summary><p>Assign every candidate explicitly. Existing scores remain unchanged.</p><form method="POST" action="{{ route('admin.pageant.divisions.store', $event->event_id) }}">@csrf @foreach($divisionCandidates as $candidate)<label>{{ $candidate->entry_code }} — {{ $candidate->first_name }} {{ $candidate->last_name }}<select name="divisions[{{ $candidate->entry_id }}]" required><option value="">Choose division</option>@foreach(['Mr','Ms'] as $division)<option value="{{ $division }}" @selected(($divisions->get($candidate->entry_id)->division ?? '') === $division)>{{ $division }}.</option>@endforeach</select></label>@endforeach<button class="btn-primary" type="submit">Save divisions</button></form></details>@endif
@if($profilesAvailable && $divisionCandidates->isNotEmpty())<details class="pageant-divisions"><summary>Candidate production numbers and display names</summary><p>Assign divisions first. Numbers may be shared between Mr. and Ms., but not within the same division. Details cannot be changed after scoring begins.</p>@foreach($divisionCandidates as $candidate)@php $profile = $profiles->get($candidate->entry_id); @endphp<form method="POST" action="{{ route('admin.pageant-candidate.profile',$candidate->entry_id) }}">@csrf @method('PUT')<strong>{{ $candidate->first_name }} {{ $candidate->last_name }} · {{ $divisions->get($candidate->entry_id)->division ?? 'Division not assigned' }}</strong><label>Production number<input type="number" name="production_number" min="1" max="4294967295" required value="{{ $profile->production_number ?? '' }}"></label><label>Display name<input name="display_name" maxlength="150" required value="{{ $profile->display_name ?? '' }}" placeholder="Ms. Engineering"></label><button class="btn-secondary" type="submit">Save candidate</button></form>@endforeach</details>@elseif(!$profilesAvailable)<p class="pageant-help">Candidate profile storage is unavailable. Contact the administrator.</p>@endif
@endif
@php
    $eventCategories = $categories->where('event_id', $event->event_id);
@endphp
@if($eventCategories->isEmpty())
<form method="POST" action="{{ route('admin.pageant.categories.setup', $event->event_id) }}" data-confirm-message="Create categories from the current criteria? The copied settings cannot be changed here afterward.">@csrf<p>Set up the criteria for this pageant first. Each criterion becomes a category using its saved name, maximum score, order and weight. Weights must total 100%.</p><a class="btn-secondary" href="{{ route('page','criteria') }}">Manage criteria</a><button class="btn-primary" type="submit">Create categories from criteria</button></form>
@else
@php
    $currentCategory = $eventCategories->whereNull('closed_at')->first();
@endphp
@if($eventCategories->whereNotNull('closed_at')->isNotEmpty())<div class="pageant-saved-summaries"><div class="pageant-review-section-heading"><div><span class="pageant-review-kicker">SAVED CATEGORIES</span><h4>Review average scores</h4><p>Open a category to review its recorded judge averages.</p></div><span class="pageant-review-count">{{ $eventCategories->whereNotNull('closed_at')->count() }} saved</span></div><div class="pageant-review-links">@foreach($eventCategories->whereNotNull('closed_at') as $savedCategory)<a href="{{ route('admin.pageant.categories.summary', $savedCategory->id) }}"><span><strong>{{ $savedCategory->name }}</strong><small>View category averages</small></span><span aria-hidden="true">→</span></a>@endforeach</div></div>@endif
@if($currentCategory)
@if($selected === 'mr-ms-adfc' && \App\Support\PageantAdvancement::finalCategory($currentCategory))<div class="notice"><strong>Top 6 checkpoint</strong><p>Confirm five score-based candidates and one People’s Choice per division before Final Q&amp;A. Final scores start from zero.</p><a class="btn-secondary" href="{{ route('admin.pageant.top-six',$event->event_id) }}">Review Top 6 advancement</a></div>@endif
@php
    $eventJudges = $judges->where('event_id', $event->event_id);
    $eventCandidates = $scoringCandidates->where('event_id', $event->event_id);
    $categoryScores = $scores->where('category_id', $currentCategory->id);
@endphp
<p class="pageant-help">Maximum score: {{ $currentCategory->maximum_score }}. Scores update automatically when submitted. Every active judge must score every registered student candidate before saving.</p>
@if($advancementNotice)<p class="pageant-help" role="status">{{ $advancementNotice }}</p>@endif
<p class="pageant-help" role="status" aria-live="polite" data-score-status>Automatic updates require JavaScript. Refresh to see new scores.</p>
<section class="pageant-progress" aria-label="Judge score sheet progress"><div class="pageant-progress-heading"><div><strong>Judge score sheets</strong><p>Progress reflects the scores shown below. The server checks completeness again when saving.</p></div></div><ul>@forelse($eventJudges as $judge)@php $submittedCount = $categoryScores->where('judge_id', $judge->id)->whereIn('entry_id', $eventCandidates->pluck('entry_id'))->count(); $sheetLocked = $sheetLocks->where('category_id', $currentCategory->id)->where('judge_id', $judge->id)->isNotEmpty(); @endphp<li data-progress-judge="{{ $judge->id }}"><strong>{{ $judge->label }}</strong><span data-progress-count>{{ $submittedCount }} / {{ $eventCandidates->count() }} scores</span><span class="pageant-progress-state" data-progress-state>{{ $eventCandidates->isNotEmpty() && $submittedCount === $eventCandidates->count() ? 'Complete' : 'Incomplete' }}</span><span data-lock-state @if($sheetLocksAvailable) data-locked="{{ $sheetLocked ? 'true' : 'false' }}" @endif>{{ !$sheetLocksAvailable ? 'Lock status unavailable' : ($sheetLocked ? 'Sheet locked' : 'Sheet not locked') }}</span>@if($sheetLocked && $sheetUnlocksAvailable)<details><summary>Unlock for correction</summary><form method="POST" action="{{ route('admin.pageant.categories.unlock-sheet', $currentCategory->id) }}" data-confirm-message="Unlock this score sheet for correction?">@csrf<input type="hidden" name="judge_id" value="{{ $judge->id }}"><label>Reason<input name="reason" required maxlength="1000"></label><button class="btn-secondary" type="submit">Unlock sheet</button></form></details>@endif</li>@empty<li>No judges assigned.</li>@endforelse</ul></section>
@if($selected === 'mr-ms-adfc' && $divisionLocksAvailable)<div class="pageant-progress"><strong>Division sheet locks</strong><p>Reload to see newly locked sheets. Each division can be unlocked separately.</p>@forelse($divisionLocks->where('category_id',$currentCategory->id) as $divisionLock)@php $lockedJudge = $eventJudges->firstWhere('id',$divisionLock->judge_id); @endphp @if($lockedJudge)<details><summary>{{ $lockedJudge->label }} · {{ $divisionLock->division }}. sheet locked</summary><form method="POST" action="{{ route('admin.pageant.categories.unlock-sheet',$currentCategory->id) }}" data-confirm-message="Unlock this division sheet for correction?">@csrf<input type="hidden" name="judge_id" value="{{ $lockedJudge->id }}"><input type="hidden" name="division" value="{{ $divisionLock->division }}"><label>Reason<input name="reason" required maxlength="1000"></label><button class="btn-secondary" type="submit">Unlock {{ $divisionLock->division }}. sheet</button></form></details>@endif @empty<p>No division sheets are locked.</p>@endforelse</div>@endif
<p class="pageant-help" id="pageant-scroll-help-{{ $currentCategory->id }}">Scroll horizontally to see all judge scores. Use the arrow keys when the table is focused.</p>
@php
    $divisionGroups = $selected === 'mr-ms-adfc' && $divisionsAvailable ? ['Mr.' => $eventCandidates->filter(fn ($candidate) => ($divisions->get($candidate->entry_id)->division ?? null) === 'Mr'), 'Ms.' => $eventCandidates->filter(fn ($candidate) => ($divisions->get($candidate->entry_id)->division ?? null) === 'Ms'), 'Not assigned' => $eventCandidates->filter(fn ($candidate) => !in_array($divisions->get($candidate->entry_id)->division ?? null, ['Mr','Ms'], true))] : ['Candidates' => $eventCandidates];
@endphp
<div class="pageant-live-container" data-live-score-table data-live-url="{{ route('admin.pageant.categories.live-scores', $currentCategory->id) }}" data-candidate-ids="{{ $eventCandidates->pluck('entry_id')->implode(',') }}" data-judge-ids="{{ $eventJudges->pluck('id')->implode(',') }}" @if($selected === 'mr-ms-adfc' && $divisionsAvailable) data-division-assignments="{{ json_encode($eventCandidates->filter(fn ($candidate) => $divisions->has($candidate->entry_id))->map(fn ($candidate) => $candidate->entry_id.':'.$divisions->get($candidate->entry_id)->division)->values()->all()) }}" @endif>
@foreach($divisionGroups as $divisionLabel => $divisionCandidates)
@if($divisionLabel !== 'Not assigned' || $divisionCandidates->isNotEmpty())
<div class="pageant-table-wrap" role="region" aria-label="{{ $currentCategory->name }} {{ $divisionLabel }} scores" aria-describedby="pageant-scroll-help-{{ $currentCategory->id }}" tabindex="0">
<table class="pageant-score-table">
<caption>{{ $currentCategory->name }}@if($selected === 'mr-ms-adfc' && $divisionsAvailable) — {{ $divisionLabel }}@endif</caption>
<thead><tr><th scope="col">Production number <small>(entry code)</small></th><th scope="col">Candidate name</th>@foreach($eventJudges as $judge)<th scope="col" class="pageant-judge-score">{{ $judge->label }} score</th>@endforeach</tr></thead>
<tbody>
@forelse($divisionCandidates as $candidate)
<tr><td>{{ $profiles->get($candidate->entry_id)->production_number ?? $candidate->entry_code }}</td><th scope="row">{{ $profiles->get($candidate->entry_id)->display_name ?? ($candidate->first_name.' '.$candidate->last_name) }}</th>
@foreach($eventJudges as $judge)
@php
    $score = $categoryScores->where('entry_id', $candidate->entry_id)->where('judge_id', $judge->id)->first();
@endphp
<td class="pageant-judge-score" data-score-entry="{{ $candidate->entry_id }}" data-score-judge="{{ $judge->id }}">{{ $score ? $score->score : 'Not submitted' }}</td>
@endforeach
</tr>
@empty
<tr><td colspan="{{ 2 + $eventJudges->count() }}">No registered student candidates.</td></tr>
@endforelse
</tbody>
</table></div>@endif @endforeach</div>
@if($eventJudges->isEmpty())<p class="pageant-help">Add a judge before recording scores.</p>@endif
<form method="POST" action="{{ route('admin.pageant.categories.close', $currentCategory->id) }}" data-category-close data-confirm-message="Save this category and proceed? Scores cannot be edited afterward.">@csrf<button class="btn-primary" type="submit">Save category and proceed</button></form>
@else<div class="pageant-review-complete"><strong>All categories saved</strong>@if($selected === 'mr-ms-adfc' && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->exists())<p>Final Q&amp;A started from zero. Preliminary totals do not carry over.</p><a href="{{ route('admin.pageant.final-review', $event->event_id) }}">Review provisional final standings →</a>@else<p>Review weighted totals if the categories were created from weighted criteria and have roster snapshots. Older categories may require migration review.</p><a href="{{ route('admin.pageant.weighted-totals', $event->event_id) }}">Review weighted totals →</a>@endif</div>@endif
@endif</section>@endforeach
</x-card></div><script defer src="{{ asset('pageant-live-scores.js') }}?v={{ filemtime(public_path('pageant-live-scores.js')) }}"></script></x-layout>