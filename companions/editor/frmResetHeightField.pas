unit frmResetHeightField;

interface

uses Classes, Forms, Controls, StdCtrls, XProject;

type
  TResetHeightFieldDlg = class(TForm) // @size $340
  published
    CheckBoxRandom: TCheckBox; // @offset $2F8
    ButtonFill: TButton; // @offset $2FC
    EditHeight: TEdit; // @offset $300
    LabelHeight: TLabel; // @offset $304
    ButtonImportHeightMap: TButton; // @offset $308
    ButtonExportHeightMap: TButton; // @offset $30C
    LabelMin: TLabel; // @offset $310
    EditMin: TEdit; // @offset $314
    LabelMax: TLabel; // @offset $318
    EditMax: TEdit; // @offset $31C
    ButtonApplyMinMaxHeightMap: TButton; // @offset $320
    ButtonMoveHMToLeft: TButton; // @offset $324
    ButtonMoveHMToUp: TButton; // @offset $328
    EditMoveOffset: TEdit; // @offset $32C
    ButtonMoveHMToRight: TButton; // @offset $330
    ButtonMoveHMToDown: TButton; // @offset $334
    CheckBoxRoundUpToPowerOf2: TCheckBox; // @offset $338
    procedure ButtonFillClick(Sender: TObject); // @addr $73566C
    procedure ButtonImportHeightMapClick(Sender: TObject); // @addr $735808
    procedure ButtonExportHeightMapClick(Sender: TObject); // @addr $735A8C
    procedure FormShow(Sender: TObject); // @addr $735E78
    procedure ButtonApplyMinMaxHeightMapClick(Sender: TObject); // @addr $735F14
    procedure ButtonMoveHMToLeftClick(Sender: TObject); // @addr $736130
    procedure ButtonMoveHMToRightClick(Sender: TObject); // @addr $7362D0
    procedure ButtonMoveHMToUpClick(Sender: TObject); // @addr $73646C
    procedure ButtonMoveHMToDownClick(Sender: TObject); // @addr $73660C
  public
    Project: TXProject; // @offset $33C
    procedure GetMinMax(var MinHeight, MaxHeight: Single); // @addr $735D6C
  end;

procedure ReleaseResetHeightFieldDlg; // @addr $73562C
function FormResetHeightFieldDlg: TResetHeightFieldDlg; // @addr $735648

var
  vResetHeightFieldDlg: TResetHeightFieldDlg; // @addr $A3A704

implementation

uses SysUtils, Graphics, OSWCrossPlatform, OSWGeometry, OSWUtils, XCliff, XTerrainBorders;

{$R *.dfm}

{ @routine $73562C ReleaseResetHeightFieldDlg }
procedure ReleaseResetHeightFieldDlg;
begin
  if vResetHeightFieldDlg <> nil then
  begin
    vResetHeightFieldDlg.Free;
    vResetHeightFieldDlg := nil;
  end;
end;
{ @end $73562C }

{ @routine $735648 FormResetHeightFieldDlg }
function FormResetHeightFieldDlg: TResetHeightFieldDlg;
begin
  if vResetHeightFieldDlg = nil then vResetHeightFieldDlg := TResetHeightFieldDlg.Create(nil);
  Result := vResetHeightFieldDlg;
end;
{ @end $735648 }

{ @routine $73566C TResetHeightFieldDlg_ButtonFillClick }
procedure TResetHeightFieldDlg.ButtonFillClick(Sender: TObject);
var
  X, Y: Integer;
  H: Single;
  Cliff: TXCliffInf;
begin
  if CheckBoxRandom.Checked then
    Project.GetTerrain.ResetRandomHeight
  else
  begin
    H := OSWUtils.StrToFloatDef(EditHeight.Text, 0);
    for X := 0 to Project.GetTerrain.TerrainData.Width do
      for Y := 0 to Project.GetTerrain.TerrainData.Height do
      begin
        Project.GetTerrain.TerrainData.SetHeightData(X, Y, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X, Y);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X, Y, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X, Y);
      end;
  end;
  Project.GetTerrain.Update;
  if Project.GetTerrain.Borders <> nil then
  begin
    TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
    TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
  end;
end;
{ @end $73566C }

{ @routine $735808 TResetHeightFieldDlg_ButtonImportHeightMapClick }
procedure TResetHeightFieldDlg.ButtonImportHeightMapClick(Sender: TObject);
var
  X, Y: Integer;
  Bitmap: TBitmap;
  FileName: AnsiString;
  H, MinHeight, MaxHeight: Single;
  Color: TColor;
  Cliff: TXCliffInf;
