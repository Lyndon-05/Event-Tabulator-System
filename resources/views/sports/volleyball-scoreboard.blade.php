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
<b data-volley-current-{{ $side }}>{{ ($side === 'a' ? $match->score_a : $match->score_b) ?? '—' }}</b><span>SETS WON: <strong data-volley-won-{{ $side }}>{{ $match->status === 'completed' && $savedSets->isEmpty() ? 'Not recorded' : ($side === 'a' ? $wonA : $wonB) }}</strong></span></div>
@endforeach
<div class="volleyball-center"><span class="volleyball-ball" aria-hidden="true">◉</span><span>CURRENT SET</span>
<strong data-volley-set>{{ $match->period ?: 'Not specified' }}</strong><p>Serving, timeouts and match time are not tracked.</p></div></div>
<div class="volleyball-sets" aria-label="Set scores">
@for($number = 1; $number <= 5; $number++)
@php $savedSet = $savedSets->get($number); @endphp
<fieldset class="volleyball-set"><legend>SET {{ $number }}</legend>
@if($match->status === 'completed')<div class="volleyball-set-result">{{ $savedSet ? $savedSet->score_a.' : '.$savedSet->score_b : '— : —' }}</div>
@else<div class="volleyball-set-inputs"><label><span class="sr-only">{{ $nameA }}, set {{ $number }}</span><input type="number" name="sets[{{ $number }}][a]" data-set-number="{{ $number }}" data-set-side="a" min="0" max="4294967295" step="1" inputmode="numeric" placeholder="—" @disabled($inactiveEntries->isNotEmpty() || !$volleyballSetsAvailable)></label><span aria-hidden="true">:</span><label><span class="sr-only">{{ $nameB }}, set {{ $number }}</span><input type="number" name="sets[{{ $number }}][b]" data-set-number="{{ $number }}" data-set-side="b" min="0" max="4294967295" step="1" inputmode="numeric" placeholder="—" @disabled($inactiveEntries->isNotEmpty() || !$volleyballSetsAvailable)></label></div>@endif
</fieldset>
@endfor
</div>
@if($match->status === 'completed' && $savedSets->isEmpty())<p class="volleyball-info">Set history was not recorded for this match.</p>@endif
@if($match->status !== 'completed')<div class="volleyball-save"><p>@if(!$volleyballSetsAvailable)Set storage is unavailable. Contact the administrator.@else Enter sets in order with two different scores. Scores remain on this device until you save; reloading loses unsaved scores. Saving completes and locks the match.@endif</p><button type="submit" @disabled($inactiveEntries->isNotEmpty() || !$volleyballSetsAvailable)>Save and complete match #{{ $match->match_id }}</button></div>@endif
</div>