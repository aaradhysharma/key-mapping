; Remap Copilot key to launch Cursor

; Auto-elevate to ensure hook works with elevated apps
if !A_IsAdmin {
	Run A_AhkPath " /restart *RunAs " A_ScriptFullPath
	ExitApp
}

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

; Version 0.0.3
