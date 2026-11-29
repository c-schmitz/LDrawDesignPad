{These sources are copyright (C) 2003-2011 Orion Pobursky.

This source is free software; you can redistribute it and/or
modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; either version 2
of the License, or (at your option) any later version.

This source is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; if not, write to the Free Software
Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA  02111-1307, USA.

-------------------------------------------------------------------------------}
{ Everything that depends on the operating system: running other programs,
  the folders LDDP keeps its files in, plugins and the program version. }
unit platformspecific;

{$mode delphi}

interface

uses
  SysUtils;

type
  // Plugins hand their result back through this callback
  TLDDPCallBack = procedure(strCBCompleteText, strCBSelText: PAnsiChar); stdcall;

const
  // File extension of plugin libraries
  {$IFDEF MSWINDOWS}
  PluginExtension = '.dll';
  {$ELSE}
    {$IFDEF DARWIN}
  PluginExtension = '.dylib';
    {$ELSE}
  PluginExtension = '.so';
    {$ENDIF}
  {$ENDIF}

  // Names the external programs may have, depending on the platform
  LDViewNames: array[0..4] of string = ('LDView.exe', 'LDVIEW.exe', 'ldview.exe', 'LDView', 'ldview');
  MLCadNames: array[0..3] of string = ('MLCad.exe', 'MLCAD.exe', 'mlcad.exe', 'mlcad');
  LSynthNames: array[0..1] of string = ('lsynthcp.exe', 'lsynthcp');

function DoCommand(Command: string; Flg: byte; Wait: Boolean): Boolean;
function DoProgram(const Executable: string; const Parameters: array of string;
                   Flg: byte; Wait: Boolean): Boolean;
function GetShortFileName(Const FileName : string): string;
function AppDataPath: string;
function PersonalFolderPath: string;
function IniFilePath: string;
function WinTempDir: string;
function PluginPath: string;
function PluginInfo(libname: string; nr: Byte):string;
procedure CallPlugin(libname, FullText, SelectedText: string; var s1, s2, s3, s4: LongWord);
procedure LDDPCallBack(strCBCompleteText, strCBSelText: PAnsiChar); stdcall;
procedure OpenInBrowser(url: string);
function GetAppVersion(const FileName: TFileName): string;
function ReadUIConfigValue(const ConfigValue: string): string;
function FindProgram(const Directory: string; const Names: array of string): string;

implementation

uses
  {$IFDEF MSWINDOWS}
  windirs,
  {$ENDIF}
  Classes, Forms, LCLType, LCLIntf, dynlibs, process, fileinfo,
  {$IFDEF MSWINDOWS}
  winpeimagereader,
  {$ELSE}
    {$IFDEF DARWIN}
  machoreader,
    {$ELSE}
  elfreader,
    {$ENDIF}
  {$ENDIF}
  IniFiles, MainFrm;

function GetAppVersion(const FileName: TFileName): string;
// The version of the running program, as set in the project options
var
  VersionInfo: TFileVersionInfo;

begin
  Result := '';
  VersionInfo := TFileVersionInfo.Create(nil);
  try
    try
      VersionInfo.ReadFileInfo;
      Result := VersionInfo.VersionStrings.Values['FileVersion'];
    except
      Result := '';
    end;
  finally
    VersionInfo.Free;
  end;
end;

function ShowWindowOption(Flg: Byte): TShowWindowOptions;
begin
  case Flg of
    SW_HIDE: Result := swoHIDE;
    SW_MAXIMIZE: Result := swoMaximize;
    SW_MINIMIZE: Result := swoMinimize;
    SW_SHOWNOACTIVATE: Result := swoShowNoActivate;
    SW_SHOWNA: Result := swoShowNA;
    SW_SHOWNORMAL: Result := swoShowNormal;
    else Result := swoNone;
  end;
end;

function RunProcess(AProcess: TProcess; Flg: Byte; Wait: Boolean): Boolean;
begin
  Result := True;
  try
    AProcess.ShowWindow := ShowWindowOption(Flg);
    if Wait then
      AProcess.Options := AProcess.Options + [poWaitOnExit];
    AProcess.Execute;
  except
    Result := False;
  end;
end;

function DoProgram(const Executable: string; const Parameters: array of string;
                   Flg: byte; Wait: Boolean): Boolean;
{---------------------------------------------------------------------
Description: Executes an external program
Parameter: Executable: program to run; Parameters: its arguments, one per
           element, not quoted; flg: one of the SW_ constants;
           wait: wait for completion of the called program
Return value: False if the program could not be started
----------------------------------------------------------------------}
var
  AProcess: TProcess;
  i: Integer;

begin
  AProcess := TProcess.Create(nil);
  try
    AProcess.Executable := Executable;
    for i := Low(Parameters) to High(Parameters) do
      AProcess.Parameters.Add(Parameters[i]);
    Result := RunProcess(AProcess, Flg, Wait);
  finally
    AProcess.Free;
  end;
end;

function DoCommand(Command: string; Flg: byte; Wait: Boolean): Boolean;
{---------------------------------------------------------------------
Description: Executes an external program given as one command line
Parameter: command: Command to execute; flg: one of the SW_ constants;
           wait: wait for completion of called program until program continues
Return value: False if the program could not be started
----------------------------------------------------------------------}
var
  AProcess: TProcess;
  Arguments: TStringList;
  i: Integer;

