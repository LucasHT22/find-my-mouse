#Persistent
#NoEnv
SetBatchLines, -1
CoordMode, Mouse
SetTimer, CheckMouse, 30

normalCursor := "C:\Cursors\arrow_m.cur"
bigCursor    := "C:\Cursors\ubig.cur"

lastX := 0
lastY := 0
lastTime := A_TickCount
cursorBig := false

CheckMouse:
    MouseGetPos, x, y
    now := A_TickCount
    dx := x - lastX
    dy := y - lastY
    dist := Sqrt(dx*dx + dy*dy)
    dt := now - lastTime

    if (dt > 0) {
        speed := dist / dt
        if (speed > 1.5) {
            if (!cursorBig) {
                DllCall("SetSystemCursor", "UInt", LoadCursor(bigCursor), "Int", 32512) ; IDC_ARROW
                cursorBig := true
                SetTimer, ResetCursor, -400 ; volta ao normal após 400ms
            }
        }
    }

    lastX := x
    lastY := y
    lastTime := now
return

ResetCursor:
    DllCall("SetSystemCursor", "UInt", LoadCursor(normalCursor), "Int", 32512) ; IDC_ARROW
    cursorBig := false
return

LoadCursor(file) {
    return DllCall("LoadCursorFromFile", "Str", file, "Ptr")
}
