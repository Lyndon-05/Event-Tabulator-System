<x-staff-shell :user="$user" title="Pageant overview" active="organizer-pageants">
<link rel="stylesheet" href="{{ asset('organizer-pageants.css') }}?v={{ filemtime(public_path('organizer-pageants.css')) }}">
<link rel="stylesheet" href="{{ asset('pageant-top-six-settings.css') }}?v={{ filemtime(public_path('pageant-top-six-settings.css')) }}">
<div class="staff-page-heading"><div><span class="staff-kicker">ORGANIZER WORKSPACE</span><h1>Pageant overview</h1><p>Review candidates, judges, tabulator assignments and category progress.</p></div></div>
<div class="organizer-pageants">
<section class="staff-card organizer-pageant-notice"><div><span class="organizer-eyebrow">YOUR WORKSPACE</span><h2>Everything in one place.</h2><p>Review pageant progress and choose the Top 6 method before scoring starts. The administrator manages judges, tabulator assignments, backup activation and category progression. Scores are not final results.</p></div><a class="staff-button staff-button-secondary" href="{{ route('staff.workspace') }}">Manage events &amp; candidates <span aria-hidden="true">→</span></a></section>
@if(!$available)<section class="staff-card" role="status">Pageant information is currently unavailable. Contact your administrator if the required pageant tables have not been set up.</section>
@else
@forelse($events as $event)
@php
    $eventJudges = $judges->where('event_id', $event->event_id);
    $eventCategories = $categories->where('event_id', $event->event_id);
    $eventCandidates = $candidates->where('event_id', $event->event_id);
    $current = $eventCategories->whereNull('closed_at')->first();
    $savedCount = $eventCategories->whereNotNull('closed_at')->count();
    $totalCount = $eventCategories->count();
    $progress = $totalCount ? (int) round($savedCount / $totalCount * 100) : 0;
@endphp
<details class="staff-card organizer-pageant-card organizer-pageant-collapsible" id="organizer-overview-{{ $event->event_id }}" @if((int) session('topSixSettingsEvent') === (int) $event->event_id || (int) old('top_six_settings_event') === (int) $event->event_id) open @endif>
<summary class="organizer-pageant-summary"><span class="organizer-pageant-summary-icon" aria-hidden="true">✦</span><span class="organizer-pageant-summary-name"><span class="organizer-eyebrow">PAGEANT OVERVIEW</span><strong>{{ $event->event_name }}</strong><small>{{ $event->event_date ? \Carbon\Carbon::parse($event->event_date)->format('F j, Y') : 'Date not announced' }}</small></span><span class="organizer-badges"><span class="organizer-badge">{{ $event->status }}</span><span class="organizer-badge organizer-badge-light">{{ $event->is_published ? 'Published' : 'Unpublished' }}</span></span><span class="organizer-pageant-summary-action">View details <span aria-hidden="true">⌄</span></span></summary>
<div class="organizer-pageant-expanded">
@if(\App\Support\PageantNames::is($event->event_name, 'mr-ms-adfc'))<x-pageant-top-six-settings :event="$event" />@endif
@if(\App\Support\PageantNames::is($event->event_name, 'mr-ms-adfc') && ($eventCategories->contains(fn ($category) => \App\Support\PageantAdvancement::finalCategory($category) && (!$current || $current->id === $category->id))))<p><a class="staff-button staff-button-secondary" href="{{ route('pageant.manager.top-six', $event->event_id) }}">Review Top 6 advancement →</a></p>@endif
<div class="organizer-pageant-stats" aria-label="Pageant summary"><div><span class="organizer-stat-label">CANDIDATES</span><strong>{{ $eventCandidates->count() }}</strong><span>Registered students</span></div><div><span class="organizer-stat-label">JUDGING PANEL</span><strong>{{ $eventJudges->count() }}</strong><span>Assigned judges</span></div><div><span class="organizer-stat-label">CATEGORY PROGRESS</span><strong>{{ $savedCount }} <small>/ {{ $totalCount }}</small></strong><span>Categories saved</span><div class="organizer-progress" role="progressbar" aria-label="Categories saved" aria-valuemin="0" aria-valuemax="{{ $totalCount ?: 1 }}" aria-valuenow="{{ $savedCount }}" aria-valuetext="{{ $savedCount }} of {{ $totalCount }} categories saved"><span style="width: {{ $progress }}%"></span></div></div></div>
<div class="organizer-pageant-grid"><section class="organizer-overview-panel" aria-labelledby="category-progress-{{ $event->event_id }}"><div class="organizer-panel-heading"><div><span class="organizer-eyebrow">SCORING</span><h3 id="category-progress-{{ $event->event_id }}">Category progress</h3></div><span class="organizer-panel-count">{{ $savedCount }}/{{ $totalCount }} saved</span></div>
<ol class="organizer-category-list">@forelse($eventCategories as $category)
@php $categoryState = $category->closed_at ? 'saved' : ($current && $current->id === $category->id ? 'current' : 'waiting'); @endphp
<li class="organizer-category-item"><span class="organizer-step organizer-step-{{ $categoryState }}" aria-hidden="true">{{ $loop->iteration }}</span><div><strong>{{ $category->name }}</strong><small>Maximum score · {{ $category->maximum_score }}</small></div><span class="organizer-status organizer-status-{{ $categoryState }}">{{ ucfirst($categoryState) }}</span></li>
@empty<li class="organizer-empty">Categories have not been configured.</li>@endforelse</ol></section>
<section class="organizer-overview-panel" aria-labelledby="judging-panel-{{ $event->event_id }}"><div class="organizer-panel-heading"><div><span class="organizer-eyebrow">ASSIGNMENTS</span><h3 id="judging-panel-{{ $event->event_id }}">Judges &amp; tabulators</h3></div><span class="organizer-panel-count">{{ $eventJudges->count() }} judges</span></div>
<ul class="organizer-judge-list">@forelse($eventJudges as $judge)<li class="organizer-judge-item"><span class="organizer-judge-icon" aria-hidden="true">{{ mb_strtoupper(mb_substr($judge->label, 0, 1)) }}</span><div><strong>{{ $judge->label }}</strong><span>Primary: {{ $judge->primary_name }}</span><span>Backup: {{ $judge->backup_name }}@if($judge->active_user_id != $judge->primary_user_id) <b class="organizer-backup-active">Backup active</b>@endif</span></div></li>@empty<li class="organizer-empty">No judges assigned yet.</li>@endforelse</ul></section></div>
<details class="organizer-candidate-details"><summary><span><strong>Registered candidates</strong><small>View student entries and production numbers</small></span><span class="organizer-candidate-count">{{ $eventCandidates->count() }} <span aria-hidden="true">⌄</span></span></summary><div class="organizer-candidate-content">@forelse($eventCandidates as $candidate)<div class="organizer-candidate-item"><span class="organizer-entry-code">{{ $candidate->entry_code }}</span><strong>{{ $candidate->first_name }} {{ $candidate->last_name }}</strong></div>@empty<p class="organizer-empty">No registered student candidates.</p>@endforelse</div></details>
</div></details>
@empty<section class="staff-card">No pageant events have been created yet.</section>@endforelse
@endif
</div></x-staff-shell>