begin
  if OpenPictureDialog(FileName, 'Import from 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.LoadFromFile(FileName);
    MinHeight := OSWUtils.StrToFloatDef(EditMin.Text, 0);
    MaxHeight := OSWUtils.StrToFloatDef(EditMax.Text, 2);
    for X := 0 to Project.GetTerrain.TerrainData.Width - 1 do
      for Y := 0 to Project.GetTerrain.TerrainData.Height - 1 do
        if (X < Bitmap.Width) and (Y < Bitmap.Height) then
        begin
          Color := OSWCrossPlatform.ColorToRGB(Bitmap.Canvas.Pixels[X, Bitmap.Height - 1 - Y]);
          H := (MaxHeight - MinHeight) * (Byte(Color) / 255);
          H := H + MinHeight;
          Project.GetTerrain.TerrainData.SetHeightData(X, Y, H);
          Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X, Y);
          Cliff.NeedsUpdate := True;
          Project.GetTerrain.TerrainData.SetCliffInf(X, Y, Cliff);
          Project.GetTerrain.UpdateCliffProxyHeight(X, Y);
        end;
    Bitmap.Free;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $735808 }

{ @routine $735A8C TResetHeightFieldDlg_ButtonExportHeightMapClick }
procedure TResetHeightFieldDlg.ButtonExportHeightMapClick(Sender: TObject);
var
  X, Y: Integer;
  ScaleX, ScaleY: Single;
  Bitmap: TBitmap;
  FileName: AnsiString;
  H, MinHeight, MaxHeight: Single;
  Value: Byte;
  Color: TColor;
begin
  if SavePictureDialog(FileName, 'Export to 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.PixelFormat := pf24bit;
    if CheckBoxRoundUpToPowerOf2.Checked then
    begin
      Bitmap.Width := RoundUpToPowerOf2(Project.GetTerrain.TerrainData.Width);
      Bitmap.Height := RoundUpToPowerOf2(Project.GetTerrain.TerrainData.Height);
    end
    else
    begin
      Bitmap.Width := Project.GetTerrain.TerrainData.Width;
      Bitmap.Height := Project.GetTerrain.TerrainData.Height;
    end;
    ScaleX := Bitmap.Width / Project.GetTerrain.TerrainData.Width;
    ScaleY := Bitmap.Height / Project.GetTerrain.TerrainData.Height;
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
    for X := 0 to Bitmap.Width - 1 do
      for Y := 0 to Bitmap.Height - 1 do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(
          OSWGeometry.Round(X / ScaleX), OSWGeometry.Round(Y / ScaleY)) - MinHeight;
        Value := OSWGeometry.Round(H / (MaxHeight - MinHeight) * 255);
        Color := OSWCrossPlatform.RGB(Value, Value, Value);
        Bitmap.Canvas.Pixels[X, Bitmap.Height - 1 - Y] := Color;
      end;
    Bitmap.SaveToFile(FileName);
    Bitmap.Free;
  end;
end;
{ @end $735A8C }

{ @routine $735D6C TResetHeightFieldDlg_GetMinMax }
procedure TResetHeightFieldDlg.GetMinMax(var MinHeight, MaxHeight: Single);
var
  X, Y: Integer;
begin
  MinHeight := 3.4E38;
  MaxHeight := -3.4E38;
  for X := 0 to Project.GetTerrain.TerrainData.Width - 1 do
    for Y := 0 to Project.GetTerrain.TerrainData.Height - 1 do
    begin
      if Project.GetTerrain.TerrainData.GetHeightData(X, Y) < MinHeight then
        MinHeight := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
      if Project.GetTerrain.TerrainData.GetHeightData(X, Y) > MaxHeight then
        MaxHeight := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
    end;
end;
{ @end $735D6C }

{ @routine $735E78 TResetHeightFieldDlg_FormShow }
procedure TResetHeightFieldDlg.FormShow(Sender: TObject);
var
  MinHeight, MaxHeight: Single;
begin
  if Project <> nil then
  begin
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
  end;
end;
{ @end $735E78 }

{ @routine $735F14 TResetHeightFieldDlg_ButtonApplyMinMaxHeightMapClick }
procedure TResetHeightFieldDlg.ButtonApplyMinMaxHeightMapClick(Sender: TObject);
var
  X, Y: Integer;
  H, MinHeight, MaxHeight, NewMin, NewMax: Single;
  Value: Byte;
  Cliff: TXCliffInf;
begin
  if Project <> nil then
  begin
    GetMinMax(MinHeight, MaxHeight);
    NewMin := OSWUtils.StrToFloatDef(EditMin.Text, 0);
    NewMax := OSWUtils.StrToFloatDef(EditMax.Text, 2);
    for X := 0 to Project.GetTerrain.TerrainData.Width do
      for Y := 0 to Project.GetTerrain.TerrainData.Height do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(X, Y) - MinHeight;
        Value := OSWGeometry.Round(H / (MaxHeight - MinHeight) * 255);
        H := (NewMax - NewMin) * (Value / 255);
        H := H + NewMin;
        Project.GetTerrain.TerrainData.SetHeightData(X, Y, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X, Y);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X, Y, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X, Y);
      end;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $735F14 }

