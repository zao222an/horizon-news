$ErrorActionPreference = "Stop"

$repo = "zao222an/horizon-news"
$workflow = "daily-summary.yml"
$gh = "C:\Users\Administrator\Desktop\github\tools\gh_2.108.0\bin\gh.exe"
$today = Get-Date
$datePath = $today.ToString("yyyy/MM/dd")
$publishedUrl = "https://zao222an.github.io/horizon-news/$datePath/summary-zh.html"
$logPath = Join-Path $PSScriptRoot "..\data\scheduler.log"

function Write-Log {
    param([string]$Message)

    $line = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss zzz"), $Message
    Add-Content -LiteralPath $logPath -Value $line -Encoding UTF8
}

try {
    $cacheBuster = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    $response = Invoke-WebRequest -Uri "${publishedUrl}?v=$cacheBuster" `
        -Headers @{ "User-Agent" = "Horizon-Daily-Scheduler" } `
        -TimeoutSec 20
    if ($response.StatusCode -eq 200) {
        Write-Log "Today's digest already exists; no action taken."
        exit 0
    }
}
catch {
    if ($_.Exception.Response.StatusCode.value__ -ne 404) {
        Write-Log ("Publish check failed; attempting dispatch. Error: " + $_.Exception.Message)
    }
}

try {
    & $gh workflow run $workflow --repo $repo --ref main
    if ($LASTEXITCODE -ne 0) {
        throw "gh workflow run exited with code $LASTEXITCODE"
    }
    Write-Log "Dispatched the daily digest workflow."
    exit 0
}
catch {
    Write-Log ("Dispatch failed: " + $_.Exception.Message)
    exit 1
}
