unit frmPFXPerlin;

interface

uses Classes, Forms, Controls, StdCtrls, OSWPerlinPFX, OSWParticleFX, ExtCtrls;

type
  TFormPFXPerlin = class(TForm) // @size $3F4
  published
    LabelTexMapSize: TLabel; // @offset $2F8
    EditTexMapSize: TEdit; // @offset $2FC
    LabelSmoothness: TLabel; // @offset $300
    EditSmoothness: TEdit; // @offset $304
    LabelBrightness: TLabel; // @offset $308
    EditBrightness: TEdit; // @offset $30C
    LabelGamma: TLabel; // @offset $310
    EditGamma: TEdit; // @offset $314
    LabelNoiseSeed: TLabel; // @offset $318
    EditNoiseSeed: TEdit; // @offset $31C
    LabelNoiseScale: TLabel; // @offset $320
    EditNoiseScale: TEdit; // @offset $324
    LabelNoiseAmplitude: TLabel; // @offset $328
    EditNoiseAmplitude: TEdit; // @offset $32C
    LabelColorMode: TLabel; // @offset $330
    ComboBoxColorMode: TComboBox; // @offset $334
    LabelSpritesPerTexture: TLabel; // @offset $338
    ComboBoxSpritesPerTexture: TComboBox; // @offset $33C
    LabelParticleSize: TLabel; // @offset $340
    EditParticleSize: TEdit; // @offset $344
    LabelColorInner: TLabel; // @offset $348
    EditColorInner: TEdit; // @offset $34C
    ButtonColorInner: TButton; // @offset $350
    LabelColorOuter: TLabel; // @offset $354
    EditColorOuter: TEdit; // @offset $358
    ButtonColorOuter: TButton; // @offset $35C
    LabelAspectRatio: TLabel; // @offset $360
    EditAspectRatio: TEdit; // @offset $364
    LabelRotation: TLabel; // @offset $368
    EditRotation: TEdit; // @offset $36C
    LabelBlendingMode: TLabel; // @offset $370
    ComboBoxBlendingMode: TComboBox; // @offset $374
    LabelAcceleration: TLabel; // @offset $378
    EditAcceleration: TEdit; // @offset $37C
    ButtonAcceleration: TButton; // @offset $380
    LabelFriction: TLabel; // @offset $384
    EditFriction: TEdit; // @offset $388
    Panel: TPanel; // @offset $38C
    ButtonLifeColorsAdd: TButton; // @offset $390
    ButtonLifeColorsRemove: TButton; // @offset $394
    EditLifeColorsSizeScale: TEdit; // @offset $398
    LabelLifeColorsSizeScale: TLabel; // @offset $39C
    EditLifeColorsLifeTime: TEdit; // @offset $3A0
    LabelLifeColorsLifeTime: TLabel; // @offset $3A4
    EditLifeColorsColorOuter: TEdit; // @offset $3A8
    ButtonLifeColorsColorOuter: TButton; // @offset $3AC
    LabelLifeColorsColorOuter: TLabel; // @offset $3B0
    EditLifeColorsColorInner: TEdit; // @offset $3B4
    ButtonLifeColorsColorInner: TButton; // @offset $3B8
    LabelLifeColorsColorInner: TLabel; // @offset $3BC
    ListBoxLifeColors: TListBox; // @offset $3C0
    LabelLifeColors: TLabel; // @offset $3C4
    LabelLifeColorsRotateAngle: TLabel; // @offset $3C8
    EditLifeColorsRotateAngle: TEdit; // @offset $3CC
    LabelShareLibMaterialName: TLabel; // @offset $3D0
    EditShareLibMaterialName: TEdit; // @offset $3D4
    CheckBoxMixLSDiff0: TCheckBox; // @offset $3D8
    EditMixLSDiff0Factor: TEdit; // @offset $3DC
    CheckBoxZTest: TCheckBox; // @offset $3E0
    CheckBoxZSort: TCheckBox; // @offset $3E4
    CheckBoxPointLightImage: TCheckBox; // @offset $3E8
    CheckBoxNoFog: TCheckBox; // @offset $3EC
    procedure EditTexMapSizeChange(Sender: TObject); // @addr $660538
    procedure EditSmoothnessChange(Sender: TObject); // @addr $6605A0
    procedure EditBrightnessChange(Sender: TObject); // @addr $660614
    procedure EditGammaChange(Sender: TObject); // @addr $660688
    procedure EditNoiseSeedChange(Sender: TObject); // @addr $6606FC
    procedure EditNoiseScaleChange(Sender: TObject); // @addr $660760
    procedure EditNoiseAmplitudeChange(Sender: TObject); // @addr $6607C8
    procedure ComboBoxColorModeChange(Sender: TObject); // @addr $660830
    procedure ComboBoxSpritesPerTextureChange(Sender: TObject); // @addr $660858
    procedure EditParticleSizeChange(Sender: TObject); // @addr $660880
    procedure ButtonColorInnerClick(Sender: TObject); // @addr $6608F0
    procedure ButtonColorOuterClick(Sender: TObject); // @addr $660990
    procedure ListBoxLifeColorsClick(Sender: TObject); // @addr $660A30
    procedure ButtonLifeColorsColorInnerClick(Sender: TObject); // @addr $660C74
    procedure ButtonLifeColorsColorOuterClick(Sender: TObject); // @addr $660D18
    procedure EditLifeColorsLifeTimeChange(Sender: TObject); // @addr $660DBC
    procedure EditLifeColorsSizeScaleChange(Sender: TObject); // @addr $660E34
    procedure ButtonLifeColorsAddClick(Sender: TObject); // @addr $660EAC
    procedure ButtonLifeColorsRemoveClick(Sender: TObject); // @addr $660F48
    procedure EditAspectRatioChange(Sender: TObject); // @addr $6610B4
    procedure EditRotationChange(Sender: TObject); // @addr $661128
    procedure ComboBoxBlendingModeChange(Sender: TObject); // @addr $661198
    procedure ButtonAccelerationClick(Sender: TObject); // @addr $6611C0
    procedure EditFrictionChange(Sender: TObject); // @addr $6612AC
    procedure EditLifeColorsRotateAngleChange(Sender: TObject); // @addr $661318
    procedure EditShareLibMaterialNameChange(Sender: TObject); // @addr $66138C
    procedure CheckBoxMixLSDiff0Click(Sender: TObject); // @addr $6613E8
    procedure EditMixLSDiff0FactorChange(Sender: TObject); // @addr $661410
    procedure CheckBoxZTestClick(Sender: TObject); // @addr $661480
    procedure CheckBoxZSortClick(Sender: TObject); // @addr $6614A8
    procedure CheckBoxPointLightImageClick(Sender: TObject); // @addr $6614D0
    procedure CheckBoxNoFogClick(Sender: TObject); // @addr $6614F8
  private
    FManager: TOSWPerlinPFXManager; // @offset $3F0
    procedure SetManager(Value: TOSWPerlinPFXManager); // @addr $65FDB8
    function SelectedColor: TPFXLifeColor; // @addr $6604C8
  published
    property PerlinPFXManager: TOSWPerlinPFXManager read FManager write SetManager;
    property SelectedLifeColor: TPFXLifeColor read SelectedColor;
  end;

