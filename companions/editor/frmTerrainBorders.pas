unit frmTerrainBorders;

interface

uses Classes, Forms, Controls, StdCtrls, XTerrainBorders, XTerrainDataLite;

type
  TFormTerrainBorders = class(TForm) // @size $368
  published
    ButtonMT: TButton; // @offset $2F8
    ButtonMB: TButton; // @offset $2FC
    ButtonLM: TButton; // @offset $300
    ButtonRM: TButton; // @offset $304
    ButtonRB: TButton; // @offset $308
    ButtonLT: TButton; // @offset $30C
    ButtonRT: TButton; // @offset $310
    ButtonLB: TButton; // @offset $314
    EditWidth: TEdit; // @offset $318
    LabelWidth: TLabel; // @offset $31C
    EditStep: TEdit; // @offset $320
    LabelStep: TLabel; // @offset $324
    ButtonApply: TButton; // @offset $328
    ButtonSmooth: TButton; // @offset $32C
    EditMin: TEdit; // @offset $330
    EditMax: TEdit; // @offset $334
    LabelMin: TLabel; // @offset $338
    LabelMax: TLabel; // @offset $33C
    CheckBoxDL: TCheckBox; // @offset $340
    EditPX: TEdit; // @offset $344
    EditPY: TEdit; // @offset $348
    CheckBoxEnabled: TCheckBox; // @offset $34C
    CheckBoxVisible: TCheckBox; // @offset $350
    CheckBoxExport: TCheckBox; // @offset $354
    CheckBoxTiles: TCheckBox; // @offset $358
    ButtonNormalizeHeightData: TButton; // @offset $35C
    ButtonScaleHMToMinMax: TButton; // @offset $360
    procedure ButtonApplyClick(Sender: TObject); // @addr $738D34
    procedure EditWidthEnter(Sender: TObject); // @addr $738DCC
    procedure EditStepEnter(Sender: TObject); // @addr $738DD4
    procedure ButtonLTClick(Sender: TObject); // @addr $739378
    procedure ButtonRTClick(Sender: TObject); // @addr $739420
    procedure ButtonLBClick(Sender: TObject); // @addr $7394C8
    procedure ButtonRBClick(Sender: TObject); // @addr $739570
    procedure ButtonMTClick(Sender: TObject); // @addr $739618
    procedure ButtonMBClick(Sender: TObject); // @addr $7396C0
    procedure ButtonLMClick(Sender: TObject); // @addr $739768
    procedure ButtonRMClick(Sender: TObject); // @addr $739810
    procedure ButtonSmoothClick(Sender: TObject); // @addr $7398B8
    procedure ButtonMTMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $7398D8
    procedure CheckBoxDLClick(Sender: TObject); // @addr $739AA0
    procedure EditPXChange(Sender: TObject); // @addr $739AC8
    procedure EditPYChange(Sender: TObject); // @addr $739B38
    procedure CheckBoxEnabledClick(Sender: TObject); // @addr $739BA8
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $739BD8
    procedure ButtonNormalizeHeightDataClick(Sender: TObject); // @addr $739C00
    procedure ButtonScaleHMToMinMaxClick(Sender: TObject); // @addr $739D84
  private
    FBorders: TXTerrainBorders; // @offset $364
  public
    procedure RefreshBorders; // @addr $738BEC
    procedure SetBorders(Value: TXTerrainBorders); // @addr $738D28
    procedure ExportTiles(Grid: TXTerrainDataLite); // @addr $738DDC
    procedure ImportTiles(Grid: TXTerrainDataLite); // @addr $738E54
    procedure ExportHeights(Grid: TXTerrainDataLite); // @addr $739008
    procedure ImportHeights(Grid: TXTerrainDataLite); // @addr $7391AC
  end;

procedure ReleaseFormTerrainBorders; // @addr $738BAC
function FormTerrainBorders: TFormTerrainBorders; // @addr $738BC8

var
  vFormTerrainBorders: TFormTerrainBorders; // @addr $A3A724

