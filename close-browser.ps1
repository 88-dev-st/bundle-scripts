
# Close Google Chrome and Microsoft Edge
# 1. Normal close
# 2. Handle Leave Page confirmation
# 3. Force close if necessary

Add-Type -AssemblyName System.Windows.Forms

$browsers = @("chrome", "msedge")

foreach ($browser in $browsers) {

    $processes = Get-Process -Name $browser -ErrorAction SilentlyContinue |
        Where-Object { $_.MainWindowHandle -ne 0 }

    if (-not $processes) {
        Write-Host "$browser is not running."
        continue
    }

    Write-Host "`nClosing $browser..."

    # STEP 1: Normal close
    foreach ($process in $processes) {
        [void]$process.CloseMainWindow()
    }

    Start-Sleep -Seconds 3

    $remaining = Get-Process -Name $browser -ErrorAction SilentlyContinue

    # STEP 2: Handle possible confirmation dialog
    if ($remaining) {
        Write-Host "Browser still running. Sending ENTER..."

        [System.Windows.Forms.SendKeys]::SendWait("{ENTER}")

        Start-Sleep -Seconds 3
    }

    # STEP 3: Force close if still running
    $remaining = Get-Process -Name $browser -ErrorAction SilentlyContinue

    if ($remaining) {
        Write-Host "Normal close unsuccessful. Force closing $browser..."

        Stop-Process -Name $browser -Force -ErrorAction SilentlyContinue

        Start-Sleep -Seconds 2
    }

    if (Get-Process -Name $browser -ErrorAction SilentlyContinue) {
        Write-Host "WARNING: $browser is still running."
    }
    else {
        Write-Host "$browser successfully closed."
    }
}

Write-Host "`nAll browser operations completed."
