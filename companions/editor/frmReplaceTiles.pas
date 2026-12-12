unit frmReplaceTiles;

interface

uses Classes, Forms, Controls, StdCtrls, XProject;

type
  TReplaceTilesDlg = class(TForm) // @size $320
  published
    ComboBoxOldTile: TComboBox; // @offset $2F8
    ComboBoxNewTile: TComboBox; // @offset $2FC
    LabelOldTile: TLabel; // @offset $300
    LabelNewTile: TLabel; // @offset $304
    CheckBoxSwapBothTiles: TCheckBox; // @offset $308
    ButtonOk: TButton; // @offset $30C
    ButtonCancel: TButton; // @offset $310
    EditOldTileIndex: TEdit; // @offset $314
    EditNewTileIndex: TEdit; // @offset $318
    procedure ComboBoxOldTileChange(Sender: TObject); // @addr $74AFD4
    procedure ComboBoxNewTileChange(Sender: TObject); // @addr $74B030
    procedure ButtonOkClick(Sender: TObject); // @addr $74B08C
    procedure ButtonCancelClick(Sender: TObject); // @addr $74B28C
  public
    Project: TXProject; // @offset $31C
    procedure SetProject(Value: TXProject); // @addr $74AE20
    procedure FillComboBox; // @addr $74AE2C
  end;

procedure ReleaseReplaceTilesDlg; // @addr $74ADE0
function FormReplaceTilesDlg: TReplaceTilesDlg; // @addr $74ADFC

var
  VReplaceTilesDlg: TReplaceTilesDlg; // @addr $A3A79C

implementation

uses SysUtils, XTile;

{$R *.dfm}

{ @routine $74ADE0 ReleaseReplaceTilesDlg }
procedure ReleaseReplaceTilesDlg;
begin
  if VReplaceTilesDlg <> nil then
  begin
    VReplaceTilesDlg.Free;
    VReplaceTilesDlg := nil;
  end;
end;
{ @end $74ADE0 }

{ @routine $74ADFC FormReplaceTilesDlg }
function FormReplaceTilesDlg: TReplaceTilesDlg;
begin
  if VReplaceTilesDlg = nil then VReplaceTilesDlg := TReplaceTilesDlg.Create(nil);
  Result := VReplaceTilesDlg;
end;
{ @end $74ADFC }

{ @routine $74AE20 TReplaceTilesDlg_SetProject }
procedure TReplaceTilesDlg.SetProject(Value: TXProject);
begin
  Project := Value;
  FillComboBox;
end;
{ @end $74AE20 }

{ @routine $74AE2C TReplaceTilesDlg_FillComboBox }
procedure TReplaceTilesDlg.FillComboBox;
var
  I: Integer;
begin
  if Project <> nil then
  begin
    ComboBoxOldTile.Clear;
    ComboBoxNewTile.Clear;
    for I := 0 to Project.Map.SeasonSet.DefaultSeason.Count - 1 do
      with Project.Map.SeasonSet.DefaultSeason do
      begin
        ComboBoxOldTile.Items.Add('Tile  block : ' + GetTileBlock(I).TileBlockName + ' ' +
          'Cliff block set : ' + GetCliffBlockSet(I).CliffBlockSetName);
        ComboBoxNewTile.Items.Add('Tile  block : ' + GetTileBlock(I).TileBlockName + ' ' +
          'Cliff block set : ' + GetCliffBlockSet(I).CliffBlockSetName);
      end;
    ComboBoxOldTile.ItemIndex := -1;
    ComboBoxNewTile.ItemIndex := -1;
  end;
end;
{ @end $74AE2C }

{ @routine $74AFD4 TReplaceTilesDlg_ComboBoxOldTileChange }
procedure TReplaceTilesDlg.ComboBoxOldTileChange(Sender: TObject);
begin
  EditOldTileIndex.Text := IntToStr(ComboBoxOldTile.ItemIndex);
end;
{ @end $74AFD4 }

{ @routine $74B030 TReplaceTilesDlg_ComboBoxNewTileChange }
procedure TReplaceTilesDlg.ComboBoxNewTileChange(Sender: TObject);
begin
  EditNewTileIndex.Text := IntToStr(ComboBoxNewTile.ItemIndex);
end;
{ @end $74B030 }

{ @routine $74B08C TReplaceTilesDlg_ButtonOkClick }
procedure TReplaceTilesDlg.ButtonOkClick(Sender: TObject);
var
  OldIndex, NewIndex, X, Y, I, J: Integer;
  Tile: TXTileInf;
begin
  if Project = nil then Exit;
  OldIndex := StrToIntDef(EditOldTileIndex.Text, 0);
  NewIndex := StrToIntDef(EditNewTileIndex.Text, 0);
  if (OldIndex < 0) or (OldIndex >= Project.Map.SeasonSet.DefaultSeason.Count) or
     (NewIndex < 0) or (NewIndex >= Project.Map.SeasonSet.DefaultSeason.Count) then Exit;
  for X := 0 to Project.Map.Terrain.TerrainData.Width - 1 do
    for Y := 0 to Project.Map.Terrain.TerrainData.Height - 1 do
    begin
      Tile := Project.Map.Terrain.TerrainData.GetTileInf(X, Y);
      for I := 0 to 1 do
        for J := 0 to 1 do
          if Tile.Corners[I, J] = OldIndex then
            Tile.Corners[I, J] := NewIndex
          else if CheckBoxSwapBothTiles.Checked and (Tile.Corners[I, J] = NewIndex) then
            Tile.Corners[I, J] := OldIndex;
      Project.Map.Terrain.TerrainData.SetTileInf(X, Y, Tile);
    end;
end;
{ @end $74B08C }

{ @routine $74B28C TReplaceTilesDlg_ButtonCancelClick }
procedure TReplaceTilesDlg.ButtonCancelClick(Sender: TObject);
begin
  Hide;
end;
{ @end $74B28C }

initialization
finalization
  ReleaseReplaceTilesDlg;

end.
