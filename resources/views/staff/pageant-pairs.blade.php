<x-staff-shell :user="$user" title="Pageant judge assignments">
<div class="staff-page-heading"><div><span class="staff-kicker">PAGEANT MANAGEMENT</span><h1>Judge and tabulator pairs</h1><p>Assign one primary and an optional emergency backup to each assigned judge.</p></div></div>
<p><a class="staff-button staff-button-secondary" href="{{ route('pageant.rounds.index') }}">Manage rounds and criteria</a></p>
@if(session('success'))<div class="feedback success" role="status">{{ session('success') }}</div>@endif
@if($errors->any())<div class="feedback error" role="alert"><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
@forelse($judges as $judge)
<section class="staff-card"><h2>{{ $judge->event_name }} — {{ $judge->judge_name }}</h2>
@if(!$judge->pair_id)
<form method="POST" action="{{ route('pageant.pairs.store', $judge->assignment_id) }}">@csrf
<label>Primary tabulator <select name="primary_user_id" required><option value="">Select tabulator</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<label>Backup tabulator (optional) <select name="backup_user_id"><option value="">No backup</option>@foreach($tabulators as $tabulator)<option value="{{ $tabulator->user_id }}">{{ $tabulator->full_name }}</option>@endforeach</select></label>
<div class="form-actions"><button type="submit">Save assignment</button></div></form>
@else
<p>Active tabulator: <strong>{{ $judge->active_name }}</strong></p>
@if($judge->activated_at)<p>Backup activated {{ $judge->activated_at }}. Reason: {{ $judge->activation_reason }}</p>
@elseif($judge->backup_user_id)
<form method="POST" action="{{ route('pageant.pairs.activate', $judge->pair_id) }}" data-confirm-message="Activate the backup for the rest of this pageant? This cannot be undone here.">@csrf
<label>Emergency reason <input name="reason" maxlength="1000" required></label><div class="form-actions"><button type="submit">Activate backup</button></div></form>
@else<p>No backup assigned.</p>@endif
@endif
</section>
@empty<section class="staff-card">No active judges are assigned to pageant events. An administrator can assign judges in Judge Management.</section>@endforelse
</x-staff-shell>