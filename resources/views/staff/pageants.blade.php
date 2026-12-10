<x-staff-shell :user="$user" :title="$pageantName ?? 'Pageants'" active="pageants" :active-pageant="$activePageant">
<link rel="stylesheet" href="{{ asset('pageant-score-sheet.css') }}?v={{ filemtime(public_path('pageant-score-sheet.css')) }}">
<div class="pageant-workspace" data-pageant-draft-user="{{ $user->user_id }}">
<div class="staff-page-heading"><div><span class="staff-kicker">TABULATOR WORKSPACE</span><h1>{{ $pageantName ?? 'Pageants' }}</h1><p>Review pageant events assigned to you and their recorded results.</p></div></div>
<section class="staff-card"><p>Enter scores from your assigned judge's paper sheet for the current category. Final rankings are not calculated here.</p></section>
@foreach($panelJudges as $judge)
<section id="tabulator-judge-{{ $judge->id }}" data-save-anchor class="staff-card pageant-sheet pageant-sheet-theme-{{ \App\Support\PageantSheetTheme::safe($sheetThemes->get($judge->event_id)) }}" @if($sheetThemes->get($judge->event_id) === 'custom') style="--pageant-custom-background: url('{{ route('tabulator.pageants.sheet-background', $judge->id) }}')" @endif data-category-watch data-watch-url="{{ route('tabulator.pageants.current-category', $judge->id) }}" data-category-id="{{ $panelCategories->where('event_id', $judge->event_id)->first()->id ?? '' }}" data-category-ready="{{ in_array((int)$judge->event_id, $advancementPending, true) ? 'false' : 'true' }}"><div class="pageant-sheet-heading"><div><span class="pageant-sheet-kicker">ASSIGNED JUDGE</span><h2>{{ $judge->event_name }} — {{ $judge->label }}</h2></div></div><p class="pageant-sheet-help" data-category-watch-status role="status" aria-live="polite"></p>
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
<div class="pageant-category-heading"><div><span class="pageant-sheet-kicker">CURRENT PORTION / CATEGORY</span><h3>{{ $category->name }}</h3><span class="pageant-score-max">Maximum {{ $category->maximum_score }}</span></div></div>
<p class="pageant-sheet-help">@if(\App\Support\PageantNames::is($judge->event_name, 'mr-ms-adfc')) Enter and save scores for each division separately, then lock each saved sheet. The administrator proceeds when both divisions are complete. @else Enter a score for every candidate and save the sheet. You can edit until it is locked or the category is closed. @endif</p>
@if($sheetLocked)<p class="pageant-sheet-help" role="status"><strong>Score sheet locked.</strong> It can no longer be edited. The administrator can review the category.</p>@endif
@if($judgeCandidates->isNotEmpty())
@php
    $isMrMs = \App\Support\PageantNames::is($judge->event_name, 'mr-ms-adfc');
    $candidateGroups = $isMrMs && $divisionsAvailable ? ['Mr' => $judgeCandidates->filter(fn ($candidate) => ($divisions->get($candidate->entry_id)->division ?? null) === 'Mr'), 'Ms' => $judgeCandidates->filter(fn ($candidate) => ($divisions->get($candidate->entry_id)->division ?? null) === 'Ms')] : ['' => $judgeCandidates];
    $unassigned = $isMrMs && $divisionsAvailable ? $judgeCandidates->filter(fn ($candidate) => !in_array($divisions->get($candidate->entry_id)->division ?? null, ['Mr','Ms'], true)) : collect();
@endphp
@if($isMrMs && (!$divisionsAvailable || !$divisionLocksAvailable))<p class="pageant-sheet-help">Division scoring storage is unavailable. Contact the administrator.</p>@elseif($unassigned->isNotEmpty())<p class="pageant-sheet-help">The administrator must assign a division to every candidate before scoring.</p>@else
<div class="pageant-division-grid {{ $isMrMs ? 'pageant-division-grid-split' : '' }}">
@foreach($candidateGroups as $groupName => $groupCandidates)
@php
    $groupScores = $sheetScores->whereIn('entry_id', $groupCandidates->pluck('entry_id'));
    $groupLocked = $sheetLocked || ($groupName && $divisionLocks->where('category_id',$category->id)->where('judge_id',$judge->id)->where('division',$groupName)->isNotEmpty());
    $groupKey = $category->id.':'.$judge->id.':'.$groupName;
    $restoreGroup = old('_sheet_key') === $groupKey;
