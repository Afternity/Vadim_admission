[Setup]
AppId=SportApp.Exam.Egorov
AppName=SportApp Egorov
AppVersion=1.2.0
DefaultDirName={localappdata}\Programs\SportApp.Egorov
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
OutputDir=..\publish
OutputBaseFilename=SportApp-Egorov-setup
SetupIconFile=..\src\SportApp\Images\app.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
UninstallDisplayIcon={app}\App.exe

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; Flags: unchecked

[Files]
Source: "..\publish\App.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\publish\*.dll"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist
Source: "..\publish\Images\*"; DestDir: "{app}\Images"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\SportApp Egorov"; Filename: "{app}\App.exe"
Name: "{autodesktop}\SportApp Egorov"; Filename: "{app}\App.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\App.exe"; Description: "{cm:LaunchProgram,SportApp Egorov}"; Flags: nowait postinstall skipifsilent
