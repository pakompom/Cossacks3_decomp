unit frmPFXFire;

interface

uses Classes, Forms, Controls, StdCtrls, OSWFireFX;

type
  TFormPFXFire = class(TForm) // @size $384
  published
    LabelFireDir: TLabel; // @offset $2F8
    EditFireDir: TEdit; // @offset $2FC
    ButtonFireDir: TButton; // @offset $300
    LabelInitialDir: TLabel; // @offset $304
    EditInitialDir: TEdit; // @offset $308
    ButtonInitialDir: TButton; // @offset $30C
    LabelMaxParticles: TLabel; // @offset $310
    EditMaxParticles: TEdit; // @offset $314
    LabelParticleSize: TLabel; // @offset $318
    EditParticleSize: TEdit; // @offset $31C
    LabelInnerColor: TLabel; // @offset $320
    EditInnerColor: TEdit; // @offset $324
    ButtonInnerColor: TButton; // @offset $328
    LabelOuterColor: TLabel; // @offset $32C
    EditOuterColor: TEdit; // @offset $330
    ButtonOuterColor: TButton; // @offset $334
    LabelFireDensity: TLabel; // @offset $338
    EditFireDensity: TEdit; // @offset $33C
    LabelFireEvaporation: TLabel; // @offset $340
    EditFireEvaporation: TEdit; // @offset $344
    LabelFireCrown: TLabel; // @offset $348
    EditFireCrown: TEdit; // @offset $34C
    LabelParticleLife: TLabel; // @offset $350
    EditParticleLife: TEdit; // @offset $354
    LabelFireBurst: TLabel; // @offset $358
    EditFireBurst: TEdit; // @offset $35C
    LabelFireRadius: TLabel; // @offset $360
    EditFireRadius: TEdit; // @offset $364
    CheckBoxDisabled: TCheckBox; // @offset $368
    CheckBoxPaused: TCheckBox; // @offset $36C
    LabelParticleInterval: TLabel; // @offset $370
    EditParticleInterval: TEdit; // @offset $374
    CheckBoxUseInterval: TCheckBox; // @offset $378
    CheckBoxNoZWrite: TCheckBox; // @offset $37C
    procedure ButtonFireDirClick(Sender: TObject); // @addr $65EA18
    procedure ButtonInitialDirClick(Sender: TObject); // @addr $65EB04
    procedure EditMaxParticlesChange(Sender: TObject); // @addr $65EBF0
    procedure EditParticleSizeChange(Sender: TObject); // @addr $65EC58
    procedure ButtonInnerColorClick(Sender: TObject); // @addr $65ECC4
    procedure ButtonOuterColorClick(Sender: TObject); // @addr $65ED5C
    procedure EditFireDensityChange(Sender: TObject); // @addr $65EDF4
    procedure CheckBoxUseIntervalClick(Sender: TObject); // @addr $65EE60
    procedure EditFireEvaporationChange(Sender: TObject); // @addr $65EE88
    procedure EditFireCrownChange(Sender: TObject); // @addr $65EEF8
    procedure EditParticleLifeChange(Sender: TObject); // @addr $65EF60
    procedure EditFireBurstChange(Sender: TObject); // @addr $65EFC4
    procedure EditFireRadiusChange(Sender: TObject); // @addr $65F02C
    procedure CheckBoxDisabledClick(Sender: TObject); // @addr $65F098
    procedure CheckBoxPausedClick(Sender: TObject); // @addr $65F0C0
    procedure EditParticleIntervalChange(Sender: TObject); // @addr $65F0E8
    procedure CheckBoxNoZWriteClick(Sender: TObject); // @addr $65F158
  private
    FManager: TOSWFireFXManager; // @offset $380
    procedure SetManager(Value: TOSWFireFXManager); // @addr $65E57C
  published
    property FireFXManager: TOSWFireFXManager read FManager write SetManager;
  end;

