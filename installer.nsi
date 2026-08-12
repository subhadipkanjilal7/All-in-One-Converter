; NSIS script for the Converter application
; Builds an installer that installs Converter.exe to Program Files and adds a desktop shortcut.

Name "Converter"
OutFile "dist\\Converter-Installer.exe"
InstallDir "$PROGRAMFILES\\Converter"
Page directory
Page instfiles

Section "Install"
    SetOutPath "$INSTDIR"
    SetOverwrite on
    File "dist\\Converter.exe"
    CreateShortcut "$DESKTOP\\Converter.lnk" "$INSTDIR\\Converter.exe"
SectionEnd

Section "Uninstall"
    Delete "$INSTDIR\\Converter.exe"
    Delete "$DESKTOP\\Converter.lnk"
    RMDir "$INSTDIR"
SectionEnd
