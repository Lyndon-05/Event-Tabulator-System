<x-layout title="Pageants" subtitle="Manage pageant judges, tabulators and category scoring.">
<link rel="stylesheet" href="{{ asset('pageant-panel.css') }}?v={{ filemtime(public_path('pageant-panel.css')) }}">
<link rel="stylesheet" href="{{ asset('pageant-top-six-settings.css') }}?v={{ filemtime(public_path('pageant-top-six-settings.css')) }}">
<div class="pageant-admin">
<nav aria-label="Choose a pageant" class="workspace-actions-buttons">@foreach($names as $key => $label)<a class="{{ $selected === $key ? 'btn-primary' : 'btn-secondary' }}" href="{{ route('admin.pageant-panel.index', ['pageant'=>$key]) }}" @if($selected === $key) aria-current="page" @endif>{{ $label }}</a>@endforeach</nav>
@if($editions->count() > 1)<form method="GET" action="{{ route('admin.pageant-panel.index') }}" class="pageant-edition-picker"><input type="hidden" name="pageant" value="{{ $selected }}"><label>Choose an event edition<select name="event" required><option value="">Select an edition</option>@foreach($editions as $option)<option value="{{ $option->event_id }}" @selected($edition && $edition->event_id == $option->event_id)>{{ $option->event_name }} · {{ $option->event_date ?: 'Date not announced' }} · #{{ $option->event_id }}</option>@endforeach</select></label><button type="submit" class="btn-secondary">Open edition</button></form>@endif
@if($editions->isEmpty())<div class="notice">No matching {{ $names[$selected] }} event exists. Create it in Event Management and use the Pageant category.</div>@elseif(!$edition)<div class="notice">Choose an edition to manage its judges and scores.</div>@endif
<div class="notice"><p>Judges do not need accounts. Each judge has one primary tabulator and one backup. You may add or remove judges between categories before the next category has scores or locked sheets; saved category rosters remain unchanged. Categories are scored in order; scores are not final results.</p></div>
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
@if(\App\Support\PageantNames::is($event->event_name, 'mr-ms-adfc'))<x-pageant-top-six-settings :event="$event" />@endif
@if(\App\Support\PageantCombinedSettings::applies($event))<x-pageant-combined-settings :event="$event" />@endif
<details class="pageant-theme-settings">
    <summary class="pageant-theme-summary"><span class="pageant-theme-summary-icon" aria-hidden="true">✦</span><span class="pageant-theme-summary-text"><strong>Tabulator score-sheet background</strong><small>Customize the scoring workspace for this event</small></span><span class="pageant-theme-chevron" aria-hidden="true">⌄</span></summary>
    <div class="pageant-theme-content"><p class="pageant-theme-intro">Choose a preset or upload your own image. Tabulators see the change after reloading; scores are not affected.</p>
    @if($sheetThemesAvailable)
        <form class="pageant-theme-form" method="POST" action="{{ route('admin.pageant.sheet-theme.update', $event->event_id) }}">@csrf @method('PUT')
            <fieldset><legend>Choose a background</legend><div class="pageant-theme-options">@foreach(\App\Support\PageantSheetTheme::OPTIONS as $themeKey => $themeLabel)@if($themeKey !== 'custom' || in_array($event->event_id, $sheetImages))<label class="pageant-theme-option"><input type="radio" name="theme" value="{{ $themeKey }}" @checked(\App\Support\PageantSheetTheme::safe($sheetThemes->get($event->event_id)) === $themeKey)><span class="pageant-theme-swatch pageant-theme-swatch-{{ $themeKey }}" aria-hidden="true"><span></span></span><span class="pageant-theme-name">{{ $themeLabel }}</span></label>@endif @endforeach</div></fieldset>
            <div class="pageant-theme-actions"><button type="submit" class="btn-primary">Save background</button></div>
        </form>
        @if($sheetImagesAvailable)<form class="pageant-theme-upload" method="POST" enctype="multipart/form-data" action="{{ route('admin.pageant.sheet-background.store', $event->event_id) }}">@csrf<div class="pageant-theme-upload-copy"><span class="pageant-theme-upload-icon" aria-hidden="true">↑</span><div><label for="sheet-background-{{ $event->event_id }}">Use your own image</label><p id="sheet-background-help-{{ $event->event_id }}">JPG, PNG or WebP · up to 4 MB. Uploading applies it to this event.</p></div></div><div class="pageant-theme-upload-controls"><input id="sheet-background-{{ $event->event_id }}" name="background" type="file" accept="image/jpeg,image/png,image/webp" aria-describedby="sheet-background-help-{{ $event->event_id }}" required><button type="submit" class="btn-secondary">Upload and apply image</button></div></form>@else<p>Custom image uploads require the background image storage update.</p>@endif
    @else<p>Background settings are unavailable until the administrator installs the score-sheet theme storage.</p>@endif</div>