function FormPFXPerlin: TFormPFXPerlin; // @addr $65FD78
procedure ReleaseFormPFXPerlin; // @addr $65FD9C

var
  vFormPFXPerlin: TFormPFXPerlin;

implementation

uses SysUtils, OSWGeometry, OSWTexture, FVectorEditor, frmColorEditor;

{$R *.dfm}

function FormPFXPerlin: TFormPFXPerlin;
begin
  if vFormPFXPerlin = nil then vFormPFXPerlin := TFormPFXPerlin.Create(nil);
  Result := vFormPFXPerlin;
end;

procedure ReleaseFormPFXPerlin;
begin
  if vFormPFXPerlin <> nil then
  begin
    vFormPFXPerlin.Free;
    vFormPFXPerlin := nil;
  end;
end;

procedure TFormPFXPerlin.SetManager(Value: TOSWPerlinPFXManager);
var
  I: Integer;
begin
  FManager := Value;
  EditTexMapSize.Enabled := False;
  EditSmoothness.Enabled := False;
  EditBrightness.Enabled := False;
  EditGamma.Enabled := False;
  EditNoiseSeed.Enabled := False;
  EditNoiseScale.Enabled := False;
  EditNoiseAmplitude.Enabled := False;
  ComboBoxColorMode.Enabled := False;
  ComboBoxSpritesPerTexture.Enabled := False;
  EditParticleSize.Enabled := False;
  EditColorInner.Enabled := False;
  ButtonColorInner.Enabled := False;
  EditColorOuter.Enabled := False;
  ButtonColorOuter.Enabled := False;
  EditAspectRatio.Enabled := False;
  EditRotation.Enabled := False;
  ComboBoxBlendingMode.Enabled := False;
  EditAcceleration.Enabled := False;
  ButtonAcceleration.Enabled := False;
  EditFriction.Enabled := False;
  ButtonLifeColorsAdd.Enabled := False;
  ButtonLifeColorsRemove.Enabled := False;
  EditLifeColorsSizeScale.Enabled := False;
  EditLifeColorsLifeTime.Enabled := False;
  EditLifeColorsRotateAngle.Enabled := False;
  EditLifeColorsColorOuter.Enabled := False;
  ButtonLifeColorsColorOuter.Enabled := False;
  EditLifeColorsColorInner.Enabled := False;
  ButtonLifeColorsColorInner.Enabled := False;
  ListBoxLifeColors.Clear;
  ListBoxLifeColors.Enabled := False;
  EditShareLibMaterialName.Enabled := False;
  CheckBoxMixLSDiff0.Enabled := False;
  EditMixLSDiff0Factor.Enabled := False;
  CheckBoxZTest.Enabled := False;
  CheckBoxZSort.Enabled := False;
  CheckBoxPointLightImage.Enabled := False;
  CheckBoxNoFog.Enabled := False;
  if FManager <> nil then
  begin
    EditTexMapSize.Text := IntToStr(FManager.TexMapSize);
    EditSmoothness.Text := FloatToStr(FManager.Smoothness);
    EditBrightness.Text := FloatToStr(FManager.Brightness);
    EditGamma.Text := FloatToStr(FManager.Gamma);
    EditNoiseSeed.Text := IntToStr(FManager.NoiseSeed);
    EditNoiseScale.Text := IntToStr(FManager.NoiseScale);
    EditNoiseAmplitude.Text := IntToStr(FManager.NoiseAmplitude);
    ComboBoxColorMode.ItemIndex := Ord(FManager.ColorMode);
    ComboBoxSpritesPerTexture.ItemIndex := Ord(FManager.SpritesPerTexture);
    EditParticleSize.Text := FloatToStr(FManager.ParticleSize);
    EditColorInner.Text := FManager.ColorInner.AsString;
    EditColorOuter.Text := FManager.ColorOuter.AsString;
    EditAspectRatio.Text := FloatToStr(FManager.AspectRatio);
    EditRotation.Text := FloatToStr(FManager.Rotation);
    ComboBoxBlendingMode.ItemIndex := Ord(FManager.BlendingMode);
    EditAcceleration.Text := FManager.Acceleration.AsString;
    EditFriction.Text := FloatToStr(FManager.Friction);
    EditShareLibMaterialName.Text := FManager.ShareLibMaterialName;
    CheckBoxMixLSDiff0.Checked := FManager.FMixLSDiff0;
    EditMixLSDiff0Factor.Text := FloatToStr(FManager.FMixLSDiff0Factor);
    CheckBoxZTest.Checked := FManager.ZTest;
    CheckBoxZSort.Checked := FManager.ZSort;
    CheckBoxPointLightImage.Checked := FManager.PointLightImage;
    CheckBoxNoFog.Checked := FManager.NoFog;
    for I := 0 to FManager.LifeColors.Count - 1 do
      ListBoxLifeColors.Items.Add(IntToStr(I));
    EditTexMapSize.Enabled := True;
    EditSmoothness.Enabled := True;
    EditBrightness.Enabled := True;
    EditGamma.Enabled := True;
    EditNoiseSeed.Enabled := True;
    EditNoiseScale.Enabled := True;
    EditNoiseAmplitude.Enabled := True;
    ComboBoxColorMode.Enabled := True;
    ComboBoxSpritesPerTexture.Enabled := True;
    EditParticleSize.Enabled := True;
    EditColorInner.Enabled := True;
    ButtonColorInner.Enabled := True;
    EditColorOuter.Enabled := True;
    ButtonColorOuter.Enabled := True;
    EditAspectRatio.Enabled := True;
    EditRotation.Enabled := True;
    ComboBoxBlendingMode.Enabled := True;
    EditAcceleration.Enabled := True;
    ButtonAcceleration.Enabled := True;
    EditFriction.Enabled := True;
    ButtonLifeColorsAdd.Enabled := True;
    ListBoxLifeColors.Enabled := True;
    EditShareLibMaterialName.Enabled := True;
    CheckBoxMixLSDiff0.Enabled := True;
    EditMixLSDiff0Factor.Enabled := True;
    CheckBoxZTest.Enabled := True;
    CheckBoxZSort.Enabled := True;
    CheckBoxPointLightImage.Enabled := True;
    CheckBoxNoFog.Enabled := True;
  end;
