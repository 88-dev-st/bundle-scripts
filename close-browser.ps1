
# Gracefully close Google Chrome and Microsoft Edge

$browsers = @("chrome", "msedge")

foreach ($browser in $browsers) {

    $processes = Get-Process -Name $browser -ErrorAction SilentlyContinue |
        Where-Object { $_.MainWindowHandle -ne 0 }

    if ($processes) {
        Write-Host "Closing $browser normally..."

        foreach ($process in $processes) {
            $null = $process.CloseMainWindow()
        }

        # Allow browsers time to shut down
        Start-Sleep -Seconds 3

        Write-Host "$browser close request sent."
    }
    else {
        Write-Host "$browser is not running."
    }
}

Write-Host "Operation completed."
