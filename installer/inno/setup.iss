; ==============================================================================
; Script de Instalación Profesional para BotFlow (Inno Setup 6)
; ==============================================================================

#define MyAppName "BotFlow"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "BotFlow Team"
#define MyAppURL "https://github.com/botflow"
#define MyAppExeName "BotFlow.exe"
#define MyInstallerName "BotFlow-Setup"

[Setup]
; Identificador único de la aplicación (GUID) para Windows
AppId={{8B5C0674-6A24-4B41-86FA-D5F9616239AC}}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} v{#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}

; Directorio por defecto: C:\Program Files\BotFlow (o AppData si es modo usuario)
DefaultDirName={autopf}\{#MyAppName}
DefaultGroupName={#MyAppName}
AllowNoIcons=yes

; Configuración de salida
OutputDir=..\..\dist\installer
OutputBaseFilename={#MyInstallerName}
SetupIconFile=installer_icon.ico
UninstallDisplayIcon={app}\{#MyAppExeName}

; Compresión máxima LZMA2
Compression=lzma2/ultra64
SolidCompression=yes

; Aspecto moderno
WizardStyle=modern
DisableProgramGroupPage=auto

; Permite al usuario instalar para todos los usuarios o solo para su perfil
PrivilegesRequiredOverridesAllowed=commandline dialog
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes
RestartApplications=no

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; Incluye la distribución completa de la app (ejecutable, runtime JVM, app/*.cfg y *.jar)
Source: "..\..\dist\BotFlow\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
; Acceso directo en el Menú Inicio
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; IconFilename: "{app}\{#MyAppExeName}"
Name: "{group}\{cm:UninstallProgram,{#MyAppName}}"; Filename: "{uninstallexe}"

; Acceso directo opcional en el Escritorio
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon; IconFilename: "{app}\{#MyAppExeName}"

[Run]
; Opción de ejecutar la aplicación al finalizar la instalación
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
