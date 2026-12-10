<x-staff-shell :user="$user" title="Top 6 method">
<section class="staff-card"><h1>{{ $pageant->event_name }} — Top 6 method</h1>
<p>The method applies only to preliminary advancement. Portion winners and final scoring are unchanged.</p>
@if(session('success'))<p role="status">{{ session('success') }}</p>@endif
@if($errors->any())<div role="alert">{{ $errors->first() }}</div>@endif
@if(!$available)<p>Configuration storage is unavailable; ask the administrator to install it.</p>
@elseif($started)<p>The method is locked because scoring has started: <strong>{{ ucfirst($method) }}</strong>.</p>
@else<form method="POST" action="{{ route('pageant.advancement-settings.update', $pageant->event_id) }}">@csrf @method('PUT')
<label for="method">Selection method</label><select name="method" id="method"><option value="percentage" @selected($method === 'percentage')>Percentage (weighted preliminary totals)</option><option value="ranking" @selected($method === 'ranking')>Ranking (portion placements)</option></select><button type="submit">Save method</button></form>@endif
</section></x-staff-shell>