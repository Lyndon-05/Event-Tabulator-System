@if($staffUser->role === 'Administrator')
<x-layout title="Sports matches" subtitle="Record match details and update scores for your events." :admin-user="$staffUser" :sports-styles="true">
    <div class="sports-content">@include('sports.manage-content')</div>
</x-layout>
@else
<x-staff-shell :user="$staffUser" title="Sports matches" active="sports">
<div class="staff-page-heading"><div><span class="staff-kicker">TABULATOR WORKSPACE</span><h1>{{ $sportFilter ? ($sportFilter === 'other' ? 'Other sports' : ucfirst($sportFilter)) : 'Sports matches' }}</h1><p>Create matches and update scores for events assigned to you.@if($sportFilter) The match list is filtered; the create form still allows all sports. @endif</p></div><span class="staff-status"><span aria-hidden="true"></span> Active account</span></div>
<section class="staff-hero staff-hero-compact" aria-labelledby="sports-welcome"><div><span class="staff-hero-label">YOUR ASSIGNED EVENTS</span><h2 id="sports-welcome">Keep every score up to date.</h2><p>Updates are saved individually. Scores for published events are visible to everyone.</p></div><div class="staff-hero-mark" aria-hidden="true">T</div></section>
<div class="staff-stats" aria-label="Assigned sports overview"><div><span>Assigned events</span><strong>{{ $events->count() }}</strong></div><div><span>Registered entries</span><strong>{{ $entries->where('status', 'Registered')->count() }}</strong></div><div><span>Matches</span><strong>{{ $matches->count() }}</strong></div></div>
<div class="staff-sports">@include('sports.manage-content')</div>
</x-staff-shell>
@endif
