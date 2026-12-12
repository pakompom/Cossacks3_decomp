program editor;

{$APPTYPE GUI}
{$IMAGEBASE $00400000}
{$M $F00000,$1000000}
{$SetPEFlags $20}
{$IMPLICITBUILD OFF}
{$R editor.res}

uses
  FastMM4, FastMove, Fastcode, dsDep, Windows,
  Forms, WinMain, debug, OSWGPUExport, OSWApplicationFileIO,
  SysUtils, ShellAPI, XRegDep, OSWProduct, XProject;

var
  FileIO: TOSWApplicationFileIO; // @unbound

exports
  AmdPowerXpressRequestHighPerformance index 2,
  NvOptimusEnablement index 3;

{ @routine $A259B8 start }
begin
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
  begin
    SetCurrentDir(ExtractFilePath(Application.ExeName));
    FileIO := TOSWApplicationFileIO.Create(nil);
    FileIO.LoadPackegesFromRoot(ExtractFilePath(Application.ExeName), False);
    Application.Initialize;
    gAppExeName := Application.ExeName;
    InitLogWnd(nil);
    Application.CreateForm(TMainForm, MainForm);
    if MainForm.Project <> nil then Application.Run;
    FileIO.Free;
    if gNeedRestart then
    begin
      ReleaseMutex(gAppMutex);
      CloseHandle(gAppMutex);
      if gNeedRestartParam = '' then
        WinExec(PChar(gAppExeName + ' ' + '-restart'), SW_SHOW)
      else
        WinExec(PChar(gAppExeName + ' ' + '-restart' + ' ' + gNeedRestartParam), SW_SHOW);
    end;
  end;
end.
{ @end $A259B8 }
