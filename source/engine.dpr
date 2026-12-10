program engine;

// @unit-finalization $8F0B20

{$IFNDEF LINUX}
{$APPTYPE GUI}
{$IMAGEBASE $00400000}
{$M $F00000,$1000000}
{$SetPEFlags $20}
{$IMPLICITBUILD OFF}
{$ENDIF}
{$R engine.res}

uses
  {$IFDEF LINUX}cthreads, Interfaces,{$ELSE}FastMM4, FastMove, Fastcode, dsDep, Windows,{$ENDIF}
  debug, Forms, OSWGPUExport, OSWApplicationFileIO, SysUtils,
  {$IFNDEF LINUX}ShellAPI, XRegDep,{$ENDIF} OSWProduct, XProject, WinMain;

var
  FileIO: TOSWApplicationFileIO; // @unbound

{ @routine $8F0AD4 SetTitle }
procedure SetTitle(App: TApplication; Title: AnsiString); // @addr $8F0AD4
begin
  App.Title := Title;
end;
{ @end $8F0AD4 }

{$IFNDEF LINUX}
exports
  AmdPowerXpressRequestHighPerformance index 2,
  NvOptimusEnablement index 3;
{$ENDIF}

{ @routine $8F1A08 start }
begin
  {$IFNDEF LINUX}
  ApplyProcessDEP;
  if not HasDEPCompatibility('') then
    gIsAppInDEPExceptionList := SetDEPCompatibility('')
  else
    gIsAppInDEPExceptionList := True;
  gAppMutex := CreateMutex(nil, False, 'UnicornStartup');
  if gSystemDEPPolicy = 1 then
    MessageBox(0,
      'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', 0)
  else if (GetLastError = ERROR_ALREADY_EXISTS) and
    ((ParamCount < 1) or (ParamStr(1) <> '-restart')) then
    MessageBox(0, 'Can not be run twice', 'Warning', 0)
  else
  {$ENDIF}
  begin
    SetCurrentDir(ExtractFilePath(Application.ExeName));
    FileIO := TOSWApplicationFileIO.Create(nil);
    FileIO.LoadPackegesFromRoot(ExtractFilePath(Application.ExeName), False);
    Application.Initialize;
    gAppExeName := Application.ExeName;
    SetTitle(Application, 'Cossacks III');
    Application.CreateForm(TMainForm, MainForm);
    if MainForm.Project <> nil then Application.Run;
    FileIO.Free;
    if gNeedRestart then
    {$IFDEF LINUX}
      DoProjectRestart(gAppExeName);
    {$ELSE}
    begin
      ReleaseMutex(gAppMutex);
      CloseHandle(gAppMutex);
      if gNeedRestartParam = '' then
        WinExec(PChar(gAppExeName + ' ' + '-restart'), SW_SHOW)
      else
        WinExec(PChar(gAppExeName + ' ' + '-restart' + ' ' + gNeedRestartParam), SW_SHOW);
    end;
    {$ENDIF}
  end;
end.
{ @end $8F1A08 }
