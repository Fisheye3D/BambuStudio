; Windows installer for the Fisheye3D build. It installs for the current user, in its own folder and
; with its own name, so it never replaces the official Bambu Studio.
; makensis /DSOURCE=<folder with bambu-studio.exe> /DOUTPUT=<setup.exe> /DVERSION=<version> installer.nsi
Unicode true
SetCompressor /SOLID lzma
!include MUI2.nsh
!include FileFunc.nsh

!define NAME "Bambu Studio Fisheye3D"
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\BambuStudio-Fisheye3D"

Name "${NAME}"
OutFile "${OUTPUT}"
RequestExecutionLevel user
!define MUI_ICON "..\..\resources\images\BambuStudio.ico"
!define MUI_UNICON "..\..\resources\images\BambuStudio.ico"
!define MUI_WELCOMEPAGE_TEXT "This is an unofficial build of Bambu Studio with Fisheye3D's changes.$\r$\n$\r$\nIt installs next to the official Bambu Studio and doesn't replace it. Both use the same settings and presets.$\r$\n$\r$\nClose ${NAME} before you continue."
!define MUI_FINISHPAGE_RUN "$INSTDIR\bambu-studio.exe"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

; The folder is fixed, because updating and uninstalling delete all of it.
Function .onInit
  StrCpy $INSTDIR "$LOCALAPPDATA\Programs\BambuStudio-Fisheye3D"
FunctionEnd

Section
  ClearErrors
  Delete "$INSTDIR\BambuStudio.dll"
  IfErrors 0 +3
    MessageBox MB_OK|MB_ICONSTOP "${NAME} is still open. Close it and run this installer again." /SD IDOK
    Abort
  RMDir /r "$INSTDIR"
  ClearErrors
  SetOutPath "$INSTDIR"
  File /r "${SOURCE}\*"
  IfErrors 0 +2
    Abort "Some files could not be installed."
  WriteUninstaller "$INSTDIR\uninstall.exe"
  CreateShortcut "$SMPROGRAMS\${NAME}.lnk" "$INSTDIR\bambu-studio.exe"
  CreateShortcut "$DESKTOP\${NAME}.lnk" "$INSTDIR\bambu-studio.exe"
  WriteRegStr HKCU "${KEY}" "DisplayName" "${NAME}"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "${VERSION}"
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\bambu-studio.exe"
  WriteRegStr HKCU "${KEY}" "Publisher" "Fisheye3D"
  WriteRegStr HKCU "${KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\uninstall.exe"'
  WriteRegStr HKCU "${KEY}" "QuietUninstallString" '"$INSTDIR\uninstall.exe" /S'
  WriteRegDWORD HKCU "${KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${KEY}" "NoRepair" 1
  ${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
  WriteRegDWORD HKCU "${KEY}" "EstimatedSize" $0
SectionEnd

Function un.onInit
  StrCpy $INSTDIR "$LOCALAPPDATA\Programs\BambuStudio-Fisheye3D"
FunctionEnd

; The settings stay, because the official Bambu Studio uses them too.
Section Uninstall
  Delete "$SMPROGRAMS\${NAME}.lnk"
  Delete "$DESKTOP\${NAME}.lnk"
  RMDir /r "$INSTDIR"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
