@props(['event'])
@php
    $eventId = (int) $event->event_id;
    $storageAvailable = collect(['competition_pageant_top_six_methods', 'competition_pageant_top_six_order', 'competition_pageant_top_six_tie_decisions'])->every(fn ($table) => \Illuminate\Support\Facades\Schema::hasTable($table));
    $currentMethod = \App\Support\PageantAdvancementSettings::method($eventId);
    $confirmed = \Illuminate\Support\Facades\Schema::hasTable('competition_pageant_advancements') && \Illuminate\Support\Facades\DB::table('competition_pageant_advancements')->where('event_id', $eventId)->exists();
    $locked = $confirmed || \App\Support\PageantAdvancementSettings::started($eventId);
    $submittedHere = (int) old('top_six_settings_event') === $eventId;
    $settingsOpen = (int) session('topSixSettingsEvent') === $eventId || $submittedHere;
    $selectedMethod = $submittedHere ? old('method', $currentMethod) : $currentMethod;
@endphp
<details class="top-six-settings" id="top-six-settings-{{ $eventId }}" @if($settingsOpen) open @endif>
    <summary class="top-six-settings__summary">
        <span class="top-six-settings__icon" aria-hidden="true">✦</span>
        <span class="top-six-settings__heading"><strong>Top 6 selection method</strong><small>Choose how preliminary finalists are selected</small></span>
        <span class="top-six-settings__status">{{ $locked ? 'Locked' : 'Before scoring' }}</span>
        <span class="top-six-settings__chevron" aria-hidden="true">⌄</span>
    </summary>
    <div class="top-six-settings__body">
        <p class="top-six-settings__intro">This setting only affects Top 6 selection. Portion winners and final scoring stay the same.</p>
        @if(session('topSixSettingsEvent') == $eventId && session('success'))<p class="top-six-settings__feedback" role="status">{{ session('success') }}</p>@endif
        @if($submittedHere && $errors->has('method'))<p class="top-six-settings__error" role="alert">{{ $errors->first('method') }}</p>@endif
        @if(!$storageAvailable)
            <p class="top-six-settings__notice" role="status">Top 6 settings are unavailable. Ask the administrator to complete database setup.</p>
        @elseif($locked)
            <div class="top-six-settings__notice"><strong>Selection method: {{ ucfirst($currentMethod) }}</strong><p>{{ $confirmed ? 'Top 6 has already been confirmed.' : 'Preliminary scoring has started.' }} The method can no longer be changed.</p></div>
        @else
            <form method="POST" action="{{ route('pageant.advancement-settings.update', $eventId) }}" class="top-six-settings__form">
                @csrf @method('PUT')
                <input type="hidden" name="top_six_settings_event" value="{{ $eventId }}">
                <fieldset><legend>Choose a selection method</legend><p class="top-six-settings__hint">Select the approach that will determine the score-based finalists.</p>
                    <div class="top-six-settings__options">
                        <label class="top-six-settings__option"><span class="top-six-settings__option-icon" aria-hidden="true">%</span><span class="top-six-settings__option-copy"><strong>Percentage</strong><small>Uses weighted preliminary portion scores.</small></span><input type="radio" name="method" value="percentage" @checked($selectedMethod === 'percentage') required></label>
                        <label class="top-six-settings__option"><span class="top-six-settings__option-icon" aria-hidden="true">#</span><span class="top-six-settings__option-copy"><strong>Ranking</strong><small>Compares first-place finishes, then second-place finishes, and so on.</small></span><input type="radio" name="method" value="ranking" @checked($selectedMethod === 'ranking') required></label>
                    </div>
                </fieldset>
                <div class="top-six-settings__actions"><p>Available until preliminary scoring begins.</p><button type="submit">Save selection method</button></div>
            </form>
        @endif
    </div>
</details>