implementation

uses SysUtils, Graphics, OSWGeometry, OSWCrossPlatform;

{$R *.dfm}

procedure ReleaseFormTerrainBorders;
begin
  if vFormTerrainBorders <> nil then
  begin
    vFormTerrainBorders.Free;
    vFormTerrainBorders := nil;
  end;
end;

function FormTerrainBorders: TFormTerrainBorders;
begin
  if vFormTerrainBorders = nil then vFormTerrainBorders := TFormTerrainBorders.Create(nil);
  Result := vFormTerrainBorders;
end;

procedure TFormTerrainBorders.RefreshBorders;
begin
  if FBorders <> nil then
  begin
    EditWidth.Text := FloatToStr(FBorders.BorderSize);
    EditStep.Text := FloatToStr(FBorders.SamplingStep);
    CheckBoxDL.Checked := FBorders.UseDisplayLists;
    EditPX.Text := FloatToStr(FBorders.PolygonFactor);
    EditPY.Text := FloatToStr(FBorders.PolygonUnits);
    CheckBoxEnabled.Checked := FBorders.Enabled;
    CheckBoxVisible.Checked := FBorders.Visible;
  end;
end;

procedure TFormTerrainBorders.SetBorders(Value: TXTerrainBorders);
begin
  FBorders := Value;
  RefreshBorders;
end;

procedure TFormTerrainBorders.ButtonApplyClick(Sender: TObject);
begin
  if FBorders <> nil then
  begin
    FBorders.SetWidth(StrToFloat(EditWidth.Text));
    FBorders.SetStep(StrToFloat(EditStep.Text));
  end;
end;

procedure TFormTerrainBorders.EditWidthEnter(Sender: TObject);
begin
  ButtonApplyClick(Self);
end;

procedure TFormTerrainBorders.EditStepEnter(Sender: TObject);
begin
  ButtonApplyClick(Self);
end;

procedure TFormTerrainBorders.ExportTiles(Grid: TXTerrainDataLite);
var
  FileName: AnsiString;
begin
  if (Grid <> nil) and SaveDialog(FileName, 'Export to tiledata file') then
    Grid.SaveToFile(FileName);
end;

procedure TFormTerrainBorders.ImportTiles(Grid: TXTerrainDataLite);
var
  FileName: AnsiString;
  Source: TXTerrainDataLite;
  X, Y: Integer;
begin
  if (Grid <> nil) and OpenDialog(FileName, 'Import from tiledata file') then
  begin
    Source := TXTerrainDataLite.Create;
    Source.LoadFromFile(FileName);
    for X := 0 to Grid.Width do
      for Y := 0 to Grid.Height do
        if (X < Source.Width) and (Y < Source.Height) then
          Grid.SetTileInf(X, Y, Source.GetTileInf(X, Y));
    Source.Free;
  end;
end;

procedure TFormTerrainBorders.ExportHeights(Grid: TXTerrainDataLite);
var
  Bitmap: TBitmap;
  X, Y: Integer;
  H, MinHeight, MaxHeight: Single;
  FileName: AnsiString;
  Value: Byte;
  Color: TColor;

  procedure GetMinMax(var MinHeight, MaxHeight: Single); // @addr $738F54
  var
    X, Y: Integer;
  begin
    MinHeight := 3.4E38;
    MaxHeight := -3.4E38;
    for X := 0 to Grid.Width - 1 do
      for Y := 0 to Grid.Height - 1 do
      begin
        if Grid.GetHeightData(X, Y) < MinHeight then MinHeight := Grid.GetHeightData(X, Y);
        if Grid.GetHeightData(X, Y) > MaxHeight then MaxHeight := Grid.GetHeightData(X, Y);
      end;
  end;

