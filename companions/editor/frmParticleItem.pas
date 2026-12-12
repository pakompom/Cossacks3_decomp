unit frmParticleItem;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XSedimentInterface, XMaterialLibraryInterface;

type
  TParticleItemForm = class(TForm) // @size $3E0
  published
    EditName: TEdit; // @offset $2F8
    LabelName: TLabel; // @offset $2FC
    EditWidth: TEdit; // @offset $300
    LabelWidth: TLabel; // @offset $304
    EditHeight: TEdit; // @offset $308
    LabelHeight: TLabel; // @offset $30C
    EditAlphaChannel: TEdit; // @offset $310
    LabelAlphaChannel: TLabel; // @offset $314
    CheckBoxNoZWrite: TCheckBox; // @offset $318
    CheckBoxMirrorU: TCheckBox; // @offset $31C
    CheckBoxMirrorV: TCheckBox; // @offset $320
    CheckBoxWindInteraction: TCheckBox; // @offset $324
    CheckBoxWeatherInteraction: TCheckBox; // @offset $328
    EditRotation: TEdit; // @offset $32C
    LabelRotation: TLabel; // @offset $330
    EditRotationSpeed: TEdit; // @offset $334
    LabelRotationSpeed: TLabel; // @offset $338
    LabelSpiralRotatingRadius: TLabel; // @offset $33C
    EditSpiralRotatingRadius: TEdit; // @offset $340
    EditSpiralRotatingSpeed: TEdit; // @offset $344
    LabelSpiralRotatingSpeed: TLabel; // @offset $348
    LabelWeatherStart: TLabel; // @offset $34C
    EditWeatherStart: TEdit; // @offset $350
    UpDownWeatherStart: TUpDown; // @offset $354
    LabelWeatherEnd: TLabel; // @offset $358
    EditWeatherEnd: TEdit; // @offset $35C
    UpDownWeatherEnd: TUpDown; // @offset $360
    LabelMonthStart: TLabel; // @offset $364
    EditMonthStart: TEdit; // @offset $368
    UpDownMonthStart: TUpDown; // @offset $36C
    LabelMonthEnd: TLabel; // @offset $370
    EditMonthEnd: TEdit; // @offset $374
    UpDownMonthEnd: TUpDown; // @offset $378
    LabelSpeed: TLabel; // @offset $37C
    EditSpeed: TEdit; // @offset $380
    LabelCount: TLabel; // @offset $384
    EditCount: TEdit; // @offset $388
    UpDownCount: TUpDown; // @offset $38C
    LabelCreatingCubeStart: TLabel; // @offset $390
    EditCreatingCubeStart: TEdit; // @offset $394
    ButtonCreatingCubeStart: TButton; // @offset $398
    LabelCreatingCubeEnd: TLabel; // @offset $39C
    EditCreatingCubeEnd: TEdit; // @offset $3A0
    ButtonCreatingCubeEnd: TButton; // @offset $3A4
    LabelMoveDirection: TLabel; // @offset $3A8
    EditMoveDirection: TEdit; // @offset $3AC
    ButtonMoveDirection: TButton; // @offset $3B0
    LabelCurrentDirection: TLabel; // @offset $3B4
    EditCurrentDirection: TEdit; // @offset $3B8
    ButtonCurrentDirection: TButton; // @offset $3BC
    ComboBoxLibMaterialName: TComboBox; // @offset $3C0
    LabelLibMaterialName: TLabel; // @offset $3C4
    LabelBillboardType: TLabel; // @offset $3C8
    ComboBoxBillboardType: TComboBox; // @offset $3CC
    LabelCameraSpeedFactor: TLabel; // @offset $3D0
    EditCameraSpeedFactor: TEdit; // @offset $3D4
    procedure EditNameChange(Sender: TObject); // @addr $6F4CB8
    procedure ComboBoxLibMaterialNameChange(Sender: TObject); // @addr $6F4D28
    procedure EditWidthChange(Sender: TObject); // @addr $6F4D9C
    procedure EditHeightChange(Sender: TObject); // @addr $6F4E0C
    procedure EditAlphaChannelChange(Sender: TObject); // @addr $6F4E7C
    procedure CheckBoxNoZWriteClick(Sender: TObject); // @addr $6F4EEC
    procedure CheckBoxMirrorUClick(Sender: TObject); // @addr $6F4F14
    procedure CheckBoxMirrorVClick(Sender: TObject); // @addr $6F4F3C
    procedure CheckBoxWindInteractionClick(Sender: TObject); // @addr $6F4F64
    procedure CheckBoxWeatherInteractionClick(Sender: TObject); // @addr $6F4F8C
    procedure EditRotationChange(Sender: TObject); // @addr $6F4FB4
    procedure EditRotationSpeedChange(Sender: TObject); // @addr $6F5024
    procedure EditSpiralRotatingRadiusChange(Sender: TObject); // @addr $6F5094
    procedure EditSpiralRotatingSpeedChange(Sender: TObject); // @addr $6F5104
    procedure ComboBoxBillboardTypeChange(Sender: TObject); // @addr $6F5174
    procedure EditWeatherStartChange(Sender: TObject); // @addr $6F51BC
    procedure EditWeatherEndChange(Sender: TObject); // @addr $6F51E0
    procedure EditMonthStartChange(Sender: TObject); // @addr $6F5204
    procedure EditMonthEndChange(Sender: TObject); // @addr $6F5228
    procedure EditSpeedChange(Sender: TObject); // @addr $6F524C
    procedure EditCountChange(Sender: TObject); // @addr $6F52BC
    procedure ButtonCreatingCubeStartClick(Sender: TObject); // @addr $6F52E4
    procedure ButtonCreatingCubeEndClick(Sender: TObject); // @addr $6F536C
    procedure ButtonMoveDirectionClick(Sender: TObject); // @addr $6F53F4
    procedure ButtonCurrentDirectionClick(Sender: TObject); // @addr $6F547C
    procedure EditCameraSpeedFactorChange(Sender: TObject); // @addr $6F5508
  private
    FParticleItem: TXParticleItem; // @offset $3D8
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $3DC
    procedure SetParticleItem(Value: TXParticleItem); // @addr $6F4894
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @addr $6F48A0
    procedure UpdateData; // @addr $6F48AC
  public
    property ParticleItem: TXParticleItem read FParticleItem write SetParticleItem;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
  end;

