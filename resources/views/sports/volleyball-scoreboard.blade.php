<div class="volleyball-board" aria-label="Volleyball scoreboard for match {{ $match->match_id }}">
@php
    $savedSets = $volleyballSets->get($match->match_id, collect())->keyBy('set_number');
    $wonA = $savedSets->filter(fn ($set) => $set->score_a > $set->score_b)->count();
    $wonB = $savedSets->filter(fn ($set) => $set->score_b > $set->score_a)->count();
@endphp
<div class="volleyball-board-top"><span>ADFC · VOLLEYBALL</span><strong>{{ $event->event_name ?? 'Volleyball match' }}</strong><span>MATCH #{{ $match->match_id }}</span></div>
<div class="volleyball-board-main" data-volleyball-board>
@foreach(['a' => $nameA, 'b' => $nameB] as $side => $name)
<div class="volleyball-side volleyball-side-{{ $side }}"><span>{{ $side === 'a' ? 'HOME · ENTRY A' : 'AWAY · ENTRY B' }}</span><strong>{{ $name }}</strong><span class="volleyball-score-label">POINTS</span>
@if($match->status === 'completed')<b>{{ ($side === 'a' ? $match->score_a : $match->score_b) ?? '—' }}</b>@else<input class="volleyball-score-input" type="number" data-current-score="{{ $side }}" aria-label="Current set score for {{ $name }}" min="0" max="4294967295" step="1" inputmode="numeric" value="0" disabled>@endif<span>SETS WON: <strong data-volley-won-{{ $side }}>{{ $match->status === 'completed' && $savedSets->isEmpty() ? 'Not recorded' : ($side === 'a' ? $wonA : $wonB) }}</strong></span></div>
@endforeach
<div class="volleyball-center"><span class="volleyball-ball" aria-hidden="true">◉</span><span>CURRENT SET</span>
<strong data-volley-set>{{ $match->status === 'completed' ? ($match->period ?: 'Not specified') : 'Set 1' }}</strong><p>Serving, timeouts and match time are not tracked.</p>@if($match->status !== 'completed')<button type="button" class="volleyball-finish-set" data-finish-set disabled>Finish set</button><p data-set-message role="status"></p>@endif</div></div>
<div class="volleyball-sets" role="region" aria-label="Set scores; scroll horizontally to view all sets" tabindex="0">
@for($number = 1; $number <= 5; $number++)
@php $savedSet = $savedSets->get($number); @endphp
<fieldset class="volleyball-set"><legend>SET {{ $number }}</legend>
<div class="volleyball-set-result" data-set-display="{{ $number }}">{{ $savedSet ? $savedSet->score_a.' : '.$savedSet->score_b : '— : —' }}</div>
@if($match->status !== 'completed')<input type="hidden" name="sets[{{ $number }}][a]" data-set-number="{{ $number }}" data-set-side="a"><input type="hidden" name="sets[{{ $number }}][b]" data-set-number="{{ $number }}" data-set-side="b">@endif
</fieldset>
@endfor
</div>
@if($match->status === 'completed' && $savedSets->isEmpty())<p class="volleyball-info">Set history was not recorded for this match.</p>@endif
@if($match->status !== 'completed')<div class="volleyball-save"><p>@if(!$volleyballSetsAvailable)Set storage is unavailable. Contact the administrator.@elseif($inactiveEntries->isNotEmpty())Both entries must be registered before scores can be entered.@else Enter the current scores, then finish the set to record it below. Scores remain on this device until final save; reloading loses unsaved scores. Saving completes and locks the match.@endif</p><button type="submit" data-volley-save disabled>Save and complete match #{{ $match->match_id }}</button></div><span data-volley-enabled="{{ $inactiveEntries->isEmpty() && $volleyballSetsAvailable ? '1' : '0' }}" hidden></span>@endif
</div>