function FormPFXFire: TFormPFXFire; // @addr $65E53C
procedure ReleaseFormPFXFire; // @addr $65E560

var
  vFormPFXFire: TFormPFXFire;

implementation

uses SysUtils, OSWGeometry, OSWTexture, FVectorEditor, frmColorEditor;

{$R *.dfm}

function FormPFXFire: TFormPFXFire;
begin
  if vFormPFXFire = nil then vFormPFXFire := TFormPFXFire.Create(nil);
  Result := vFormPFXFire;
end;

procedure ReleaseFormPFXFire;
begin
  if vFormPFXFire <> nil then
  begin
    vFormPFXFire.Free;
    vFormPFXFire := nil;
  end;
end;

procedure TFormPFXFire.SetManager(Value: TOSWFireFXManager);
begin
  FManager := Value;
  EditFireDir.Enabled := False;
  ButtonFireDir.Enabled := False;
  EditInitialDir.Enabled := False;
  ButtonInitialDir.Enabled := False;
  EditMaxParticles.Enabled := False;
  EditParticleSize.Enabled := False;
  EditInnerColor.Enabled := False;
  ButtonInnerColor.Enabled := False;
  EditOuterColor.Enabled := False;
  ButtonOuterColor.Enabled := False;
  EditFireDensity.Enabled := False;
  EditFireEvaporation.Enabled := False;
  EditFireCrown.Enabled := False;
  EditParticleLife.Enabled := False;
  EditFireBurst.Enabled := False;
  EditFireRadius.Enabled := False;
  CheckBoxDisabled.Enabled := False;
  CheckBoxPaused.Enabled := False;
  EditParticleInterval.Enabled := False;
  CheckBoxUseInterval.Enabled := False;
  CheckBoxNoZWrite.Enabled := False;
  if FManager <> nil then
  begin
    EditFireDir.Text := FManager.FireDir.AsString;
    EditInitialDir.Text := FManager.InitialDir.AsString;
    EditMaxParticles.Text := IntToStr(FManager.MaxParticles);
    EditParticleSize.Text := FloatToStr(FManager.ParticleSize);
    EditInnerColor.Text := FManager.InnerColor.AsString;
    EditOuterColor.Text := FManager.OuterColor.AsString;
    EditFireDensity.Text := FloatToStr(FManager.FireDensity);
    EditFireEvaporation.Text := FloatToStr(FManager.FireEvaporation);
    EditFireCrown.Text := FloatToStr(FManager.FireCrown);
    EditParticleLife.Text := IntToStr(FManager.ParticleLife);
    EditFireBurst.Text := FloatToStr(FManager.FireBurst);
    EditFireRadius.Text := FloatToStr(FManager.FireRadius);
    CheckBoxDisabled.Checked := FManager.Disabled;
    CheckBoxPaused.Checked := FManager.Paused;
    EditParticleInterval.Text := FloatToStr(FManager.ParticleInterval);
    CheckBoxUseInterval.Checked := FManager.UseInterval;
    CheckBoxNoZWrite.Checked := FManager.NoZWrite;
    EditFireDir.Enabled := True;
    ButtonFireDir.Enabled := True;
    EditInitialDir.Enabled := True;
    ButtonInitialDir.Enabled := True;
    EditMaxParticles.Enabled := True;
    EditParticleSize.Enabled := True;
    EditInnerColor.Enabled := True;
    ButtonInnerColor.Enabled := True;
    EditOuterColor.Enabled := True;
    ButtonOuterColor.Enabled := True;
    EditFireDensity.Enabled := True;
    EditFireEvaporation.Enabled := True;
    EditFireCrown.Enabled := True;
    EditParticleLife.Enabled := True;
    EditFireBurst.Enabled := True;
    EditFireRadius.Enabled := True;
    CheckBoxDisabled.Enabled := True;
    CheckBoxPaused.Enabled := True;
    EditParticleInterval.Enabled := True;
    CheckBoxUseInterval.Enabled := True;
    CheckBoxNoZWrite.Enabled := True;
  end;
