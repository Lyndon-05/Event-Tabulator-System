@props(['event'])
@php
    $eventId = (int) $event->event_id;
    $available = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_combined_methods');
    $method = \App\Support\PageantCombinedSettings::method($eventId);
    $locked = \App\Support\PageantAdvancementSettings::started($eventId);
    $submitted = (int) old('combined_settings_event') === $eventId;
@endphp
<details class="top-six-settings" id="combined-settings-{{ $eventId }}" @if(session('combinedSettingsEvent') == $eventId || $submitted) open @endif>
    <summary class="top-six-settings__summary"><span class="top-six-settings__icon" aria-hidden="true">✦</span><span class="top-six-settings__heading"><strong>Combined Top 5 scoring system</strong><small>Choose how results across all categories are calculated</small></span><span class="top-six-settings__status">{{ $locked ? 'Locked' : ($method ? 'Saved' : 'Not configured') }}</span><span class="top-six-settings__chevron" aria-hidden="true">⌄</span></summary>
    <div class="top-six-settings__body"><p class="top-six-settings__intro">Save a system before creating categories or submitting scores. It cannot be changed once scoring starts.</p>
    @if(session('combinedSettingsEvent') == $eventId && session('success'))<p class="top-six-settings__feedback" role="status">{{ session('success') }}</p>@endif
    @if($submitted && $errors->has('method'))<p class="top-six-settings__error" role="alert">{{ $errors->first('method') }}</p>@endif
    @if(!$available)<p class="top-six-settings__notice" role="status">Scoring system storage is unavailable. The database update must be installed.</p>
    @elseif($locked)<div class="top-six-settings__notice"><strong>Scoring system: {{ $method === 'points' ? 'Point system' : ($method === 'ranking' ? 'Ranking system' : 'Not configured') }}</strong><p>{{ $method ? 'Scoring has started; this setting can no longer be changed.' : 'Scoring began before this setting was configured. Administrator data review is required; no method has been assumed.' }}</p></div>
    @else<form method="POST" action="{{ route('admin.pageant.combined-settings.update', $eventId) }}" class="top-six-settings__form">@csrf @method('PUT')<input type="hidden" name="combined_settings_event" value="{{ $eventId }}"><fieldset><legend>Choose a scoring system</legend><div class="top-six-settings__options">
        <label class="top-six-settings__option"><span class="top-six-settings__option-icon" aria-hidden="true">%</span><span class="top-six-settings__option-copy"><strong>Point system</strong><small>Uses weighted category averages.</small></span><input type="radio" name="method" value="points" @checked(($submitted ? old('method') : $method) === 'points') required></label>
        <label class="top-six-settings__option"><span class="top-six-settings__option-icon" aria-hidden="true">#</span><span class="top-six-settings__option-copy"><strong>Ranking system</strong><small>Compares first-place counts, then second-place counts, and so on.</small></span><input type="radio" name="method" value="ranking" @checked(($submitted ? old('method') : $method) === 'ranking') required></label>
    </div></fieldset><div class="top-six-settings__actions"><p>Available until scoring begins.</p><button type="submit">Save scoring system</button></div></form>@endif</div>
</details>