</details>
@if($selected === 'mr-ms-adfc')
@php $divisionCandidates = $candidates->where('event_id', $event->event_id); @endphp
@if(!$divisionsAvailable)<div class="notice">Candidate division storage is unavailable. The administrator must provision the division table.</div>
@elseif($divisionCandidates->isNotEmpty())
<details class="pageant-divisions pageant-division-settings">
    <summary class="pageant-settings-summary"><span class="pageant-settings-icon" aria-hidden="true">◈</span><span class="pageant-settings-title"><strong>Assign Mr. and Ms. divisions</strong><small>Organize candidates into their competition divisions</small></span><span class="pageant-settings-chevron" aria-hidden="true">⌄</span></summary>
    <div class="pageant-settings-content">
    <p class="division-settings-help">Choose a division for each candidate. Existing scores remain unchanged.</p>
    <form class="division-settings-form" method="POST" action="{{ route('admin.pageant.divisions.store', $event->event_id) }}">@csrf
        <div class="division-settings-grid">
        @foreach($divisionCandidates as $candidate)
            <div class="division-settings-card">
                <div class="division-settings-identity"><span class="division-settings-number">{{ $candidate->entry_code }}</span><span class="division-settings-person"><small>ENTRY {{ $candidate->entry_code }}</small><strong>{{ $candidate->first_name }} {{ $candidate->last_name }}</strong></span></div>
                <label for="candidate-division-{{ $candidate->entry_id }}">Division</label>
                <select id="candidate-division-{{ $candidate->entry_id }}" name="divisions[{{ $candidate->entry_id }}]" required>
                    <option value="">Choose division</option>
                    @foreach(['Mr','Ms'] as $division)<option value="{{ $division }}" @selected(($divisions->get($candidate->entry_id)->division ?? '') === $division)>{{ $division }}.</option>@endforeach
                </select>
            </div>
        @endforeach
        </div>
        <div class="division-settings-actions"><button class="btn-primary" type="submit">Save divisions</button></div>
    </form></div>
