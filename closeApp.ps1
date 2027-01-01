
# Close Google Chrome, Microsoft Edge, Mozilla Firefox, Visual Studio Code, and World Live Radio

$applications = @("chrome", "msedge", "firefox", "Code", "RadioOnline")

foreach ($application in $applications) {
    $process = Get-Process -Name $application -ErrorAction SilentlyContinue

    if ($process) {
        Stop-Process -Name $application -Force
    }
}

$shellApplication = New-Object -ComObject Shell.Application
$shellWindows = $shellApplication.Windows()

for ($i = $shellWindows.Count - 1; $i -ge 0; $i--) {
    try {
        $window = $shellWindows.Item($i)
        $windowExecutable = [System.IO.Path]::GetFileName([string]$window.FullName)

        if ($windowExecutable -ieq "explorer.exe") {
            $window.Quit()
        }
    }
    catch {
        continue
    }
}
