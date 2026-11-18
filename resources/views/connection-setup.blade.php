<!DOCTYPE html>
<html lang="en"><head>
    <meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Database connection check | ADFC</title>
    <link rel="stylesheet" href="{{ asset('staff-auth.css') }}">
    <link rel="stylesheet" href="{{ asset('action-buttons.css') }}?v={{ filemtime(public_path('action-buttons.css')) }}">
</head><body>
<header class="auth-header"><a class="auth-brand" href="{{ route('home') }}"><span aria-hidden="true"><img src="{{ asset('images/adfc-logo.jpg') }}" alt="" style="width:100%;height:100%;object-fit:contain;border-radius:inherit"></span><span><strong>ADFC</strong><small>EVENT TABULATION</small></span></a><a href="{{ route('login') }}">Back to sign in</a></header>
<main class="auth-main" id="main-content"><div class="auth-card">
    <aside class="auth-welcome"><span class="auth-eyebrow">THIS DEVICE</span><h1>Database<br><em>connection.</em></h1><p>Check whether this installation can sign in to its configured OneCampus database.</p></aside>
    <div class="auth-content"><section class="auth-panel" aria-labelledby="connection-heading">
        <h2 id="connection-heading">Check your connection</h2>
        <p>This check uses the database credentials already configured on this device. It does not change settings or database records.</p>
        @if(session('connection_result'))<div class="auth-message {{ session('connection_result.type') === 'success' ? 'success' : 'error' }}" role="status">{{ session('connection_result.message') }}</div>@endif
        @if($errors->any())<div class="auth-message error" role="alert"><ul>@foreach($errors->all() as $error)<li>{{ $error }}</li>@endforeach</ul></div>@endif
        <form method="POST" action="{{ route('connection.test') }}" class="auth-form">@csrf
            <label for="server-host">Server IPv4 address</label><input id="server-host" name="host" value="{{ old('host', $host) }}" required inputmode="decimal" autocomplete="off" placeholder="192.168.109.211">
            <label for="server-port">Port</label><input id="server-port" name="port" type="number" value="{{ old('port', $port) }}" min="1" max="65535" required>
            <p>Configured database: <strong>{{ $database }}</strong></p>
            <button type="submit">Test database connection</button>
        </form>
        <p class="auth-switch">To use another address, update <code>DB_HOST</code> and <code>DB_PORT</code> in the local <code>.env</code> file and restart the application. Credentials are not shown here.</p>
    </section></div>
</div></main></body></html>