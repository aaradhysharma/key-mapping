; Remap Copilot key to launch Cursor

; Auto-elevate to ensure hook works with elevated apps
if !A_IsAdmin {
	Run A_AhkPath " /restart *RunAs " A_ScriptFullPath
	ExitApp
}

; Show tiny version overlay at bottom-right
version := "v0.0.4"
TraySetIcon(, 1)
Gui, New, +AlwaysOnTop -Caption +ToolWindow +E0x20 +HwndhVer
Gui, Margin, 8, 6
Gui, Color, 1E1E1E
Gui, Font, s9 cFFFFFF, Segoe UI
Gui, Add, Text,, % "Copilot → Cursor  " version
Gui, Show, NoActivate x%A_ScreenWidth%-180 y%A_ScreenHeight%-60 AutoSize
SetTimer () => (Gui, Destroy), -2000

; Known possibilities for Copilot key on some keyboards
; - SC159 (observed on some ASUS models)
; - vkE3 (Copilot virtual key on newer builds)
; - #c (Win+C) as a fallback when OEM key routes to Win+C

; Target app path (confirmed)
cursorPath := "C:\Users\aarad\AppData\Local\Programs\cursor\Cursor.exe"

LaunchCursor() {
	global cursorPath
	if FileExist(cursorPath) {
		Run cursorPath
	} else {
		try Run "cursor://"
		catch {
			MsgBox "Cursor not found. Update path in script.", "Copilot Remap", 48
		}
	}
}

; Primary scan code mapping
SC159::LaunchCursor()

; Virtual key mapping (some builds expose Copilot as vkE3)
vkE3::LaunchCursor()

; Fallback: if OEM routes to Win+C, intercept Win+C to launch Cursor
#c::LaunchCursor()

; Version 0.0.4
