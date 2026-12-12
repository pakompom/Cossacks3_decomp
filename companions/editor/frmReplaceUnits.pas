unit frmReplaceUnits;

interface

uses Classes, Forms, Controls, StdCtrls, XProject;

type
  TReplaceUnitsDlg = class(TForm) // @size $344
  published
    LabelOldUnitType: TLabel; // @offset $2F8
    LabelNewUnitType: TLabel; // @offset $2FC
    ButtonOK: TButton; // @offset $300
    ButtonCancel: TButton; // @offset $304
    EditRaceNameOld: TEdit; // @offset $308
    LabelRaceNameOld: TLabel; // @offset $30C
    LabelPlayerNameOld: TLabel; // @offset $310
    EditPlayerNameOld: TEdit; // @offset $314
    LabelBaseNameOld: TLabel; // @offset $318
    EditBaseNameOld: TEdit; // @offset $31C
    LabelRaceNameNew: TLabel; // @offset $320
    EditRaceNameNew: TEdit; // @offset $324
    LabelBaseNameNew: TLabel; // @offset $328
    EditBaseNameNew: TEdit; // @offset $32C
    LabelCustomNameOld: TLabel; // @offset $330
    EditCustomNameOld: TEdit; // @offset $334
    CheckBoxStoreDirUp: TCheckBox; // @offset $338
    CheckBoxStoreScale: TCheckBox; // @offset $33C
    procedure ButtonOKClick(Sender: TObject); // @addr $74A718
    procedure ButtonCancelClick(Sender: TObject); // @addr $74AAD0
  public
    Project: TXProject; // @offset $340
  end;

procedure ReleaseReplaceUnitsDlg; // @addr $74A6D8
function FormReplaceUnitsDlg: TReplaceUnitsDlg; // @addr $74A6F4

var
  VReplaceUnitsDlg: TReplaceUnitsDlg; // @addr $A3A794

implementation

uses SysUtils, Dialogs, OSWGeometry, XPlayer, XRace, XGameObject, XObjectCollection;

{$R *.dfm}

{ @routine $74A6D8 ReleaseReplaceUnitsDlg }
procedure ReleaseReplaceUnitsDlg;
begin
  if VReplaceUnitsDlg <> nil then
  begin
    VReplaceUnitsDlg.Free;
    VReplaceUnitsDlg := nil;
  end;
end;
{ @end $74A6D8 }

{ @routine $74A6F4 FormReplaceUnitsDlg }
function FormReplaceUnitsDlg: TReplaceUnitsDlg;
begin
  if VReplaceUnitsDlg = nil then VReplaceUnitsDlg := TReplaceUnitsDlg.Create(nil);
  Result := VReplaceUnitsDlg;
end;
{ @end $74A6F4 }

{ @routine $74A718 TReplaceUnitsDlg_ButtonOKClick }
procedure TReplaceUnitsDlg.ButtonOKClick(Sender: TObject);
var
  I, J: Integer;
  Player: TXPlayer;
  Obj: TXGameObject;
  OldRace, OldPlayer, OldBase, OldCustom, NewRace, NewBase: AnsiString;
  Race: TXRace;
  Objects: TXObjectCollection;
  Item: TXObjectItem;
  Position, Up, Direction, Scale: TAffineVector;
begin
  if Project <> nil then
  begin
    OldRace := EditRaceNameOld.Text;
    OldPlayer := EditPlayerNameOld.Text;
    OldBase := EditBaseNameOld.Text;
    OldCustom := EditCustomNameOld.Text;
    if (OldRace = '') and (OldPlayer = '') and (OldBase = '') and (OldCustom = '') then
    begin
      ShowMessage('filter options is empty');
      Exit;
    end;
    NewRace := EditRaceNameNew.Text;
    NewBase := EditBaseNameNew.Text;
    if NewRace = '' then
    begin
      ShowMessage('racename is empty');
      Exit;
    end;
    if NewBase = '' then
    begin
      ShowMessage('basename is empty');
      Exit;
    end;
    Race := Project.Races.GetRaceByName(NewRace);
    if Race <> nil then Objects := Race.ObjectCollection
    else
    begin
      ShowMessage('did not found race with name ' + NewRace);
      Exit;
    end;
    if Objects <> nil then Item := Objects.FindObjectItemBaseName(NewBase)
    else Item := nil;
    if Item = nil then
    begin
      ShowMessage('did not found gameobject with basename ' + NewBase);
      Exit;
    end;
    for I := Project.Players.Count - 1 downto 0 do
    begin
      Player := Project.Players.GetPlayer(I);
      if (OldPlayer <> '') and SameText(Player.FCurrentPlayerName, OldPlayer) then
        for J := Player.CountOfGameObject - 1 downto 0 do
        begin
          Obj := Player.GetGameObject(J);
          if ((OldRace = '') or SameText(Obj.GetRaceName, OldRace)) and
             ((OldBase = '') or SameText(Obj.GetBaseName, OldBase)) and
             ((OldCustom = '') or SameText(Obj.GetCustomName, OldCustom)) then
          begin
            Position := Obj.Position.AsAffineVector;
            Up := Obj.Up.AsAffineVector;
            Direction := Obj.Direction.AsAffineVector;
            Scale := Obj.Scale.AsAffineVector;
            Obj.Destroy;
            Obj := Player.AddNewGameObject(NewRace, NewBase, Position, nil, nil, nil, nil, nil, nil, nil);
            if CheckBoxStoreDirUp.Checked then
            begin
              Obj.Direction.AsAffineVector := Direction;
              Obj.Up.AsAffineVector := Up;
            end;
            if CheckBoxStoreScale.Checked then Obj.Scale.AsAffineVector := Scale;
          end;
        end;
    end;
  end;
  Hide;
end;
{ @end $74A718 }

{ @routine $74AAD0 TReplaceUnitsDlg_ButtonCancelClick }
procedure TReplaceUnitsDlg.ButtonCancelClick(Sender: TObject);
begin
  Hide;
end;
{ @end $74AAD0 }

initialization
finalization
  ReleaseReplaceUnitsDlg;

end.
