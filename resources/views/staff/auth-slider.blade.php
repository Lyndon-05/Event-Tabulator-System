<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>{{ $roleLabel }} {{ $initialPanel === 'login' ? 'sign in' : 'registration' }} | ADFC</title>
    <link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('staff-auth.css') }}"><script defer src="{{ asset('staff-auth.js') }}"></script>
<link rel="stylesheet" href="{{ asset('action-buttons.css') }}?v={{ filemtime(public_path('action-buttons.css')) }}"><link rel="stylesheet" href="{{ asset('password-visibility.css') }}?v={{ filemtime(public_path('password-visibility.css')) }}"><script defer src="{{ asset('password-visibility.js') }}?v={{ filemtime(public_path('password-visibility.js')) }}"></script></head>
<body>
    <a class="auth-skip" href="#auth-main">Skip to main content</a>
    <header class="auth-header"><a class="auth-brand" href="{{ route('home') }}"><span aria-hidden="true"><img src="{{ asset('images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><a href="{{ route('home') }}">← Back to home</a></header>
    <main id="auth-main" tabindex="-1" class="auth-main">
        <div class="auth-card" data-auth-slider data-initial-panel="{{ $initialPanel }}">
            <aside class="auth-welcome" aria-label="Staff account information">
                <span class="auth-eyebrow">ADFC COMMUNITY</span><h1>{{ $roleLabel }}<br><em>workspace.</em></h1>
                <p>One place to connect your role with the moments that matter.</p>
                <div class="auth-welcome-note"><span aria-hidden="true"></span> Applications are reviewed by an administrator.</div>
                @if($role !== 'judge')<a class="auth-welcome-action" href="{{ route('staff.register', $role) }}" data-switch-panel="register" data-welcome-for="login" @if($initialPanel !== 'login') hidden @endif>Apply for an account</a>@endif
                <a class="auth-welcome-action" href="{{ route('staff.login', $role) }}" data-switch-panel="login" data-welcome-for="register" @if($initialPanel !== 'register') hidden @endif>Sign in</a>
            </aside>
            <div class="auth-content">
                <div class="auth-role">{{ $roleLabel }} <span>STAFF ACCESS</span></div>
                @if(session('status'))<div class="auth-message success" role="status">{{ session('status') }}</div>@endif
                @if($errors->any())<div class="auth-message error" role="alert"><strong>Please review your information.</strong><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
                <div class="auth-panels">
                    <section class="auth-panel" data-auth-panel="login" @if($initialPanel !== 'login') hidden @endif aria-labelledby="login-heading">
                        <h2 id="login-heading" tabindex="-1">Welcome back.</h2><p>Sign in with your approved {{ $roleLabel }} account.</p>
                        <form method="POST" action="{{ route('staff.login.submit', $role) }}" class="auth-form">@csrf
                            <label for="login-username">Username</label><input id="login-username" name="username" value="{{ $initialPanel === 'login' ? old('username') : '' }}" required maxlength="50" autocomplete="username">
                            <label for="login-password">Password</label><input id="login-password" name="password" type="password" required autocomplete="current-password">
                            <button type="submit">Sign in <span aria-hidden="true">→</span></button>
                        </form>
                        @if($role !== 'judge')<p class="auth-switch">Need access? <a href="{{ route('staff.register', $role) }}" data-switch-panel="register">Apply for an account</a></p>@endif
                    </section>
                    @if($role !== 'judge')<section class="auth-panel" data-auth-panel="register" @if($initialPanel !== 'register') hidden @endif aria-labelledby="register-heading">
                        <h2 id="register-heading" tabindex="-1">Join the team.</h2><p>Apply for a {{ $roleLabel }} account. An administrator must approve your request before you can sign in.</p>
                        <form method="POST" action="{{ route('staff.register.submit', $role) }}" class="auth-form">@csrf
                            <label for="register-name">Full name</label><input id="register-name" name="full_name" value="{{ $initialPanel === 'register' ? old('full_name') : '' }}" required maxlength="150" autocomplete="name">
                            <label for="register-username">Username</label><input id="register-username" name="username" value="{{ $initialPanel === 'register' ? old('username') : '' }}" required maxlength="50" autocomplete="username">
                            <label for="register-password">Password</label><input id="register-password" name="password" type="password" required minlength="8" maxlength="72" autocomplete="new-password">
                            <label for="register-confirm">Confirm password</label><input id="register-confirm" name="password_confirmation" type="password" required minlength="8" maxlength="72" autocomplete="new-password">
                            <button type="submit">Submit application <span aria-hidden="true">→</span></button>
                        </form>
                        <p class="auth-switch">Already approved? <a href="{{ route('staff.login', $role) }}" data-switch-panel="login">Sign in</a></p>
                    </section>@endif
                </div>
            </div>
        </div>
        <p class="auth-footer">© {{ date('Y') }} Asian Development Foundation College</p>
    </main>
</body>
</html>