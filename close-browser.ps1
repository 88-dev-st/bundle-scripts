
# Close Google Chrome, Microsoft Edge, Mozilla Firefox, Visual Studio Code, and World Live Radio

$applications = @("chrome", "msedge", "firefox", "Code", "RadioOnline")

foreach ($application in $applications) {
    $process = Get-Process -Name $application -ErrorAction SilentlyContinue

    if ($process) {
        Write-Host "Closing $application..."
        Stop-Process -Name $application -Force
    }
    else {
        Write-Host "$application is not running."
    }
}

$shellApplication = New-Object -ComObject Shell.Application
$shellWindows = $shellApplication.Windows()

for ($i = $shellWindows.Count - 1; $i -ge 0; $i--) {
    try {
        $window = $shellWindows.Item($i)
        $windowExecutable = [System.IO.Path]::GetFileName([string]$window.FullName)

        if ($windowExecutable -ieq "explorer.exe") {
            Write-Host "Closing File Explorer window..."
            $window.Quit()
        }
    }
    catch {
        Write-Warning "Could not inspect or close a File Explorer window: $($_.Exception.Message)"
    }
}

Write-Host "Application closing operation completed."
