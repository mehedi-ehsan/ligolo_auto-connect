# persistent-agent.ps1
$agentPath = "C:\Users\Administrator\Desktop\agent.exe"
$proxyAddr = "172.16.8.120:21601"
$pidFile   = "$env:TEMP\agent_runner.pid"

# Prevent a second copy of this watchdog from running
if (Test-Path $pidFile) {
    $oldPid = Get-Content $pidFile
    if (Get-Process -Id $oldPid -ErrorAction SilentlyContinue) {
        Write-Host "Watchdog already running (PID $oldPid). Exiting."
        exit
    }
}
$PID | Out-File $pidFile -Force

while ($true) {
    # Kill any stray agent.exe before starting a fresh one
    Get-Process -Name "agent" -ErrorAction SilentlyContinue | Stop-Process -Force

    Write-Host "$(Get-Date -Format 'HH:mm:ss') Starting agent..."
    $proc = Start-Process -FilePath $agentPath `
        -ArgumentList "-connect $proxyAddr --ignore-cert" `
        -WindowStyle Hidden -PassThru

    # Block here until agent.exe itself exits (crash, kill, network drop)
    $proc.WaitForExit()

    Write-Host "$(Get-Date -Format 'HH:mm:ss') Agent exited, reconnecting in 5s..."
    Start-Sleep -Seconds 5
}