end;

function TFormPFXPerlin.SelectedColor: TPFXLifeColor;
begin
  Result := nil;
  if (FManager <> nil) and (ListBoxLifeColors.ItemIndex >= 0) and
     (ListBoxLifeColors.ItemIndex < FManager.LifeColors.Count) then
    Result := FManager.LifeColors[ListBoxLifeColors.ItemIndex];
end;

procedure TFormPFXPerlin.EditTexMapSizeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.TexMapSize := StrToIntDef(EditTexMapSize.Text, 6);
end;

procedure TFormPFXPerlin.EditSmoothnessChange(Sender: TObject);
begin
  if FManager <> nil then FManager.Smoothness := StrToFloatDef(EditSmoothness.Text, 1);
end;

procedure TFormPFXPerlin.EditBrightnessChange(Sender: TObject);
begin
  if FManager <> nil then FManager.Brightness := StrToFloatDef(EditBrightness.Text, 1);
end;

procedure TFormPFXPerlin.EditGammaChange(Sender: TObject);
begin
  if FManager <> nil then FManager.Gamma := StrToFloatDef(EditGamma.Text, 1);
end;

procedure TFormPFXPerlin.EditNoiseSeedChange(Sender: TObject);
begin
  if FManager <> nil then FManager.NoiseSeed := StrToIntDef(EditNoiseSeed.Text, 0);