begin
  if SavePictureDialog(FileName, 'Export to 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.PixelFormat := pf24bit;
    Bitmap.Width := Grid.Width + 1;
    Bitmap.Height := Grid.Height + 1;
    GetMinMax(MinHeight, MaxHeight);
    EditMin.Text := FloatToStr(MinHeight);
    EditMax.Text := FloatToStr(MaxHeight);
    for X := 0 to Grid.Width do
      for Y := 0 to Grid.Height do
      begin
        H := Grid.GetHeightData(X, Y) - MinHeight;
        Value := OSWGeometry.Round(H / (MaxHeight - MinHeight) * 255);
        Color := OSWCrossPlatform.RGB(Value, Value, Value);
        Bitmap.Canvas.Pixels[X, Y] := Color;
      end;
    Bitmap.SaveToFile(FileName);
    Bitmap.Free;
  end;
end;

procedure TFormTerrainBorders.ImportHeights(Grid: TXTerrainDataLite);
var
  X, Y: Integer;
  FileName: AnsiString;
  Bitmap: TBitmap;
  Color: TColor;
begin
  if (Grid <> nil) and OpenPictureDialog(FileName, 'Import from 24 bits bmp') then
  begin
    Bitmap := TBitmap.Create;
    Bitmap.LoadFromFile(FileName);
    for X := 0 to Grid.Width do
      for Y := 0 to Grid.Height do
        if (X < Bitmap.Width) and (Y < Bitmap.Height) then
        begin
          Color := Bitmap.Canvas.Pixels[Y, X];
          Color := OSWCrossPlatform.ColorToRGB(Color);
          Grid.SetHeightData(X, Y, (StrToFloat(EditMax.Text) - StrToFloat(EditMin.Text)) *
            (Byte(Color) / 256) + StrToFloat(EditMin.Text));
        end;
    Bitmap.Free;
  end;
end;

procedure TFormTerrainBorders.ButtonLTClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdNorthWest])
      else ExportHeights(FBorders.Grids[bdNorthWest]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdNorthWest])
      else
      begin
        ImportHeights(FBorders.Grids[bdNorthWest]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonRTClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdNorthEast])
      else ExportHeights(FBorders.Grids[bdNorthEast]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdNorthEast])
      else
      begin
        ImportHeights(FBorders.Grids[bdNorthEast]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonLBClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdSouthWest])
      else ExportHeights(FBorders.Grids[bdSouthWest]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdSouthWest])
      else
      begin
        ImportHeights(FBorders.Grids[bdSouthWest]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonRBClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdSouthEast])
      else ExportHeights(FBorders.Grids[bdSouthEast]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdSouthEast])
      else
      begin
        ImportHeights(FBorders.Grids[bdSouthEast]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonMTClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdNorth])
      else ExportHeights(FBorders.Grids[bdNorth]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdNorth])
      else
      begin
        ImportHeights(FBorders.Grids[bdNorth]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonMBClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdSouth])
      else ExportHeights(FBorders.Grids[bdSouth]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdSouth])
      else
      begin
        ImportHeights(FBorders.Grids[bdSouth]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonLMClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdWest])
      else ExportHeights(FBorders.Grids[bdWest]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdWest])
      else
      begin
        ImportHeights(FBorders.Grids[bdWest]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonRMClick(Sender: TObject);
begin
  if FBorders <> nil then
    if CheckBoxExport.Checked then
    begin
      if CheckBoxTiles.Checked then ExportTiles(FBorders.Grids[bdEast])
      else ExportHeights(FBorders.Grids[bdEast]);
    end
    else
      if CheckBoxTiles.Checked then ImportTiles(FBorders.Grids[bdEast])
      else
      begin
        ImportHeights(FBorders.Grids[bdEast]);
        FBorders.ReinitHF;
      end;
end;

procedure TFormTerrainBorders.ButtonSmoothClick(Sender: TObject);
begin
  if FBorders <> nil then
  begin
    FBorders.NormalizeTerrainData;
    FBorders.ReinitHF;
  end;
end;

procedure TFormTerrainBorders.ButtonMTMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FBorders <> nil then
  begin
    ButtonMT.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdNorth]));
    ButtonMB.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdSouth]));
    ButtonLM.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdWest]));
    ButtonRM.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdEast]));
    ButtonRB.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdSouthEast]));
    ButtonLT.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdNorthWest]));
    ButtonRT.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdNorthEast]));
    ButtonLB.Hint := IntToStr(FBorders.GetTriangleCount(FBorders.Grids[bdSouthWest]));
  end;
