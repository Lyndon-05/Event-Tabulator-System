@if($staffUser->role === 'Administrator')
<x-layout title="Sports matches" subtitle="Record match details and update scores for your events." :admin-user="$staffUser" :sports-styles="true">
    <div class="sports-content">@include('sports.manage-content')</div>
</x-layout>
@else
<x-staff-shell :user="$staffUser" title="Sports matches" active="sports">
<div class="staff-page-heading"><div><span class="staff-kicker">TABULATOR WORKSPACE</span><h1>{{ $sportFilter ? ($sportFilter === 'other' ? 'Other sports' : ucfirst($sportFilter)) : 'Sports matches' }}</h1><p>Create matches and update scores for events assigned to you.@if($sportFilter) This page shows and creates matches for {{ $sportFilter === 'other' ? 'other sports' : ucfirst($sportFilter) }} only. @endif</p></div><span class="staff-status"><span aria-hidden="true"></span> Active account</span></div>
<section class="staff-hero staff-hero-compact tabulator-hero" aria-labelledby="sports-welcome"><div><span class="staff-hero-label">YOUR ASSIGNED EVENTS</span><h2 id="sports-welcome">Every score matters.</h2><p>Create matches and keep scores current. Saved scores are visible to everyone when an event is published.</p><a href="#create-heading" class="tabulator-hero-link">Create a match <span aria-hidden="true">↗</span></a></div><div class="tabulator-hero-symbol" aria-hidden="true">✦</div></section>
<div class="staff-stats tabulator-stats" aria-label="Assigned sports overview"><div><span>ASSIGNED EVENTS</span><strong>{{ $events->count() }}</strong><small>Events you can manage</small></div><div><span>REGISTERED ENTRIES</span><strong>{{ $entries->where('status', 'Registered')->count() }}</strong><small>Available participants or teams</small></div><div><span>MATCHES</span><strong>{{ $matches->count() }}</strong><small>In this view</small></div></div>
<div class="staff-sports">@include('sports.manage-content')</div>
</x-staff-shell>
@endif
