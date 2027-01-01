' Keeps the PC awake by sending a Caps Lock keypress

Set wsc = CreateObject("WScript.Shell")

Set wmi = GetObject("winmgmts:\\.\root\cimv2")
scriptName = Replace(WScript.ScriptName, "'", "''")
instanceCount = 0

Set processes = wmi.ExecQuery( _
    "SELECT CommandLine FROM Win32_Process " & _
    "WHERE Name = 'wscript.exe' OR Name = 'cscript.exe'")

For Each proc In processes
    If Not IsNull(proc.CommandLine) Then
        If InStr(1, proc.CommandLine, scriptName, vbTextCompare) > 0 Then
            instanceCount = instanceCount + 1
        End If
    End If
Next

If instanceCount > 1 Then
    WScript.Quit
End If

Do
    If IsAllowedTime() Then
        ' Toggle Caps Lock twice (no visible change)
        wsc.SendKeys "{NUMLOCK}"
        WScript.Sleep 300
        wsc.SendKeys "{NUMLOCK}"
    End If

    ' Wait 5 minutes before checking again
    WScript.Sleep 5 * 60 * 1000
Loop

Function IsAllowedTime()

    Dim d, mins

    ' Weekday():
    ' 1 = Sunday
    ' 2 = Monday
    ' 3 = Tuesday
    ' 4 = Wednesday
    ' 5 = Thursday
    ' 6 = Friday
    ' 7 = Saturday

    d = Weekday(Date)

    ' Minutes since midnight
    mins = Hour(Time) * 60 + Minute(Time)

    IsAllowedTime = False

    Select Case d

        ' Wednesday 18:10 PM onwards
        Case 4
            If mins >= (18 * 60 + 10) Then
                IsAllowedTime = True
            End If

        ' Thursday 12:00 AM - 7:10 AM
        '      and 18:10 PM onwards
        Case 5
            If mins < (7 * 60 + 10) _
               Or mins >= (18 * 60 + 10) Then
                IsAllowedTime = True
            End If

        ' Friday 12:00 AM - 7:10 AM
        ' Case 6
        '     If mins < (7 * 60 + 10) Then
        '         IsAllowedTime = True
        '     End If

        ' Friday 12:00 AM - 7:10 AM OR 14:30 PM - 23:00 PM
        Case 6
            If mins < (7 * 60 + 10) _
               Or (mins >= (14 * 60 + 30) And mins <= (23 * 60)) Then
                IsAllowedTime = True
            End If

        ' Saturday 6:30 AM - 15:10 PM
        Case 7
            If mins >= (6 * 60 + 30) _
               And mins < (15 * 60 + 10) Then
                IsAllowedTime = True
            End If

        ' Sunday 6:30 AM - 15:10 PM
        Case 1
            If mins >= (6 * 60 + 30) _
               And mins < (15 * 60 + 10) Then
                IsAllowedTime = True
            End If

    End Select

End Function