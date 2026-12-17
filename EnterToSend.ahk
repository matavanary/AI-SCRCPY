#Requires AutoHotkey v2.0
#SingleInstance Force

#HotIf WinActive("ahk_exe scrcpy.exe")

; --- Enter: Tab 2 ครั้งแล้วส่ง (LINE / OMI) ---
$Enter::SendTabsAndEnter(2)

; --- Ctrl + Enter: Tab 1 ครั้งแล้วส่ง (Instagram) ---
$^Enter::SendTabsAndEnter(1)

; --- Shift + Enter: ขึ้นบรรทัดใหม่ ---
+Enter::Send("+{Enter}")

; --- F8: พักการทำงานชั่วคราว (เผื่ออยากใช้ Enter แบบปกติ) ---
F8:: {
    Suspend(-1)
    ToolTip(A_IsSuspended ? "⏸️ ปิด EnterToSend ชั่วคราว" : "▶️ เปิด EnterToSend ปกติ")
    SetTimer(() => ToolTip(), -1500)
}

#HotIf

SendTabsAndEnter(tabCount) {
    ; หน่วงเวลาเล็กน้อยเพื่อให้ Android ขยับ Focus ทัน
    SetKeyDelay 35, 25
    SendEvent("{Tab " tabCount "}{Enter}")
}
