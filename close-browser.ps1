
# Close Google Chrome and Microsoft Edge

$browsers = @("chrome", "msedge")

foreach ($browser in $browsers) {
    $process = Get-Process -Name $browser -ErrorAction SilentlyContinue

    if ($process) {
        Write-Host "Closing $browser..."
        Stop-Process -Name $browser -Force
    }
    else {
        Write-Host "$browser is not running."
    }
}

Write-Host "Browser closing operation completed."
