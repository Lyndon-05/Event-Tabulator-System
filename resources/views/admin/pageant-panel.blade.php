<x-layout title="Judging & Assignments" subtitle="Manage pageant judges and their primary and backup tabulators.">
<link rel="stylesheet" href="{{ asset('pageant-panel.css') }}?v={{ filemtime(public_path('pageant-panel.css')) }}">
<div class="pageant-admin">
@include('admin.assignment-sections', ['section' => 'pageant'])
<div class="notice"><p>Judges do not need accounts. Each judge has one primary tabulator and one backup. Categories are scored in order; scores are not final results.</p></div>
<x-card title="Add judge">
<form method="POST" action="{{ route('admin.pageant-panel.store') }}" class="form-grid">@csrf
<label>Pageant<select name="event_id" required><option value="">Choose pageant</option>@foreach($events as $event)<option value="{{ $event->event_id }}">{{ $event->event_name }}</option>@endforeach</select></label>
<label>Judge label<input name="label" maxlength="100" placeholder="Judge 1" required></label>
<label>Primary tabulator<select name="primary_user_id" required><option value="">Choose tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<label>Backup tabulator<select name="backup_user_id" required><option value="">Choose tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<button class="btn-primary" type="submit">Add judge</button></form></x-card>
<x-card title="Pageant panel">
<p class="pageant-help">Select a judge to manage their label or tabulator assignment.</p>
<div class="pageant-judge-list">
@forelse($judges as $judge)<details class="pageant-judge">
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
<section class="record-card"><h3>{{ $event->event_name }}</h3>
@php
    $eventCategories = $categories->where('event_id', $event->event_id);
@endphp
@if($eventCategories->isEmpty())
<form method="POST" action="{{ route('admin.pageant.categories.setup', $event->event_id) }}">@csrf<p>Set the maximum score for each category. These cannot be changed after setup.</p>
@foreach(['Best in Swimsuit', 'Best in School Uniform', 'Best in Talent', 'Best in Evening Gown'] as $name)<label>{{ $name }} maximum <input type="number" name="maximums[]" min="0.01" max="99999.99" step="0.01" required></label>@endforeach
<button class="btn-primary" type="submit">Set up categories</button></form>
@else
@php
    $currentCategory = $eventCategories->whereNull('closed_at')->first();
@endphp
@if($currentCategory)
@php
    $eventJudges = $judges->where('event_id', $event->event_id);
    $eventCandidates = $candidates->where('event_id', $event->event_id);
    $categoryScores = $scores->where('category_id', $currentCategory->id);
@endphp
<p class="pageant-help">Maximum score: {{ $currentCategory->maximum_score }}. Scores update automatically when submitted. Every active judge must score every registered student candidate before saving.</p>
<p class="pageant-help" role="status" aria-live="polite" data-score-status>Automatic updates require JavaScript. Refresh to see new scores.</p>
<p class="pageant-help" id="pageant-scroll-help-{{ $currentCategory->id }}">Scroll horizontally to see all judge scores. Use the arrow keys when the table is focused.</p>
<div class="pageant-table-wrap" role="region" aria-label="{{ $currentCategory->name }} scores" aria-describedby="pageant-scroll-help-{{ $currentCategory->id }}" tabindex="0" data-live-score-table data-live-url="{{ route('admin.pageant.categories.live-scores', $currentCategory->id) }}">
<table class="pageant-score-table">
<caption>{{ $currentCategory->name }}</caption>
<thead><tr><th scope="col">Production number <small>(entry code)</small></th><th scope="col">Candidate name</th>@foreach($eventJudges as $judge)<th scope="col" class="pageant-judge-score">{{ $judge->label }} score</th>@endforeach</tr></thead>
<tbody>
@forelse($eventCandidates as $candidate)
<tr><td>{{ $candidate->entry_code }}</td><th scope="row">{{ $candidate->first_name }} {{ $candidate->last_name }}</th>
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
</table></div>
@if($eventJudges->isEmpty())<p class="pageant-help">Add a judge before recording scores.</p>@endif
<form method="POST" action="{{ route('admin.pageant.categories.close', $currentCategory->id) }}" data-category-close data-confirm-message="Save this category and proceed? Scores cannot be edited afterward.">@csrf<button class="btn-primary" type="submit">Save category and proceed</button></form>
@else<p>All four categories have been saved. Final results are not calculated here.</p>@endif
@endif</section>@endforeach
</x-card></div><script defer src="{{ asset('pageant-live-scores.js') }}?v={{ filemtime(public_path('pageant-live-scores.js')) }}"></script></x-layout>