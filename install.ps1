$ErrorActionPreference = 'Stop'
$Repo   = 'wj8n/roblox-logger'   # <-- podmień
$Branch = 'main'
$Url    = "https://raw.githubusercontent.com/$Repo/$Branch/logger.py"
$Dir    = Join-Path $env:LOCALAPPDATA 'RobloxLogger'
$File   = Join-Path $Dir 'logger.py'

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
         ).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) {
    Write-Host 'wlacz jako administrator' -ForegroundColor Yellow
}

# znajdź Pythona
$py = $null; $pyArgs = @()
if (Get-Command py -ErrorAction SilentlyContinue) { $py = 'py'; $pyArgs = @('-3') }
elseif (Get-Command python -ErrorAction SilentlyContinue) { $py = 'python' }

if (-not $py) {
    Write-Host '' -ForegroundColor Cyan
    winget install -e --id Python.Python.3.12 --silent --accept-package-agreements --accept-source-agreements
    $env:Path = [Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [Environment]::GetEnvironmentVariable('Path','User')
    if (Get-Command py -ErrorAction SilentlyContinue) { $py = 'py'; $pyArgs = @('-3') }
    elseif (Get-Command python -ErrorAction SilentlyContinue) { $py = 'python' }
}

if (-not $py) { throw 'Zainstaluj recznie pythona i uruchom ponownie' }

New-Item -ItemType Directory -Force -Path $Dir | Out-Null
Write-Host '' -ForegroundColor Cyan
Invoke-WebRequest $Url -OutFile $File -UseBasicParsing

Write-Host '' -ForegroundColor Cyan
$env:RL_SHOWCONSOLE = '1'
& $py @pyArgs $File

Write-Host ''
Write-Host "Instalacja Launchera OPKA nie udała się" -ForegroundColor Green
if ($Host.Name -eq 'ConsoleHost') { Read-Host 'Enter, aby zamknąć' | Out-Null }
