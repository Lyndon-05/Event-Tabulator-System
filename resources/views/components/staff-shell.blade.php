@props(['user', 'title', 'active' => 'workspace', 'activePageant' => null])
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>{{ $title }} | ADFC Event Tabulation</title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin><link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="{{ asset('staff-workspace.css') }}?v={{ filemtime(public_path('staff-workspace.css')) }}">
<link rel="stylesheet" href="{{ asset('form-spacing.css') }}?v={{ filemtime(public_path('form-spacing.css')) }}">
@if($user->role === 'Tabulator')<link rel="stylesheet" href="{{ asset('tabulator-workspace.css') }}?v={{ filemtime(public_path('tabulator-workspace.css')) }}">@endif
@if($user->role === 'Event Organizer')<link rel="stylesheet" href="{{ asset('organizer-navigation.css') }}?v={{ filemtime(public_path('organizer-navigation.css')) }}">@endif
@if($active === 'sports')<link rel="stylesheet" href="{{ asset('sports-scoreboard.css') }}?v={{ filemtime(public_path('sports-scoreboard.css')) }}">@endif
<link rel="stylesheet" href="{{ asset('confirm-actions.css') }}?v={{ filemtime(public_path('confirm-actions.css')) }}"><script defer src="{{ asset('confirm-actions.js') }}?v={{ filemtime(public_path('confirm-actions.js')) }}"></script>
<link rel="stylesheet" href="{{ asset('save-feedback.css') }}?v={{ filemtime(public_path('save-feedback.css')) }}"><script defer src="{{ asset('save-feedback.js') }}?v={{ filemtime(public_path('save-feedback.js')) }}"></script>
</head><body class="staff-app {{ $user->role === 'Tabulator' ? 'tabulator-app' : ($user->role === 'Event Organizer' ? 'organizer-app' : '') }}"><a class="staff-skip" href="#main-content">Skip to main content</a>
<header class="staff-header"><div class="staff-header-inner">
<a class="staff-brand" href="{{ route('home') }}" aria-label="ADFC Event Tabulation home"><img src="{{ asset('images/adfc-logo.jpg') }}" alt=""><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a>
<div class="staff-account"><span class="staff-avatar" aria-hidden="true">{{ mb_strtoupper(mb_substr($user->full_name, 0, 1)) }}</span><span><strong>{{ $user->full_name }}</strong><small>{{ $user->role }}</small></span></div>
<form method="POST" action="{{ route('logout') }}" data-confirm-message="Are you sure you want to sign out?">@csrf<button class="staff-signout" type="submit">Sign out</button></form>
</div></header>
<x-save-feedback />
<div class="staff-layout"><nav class="staff-nav" aria-label="Workspace navigation">
    <span class="staff-nav-label">YOUR WORKSPACE</span>
    @if($user->role === 'Tabulator')
    <span class="staff-nav-label">PAGEANT</span>
    @foreach(\App\Support\PageantNames::LABELS as $pageantValue => $pageantLabel)
    <a class="staff-nav-link {{ $active === 'pageants' && ($activePageant ?? request('pageant')) === $pageantValue ? 'active' : '' }}" href="{{ route('tabulator.pageants', ['pageant' => $pageantValue]) }}" @if($active === 'pageants' && ($activePageant ?? request('pageant')) === $pageantValue) aria-current="page" @endif>{{ $pageantLabel }}</a>
    @endforeach
    <span class="staff-nav-label">SPORTS</span>
    @foreach(['basketball' => 'Basketball', 'volleyball' => 'Volleyball', 'other' => 'Other sports'] as $sportValue => $sportLabel)
    <a class="staff-nav-link {{ $active === 'sports' && request('sport') === $sportValue ? 'active' : '' }}" href="{{ route('sports.index', ['sport' => $sportValue]) }}" @if($active === 'sports' && request('sport') === $sportValue) aria-current="page" @endif>{{ $sportLabel }}</a>
    @endforeach
    @else<a class="staff-nav-link {{ $active === 'workspace' ? 'active' : '' }}" href="{{ route('staff.workspace') }}" @if($active === 'workspace') aria-current="page" @endif>Overview</a>@if($user->role === 'Event Organizer')<span class="staff-nav-label">PAGEANTS</span><a class="staff-nav-link {{ $active === 'organizer-pageants' ? 'active' : '' }}" href="{{ route('organizer.pageants.index') }}" @if($active === 'organizer-pageants') aria-current="page" @endif>Pageant overview</a><a class="staff-nav-link {{ $active === 'organizer-criteria' ? 'active' : '' }}" href="{{ route('organizer.criteria.index') }}" @if($active === 'organizer-criteria') aria-current="page" @endif>Criteria</a>@endif @endif
    <a class="staff-nav-link {{ $active === 'events' ? 'active' : '' }}" href="{{ route('staff.events.index') }}" @if($active === 'events') aria-current="page" @endif>Published events</a>
</nav><main id="main-content" class="staff-main" tabindex="-1">{{ $slot }}<footer class="staff-footer">© {{ date('Y') }} Asian Development Foundation College</footer></main></div>
</body></html>