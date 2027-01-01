Option Explicit

Dim applications, application
Dim wmi, processes, process
Dim shell, windows, window
Dim i, executable
Dim fso, tempFolder, tempFile, tempScript, normalCloseScript

applications = Array("chrome.exe", "msedge.exe", "firefox.exe", _
                     "Code.exe", "RadioOnline.exe")

Set wmi = GetObject("winmgmts:\\.\root\cimv2")
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

normalCloseScript = _
"$targets = @('chrome', 'msedge', 'firefox', 'Code', 'RadioOnline')" & vbCrLf & _
"Get-Process | Where-Object { $targets -contains $_.ProcessName } | ForEach-Object { [void]$_.CloseMainWindow() }" & vbCrLf

tempFolder = fso.GetSpecialFolder(2)
tempFile = tempFolder & "\bundle-scripts-normal-close.ps1"

On Error Resume Next
Set tempScript = fso.CreateTextFile(tempFile, True)
If Err.Number = 0 Then
    tempScript.Write normalCloseScript
    tempScript.Close
    shell.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -File """ & tempFile & """", 0, True
End If
Err.Clear
On Error GoTo 0

WScript.Sleep 5000

For Each application In applications
    On Error Resume Next
    Set processes = wmi.ExecQuery( _
        "SELECT * FROM Win32_Process WHERE Name='" & application & "'")

    If Err.Number = 0 Then
        For Each process In processes
            process.Terminate
        Next
    End If

    Err.Clear
    On Error GoTo 0
Next

On Error Resume Next
fso.DeleteFile tempFile, True
Err.Clear
On Error GoTo 0

Set shell = CreateObject("Shell.Application")
Set windows = shell.Windows

For i = windows.Count - 1 To 0 Step -1
    On Error Resume Next
    Set window = windows.Item(i)

    If Err.Number = 0 And Not window Is Nothing Then
        executable = fso.GetFileName(window.FullName)

        If LCase(executable) = "explorer.exe" Then
            window.Quit
        End If
    End If

    Err.Clear
    On Error GoTo 0
Next