; Startup + whatsapp-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "WhatsApp" '"$INSTDIR\WhatsApp.exe"'
  WriteRegStr HKCU "Software\Classes\whatsapp-windows" "" "URL:WhatsApp"
  WriteRegStr HKCU "Software\Classes\whatsapp-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\whatsapp-windows\shell\open\command" "" '"$INSTDIR\WhatsApp.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "WhatsApp"
  DeleteRegKey HKCU "Software\Classes\whatsapp-windows"
!macroend