{ @routine $736130 TResetHeightFieldDlg_ButtonMoveHMToLeftClick }
procedure TResetHeightFieldDlg.ButtonMoveHMToLeftClick(Sender: TObject);
var
  X, Y: Integer;
  H: Single;
  Offset: Integer;
  Cliff: TXCliffInf;
begin
  if Project <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for X := 0 to Project.GetTerrain.TerrainData.Width do
      for Y := 0 to Project.GetTerrain.TerrainData.Height do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
        Project.GetTerrain.TerrainData.SetHeightData(X - Offset, Y, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X - Offset, Y);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X - Offset, Y, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X - Offset, Y);
      end;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $736130 }

{ @routine $7362D0 TResetHeightFieldDlg_ButtonMoveHMToRightClick }
procedure TResetHeightFieldDlg.ButtonMoveHMToRightClick(Sender: TObject);
var
  X, Y: Integer;
  H: Single;
  Offset: Integer;
  Cliff: TXCliffInf;
begin
  if Project <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for X := Project.GetTerrain.TerrainData.Width downto 0 do
      for Y := 0 to Project.GetTerrain.TerrainData.Height do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
        Project.GetTerrain.TerrainData.SetHeightData(X + Offset, Y, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X + Offset, Y);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X + Offset, Y, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X + Offset, Y);
      end;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $7362D0 }

{ @routine $73646C TResetHeightFieldDlg_ButtonMoveHMToUpClick }
procedure TResetHeightFieldDlg.ButtonMoveHMToUpClick(Sender: TObject);
var
  X, Y: Integer;
  H: Single;
  Offset: Integer;
  Cliff: TXCliffInf;
begin
  if Project <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for X := 0 to Project.GetTerrain.TerrainData.Width do
      for Y := 0 to Project.GetTerrain.TerrainData.Height do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
        Project.GetTerrain.TerrainData.SetHeightData(X, Y - Offset, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X, Y - Offset);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X, Y - Offset, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X, Y - Offset);
      end;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $73646C }

{ @routine $73660C TResetHeightFieldDlg_ButtonMoveHMToDownClick }
procedure TResetHeightFieldDlg.ButtonMoveHMToDownClick(Sender: TObject);
var
  X, Y: Integer;
  H: Single;
  Offset: Integer;
  Cliff: TXCliffInf;
begin
  if Project <> nil then
  begin
    Offset := StrToIntDef(EditMoveOffset.Text, 1);
    for X := 0 to Project.GetTerrain.TerrainData.Width do
      for Y := Project.GetTerrain.TerrainData.Height downto 0 do
      begin
        H := Project.GetTerrain.TerrainData.GetHeightData(X, Y);
        Project.GetTerrain.TerrainData.SetHeightData(X, Y + Offset, H);
        Cliff := Project.GetTerrain.TerrainData.GetCliffInf(X, Y + Offset);
        Cliff.NeedsUpdate := True;
        Project.GetTerrain.TerrainData.SetCliffInf(X, Y + Offset, Cliff);
        Project.GetTerrain.UpdateCliffProxyHeight(X, Y + Offset);
      end;
    if Project.GetTerrain.Borders <> nil then
    begin
      TXTerrainBorders(Project.GetTerrain.Borders).NormalizeTerrainData;
      TXTerrainBorders(Project.GetTerrain.Borders).ReinitHF;
    end;
  end;
end;
{ @end $73660C }

initialization
finalization
  ReleaseResetHeightFieldDlg;
end.