</details>@endif
@endif
@php $divisionCandidates = $candidates->where('event_id', $event->event_id); @endphp
@if($profilesAvailable && $divisionCandidates->isNotEmpty())
<details id="candidate-settings-{{ $event->event_id }}" class="pageant-divisions pageant-candidate-settings" data-candidate-settings data-event-id="{{ $event->event_id }}" @if($errors->any() && old('candidate_profile_entry')) open @endif>
    <summary class="pageant-settings-summary"><span class="pageant-settings-icon" aria-hidden="true">#</span><span class="pageant-settings-title"><strong>Candidate production numbers and display names</strong><small>Manage candidate details and photos</small></span><span class="pageant-settings-chevron" aria-hidden="true">⌄</span></summary>
    <div class="pageant-settings-content">
    <div class="candidate-settings-intro">
        <p>@if($selected === 'mr-ms-adfc') Assign divisions first. Numbers can be shared between Mr. and Ms., but not within the same division. @else Production numbers must be unique within this event. @endif Each candidate must have a unique display name within this event. Details cannot be changed after scoring begins.</p>
        <p>Photos are shared across the participant’s events. Replacing one removes its public approval. JPG, PNG or WebP, up to 2 MB.</p>
    </div>
    <div class="candidate-settings-list">
    @foreach($divisionCandidates as $candidate)
        @php $profile = $profiles->get($candidate->entry_id); $division = $divisions->get($candidate->entry_id)->division ?? null; @endphp
        <article class="candidate-settings-card" aria-labelledby="candidate-settings-{{ $candidate->entry_id }}">
            <header class="candidate-settings-header">
                <div class="candidate-settings-person"><span class="division-settings-number">{{ $candidate->entry_code }}</span><div><span class="candidate-settings-kicker">ENTRY {{ $candidate->entry_code }}</span><h4 id="candidate-settings-{{ $candidate->entry_id }}">{{ $candidate->first_name }} {{ $candidate->last_name }}</h4></div></div>
                @if($selected === 'mr-ms-adfc')<span class="candidate-settings-division">{{ $division ? $division.'. division' : 'Division not assigned' }}</span>@endif
            </header>
            <form class="candidate-settings-form" method="POST" enctype="multipart/form-data" action="{{ route('admin.pageant-candidate.profile',$candidate->entry_id) }}" data-candidate-profile="{{ $candidate->entry_id }}" @if($errors->any() && (string) old('candidate_profile_entry') === (string) $candidate->entry_id) data-profile-error @endif>@csrf @method('PUT')<input type="hidden" name="candidate_profile_entry" value="{{ $candidate->entry_id }}"><div class="candidate-settings-details">
                <label>Production number<input type="number" name="production_number" min="1" max="4294967295" required value="{{ $profile->production_number ?? '' }}"></label>
                <label>Display name @if($selected === 'mr-ms-adfc' || $selected === 'miss-sports')<x-pageant-display-name :division="$selected === 'miss-sports' ? 'Ms' : $division" :value="$profile->display_name ?? ''" />@else<input type="text" name="display_name" maxlength="150" required value="{{ $profile->display_name ?? '' }}">@endif</label>
                @if($errors->any() && (string) old('candidate_profile_entry') === (string) $candidate->entry_id && $errors->has('display_name'))<p role="alert">{{ $errors->first('display_name') }}</p>@endif
                @if($errors->any() && (string) old('candidate_profile_entry') === (string) $candidate->entry_id && $errors->has('production_number'))<p role="alert">{{ $errors->first('production_number') }}</p>@endif
            </div><div class="candidate-settings-photo">
                <label>Candidate photo <span>Optional. Choose a JPG, PNG or WebP image, up to 2 MB.</span><input type="file" name="photo" accept="image/jpeg,image/png,image/webp" data-candidate-photo-input></label>
                <div class="candidate-photo-preview">@if(in_array($candidate->participant_id, $photoParticipantIds))<img data-candidate-photo-saved src="{{ route('admin.participant-photo.show', $candidate->participant_id) }}" alt="Saved photo of {{ $candidate->first_name }} {{ $candidate->last_name }}" loading="lazy" onerror="this.hidden=true;this.parentElement.querySelector('[data-candidate-photo-message]').textContent='The saved photo could not be loaded.'">@endif<img data-candidate-photo-preview alt="Selected photo preview" hidden><p data-candidate-photo-message role="status">@if(in_array($candidate->participant_id, $photoParticipantIds)) Saved photo. Choose a file to replace it. @else No photo selected. @endif</p></div>
                @if($errors->any() && (string) old('candidate_profile_entry') === (string) $candidate->entry_id && $errors->has('photo'))<p role="alert">{{ $errors->first('photo') }} Please choose the photo again.</p>@endif
            </div><div class="candidate-settings-actions"><button class="btn-secondary" type="submit">Save candidate</button></div>
            </form>
        </article>
    @endforeach
    </div></div>
</details>
@elseif(!$profilesAvailable)<p class="pageant-help">Candidate profile storage is unavailable. Contact the administrator.</p>@endif
@php
    $eventCategories = $categories->where('event_id', $event->event_id);
