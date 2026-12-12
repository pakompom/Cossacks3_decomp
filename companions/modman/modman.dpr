program modman;

// @unit-finalization $7C4868

{$APPTYPE GUI}
{$IMAGEBASE $00400000}
{$M $F00000,$1000000}
{$SetPEFlags $20}
{$IMPLICITBUILD OFF}
{$R modman.res}

uses
  FastMM4, FastMove, Fastcode, dsDep, Windows, Forms,
  OSWApplicationFileIO, SysUtils, XRegDep, modapp;

{ @routine $7C5648 start }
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
  ApplicationFileIOCreate(nil, ExtractFilePath(Application.ExeName), False);
  Application.Initialize;
  Application.CreateForm(TModfrm, Modfrm);
  Application.Run;
  ApplicationFileIOFree;
end.
{ @end $7C5648 }