end;

procedure TFormPFXFire.ButtonFireDirClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FManager <> nil then
  begin
    X := FManager.FireDir.X;
    Y := FManager.FireDir.Y;
    Z := FManager.FireDir.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FManager.FireDir.X := X;
      FManager.FireDir.Y := Y;
      FManager.FireDir.Z := Z;
      EditFireDir.Text := FManager.FireDir.AsString;
    end;
  end;
end;

procedure TFormPFXFire.ButtonInitialDirClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FManager <> nil then
  begin
    X := FManager.InitialDir.X;
    Y := FManager.InitialDir.Y;
    Z := FManager.InitialDir.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FManager.InitialDir.X := X;
      FManager.InitialDir.Y := Y;
      FManager.InitialDir.Z := Z;
      EditInitialDir.Text := FManager.InitialDir.AsString;
    end;
  end;
end;

procedure TFormPFXFire.EditMaxParticlesChange(Sender: TObject);
begin
  if FManager <> nil then FManager.MaxParticles := StrToIntDef(EditMaxParticles.Text, 256);
end;

procedure TFormPFXFire.EditParticleSizeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ParticleSize := StrToFloatDef(EditParticleSize.Text, 1);
end;

procedure TFormPFXFire.ButtonInnerColorClick(Sender: TObject);
var
  C: TVector;
begin
  if FManager <> nil then
  begin
    SetVector(C, FManager.InnerColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      FManager.InnerColor.Color := C;
      EditInnerColor.Text := FManager.InnerColor.AsString;
    end;
  end;
end;

procedure TFormPFXFire.ButtonOuterColorClick(Sender: TObject);
var
  C: TVector;
begin
  if FManager <> nil then
  begin
    SetVector(C, FManager.OuterColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      FManager.OuterColor.Color := C;
      EditOuterColor.Text := FManager.OuterColor.AsString;
    end;
  end;
end;

procedure TFormPFXFire.EditFireDensityChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FireDensity := StrToFloatDef(EditFireDensity.Text, 1);
end;

procedure TFormPFXFire.CheckBoxUseIntervalClick(Sender: TObject);
begin
  if FManager <> nil then FManager.UseInterval := CheckBoxUseInterval.Checked;
end;

procedure TFormPFXFire.EditFireEvaporationChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FireEvaporation := StrToFloatDef(EditFireEvaporation.Text, 0.86);
end;

procedure TFormPFXFire.EditFireCrownChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FireCrown := StrToFloatDef(EditFireCrown.Text, 0);
end;

procedure TFormPFXFire.EditParticleLifeChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ParticleLife := StrToIntDef(EditParticleLife.Text, 3);
end;

procedure TFormPFXFire.EditFireBurstChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FireBurst := StrToFloatDef(EditFireBurst.Text, 0);
end;

procedure TFormPFXFire.EditFireRadiusChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FireRadius := StrToFloatDef(EditFireRadius.Text, 1);
end;

procedure TFormPFXFire.CheckBoxDisabledClick(Sender: TObject);
begin
  if FManager <> nil then FManager.Disabled := CheckBoxDisabled.Checked;
end;

procedure TFormPFXFire.CheckBoxPausedClick(Sender: TObject);
begin
  if FManager <> nil then FManager.Paused := CheckBoxPaused.Checked;
end;

procedure TFormPFXFire.EditParticleIntervalChange(Sender: TObject);
begin
  if FManager <> nil then FManager.ParticleInterval := StrToFloatDef(EditParticleInterval.Text, 0.1);
end;

procedure TFormPFXFire.CheckBoxNoZWriteClick(Sender: TObject);
begin
  if FManager <> nil then FManager.NoZWrite := CheckBoxNoZWrite.Checked;
end;

initialization
finalization
  ReleaseFormPFXFire;
end.