function ParticleItemForm: TParticleItemForm; // @addr $6F4870
procedure ReleaseParticleItemForm; // @addr $6F4854

var
  VParticleItemForm: TParticleItemForm; // @addr $A3A0A0

implementation

uses SysUtils, OSWGeometry, XMisc, FVectorEditor, frmParticleCube;

{$R *.dfm}

procedure ReleaseParticleItemForm;
begin
  if VParticleItemForm <> nil then
  begin
    VParticleItemForm.Free;
    VParticleItemForm := nil;
  end;
end;

function ParticleItemForm: TParticleItemForm;
begin
  if VParticleItemForm = nil then VParticleItemForm := TParticleItemForm.Create(nil);
  Result := VParticleItemForm;
end;

procedure TParticleItemForm.SetParticleItem(Value: TXParticleItem);
begin
  FParticleItem := Value;
  UpdateData;
end;

procedure TParticleItemForm.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibraryInterface := Value;
  UpdateData;
end;

procedure TParticleItemForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(MaterialLibraryInterface) then
  begin
    ComboBoxLibMaterialName.Clear;
    for I := 0 to MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      ComboBoxLibMaterialName.Items.Add(MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Name);
    ComboBoxLibMaterialName.ItemIndex := -1;
  end;
  if Assigned(ParticleItem) then
  begin
    EditName.Text := ParticleItem.Name;
    ComboBoxLibMaterialName.ItemIndex := ComboBoxLibMaterialName.Items.IndexOf(ParticleItem.LibMaterialName);
    EditWidth.Text := FloatToStr(ParticleItem.Width);
    EditHeight.Text := FloatToStr(ParticleItem.Height);
    EditAlphaChannel.Text := FloatToStr(ParticleItem.AlphaChannel);
    CheckBoxNoZWrite.Checked := ParticleItem.NoZWrite;
    CheckBoxMirrorU.Checked := ParticleItem.MirrorU;
    CheckBoxMirrorV.Checked := ParticleItem.MirrorV;
    CheckBoxWindInteraction.Checked := ParticleItem.WindInteraction;
    CheckBoxWeatherInteraction.Checked := ParticleItem.WeatherInteraction;
    EditRotation.Text := FloatToStr(ParticleItem.Rotation);
    EditRotationSpeed.Text := FloatToStr(ParticleItem.RotationSpeed);
    EditSpiralRotatingRadius.Text := FloatToStr(ParticleItem.SpiralRotatingRadius);
    EditSpiralRotatingSpeed.Text := FloatToStr(ParticleItem.SpiralRotatingSpeed);
    case ParticleItem.BillboardType of
      btNone: ComboBoxBillboardType.ItemIndex := 0;
      btBillboard: ComboBoxBillboardType.ItemIndex := 1;
      btYOnly: ComboBoxBillboardType.ItemIndex := 2;
    else
      ComboBoxBillboardType.ItemIndex := -1;
    end;
    UpDownWeatherStart.Position := ParticleItem.WeatherStart;
    UpDownWeatherEnd.Position := ParticleItem.WeatherEnd;
    UpDownMonthStart.Position := ParticleItem.MonthStart;
    UpDownMonthEnd.Position := ParticleItem.MonthEnd;
    EditSpeed.Text := FloatToStr(ParticleItem.Speed);
    EditCameraSpeedFactor.Text := FloatToStr(ParticleItem.CameraSpeedFactor);
    UpDownCount.Position := ParticleItem.Count;
    EditCreatingCubeStart.Text := VectorAsString(ParticleItem.FCreatingCubeStart);
    EditCreatingCubeEnd.Text := VectorAsString(ParticleItem.FCreatingCubeEnd);
    EditMoveDirection.Text := VectorAsString(ParticleItem.FMoveDirection);
    EditCurrentDirection.Text := VectorAsString(ParticleItem.FCurrentDirection);
  end;
