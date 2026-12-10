@props(['user', 'title', 'active' => 'workspace', 'activePageant' => null])
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<script src="{{ asset('workspace-appearance.js') }}?v={{ filemtime(public_path('workspace-appearance.js')) }}"></script><link rel="stylesheet" href="{{ asset('workspace-appearance.css') }}?v={{ filemtime(public_path('workspace-appearance.css')) }}">
<title>{{ $title }} | ADFC Event Tabulation</title>
<link rel="stylesheet" href="{{ asset('vendor/offline/fonts.css') }}">
<link rel="stylesheet" href="{{ asset('staff-workspace.css') }}?v={{ filemtime(public_path('staff-workspace.css')) }}">
<link rel="stylesheet" href="{{ asset('form-spacing.css') }}?v={{ filemtime(public_path('form-spacing.css')) }}">
@if($user->role === 'Tabulator')<link rel="stylesheet" href="{{ asset('tabulator-workspace.css') }}?v={{ filemtime(public_path('tabulator-workspace.css')) }}">@endif
@if($user->role === 'Event Organizer')<link rel="stylesheet" href="{{ asset('organizer-navigation.css') }}?v={{ filemtime(public_path('organizer-navigation.css')) }}">@endif
@if($active === 'sports')<link rel="stylesheet" href="{{ asset('sports-scoreboard.css') }}?v={{ filemtime(public_path('sports-scoreboard.css')) }}">@endif
<link rel="stylesheet" href="{{ asset('confirm-actions.css') }}?v={{ filemtime(public_path('confirm-actions.css')) }}"><script defer src="{{ asset('confirm-actions.js') }}?v={{ filemtime(public_path('confirm-actions.js')) }}"></script>
<link rel="stylesheet" href="{{ asset('save-feedback.css') }}?v={{ filemtime(public_path('save-feedback.css')) }}"><script defer src="{{ asset('save-feedback.js') }}?v={{ filemtime(public_path('save-feedback.js')) }}"></script>
<link rel="stylesheet" href="{{ asset('staff-sidebar.css') }}?v={{ filemtime(public_path('staff-sidebar.css')) }}"><script defer src="{{ asset('staff-sidebar.js') }}?v={{ filemtime(public_path('staff-sidebar.js')) }}"></script>
</head><body class="staff-app {{ $user->role === 'Tabulator' ? 'tabulator-app' : ($user->role === 'Event Organizer' ? 'organizer-app' : '') }}"><a class="staff-skip" href="#main-content">Skip to main content</a>
<header class="staff-header"><div class="staff-header-inner">
<button type="button" class="staff-sidebar-toggle" aria-controls="staff-navigation" aria-expanded="true" aria-label="Collapse sidebar" hidden><span aria-hidden="true">☰</span><span class="staff-sidebar-toggle-text">Menu</span></button>
<a class="staff-brand" href="{{ route('home') }}" aria-label="ADFC Event Tabulation home"><img src="{{ asset('images/adfc-logo.jpg') }}" alt=""><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a>
<x-workspace-theme-toggle /><div class="staff-account"><span class="staff-avatar" aria-hidden="true">{{ mb_strtoupper(mb_substr($user->full_name, 0, 1)) }}</span><span><strong>{{ $user->full_name }}</strong><small>{{ $user->role }}</small></span></div>
<form method="POST" action="{{ route('logout') }}" data-confirm-message="Are you sure you want to sign out?">@csrf<button class="staff-signout" type="submit">Sign out</button></form>
</div></header>
<x-save-feedback />
<div class="staff-layout"><nav id="staff-navigation" class="staff-nav" aria-label="Workspace navigation">
    <span class="staff-nav-label">YOUR WORKSPACE</span>
    @if($user->role === 'Tabulator')
    @php($tabulatorNavigation = \App\Support\TabulatorNavigation::forUser((int) $user->user_id))
    @if($tabulatorNavigation['pageants'])
    <span class="staff-nav-label">PAGEANT</span>
    @foreach($tabulatorNavigation['pageants'] as $pageantValue => $pageantLabel)
    <a class="staff-nav-link {{ $active === 'pageants' && ($activePageant ?? request('pageant')) === $pageantValue ? 'active' : '' }}" href="{{ route('tabulator.pageants', ['pageant' => $pageantValue]) }}" @if($active === 'pageants' && ($activePageant ?? request('pageant')) === $pageantValue) aria-current="page" @endif>{{ $pageantLabel }}</a>
    @endforeach
    @endif
    @if($tabulatorNavigation['hasSports'])
    <span class="staff-nav-label">SPORTS</span>
    <a class="staff-nav-link {{ $active === 'sports' ? 'active' : '' }}" href="{{ route('sports.index') }}" @if($active === 'sports') aria-current="page" @endif>Assigned sports</a>
    @endif
    @else<a class="staff-nav-link {{ $active === 'workspace' ? 'active' : '' }}" href="{{ route('staff.workspace') }}" @if($active === 'workspace') aria-current="page" @endif>Overview</a>@if($user->role === 'Event Organizer')<span class="staff-nav-label">PAGEANTS</span><a class="staff-nav-link {{ $active === 'organizer-pageants' ? 'active' : '' }}" href="{{ route('organizer.pageants.index') }}" @if($active === 'organizer-pageants') aria-current="page" @endif>Pageant overview</a><a class="staff-nav-link {{ $active === 'organizer-criteria' ? 'active' : '' }}" href="{{ route('organizer.criteria.index') }}" @if($active === 'organizer-criteria') aria-current="page" @endif>Criteria</a>@endif @endif
    <a class="staff-nav-link {{ $active === 'events' ? 'active' : '' }}" href="{{ route('staff.events.index') }}" @if($active === 'events') aria-current="page" @endif>Published events</a>
</nav><main id="main-content" class="staff-main" tabindex="-1">@if($errors->any())<div class="feedback error" role="alert" tabindex="-1" data-server-save-error><strong>Could not save your changes.</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul><p>Review the information and try again.</p></div>@endif{{ $slot }}<footer class="staff-footer">© {{ date('Y') }} Asian Development Foundation College</footer></main></div>
</body></html>