end;

procedure TFormPFXPerlin.EditNoiseScaleChange(Sender: TObject);
begin
  if FManager <> nil then FManager.NoiseScale := StrToIntDef(EditNoiseScale.Text, 100);
end;

procedure TFormPFXPerlin.EditNoiseAmplitudeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.NoiseAmplitude := StrToIntDef(EditNoiseAmplitude.Text, 50);
end;

procedure TFormPFXPerlin.ComboBoxColorModeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ColorMode := TSpriteColorMode(ComboBoxColorMode.ItemIndex);
end;

procedure TFormPFXPerlin.ComboBoxSpritesPerTextureChange(Sender: TObject);
begin
  if FManager <> nil then FManager.SpritesPerTexture := TSpritesPerTexture(ComboBoxSpritesPerTexture.ItemIndex);
end;

procedure TFormPFXPerlin.EditParticleSizeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ParticleSize := StrToFloatDef(EditParticleSize.Text, 1);
end;

procedure TFormPFXPerlin.ButtonColorInnerClick(Sender: TObject);
var
  C: TVector;
begin
  if FManager <> nil then
  begin
    SetVector(C, FManager.ColorInner.Color);
    if ColorEditorForm.Execute(C) then
    begin
      FManager.ColorInner.Color := C;
      EditColorInner.Text := FManager.ColorInner.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonColorOuterClick(Sender: TObject);
