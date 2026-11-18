<x-staff-shell :user="$user" title="Pageant rounds">
<div class="staff-page-heading"><div><span class="staff-kicker">PAGEANT MANAGEMENT</span><h1>Rounds and criteria</h1><p>Round weights must total 100%. Each round's criteria must also total 100%.</p></div></div>
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if($errors->any())<div class="feedback error" role="alert"><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
@forelse($events as $event)
<section class="staff-card"><h2>{{ $event->event_name }}</h2>
@foreach($rounds->where('event_id', $event->event_id) as $round)
<h3>{{ $round->round_order }}. {{ $round->name }} — {{ $round->weight }}%</h3><p>Advancement places: {{ $round->advance_count ?? 'Not set' }}</p>
<ul>@foreach($criteria->where('round_id', $round->id) as $criterion)<li>{{ $criterion->name }}: {{ $criterion->weight }}%, maximum {{ $criterion->maximum_score }}</li>@endforeach</ul>
@endforeach
<details><summary>Add a round</summary><p>Each round can have up to five criteria in this form. Round settings cannot be changed once scoring begins.</p>
<form method="POST" action="{{ route('pageant.rounds.store', $event->event_id) }}">@csrf
<label>Round name <input name="name" maxlength="150" required></label>
<label>Round number <input type="number" name="round_order" min="1" max="100" required></label>
<label>Final score weight (%) <input type="number" name="weight" min="0.01" max="100" step="0.01" required></label>
<label>Number to advance (optional) <input type="number" name="advance_count" min="1"></label>
<fieldset><legend>Criteria</legend><p>Enter one criterion per row. Leave unused rows blank.</p>
@for($i=0;$i<5;$i++)<div><label>Name <input name="criteria[{{ $i }}][name]" maxlength="150" @if($i===0) required @endif></label> <label>Weight (%) <input type="number" name="criteria[{{ $i }}][weight]" min="0.01" max="100" step="0.01" @if($i===0) required @endif></label> <label>Maximum score <input type="number" name="criteria[{{ $i }}][maximum_score]" min="0.01" max="99999.99" step="0.01" @if($i===0) required @endif></label></div>@endfor
</fieldset><div class="form-actions"><button type="submit">Save round</button></div></form></details></section>
@empty<section class="staff-card">Create an event with category Pageant first.</section>@endforelse
</x-staff-shell>