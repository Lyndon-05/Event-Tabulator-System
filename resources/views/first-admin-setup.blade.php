<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>First administrator setup | ADFC</title>
<link rel="stylesheet" href="{{ asset('staff-auth.css') }}"><link rel="stylesheet" href="{{ asset('action-buttons.css') }}?v={{ filemtime(public_path('action-buttons.css')) }}"><link rel="stylesheet" href="{{ asset('password-visibility.css') }}?v={{ filemtime(public_path('password-visibility.css')) }}"><script defer src="{{ asset('password-visibility.js') }}?v={{ filemtime(public_path('password-visibility.js')) }}"></script>
</head><body>
<header class="auth-header"><a class="auth-brand" href="{{ route('login') }}"><span aria-hidden="true"><img src="{{ asset('images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><a href="{{ route('login') }}">Back to sign in</a></header>
<main class="auth-main" id="main-content"><div class="auth-card">
<aside class="auth-welcome"><span class="auth-eyebrow">ONE-TIME SETUP</span><h1>First event<br><em>administrator.</em></h1><p>Use this only with permission from your OneCampus administrator. Setup creates a shared user with Event Tabulation access.</p></aside>
<div class="auth-content"><section class="auth-panel" aria-labelledby="setup-heading"><h2 id="setup-heading">Create the first admin</h2>
<p>On this computer, run <code>php artisan event-admin:setup-code</code> and enter the private code below. The code expires in 30 minutes.</p>
@if($errors->any())<div class="auth-message error" role="alert" tabindex="-1" id="setup-error"><strong>Setup could not be completed.</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div><script>document.addEventListener('DOMContentLoaded', () => document.getElementById('setup-error').focus());</script>@endif
<form method="POST" action="{{ route('first-admin.store') }}" class="auth-form">@csrf
<label for="setup-token">One-time setup code</label><input id="setup-token" name="setup_token" type="password" required minlength="64" maxlength="64" autocomplete="off">
<label for="setup-name">Full name</label><input id="setup-name" name="full_name" value="{{ old('full_name') }}" required maxlength="150" autocomplete="name">
<label for="setup-user">Username</label><input id="setup-user" name="username" value="{{ old('username') }}" required maxlength="50" autocomplete="username">
<label for="setup-password">Password (at least 12 characters)</label><input id="setup-password" name="password" type="password" required minlength="12" maxlength="72" autocomplete="new-password">
<label for="setup-confirm">Confirm password</label><input id="setup-confirm" name="password_confirmation" type="password" required minlength="12" maxlength="72" autocomplete="new-password">
<button type="submit">Create first administrator</button></form>
</section></div></div></main></body></html>