@endphp
@if($setupMissing)<div class="notice" role="status"><strong>Complete pageant setup before creating categories or submitting scores.</strong><ul>@foreach($setupMissing as $item)<li>{{ $item }}</li>@endforeach</ul><p>Candidate photos and the score-sheet background are optional. If scoring has already started and a required setting is locked, contact the administrator for a data review.</p></div>@endif
@if($eventCategories->isEmpty())
<form method="POST" action="{{ route('admin.pageant.categories.setup', $event->event_id) }}" data-confirm-message="Create categories from the current criteria? The copied settings cannot be changed here afterward.">@csrf<p>Set up the criteria for this pageant first. Each criterion becomes a category using its saved name, maximum score, order and weight. Weights must total 100%.</p><a class="btn-secondary" href="{{ route('page','criteria') }}">Manage criteria</a><button class="btn-primary" type="submit" @disabled($setupMissing)>Create categories from criteria</button></form>
@else
@php
    $currentCategory = $eventCategories->whereNull('closed_at')->first();
    $topSixConfirmed = $selected === 'mr-ms-adfc' && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->exists();
@endphp
@if($eventCategories->whereNotNull('closed_at')->isNotEmpty())<div class="pageant-saved-summaries"><div class="pageant-review-section-heading"><div><span class="pageant-review-kicker">SAVED CATEGORIES</span><h4>Review average scores</h4><p>Review or print the Top 5 averages for each saved portion. These are not final rankings.</p></div><span class="pageant-review-count">{{ $eventCategories->whereNotNull('closed_at')->count() }} saved</span></div><div class="pageant-review-links">@foreach($eventCategories->whereNotNull('closed_at') as $savedCategory)<article class="pageant-saved-category"><div class="pageant-saved-category-heading"><span class="pageant-saved-category-icon" aria-hidden="true"><i data-lucide="award"></i></span><div><span class="pageant-saved-category-label">SAVED PORTION</span><h5>{{ $savedCategory->name }}</h5></div></div><div class="pageant-saved-category-actions"><a class="pageant-category-primary" href="{{ route('admin.pageant.categories.summary', ['category'=>$savedCategory->id, 'filter'=>'top5']) }}" aria-label="View Top 5 averages for {{ $savedCategory->name }}"><i data-lucide="list-ordered" aria-hidden="true"></i>View Top 5</a><a href="{{ route('admin.pageant.categories.report', $savedCategory->id) }}" aria-label="Print Top 5 averages for {{ $savedCategory->name }}"><i data-lucide="printer" aria-hidden="true"></i>Print Top 5</a><a href="{{ route('admin.pageant.categories.summary', $savedCategory->id) }}" aria-label="View all averages for {{ $savedCategory->name }}">All averages <span aria-hidden="true">→</span></a></div></article>@endforeach</div></div>@endif
@if(in_array($selected, ['miss-sports', 'queen-asian'], true) && !$currentCategory)<div class="pageant-saved-summaries"><h4>Combined Top 5 across all categories</h4><p>Review provisional results using the saved scoring system. All categories must have matching saved rosters and valid weights.</p>@if(\App\Support\PageantCombinedSettings::method((int) $event->event_id))<a class="btn-secondary" href="{{ route('admin.pageant.combined-top-five', $event->event_id) }}">View / print combined Top 5</a>@else<p role="status">No scoring system was saved. Administrator data review is required.</p>@endif</div>@endif
@if($selected === 'mr-ms-adfc' && ($topSixConfirmed || ($currentCategory && \App\Support\PageantAdvancement::finalCategory($currentCategory))))<div class="notice"><strong>Top 6 checkpoint</strong><p>{{ $topSixConfirmed ? 'Advancement has been confirmed. Review the saved finalists and print their announcement sheets.' : 'Confirm advancement before Final Q&A. Divisions with fewer than six candidates advance all by score, without a People’s Choice slot. Final scores start from zero.' }}</p><a class="btn-secondary" href="{{ route('admin.pageant.top-six',$event->event_id) }}">Review Top 6 advancement</a></div>@endif
@if($currentCategory)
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
<div class="pageant-live-container" data-live-score-table data-live-url="{{ route('admin.pageant.categories.live-scores', $currentCategory->id) }}" data-candidate-ids="{{ $eventCandidates->pluck('entry_id')->implode(',') }}" data-judge-ids="{{ $eventJudges->pluck('id')->implode(',') }}" @if(in_array($selected, ['miss-sports', 'queen-asian'], true)) data-allow-lock-updates @endif @if($selected === 'mr-ms-adfc' && $divisionsAvailable) data-division-assignments="{{ json_encode($eventCandidates->filter(fn ($candidate) => $divisions->has($candidate->entry_id))->map(fn ($candidate) => $candidate->entry_id.':'.$divisions->get($candidate->entry_id)->division)->values()->all()) }}" @endif>
@foreach($divisionGroups as $divisionLabel => $divisionCandidates)
@if($divisionLabel !== 'Not assigned' || $divisionCandidates->isNotEmpty())
<div class="pageant-table-wrap" role="region" aria-label="{{ $currentCategory->name }} {{ $divisionLabel }} scores" aria-describedby="pageant-scroll-help-{{ $currentCategory->id }}" tabindex="0">
<table class="pageant-score-table">
<caption>{{ $currentCategory->name }}@if($selected === 'mr-ms-adfc' && $divisionsAvailable) — {{ $divisionLabel }}@endif</caption>
<thead><tr><th scope="col">Production number <small>(entry code)</small></th><th scope="col">Candidate name</th>@foreach($eventJudges as $judge)<th scope="col" class="pageant-judge-score">{{ $judge->label }} score</th>@endforeach</tr></thead>
<tbody>
@forelse($divisionCandidates as $candidate)
@php $candidateName = $profiles->get($candidate->entry_id)->display_name ?? ($candidate->first_name.' '.$candidate->last_name); @endphp
<tr><td>{{ $profiles->get($candidate->entry_id)->production_number ?? $candidate->entry_code }}</td><th scope="row"><span class="pageant-candidate-identity"><span class="pageant-candidate-photo">@if(in_array($candidate->participant_id, $photoParticipantIds))<a href="{{ route('admin.participant-photo.show', $candidate->participant_id) }}" data-candidate-photo data-candidate-name="{{ $candidateName }}" aria-label="View photo of {{ $candidateName }}"><img src="{{ route('admin.participant-photo.show', $candidate->participant_id) }}" alt="" loading="lazy" onerror="this.parentElement.hidden=true;this.parentElement.nextElementSibling.hidden=false"></a>@endif<span @if(in_array($candidate->participant_id, $photoParticipantIds)) hidden @endif>No photo</span></span><span>{{ $candidateName }}</span></span></th>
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
<form method="POST" action="{{ route('admin.pageant.categories.close', $currentCategory->id) }}" data-category-close data-confirm-message="Save this category and proceed? Scores cannot be edited afterward." data-confirm-label="Save category">@csrf<button class="btn-primary" type="submit">Save category and proceed</button></form>
@else<div class="pageant-review-complete"><strong>All categories saved</strong>@if($selected === 'mr-ms-adfc' && \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id',$event->event_id)->exists())<p>Final Q&amp;A started from zero. Preliminary totals do not carry over.</p><a href="{{ route('admin.pageant.final-review', $event->event_id) }}">Review provisional final standings →</a>@else<p>Review weighted totals if the categories were created from weighted criteria and have roster snapshots. Older categories may require migration review.</p><a href="{{ route('admin.pageant.weighted-totals', $event->event_id) }}">Review weighted totals →</a>@endif</div>@endif
@endif</section>@endforeach
</x-card></div><dialog class="pageant-photo-dialog" aria-labelledby="pageant-photo-title" data-photo-dialog><div class="pageant-photo-dialog-header"><h2 id="pageant-photo-title" data-photo-title>Candidate photo</h2><button type="button" data-photo-close aria-label="Close candidate photo">×</button></div><img data-photo-image alt=""><p data-photo-error hidden role="status">This photo could not be loaded.</p></dialog><script defer src="{{ asset('pageant-photo-modal.js') }}?v={{ filemtime(public_path('pageant-photo-modal.js')) }}"></script><script defer src="{{ asset('pageant-live-scores.js') }}?v={{ filemtime(public_path('pageant-live-scores.js')) }}"></script><script defer src="{{ asset('pageant-candidate-drafts.js') }}?v={{ filemtime(public_path('pageant-candidate-drafts.js')) }}"></script></x-layout>