end;

procedure TParticleItemForm.EditNameChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then
  begin
    ParticleItem.Name := EditName.Text;
    UpdateData;
    ParticleCubeForm.UpdateData;
  end;
end;

procedure TParticleItemForm.ComboBoxLibMaterialNameChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then
    ParticleItem.LibMaterialName := ComboBoxLibMaterialName.Items[ComboBoxLibMaterialName.ItemIndex];
end;

procedure TParticleItemForm.EditWidthChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.Width := StrToFloatDef(EditWidth.Text, ParticleItem.Width);
end;

procedure TParticleItemForm.EditHeightChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.Height := StrToFloatDef(EditHeight.Text, ParticleItem.Height);
end;

procedure TParticleItemForm.EditAlphaChannelChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.AlphaChannel := StrToFloatDef(EditAlphaChannel.Text, ParticleItem.AlphaChannel);
end;

procedure TParticleItemForm.CheckBoxNoZWriteClick(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.NoZWrite := CheckBoxNoZWrite.Checked;
end;

procedure TParticleItemForm.CheckBoxMirrorUClick(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.MirrorU := CheckBoxMirrorU.Checked;
end;

procedure TParticleItemForm.CheckBoxMirrorVClick(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.MirrorV := CheckBoxMirrorV.Checked;
end;

procedure TParticleItemForm.CheckBoxWindInteractionClick(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.WindInteraction := CheckBoxWindInteraction.Checked;
end;

procedure TParticleItemForm.CheckBoxWeatherInteractionClick(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.WeatherInteraction := CheckBoxWeatherInteraction.Checked;
end;

procedure TParticleItemForm.EditRotationChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.Rotation := StrToFloatDef(EditRotation.Text, ParticleItem.Rotation);
end;

procedure TParticleItemForm.EditRotationSpeedChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.RotationSpeed := StrToFloatDef(EditRotationSpeed.Text, ParticleItem.RotationSpeed);
end;

procedure TParticleItemForm.EditSpiralRotatingRadiusChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.SpiralRotatingRadius := StrToFloatDef(EditSpiralRotatingRadius.Text, ParticleItem.SpiralRotatingRadius);
end;

procedure TParticleItemForm.EditSpiralRotatingSpeedChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.SpiralRotatingSpeed := StrToFloatDef(EditSpiralRotatingSpeed.Text, ParticleItem.SpiralRotatingSpeed);
end;

procedure TParticleItemForm.ComboBoxBillboardTypeChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then
    case ComboBoxBillboardType.ItemIndex of
      1: ParticleItem.BillboardType := btBillboard;
      2: ParticleItem.BillboardType := btYOnly;
    else
      ParticleItem.BillboardType := btNone;
    end;
end;

procedure TParticleItemForm.EditWeatherStartChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.WeatherStart := UpDownWeatherStart.Position;
end;

procedure TParticleItemForm.EditWeatherEndChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.WeatherEnd := UpDownWeatherEnd.Position;
end;

procedure TParticleItemForm.EditMonthStartChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.MonthStart := UpDownMonthStart.Position;
end;

procedure TParticleItemForm.EditMonthEndChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.MonthEnd := UpDownMonthEnd.Position;
end;

procedure TParticleItemForm.EditSpeedChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.Speed := StrToFloatDef(EditSpeed.Text, ParticleItem.Speed);
end;

procedure TParticleItemForm.EditCountChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.Count := UpDownCount.Position;
end;

procedure TParticleItemForm.ButtonCreatingCubeStartClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(ParticleItem) then
  begin
    X := ParticleItem.FCreatingCubeStart[0];
    Y := ParticleItem.FCreatingCubeStart[1];
    Z := ParticleItem.FCreatingCubeStart[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      ParticleItem.FCreatingCubeStart := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonCreatingCubeEndClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(ParticleItem) then
  begin
    X := ParticleItem.FCreatingCubeEnd[0];
    Y := ParticleItem.FCreatingCubeEnd[1];
    Z := ParticleItem.FCreatingCubeEnd[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      ParticleItem.FCreatingCubeEnd := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonMoveDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(ParticleItem) then
  begin
    X := ParticleItem.FMoveDirection[0];
    Y := ParticleItem.FMoveDirection[1];
    Z := ParticleItem.FMoveDirection[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      ParticleItem.FMoveDirection := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.ButtonCurrentDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(ParticleItem) then
  begin
    X := ParticleItem.FCurrentDirection[0];
    Y := ParticleItem.FCurrentDirection[1];
    Z := ParticleItem.FCurrentDirection[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      ParticleItem.FCurrentDirection := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleItemForm.EditCameraSpeedFactorChange(Sender: TObject);
begin
  if Assigned(ParticleItem) then ParticleItem.CameraSpeedFactor := StrToFloatDef(EditCameraSpeedFactor.Text, ParticleItem.CameraSpeedFactor);
end;

initialization
finalization
  ReleaseParticleItemForm;

end.
