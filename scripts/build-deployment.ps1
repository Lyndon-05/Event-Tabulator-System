param()

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$releaseRoot = Join-Path $root 'published'
$release = Join-Path $releaseRoot ('event-tabulation-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))

if (-not (Test-Path -LiteralPath (Join-Path $root 'vendor\autoload.php'))) {
    throw 'Composer dependencies are missing. Install the locked dependencies before packaging.'
}
if (Test-Path -LiteralPath $release) { throw "Release already exists: $release" }
New-Item -ItemType Directory -Path $release -Force | Out-Null

foreach ($directory in @('app', 'bootstrap', 'lang', 'public', 'resources', 'routes', 'vendor')) {
    Copy-Item -LiteralPath (Join-Path $root $directory) -Destination $release -Recurse
}
foreach ($file in @('artisan', 'composer.json', 'composer.lock')) {
    Copy-Item -LiteralPath (Join-Path $root $file) -Destination $release
}

# Compiled files can contain absolute paths or configuration from this machine.
$cache = Join-Path $release 'bootstrap\cache'
Get-ChildItem -LiteralPath $cache -File -Filter '*.php' | Remove-Item
foreach ($directory in @('storage\app\private\participant-photos', 'storage\framework\cache\data', 'storage\framework\sessions', 'storage\framework\views', 'storage\logs')) {
    New-Item -ItemType Directory -Path (Join-Path $release $directory) -Force | Out-Null
}
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'deployment.env.example') -Destination (Join-Path $release '.env.example')
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'deployment-setup.txt') -Destination (Join-Path $release 'SETUP.txt')
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'server-setup.ps1') -Destination $release
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'setup-server.bat') -Destination (Join-Path $release 'Setup Server.bat')
Write-Output "Deployment folder created: $release"
Write-Output 'No environment secrets, database dump, participant photos, sessions, or logs were included.'