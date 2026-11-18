<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Administrator sign in | ADFC</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('staff-auth.css') }}">
<link rel="stylesheet" href="{{ asset('action-buttons.css') }}?v={{ filemtime(public_path('action-buttons.css')) }}"><link rel="stylesheet" href="{{ asset('password-visibility.css') }}?v={{ filemtime(public_path('password-visibility.css')) }}"><script defer src="{{ asset('password-visibility.js') }}?v={{ filemtime(public_path('password-visibility.js')) }}"></script></head>
<body>
    <a class="auth-skip" href="#auth-main">Skip to main content</a>
    <header class="auth-header"><a class="auth-brand" href="{{ route('home') }}"><span aria-hidden="true"><img src="{{ asset('images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><a href="{{ route('home') }}">← Back to home</a></header>
    <main id="auth-main" tabindex="-1" class="auth-main">
        <div class="auth-card" data-initial-panel="login">
            <aside class="auth-welcome" aria-label="Administrator account information">
                <span class="auth-eyebrow">ADFC COMMUNITY</span><h1>Administrator<br><em>workspace.</em></h1>
                <p>Manage your events and help every competition come together.</p>
                <div class="auth-welcome-note"><span aria-hidden="true"></span> Administrator access requires an authorized account.</div>
            </aside>
            <div class="auth-content">
                <div class="auth-role">Administrator <span>STAFF ACCESS</span></div>
                @if(session('status'))<div class="auth-message success" role="status">{{ session('status') }}</div>@endif
                @if($errors->any())<div class="auth-message error" role="alert" tabindex="-1" id="login-error"><strong>Please review your information.</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div><script>document.addEventListener('DOMContentLoaded', () => document.getElementById('login-error').focus());</script>@endif
                <section class="auth-panel" aria-labelledby="login-heading">
                    <h2 id="login-heading">Welcome back.</h2><p>Sign in with your administrator account.</p>
                    <form method="POST" action="{{ route('login.submit') }}" class="auth-form">@csrf
                        <label for="admin-username">Username</label><input id="admin-username" name="username" value="{{ old('username') }}" required maxlength="50" autocomplete="username" @error('username') aria-invalid="true" aria-describedby="admin-username-error" @enderror>
                        @error('username')<span id="admin-username-error">{{ $message }}</span>@enderror
                        <label for="admin-password">Password</label><input id="admin-password" name="password" type="password" required autocomplete="current-password" @error('password') aria-invalid="true" aria-describedby="admin-password-error" @enderror>
                        @error('password')<span id="admin-password-error">{{ $message }}</span>@enderror
                        <button type="submit">Sign in <span aria-hidden="true">→</span></button>
                    </form>
                    @if(in_array(request()->server('REMOTE_ADDR'), ['127.0.0.1', '::1'], true) && in_array(strtolower(request()->getHost()), ['localhost', '127.0.0.1', '::1', '[::1]'], true))<p class="auth-switch"><a href="{{ route('connection.setup') }}">Check database connection</a></p>@endif
                    @if(in_array(request()->server('REMOTE_ADDR'), ['127.0.0.1', '::1'], true) && in_array(strtolower(request()->getHost()), ['localhost', '127.0.0.1', '::1', '[::1]'], true))<p class="auth-switch"><a href="{{ route('first-admin.setup') }}">Set up first event administrator</a></p>@endif
                </section>
            </div>
        </div>
        <p class="auth-footer">© {{ date('Y') }} Asian Development Foundation College</p>
    </main>
</body>
</html>