var
  C: TVector;
begin
  if FManager <> nil then
  begin
    SetVector(C, FManager.ColorOuter.Color);
    if ColorEditorForm.Execute(C) then
    begin
      FManager.ColorOuter.Color := C;
      EditColorOuter.Text := FManager.ColorOuter.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ListBoxLifeColorsClick(Sender: TObject);
begin
  if FManager = nil then Exit;
  if SelectedColor <> nil then
  begin
    ButtonLifeColorsAdd.Enabled := True;
    ButtonLifeColorsRemove.Enabled := True;
    EditLifeColorsSizeScale.Text := FloatToStr(SelectedColor.SizeScale);
    EditLifeColorsSizeScale.Enabled := True;
    EditLifeColorsLifeTime.Text := FloatToStr(SelectedColor.LifeTime);
    EditLifeColorsLifeTime.Enabled := True;
    EditLifeColorsRotateAngle.Text := FloatToStr(SelectedColor.RotateAngle);
    EditLifeColorsRotateAngle.Enabled := True;
    EditLifeColorsColorOuter.Text := SelectedColor.ColorOuter.AsString;
    EditLifeColorsColorOuter.Enabled := True;
    ButtonLifeColorsColorOuter.Enabled := True;
    EditLifeColorsColorInner.Text := SelectedColor.ColorInner.AsString;
    EditLifeColorsColorInner.Enabled := True;
    ButtonLifeColorsColorInner.Enabled := True;
  end
  else
  begin
    ButtonLifeColorsAdd.Enabled := True;
    ButtonLifeColorsRemove.Enabled := False;
    EditLifeColorsSizeScale.Enabled := False;
    EditLifeColorsLifeTime.Enabled := False;
    EditLifeColorsRotateAngle.Enabled := False;
    EditLifeColorsColorOuter.Enabled := False;
    ButtonLifeColorsColorOuter.Enabled := False;
    EditLifeColorsColorInner.Enabled := False;
    ButtonLifeColorsColorInner.Enabled := False;
    EditLifeColorsSizeScale.Text := '';
    EditLifeColorsLifeTime.Text := '';
    EditLifeColorsColorOuter.Text := '';
    EditLifeColorsColorInner.Text := '';
    EditLifeColorsRotateAngle.Text := '';
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorInnerClick(Sender: TObject);
var
  C: TVector;
begin
  if SelectedColor <> nil then
  begin
    SetVector(C, SelectedColor.ColorInner.Color);
    if ColorEditorForm.Execute(C) then
    begin
      SelectedColor.ColorInner.Color := C;
      EditLifeColorsColorInner.Text := SelectedColor.ColorInner.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsColorOuterClick(Sender: TObject);
var
  C: TVector;
begin
  if SelectedColor <> nil then
  begin
    SetVector(C, SelectedColor.ColorOuter.Color);
    if ColorEditorForm.Execute(C) then
    begin
      SelectedColor.ColorOuter.Color := C;
      EditLifeColorsColorOuter.Text := SelectedColor.ColorOuter.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.EditLifeColorsLifeTimeChange(Sender: TObject);
begin
  if SelectedColor <> nil then SelectedColor.LifeTime := StrToFloatDef(EditLifeColorsLifeTime.Text, 1);
end;

procedure TFormPFXPerlin.EditLifeColorsSizeScaleChange(Sender: TObject);
begin
  if SelectedColor <> nil then SelectedColor.SizeScale := StrToFloatDef(EditLifeColorsSizeScale.Text, 1);
end;

procedure TFormPFXPerlin.ButtonLifeColorsAddClick(Sender: TObject);
var
  I: Integer;
begin
  if FManager <> nil then
  begin
    FManager.LifeColors.Add;
    ListBoxLifeColors.Clear;
    for I := 0 to FManager.LifeColors.Count - 1 do
      ListBoxLifeColors.Items.Add(IntToStr(I));
  end;
end;

