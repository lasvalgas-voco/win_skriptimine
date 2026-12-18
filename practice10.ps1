$count = 0

do {
    $proc = Get-Process Notepad -ErrorAction SilentlyContinue
    if ($proc) {
        Write-Host "Notepad is running"
        $count++
        Start-Sleep -Seconds 1
    }
} until (-not $proc)

$count