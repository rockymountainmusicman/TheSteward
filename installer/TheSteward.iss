; Inno Setup script, built by the CI workflow (see .github/workflows/build.yml)
[Setup]
AppId={{57FC55FB-C3ED-433F-B213-EFBE03688A30}
AppName=The Steward
AppVersion=0.1.0
AppPublisher=TheSteward Audio
DefaultDirName={autopf}\The Steward
DisableProgramGroupPage=yes
SourceDir=..
OutputDir=installer\Output
OutputBaseFilename=TheSteward-Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin

[Types]
Name: "full"; Description: "Full installation"
Name: "custom"; Description: "Custom installation"; Flags: iscustom

[Components]
Name: "vst3"; Description: "VST3 plugin"; Types: full custom; Flags: fixed
Name: "standalone"; Description: "Standalone application"; Types: full

[Files]
Source: "dist\VST3\The Steward.vst3\*"; DestDir: "{commoncf64}\VST3\The Steward.vst3"; Flags: recursesubdirs createallsubdirs ignoreversion; Components: vst3
Source: "dist\Standalone\The Steward.exe"; DestDir: "{app}"; Flags: ignoreversion skipifsourcedoesntexist; Components: standalone

[Icons]
Name: "{autoprograms}\The Steward"; Filename: "{app}\The Steward.exe"; Components: standalone