end;

procedure TFormTerrainBorders.CheckBoxDLClick(Sender: TObject);
begin
  if FBorders <> nil then FBorders.UseDisplayLists := CheckBoxDL.Checked;
end;

procedure TFormTerrainBorders.EditPXChange(Sender: TObject);
begin
  if FBorders <> nil then FBorders.PolygonFactor := StrToFloatDef(EditPX.Text, 0.5);
end;

procedure TFormTerrainBorders.EditPYChange(Sender: TObject);
begin
  if FBorders <> nil then FBorders.PolygonUnits := StrToFloatDef(EditPY.Text, 0.5);
end;

procedure TFormTerrainBorders.CheckBoxEnabledClick(Sender: TObject);
begin
  if FBorders <> nil then
  begin
    FBorders.SetEnabled(CheckBoxEnabled.Checked);
    RefreshBorders;
  end;
end;

procedure TFormTerrainBorders.CheckBoxVisibleClick(Sender: TObject);
begin
  if FBorders <> nil then FBorders.Visible := CheckBoxVisible.Checked;
end;

procedure TFormTerrainBorders.ButtonNormalizeHeightDataClick(Sender: TObject);
begin
  if FBorders <> nil then FBorders.NormalizeHeightData;
end;

procedure TFormTerrainBorders.ButtonScaleHMToMinMaxClick(Sender: TObject);
var
  ScaleMin, ScaleMax: Single;

  procedure GetMinMax(Grid: TXTerrainDataLite; var MinHeight, MaxHeight: Single); // @addr $739C14
  var
    X, Y: Integer;
  begin
    MinHeight := 3.4E38;
    MaxHeight := -3.4E38;
    for X := 0 to Grid.Width - 1 do
      for Y := 0 to Grid.Height - 1 do
      begin
        if Grid.GetHeightData(X, Y) < MinHeight then MinHeight := Grid.GetHeightData(X, Y);
        if Grid.GetHeightData(X, Y) > MaxHeight then MaxHeight := Grid.GetHeightData(X, Y);
      end;
  end;

  procedure Scale(Grid: TXTerrainDataLite); // @addr $739CB4
  var
    X, Y: Integer;
    H, MinHeight, MaxHeight, NewMin, NewMax: Single;
    Value: Byte;
  begin
    GetMinMax(Grid, MinHeight, MaxHeight);
    NewMin := MinHeight * ScaleMin;
    NewMax := MaxHeight * ScaleMax;
    for X := 0 to Grid.Width do
      for Y := 0 to Grid.Height do
      begin
        H := Grid.GetHeightData(X, Y) - MinHeight;
        Value := OSWGeometry.Round(H / (MaxHeight - MinHeight) * 255);
        H := (NewMax - NewMin) * (Value / 255);
        H := H + NewMin;
        Grid.SetHeightData(X, Y, H);
      end;
  end;

begin
  if FBorders <> nil then
  begin
    ScaleMin := StrToFloatDef(EditMin.Text, 1);
    ScaleMax := StrToFloatDef(EditMax.Text, 1);
    Scale(FBorders.Grids[bdNorth]);
    Scale(FBorders.Grids[bdSouth]);
    Scale(FBorders.Grids[bdWest]);
    Scale(FBorders.Grids[bdEast]);
    Scale(FBorders.Grids[bdSouthEast]);
    Scale(FBorders.Grids[bdNorthWest]);
    Scale(FBorders.Grids[bdNorthEast]);
    Scale(FBorders.Grids[bdSouthWest]);
    FBorders.NormalizeTerrainData;
    FBorders.ReinitHF;
    FBorders.NormalizeHeightData;
  end;
end;

initialization
finalization
  ReleaseFormTerrainBorders;
end.
