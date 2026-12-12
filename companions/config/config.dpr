program config;

// @unit-finalization $7EC9AC

{$APPTYPE GUI}
{$IMAGEBASE $00400000}
{$M $F00000,$1000000}
{$SetPEFlags $20}
{$IMPLICITBUILD OFF}
{$R config.res}

uses
  FastMM4, FastMove, Fastcode, dsDep, Windows, Forms, OSWGPUExport,
  OSWApplicationFileIO, SysUtils, XRegDep, frmConfig;

var
  FileIO: TOSWApplicationFileIO;

exports
  AmdPowerXpressRequestHighPerformance index 1,
  NvOptimusEnablement index 2;

{ @routine $7ED85C start }
begin
  ApplyProcessDEP;
  if not HasDEPCompatibility('') then
    gIsAppInDEPExceptionList := SetDEPCompatibility('')
  else
    gIsAppInDEPExceptionList := True;
  if gSystemDEPPolicy = 1 then
    MessageBox(0,
      'Your system DEP setting is set to AlwaysOn. This won''t allow game to function properly and run smoothly. In order to run game, you have to change DEP setting. You can find more info by searching "DEP turn off"',
      'Warning', 0);
  SetCurrentDir(ExtractFilePath(Application.ExeName));
  FileIO := TOSWApplicationFileIO.Create(nil);
  FileIO.LoadPackegesFromRoot(ExtractFilePath(Application.ExeName), False);
  Application.Initialize;
  Application.CreateForm(TFormConfig, FormConfig);
  Application.Run;
  FileIO.Free;
end.
{ @end $7ED85C }
