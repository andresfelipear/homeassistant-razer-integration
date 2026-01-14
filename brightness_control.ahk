; AutoHotkey v2 script to control brightness via Razer Command Dial
; This script intercepts keyboard shortcuts and runs PowerShell scripts
; All scripts must be in the same folder as this .ahk file

#Requires AutoHotkey v2.0

; Get the directory where this script is located
scriptDir := A_ScriptDir

; Ctrl + Right Alt + F13 = Increase Brightness (Clockwise)
; Using >! for Right Alt specifically
^>!F13::
{
    Run 'powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -NoProfile -File "' scriptDir '\increase_brightness.ps1"', , 'Hide'
}

; Ctrl + Right Alt + F14 = Decrease Brightness (Counterclockwise)
^>!F14::
{
    Run 'powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -NoProfile -File "' scriptDir '\decrease_brightness.ps1"', , 'Hide'
}

; Also support any Alt key (left or regular) as fallback
^!F13::
{
    Run 'powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -NoProfile -File "' scriptDir '\increase_brightness.ps1"', , 'Hide'
}

^!F14::
{
    Run 'powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -NoProfile -File "' scriptDir '\decrease_brightness.ps1"', , 'Hide'
}