procedure TFormPFXPerlin.ButtonLifeColorsRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedColor <> nil then
  begin
    FManager.LifeColors.Delete(SelectedColor.Index);
    ListBoxLifeColors.Clear;
    for I := 0 to FManager.LifeColors.Count - 1 do
      ListBoxLifeColors.Items.Add(IntToStr(I));
    ButtonLifeColorsAdd.Enabled := True;
    ButtonLifeColorsRemove.Enabled := False;
    EditLifeColorsSizeScale.Enabled := False;
    EditLifeColorsLifeTime.Enabled := False;
    EditLifeColorsRotateAngle.Enabled := False;
    EditLifeColorsColorOuter.Enabled := False;
    ButtonLifeColorsColorOuter.Enabled := False;
    EditLifeColorsColorInner.Enabled := False;
    ButtonLifeColorsColorInner.Enabled := False;
    EditLifeColorsSizeScale.Text := '';
    EditLifeColorsLifeTime.Text := '';
    EditLifeColorsColorOuter.Text := '';
    EditLifeColorsColorInner.Text := '';
    EditLifeColorsRotateAngle.Text := '';
  end;
end;

procedure TFormPFXPerlin.EditAspectRatioChange(Sender: TObject);
begin
  if FManager <> nil then FManager.AspectRatio := StrToFloatDef(EditAspectRatio.Text, 1);
end;

procedure TFormPFXPerlin.EditRotationChange(Sender: TObject);
begin
  if FManager <> nil then FManager.Rotation := StrToFloatDef(EditRotation.Text, 0);
end;

procedure TFormPFXPerlin.ComboBoxBlendingModeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.BlendingMode := TBlendingMode(ComboBoxBlendingMode.ItemIndex);
end;

procedure TFormPFXPerlin.ButtonAccelerationClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FManager <> nil then
  begin
    X := FManager.Acceleration.X;
    Y := FManager.Acceleration.Y;
    Z := FManager.Acceleration.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FManager.Acceleration.X := X;
      FManager.Acceleration.Y := Y;
      FManager.Acceleration.Z := Z;
      EditAcceleration.Text := FManager.Acceleration.AsString;
    end;
  end;
end;

procedure TFormPFXPerlin.EditFrictionChange(Sender: TObject);
begin
  if FManager <> nil then FManager.Friction := StrToFloatDef(EditFriction.Text, 1);
end;

procedure TFormPFXPerlin.EditLifeColorsRotateAngleChange(Sender: TObject);
begin
  if SelectedColor <> nil then SelectedColor.RotateAngle := StrToFloatDef(EditLifeColorsRotateAngle.Text, 0);
end;

procedure TFormPFXPerlin.EditShareLibMaterialNameChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ShareLibMaterialName := EditShareLibMaterialName.Text;
end;

procedure TFormPFXPerlin.CheckBoxMixLSDiff0Click(Sender: TObject);
begin
  if FManager <> nil then FManager.FMixLSDiff0 := CheckBoxMixLSDiff0.Checked;
end;

procedure TFormPFXPerlin.EditMixLSDiff0FactorChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FMixLSDiff0Factor := StrToFloatDef(EditMixLSDiff0Factor.Text, 0.25);
end;

procedure TFormPFXPerlin.CheckBoxZTestClick(Sender: TObject);
begin
  if FManager <> nil then FManager.ZTest := CheckBoxZTest.Checked;
end;

procedure TFormPFXPerlin.CheckBoxZSortClick(Sender: TObject);
begin
  if FManager <> nil then FManager.ZSort := CheckBoxZSort.Checked;
end;

procedure TFormPFXPerlin.CheckBoxPointLightImageClick(Sender: TObject);
begin
  if FManager <> nil then FManager.PointLightImage := CheckBoxPointLightImage.Checked;
end;

procedure TFormPFXPerlin.CheckBoxNoFogClick(Sender: TObject);
begin
  if FManager <> nil then FManager.NoFog := CheckBoxNoFog.Checked;
end;

initialization
finalization
  ReleaseFormPFXPerlin;
end.
