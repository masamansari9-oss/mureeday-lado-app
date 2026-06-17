$ErrorActionPreference = "Stop"

$AppDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Url = "http://localhost:4000/"
$HealthUrl = "http://127.0.0.1:4000/api/leaderboard"

function Test-LudoServer {
  try {
    Invoke-WebRequest -Uri $HealthUrl -UseBasicParsing -TimeoutSec 2 | Out-Null
    return $true
  } catch {
    return $false
  }
}

if (-not (Test-LudoServer)) {
  Start-Process -FilePath "npm.cmd" -ArgumentList "start" -WorkingDirectory $AppDir -WindowStyle Hidden

  for ($i = 0; $i -lt 30; $i += 1) {
    Start-Sleep -Milliseconds 500
    if (Test-LudoServer) { break }
  }
}

Start-Process $Url