begin
  Result := False;
  Arguments := TStringList.Create;
  AProcess := TProcess.Create(nil);
  try
    CommandToList(Command, Arguments);
    if Arguments.Count = 0 then
      Exit;
    AProcess.Executable := Arguments[0];
    for i := 1 to Arguments.Count - 1 do
      AProcess.Parameters.Add(Arguments[i]);
    Result := RunProcess(AProcess, Flg, Wait);
  finally
    AProcess.Free;
    Arguments.Free;
  end;
end;

function FindProgram(const Directory: string; const Names: array of string): string;
{---------------------------------------------------------------------
Description: Looks for a program in a directory under one of several names
Return value: Full path of the first name that exists, or an empty string
----------------------------------------------------------------------}
var
  i: Integer;

begin
  Result := '';
  if Directory = '' then
    Exit;
  for i := Low(Names) to High(Names) do
    if FileExists(IncludeTrailingPathDelimiter(Directory) + Names[i]) then
    begin
      Result := IncludeTrailingPathDelimiter(Directory) + Names[i];
      Exit;
    end;
end;

function GetShortFileName(const FileName: string): string;
{---------------------------------------------------------------------
Description: Get a short 8.3 version of a long filename - needed for dos programs
             Only Windows has such names; elsewhere the name is returned unchanged
----------------------------------------------------------------------}
begin
  Result := ExtractShortPathName(FileName);
  if Result = '' then
    Result := FileName;
end;

function PersonalFolderPath: string;
begin
  {$IFDEF MSWINDOWS}
  Result := ExcludeTrailingPathDelimiter(GetWindowsSpecialDir(CSIDL_PERSONAL));
  {$ELSE}
  Result := ExcludeTrailingPathDelimiter(GetUserDir);
  {$ENDIF}
end;

function AppDataPath: string;
begin
  {$IFDEF MSWINDOWS}
  Result := ExcludeTrailingPathDelimiter(GetWindowsSpecialDir(CSIDL_APPDATA));
  {$ELSE}
  Result := GetEnvironmentVariable('XDG_CONFIG_HOME');
  if Result = '' then
    Result := IncludeTrailingPathDelimiter(GetUserDir) + '.config';
  Result := ExcludeTrailingPathDelimiter(Result);
  {$ENDIF}
end;

function IniFilePath: string;
begin
  Result := AppDataPath + PathDelim + 'LDDP';
end;

function WinTempDir: string;
// Find out the temp path, with a trailing path delimiter
begin
  Result := IncludeTrailingPathDelimiter(GetTempDir(False));
end;

function PluginPath: string;
// Plugins live in the Plugins directory next to the program
begin
  Result := ExtractFilePath(Application.ExeName) + 'Plugins' + PathDelim;
end;

function PluginInfo(libname: string; nr: Byte):string;
// Get Info from plugin library
var
  libHndl: TLibHandle;
  Plugin_Info: procedure(CaseID: Byte; buffer: PAnsiChar; maxlength: Byte); stdcall;
  sBuff: array[0..255] of AnsiChar;

begin
  Result := '';
  Plugin_Info := nil;
  FillChar(sBuff, SizeOf(sBuff), 0);

  libname := PluginPath + libname;
  if FileExists(libname) then
  begin
    libHndl := LoadLibrary(libname);
    if libHndl <> NilHandle then
    begin
      @Plugin_Info := GetProcedureAddress(libHndl, 'Plugin_Info');

      if Assigned(Plugin_Info) then
        Plugin_Info(nr, @sBuff[0], 255);

      Result := string(PAnsiChar(@sBuff[0]));
      FreeLibrary(libHndl);
    end;
  end;
end;

procedure LDDPCallBack(strCBCompleteText, strCBSelText: PAnsiChar); stdcall;
// Accepts the (changed) Text and SelText from the plugin libraries
begin
  LDDPMain.strChangedCompleteText := string(strCBCompleteText);
  LDDPMain.strChangedSelText := string(strCBSelText);
end;

procedure CallPlugin(libname:string; FullText, SelectedText: string; var s1, s2, s3, s4: LongWord);
// Start Plugin related to the tag of the menu entry
var
  libHndl: TLibHandle;
  ProcessText: procedure(CompleteText, SelText: PAnsiChar; var SelStart, SelLength, cursorrow, cursorcolumn: LongWord; myCallback: TLDDPCallBack); stdcall;

begin
  ProcessText := nil;
  libname := PluginPath + libname;
  if FileExists(libname) then
  begin
    libHndl := LoadLibrary(libname);
    if libHndl <> NilHandle then
    begin
      @ProcessText := GetProcedureAddress(libHndl, 'ProcessText');

      if Assigned(ProcessText) then
        ProcessText(PAnsiChar(FullText), PAnsiChar(SelectedText), s1, s2, s3, s4, @LDDPCallBack);

      FreeLibrary(libHndl);
    end;
  end;
end;

procedure OpenInBrowser(url: string);
begin
  OpenURL(url);
end;

function ReadUIConfigValue(const ConfigValue: string): string;
var
  UIConfigIni: TIniFile;

begin
  UIConfigIni := TInifile.Create(IniFilePath + PathDelim + 'uiconfig.ini');
  Result := UIConfigIni.ReadString('UI Config Values', ConfigValue, '');
  UIConfigIni.Free;
end;

end.
