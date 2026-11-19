<x-staff-shell :user="$user" :title="$pageantName ?? 'Pageants'" active="pageants" :active-pageant="$activePageant">
<link rel="stylesheet" href="{{ asset('pageant-score-sheet.css') }}?v={{ filemtime(public_path('pageant-score-sheet.css')) }}">
<div class="pageant-workspace">
<div class="staff-page-heading"><div><span class="staff-kicker">TABULATOR WORKSPACE</span><h1>{{ $pageantName ?? 'Pageants' }}</h1><p>Review pageant events assigned to you and their recorded results.</p></div></div>
<section class="staff-card"><p>Enter scores from your assigned judge's paper sheet for the current category. Final rankings are not calculated here.</p></section>
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if($errors->any())<div class="feedback error" role="alert"><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
@foreach($panelJudges as $judge)
<section class="staff-card pageant-sheet"><div class="pageant-sheet-heading"><div><span class="pageant-sheet-kicker">ASSIGNED JUDGE</span><h2>{{ $judge->event_name }} — {{ $judge->label }}</h2></div></div>
@php
    $category = $panelCategories->where('event_id', $judge->event_id)->first();
    $judgeCandidates = $panelCandidates->where('event_id', $judge->event_id);
@endphp
@if($category)
@php
    $sheetScores = $panelScores->where('category_id', $category->id)->where('judge_id', $judge->id);
    $restoreSheet = old('_sheet_key') === $category->id.':'.$judge->id;
    $sheetLocked = $sheetLocks->where('category_id', $category->id)->where('judge_id', $judge->id)->isNotEmpty();
@endphp
<div class="pageant-category-heading"><div><span class="pageant-sheet-kicker">CURRENT CATEGORY</span><h3>{{ $category->name }}</h3></div><span class="pageant-score-max">Maximum {{ $category->maximum_score }}</span></div>
<p class="pageant-sheet-help">Enter a score for every candidate, then submit. You can edit and resubmit until you lock the sheet or the administrator closes the category.</p>
@if($sheetLocked)<p class="pageant-sheet-help" role="status"><strong>Score sheet locked.</strong> It can no longer be edited. The administrator can review the category.</p>@endif
@if($judgeCandidates->isNotEmpty())
<form method="POST" action="{{ route('pageant.category.score', $category->id) }}" class="pageant-sheet-form" data-pageant-score-form="{{ $category->id }}-{{ $judge->id }}" data-confirm-message="Submit all candidate scores for this judge?">@csrf
<input type="hidden" name="judge_id" value="{{ $judge->id }}"><input type="hidden" name="_sheet_key" value="{{ $category->id }}:{{ $judge->id }}"><input type="hidden" name="sheet_version" value="{{ $restoreSheet ? old('sheet_version') : \App\Support\PageantScoreSheet::fingerprint($sheetScores) }}">
<div class="pageant-candidate-list">
@foreach($judgeCandidates as $candidate)
@php
    $existingScore = $sheetScores->firstWhere('entry_id', $candidate->entry_id);
    $fieldId = 'score-'.$category->id.'-'.$judge->id.'-'.$candidate->entry_id;
@endphp
<div class="pageant-candidate-row"><div><span class="pageant-candidate-number">{{ $candidate->entry_code }}</span><strong>{{ $candidate->first_name }} {{ $candidate->last_name }}</strong></div><label for="{{ $fieldId }}">Score <span>(0–{{ $category->maximum_score }})</span><input id="{{ $fieldId }}" type="number" name="scores[{{ $candidate->entry_id }}]" value="{{ $restoreSheet ? old('scores.'.$candidate->entry_id) : ($existingScore->score ?? '') }}" min="0" max="{{ $category->maximum_score }}" step="0.01" inputmode="decimal" required @disabled($sheetLocked) @error('scores.'.$candidate->entry_id) aria-invalid="true" @enderror></label></div>
@endforeach
</div>@if(!$sheetLocked)<div class="pageant-sheet-actions"><p>Check the scores against the judge’s paper before submitting.</p><button type="submit">{{ $sheetScores->isEmpty() ? 'Submit all scores' : 'Save all scores' }}</button></div>@endif</form>
@if(!$sheetLocked && $sheetLocksAvailable && $sheetScores->count() === $judgeCandidates->count())<form method="POST" action="{{ route('pageant.category.lock-sheet', $category->id) }}" class="pageant-sheet-lock" data-pageant-lock-form="{{ $category->id }}-{{ $judge->id }}" data-confirm-message="Lock the saved score sheet? It cannot be edited afterward.">@csrf<input type="hidden" name="judge_id" value="{{ $judge->id }}"><input type="hidden" name="sheet_version" value="{{ \App\Support\PageantScoreSheet::fingerprint($sheetScores) }}"><button type="submit">Lock saved score sheet</button><p data-pageant-lock-help>Save changes first. Locking applies to the scores currently saved, not unsaved edits above.</p></form>@elseif(!$sheetLocked && !$sheetLocksAvailable)<p class="pageant-sheet-help">Score-sheet locking is unavailable until the administrator provisions the required table.</p>@endif
@else<p class="pageant-sheet-help">No registered student candidates.</p>@endif
@else<p class="pageant-sheet-help">No open category. Ask the administrator to configure categories or confirm that all are complete.</p>@endif</section>
@endforeach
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
@empty @if($panelJudges->isEmpty() && $pairs->isEmpty())<div class="staff-card">No {{ $pageantName ?? 'pageant' }} events or judge assignments are assigned to you.</div>@endif @endforelse
</div>
</div>
<script defer src="{{ asset('pageant-sheet-guard.js') }}?v={{ filemtime(public_path('pageant-sheet-guard.js')) }}"></script>
</x-staff-shell>