param([switch]$SelfTest)

$ErrorActionPreference = 'Stop'

function Set-EnvValue([string]$Content, [string]$Name, [string]$Value) {
    if ($Value -match '[\r\n\x00]') { throw 'Values cannot contain line breaks or null characters.' }
    $escaped = $Value.Replace('\', '\\').Replace('"', '\"').Replace('$', '\$')
    $line = $Name + '="' + $escaped + '"'
    $pattern = '(?m)^[ \t]*' + [regex]::Escape($Name) + '[ \t]*=[^\r\n]*'
    if ([regex]::IsMatch($Content, $pattern)) {
        if ([regex]::Matches($Content, $pattern).Count -ne 1) { throw "Duplicate $Name entries in .env; resolve them manually." }
        return [regex]::Replace($Content, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($match) $line })
    }
    return $Content.TrimEnd("`r", "`n") + "`r`n" + $line + "`r`n"
}

function Build-Configuration([string]$Content, [string]$HostAddress, [string]$Port, [string]$Username, [string]$Password) {
    $ip = $null
    if (-not [Net.IPAddress]::TryParse($HostAddress, [ref]$ip) -or $ip.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetwork -or $HostAddress -notmatch '^\d{1,3}(\.\d{1,3}){3}$') {
        throw 'Enter a valid IPv4 address, such as 192.168.109.211.'
    }
    $portNumber = 0
    if (-not [int]::TryParse($Port, [ref]$portNumber) -or $portNumber -lt 1 -or $portNumber -gt 65535) { throw 'Port must be between 1 and 65535.' }
    $Content = Set-EnvValue $Content 'DB_HOST' $ip.ToString()
    $Content = Set-EnvValue $Content 'DB_PORT' $portNumber.ToString()
    if ($Username -ne '') { $Content = Set-EnvValue $Content 'DB_USERNAME' $Username }
    if ($Password -ne '') { $Content = Set-EnvValue $Content 'DB_PASSWORD' $Password }
    if ($Content -notmatch '(?m)^[ \t]*APP_KEY[ \t]*=[ \t]*(?:base64:[A-Za-z0-9+/=]+|["''][^"''\r\n]+["'']|[^\s"'']+)[ \t]*\r?$') {
        $bytes = New-Object byte[] 32
        $rng = [Security.Cryptography.RandomNumberGenerator]::Create()
        try { $rng.GetBytes($bytes) } finally { $rng.Dispose() }
        $Content = Set-EnvValue $Content 'APP_KEY' ('base64:' + [Convert]::ToBase64String($bytes))
    }
    if ($Content -notmatch '(?m)^[ \t]*DB_USERNAME[ \t]*=[ \t]*(?:["''][^"''\r\n]+["'']|[^\s"'']+)[ \t]*\r?$') { throw 'Enter the database username supplied by your administrator.' }
    return $Content
}

if ($SelfTest) {
    $result = Build-Configuration "APP_KEY=`r`nDB_HOST=127.0.0.1`r`nDB_USERNAME=existing`r`nDB_PASSWORD=existing`r`n" '192.168.109.211' '3306' '' ''
    if ($result -notmatch 'DB_HOST="192\.168\.109\.211"' -or $result -notmatch 'DB_PASSWORD=existing' -or $result -notmatch 'APP_KEY="base64:') { throw 'Configuration self-test failed.' }
    try { Build-Configuration $result '999.1.1.1' '3306' '' '' | Out-Null; throw 'Invalid address was accepted.' } catch { if ($_.Exception.Message -eq 'Invalid address was accepted.') { throw } }
    $unchanged = Build-Configuration $result '192.168.109.211' '3306' '' ''
    if (($result -split "`n" | Where-Object { $_ -match '^APP_KEY=' }) -ne ($unchanged -split "`n" | Where-Object { $_ -match '^APP_KEY=' })) { throw 'Existing key changed.' }
    Write-Output 'PASS setup configuration validation and key preservation'
    exit 0
}

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()
$root = Split-Path -Parent $PSScriptRoot
if (Test-Path (Join-Path $PSScriptRoot 'artisan')) { $root = $PSScriptRoot }
$envPath = Join-Path $root '.env'
$templatePath = Join-Path $root '.env.example'
$form = New-Object Windows.Forms.Form
$form.Text = 'ADFC database server setup'
$form.ClientSize = New-Object Drawing.Size(510, 460)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedDialog'
$form.MaximizeBox = $false
$form.BackColor = [Drawing.Color]::White
$form.Font = New-Object Drawing.Font('Segoe UI', 10)

function Add-Label([string]$Text, [int]$Y, [int]$Height = 23) {
    $label = New-Object Windows.Forms.Label
    $label.Text = $Text; $label.SetBounds(24, $Y, 455, $Height)
    $form.Controls.Add($label)
}
function Add-Input([int]$Y, [string]$Value = '') {
    $input = New-Object Windows.Forms.TextBox
    $input.SetBounds(24, $Y, 455, 28); $input.Text = $Value
    $form.Controls.Add($input)
    return $input
}
Add-Label 'Connect to the OneCampus database server' 18 28
Add-Label 'Server IPv4 address' 58
$hostInput = Add-Input 83 '192.168.109.211'
Add-Label 'Database port' 121
$portInput = Add-Input 146 '3306'
Add-Label 'Database username (leave blank to keep existing)' 184
$userInput = Add-Input 209
Add-Label 'Database password (leave blank to keep existing)' 247
$passwordInput = Add-Input 272
$passwordInput.UseSystemPasswordChar = $true
Add-Label 'The database must already exist. Saving does not test the connection.' 316 44
$save = New-Object Windows.Forms.Button
$save.Text = 'Save settings'; $save.SetBounds(274, 379, 125, 40)
$cancel = New-Object Windows.Forms.Button
$cancel.Text = 'Cancel'; $cancel.SetBounds(134, 379, 125, 40)
$form.Controls.Add($save); $form.Controls.Add($cancel)
$form.AcceptButton = $save; $form.CancelButton = $cancel
$cancel.Add_Click({ $form.Close() })
$save.Add_Click({
    try {
        if (Test-Path -LiteralPath (Join-Path $root 'bootstrap\cache\config.php')) { throw 'Cached configuration exists. Ask your administrator to clear the Laravel configuration cache before using setup.' }
        if (Test-Path -LiteralPath $envPath) { $content = [IO.File]::ReadAllText($envPath) }
        elseif (Test-Path -LiteralPath $templatePath) { $content = [IO.File]::ReadAllText($templatePath) }
        else { throw 'The .env and .env.example files are missing.' }
        $content = Build-Configuration $content $hostInput.Text.Trim() $portInput.Text.Trim() $userInput.Text.Trim() $passwordInput.Text
        $temp = Join-Path $root ('.env.setup-' + [guid]::NewGuid().ToString('N'))
        try {
            [IO.File]::WriteAllText($temp, $content, (New-Object Text.UTF8Encoding($false)))
            if (Test-Path -LiteralPath $envPath) { [IO.File]::Replace($temp, $envPath, $null) }
            else { [IO.File]::Move($temp, $envPath) }
        } finally { if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Force } }
        $passwordInput.Clear()
        [Windows.Forms.MessageBox]::Show('Settings saved. Restart the application. This did not test the database connection; the server must permit this account and device.', 'Setup complete', 'OK', 'Information') | Out-Null
        $form.Close()
    } catch {
        [Windows.Forms.MessageBox]::Show($_.Exception.Message, 'Could not save settings', 'OK', 'Error') | Out-Null
    }
})
[void]$form.ShowDialog()