@endphp
<section class="pageant-division-group" aria-labelledby="division-heading-{{ $category->id }}-{{ $judge->id }}-{{ $groupName ?: 'all' }}"><div class="pageant-division-header"><div><span class="pageant-sheet-kicker">{{ $groupName ? 'DIVISION SCORE SHEET' : 'SCORE SHEET' }}</span><h4 id="division-heading-{{ $category->id }}-{{ $judge->id }}-{{ $groupName ?: 'all' }}">{{ $groupName ? $groupName.'. candidates' : 'Candidates' }}</h4></div><span class="pageant-division-count">{{ $groupCandidates->count() }} {{ $groupCandidates->count() === 1 ? 'candidate' : 'candidates' }}</span></div>
@if($groupLocked)<p class="pageant-sheet-help">This score sheet is locked.</p>@endif
@if($groupCandidates->isNotEmpty())<form method="POST" action="{{ route('pageant.category.score', $category->id) }}" class="pageant-sheet-form" data-pageant-score-form="{{ $category->id }}-{{ $judge->id }}-{{ $groupName }}" data-preview-title="{{ $category->name }} — {{ $judge->label }}{{ $groupName ? ' — '.$groupName.'.' : '' }}" @if($restoreGroup) data-pageant-restored @endif>@csrf<input type="hidden" name="judge_id" value="{{ $judge->id }}"><input type="hidden" name="_sheet_key" value="{{ $groupKey }}">@if($groupName)<input type="hidden" name="division" value="{{ $groupName }}">@endif<input type="hidden" name="sheet_version" value="{{ $restoreGroup ? old('sheet_version') : \App\Support\PageantScoreSheet::fingerprint($groupScores) }}"><div class="pageant-candidate-list">
@forelse($groupCandidates as $candidate)
@php
    $existingScore = $sheetScores->firstWhere('entry_id', $candidate->entry_id);
    $fieldId = 'score-'.$category->id.'-'.$judge->id.'-'.$candidate->entry_id;
@endphp
<div class="pageant-candidate-row"><div><span class="pageant-candidate-photo" aria-hidden="true"><span class="pageant-photo-placeholder">{{ mb_strtoupper(mb_substr($candidate->first_name, 0, 1)) }}</span>@if(in_array($candidate->entry_id, $photoEntryIds))<img src="{{ route('tabulator.pageants.candidate-photo', ['judge'=>$judge->id, 'entry'=>$candidate->entry_id]) }}" alt="" loading="lazy">@endif</span><span class="pageant-candidate-number">{{ $candidate->production_number ?? $candidate->entry_code }}</span><strong>{{ $candidate->display_name ?? ($candidate->first_name.' '.$candidate->last_name) }}</strong></div><label for="{{ $fieldId }}">Score <span>(0–{{ $category->maximum_score }})</span><input id="{{ $fieldId }}" type="number" name="scores[{{ $candidate->entry_id }}]" value="{{ $restoreGroup ? old('scores.'.$candidate->entry_id) : ($existingScore->score ?? '') }}" min="0" max="{{ $category->maximum_score }}" step="0.01" inputmode="decimal" required @disabled($groupLocked) @error('scores.'.$candidate->entry_id) aria-invalid="true" @enderror></label></div>
@empty<p class="pageant-sheet-help">No candidates in this division.</p>@endforelse
</div>@if(!$groupLocked)<div class="pageant-sheet-actions"><p>Review the scores before saving.</p><button type="submit">{{ $groupName ? 'Preview '.$groupName.'. scores' : 'Preview scores' }}</button></div>@endif</form>
@if(!$groupLocked && $sheetLocksAvailable && $groupScores->count() === $groupCandidates->count())<form method="POST" action="{{ route('pageant.category.lock-sheet', $category->id) }}" class="pageant-sheet-lock" data-pageant-lock-form="{{ $category->id }}-{{ $judge->id }}-{{ $groupName }}" data-confirm-message="Lock this saved score sheet? It cannot be edited afterward.">@csrf<input type="hidden" name="judge_id" value="{{ $judge->id }}">@if($groupName)<input type="hidden" name="division" value="{{ $groupName }}">@endif<input type="hidden" name="sheet_version" value="{{ \App\Support\PageantScoreSheet::fingerprint($groupScores) }}"><button type="submit">Lock {{ $groupName ? $groupName.'. ' : '' }}saved scores</button><p data-pageant-lock-help>Save changes first.</p></form>@endif
@else<p class="pageant-sheet-help">No candidates in this division.</p>@endif</section>@endforeach</div> @endif
@else<p class="pageant-sheet-help">{{ in_array((int)$judge->event_id, $advancementPending, true) ? 'Waiting for the administrator to confirm Top 6 before Final Q&A.' : 'No registered student candidates.' }}</p>@endif
@else<p class="pageant-sheet-help">No category has been configured for this event yet. Ask the administrator to complete setup.</p>@endif</section>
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
<script defer src="{{ asset('pageant-sheet-drafts.js') }}?v={{ filemtime(public_path('pageant-sheet-drafts.js')) }}"></script>
<script defer src="{{ asset('pageant-sheet-guard.js') }}?v={{ filemtime(public_path('pageant-sheet-guard.js')) }}"></script>
<script defer src="{{ asset('pageant-category-watch.js') }}?v={{ filemtime(public_path('pageant-category-watch.js')) }}"></script>
</x-staff-shell>