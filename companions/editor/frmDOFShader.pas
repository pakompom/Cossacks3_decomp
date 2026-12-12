unit frmDOFShader;

interface

uses Buttons, Classes, Controls, Forms, StdCtrls, XPHDR;

type
  TDOFShaderForm = class(TForm) // @size $364
  published
    LabelFocalLength: TLabel; // @offset $2F8
    LabelFocalDNear: TLabel; // @offset $2FC
    LabelFocalDFar: TLabel; // @offset $300
    CheckBoxDOFEnable: TCheckBox; // @offset $304
    EditFocalLength: TEdit; // @offset $308
    EditFocalDNear: TEdit; // @offset $30C
    EditFocalDFar: TEdit; // @offset $310
    CheckBoxSSAOEnable: TCheckBox; // @offset $314
    LabelSSAOCap: TLabel; // @offset $318
    EditSSAOCap: TEdit; // @offset $31C
    LabelSSAOMultiplier: TLabel; // @offset $320
    EditSSAOMultiplier: TEdit; // @offset $324
    LabelSSAORange: TLabel; // @offset $328
    EditSSAORange: TEdit; // @offset $32C
    LabelSSAODepthTolerance: TLabel; // @offset $330
    EditSSAODepthTolerance: TEdit; // @offset $334
    LabelSSAODepthMul: TLabel; // @offset $338
    EditSSAODepthMul: TEdit; // @offset $33C
    LabelSSAOToneHDRIntMul: TLabel; // @offset $340
    EditSSAOToneHDRIntMul: TEdit; // @offset $344
    EditSSAOColor: TEdit; // @offset $348
    SpeedButtonSSAOColor: TSpeedButton; // @offset $34C
    LabelSSAOColor: TLabel; // @offset $350
    CheckBoxFXAAEnable: TCheckBox; // @offset $354
    procedure CheckBoxDOFEnableClick(Sender: TObject); // @addr $72AE54
    procedure EditFocalLengthChange(Sender: TObject); // @addr $72AE9C
    procedure EditFocalDNearChange(Sender: TObject); // @addr $72AF2C
    procedure EditFocalDFarChange(Sender: TObject); // @addr $72AFB4
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $72B03C
    procedure EditSSAOCapChange(Sender: TObject); // @addr $72B050
    procedure EditSSAOMultiplierChange(Sender: TObject); // @addr $72B0E4
    procedure EditSSAORangeChange(Sender: TObject); // @addr $72B178
    procedure EditSSAODepthToleranceChange(Sender: TObject); // @addr $72B2A0
    procedure CheckBoxSSAOEnableClick(Sender: TObject); // @addr $72B524
    procedure EditSSAODepthMulChange(Sender: TObject); // @addr $72B20C
    procedure EditSSAOToneHDRIntMulChange(Sender: TObject); // @addr $72B32C
    procedure SpeedButtonSSAOColorClick(Sender: TObject); // @addr $72B3C0
    procedure CheckBoxFXAAEnableClick(Sender: TObject); // @addr $72B570
  private
    FPHDRCollection: TXPHDRCollection; // @offset $358
    FSelectedHDR: TXPHDRItem; // @offset $35C
    FCurrentHDR: TXPHDRItem; // @offset $360
    procedure SetSelectedHDR(Value: TXPHDRItem); // @addr $72ABA8
    procedure UpdateData; // @addr $72ABB4
  public
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write FPHDRCollection;
    property SelectedHDR: TXPHDRItem read FSelectedHDR write SetSelectedHDR;
    property CurrentHDR: TXPHDRItem read FCurrentHDR write FCurrentHDR;
  end;

function DOFShaderForm: TDOFShaderForm; // @addr $72AB84
procedure ReleaseDOFShaderForm; // @addr $72AB68

var
  VDOFShaderForm: TDOFShaderForm; // @addr $A3A6BC

implementation

uses SysUtils, OSWGeometry, frmTools, FVectorEditor;

{$R *.dfm}

procedure ReleaseDOFShaderForm;
begin
  if VDOFShaderForm <> nil then
  begin
    VDOFShaderForm.Free;
    VDOFShaderForm := nil;
  end;
end;

function DOFShaderForm: TDOFShaderForm;
begin
  if VDOFShaderForm = nil then VDOFShaderForm := TDOFShaderForm.Create(nil);
  Result := VDOFShaderForm;
end;

procedure TDOFShaderForm.SetSelectedHDR(Value: TXPHDRItem);
begin
  FSelectedHDR := Value;
  UpdateData;
end;

procedure TDOFShaderForm.UpdateData;
begin
  if Assigned(SelectedHDR) then
  begin
    EditFocalLength.Text := FloatToStr(SelectedHDR.FocalLength);
    EditFocalDNear.Text := FloatToStr(SelectedHDR.FocalDNear);
    EditFocalDFar.Text := FloatToStr(SelectedHDR.FocalDFar);
    CheckBoxDOFEnable.Checked := SelectedHDR.DOFEnable;
    EditSSAODepthMul.Text := FloatToStr(SelectedHDR.SSAODepthMul);
    EditSSAODepthTolerance.Text := FloatToStr(SelectedHDR.SSAODepthTolerance);
    EditSSAOCap.Text := FloatToStr(SelectedHDR.SSAOCap);
    EditSSAOMultiplier.Text := FloatToStr(SelectedHDR.SSAOMultiplier);
    EditSSAORange.Text := FloatToStr(SelectedHDR.SSAORange);
    EditSSAOToneHDRIntMul.Text := FloatToStr(SelectedHDR.SSAOToneHDRIntMul);
    TXFrmTools.SetValue(EditSSAOColor, Format('(%g; %g; %g)',
      [SelectedHDR.SSAOColor[0], SelectedHDR.SSAOColor[1], SelectedHDR.SSAOColor[2]]));
    CheckBoxSSAOEnable.Checked := SelectedHDR.SSAOEnable;
    CheckBoxFXAAEnable.Checked := SelectedHDR.FXAAEnable;
  end;
end;

procedure TDOFShaderForm.CheckBoxDOFEnableClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.DOFEnable := CheckBoxDOFEnable.Checked;
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalLengthChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.FocalLength := StrToFloatDef(EditFocalLength.Text, 1);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalDNearChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.FocalDNear := StrToFloatDef(EditFocalDNear.Text, 0);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFocalDFarChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.FocalDFar := StrToFloatDef(EditFocalDFar.Text, 0);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TDOFShaderForm.EditSSAOCapChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAOCap := StrToFloatDef(EditSSAOCap.Text, 1);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAOMultiplierChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAOMultiplier := StrToFloatDef(EditSSAOMultiplier.Text, 500);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAORangeChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAORange := StrToFloatDef(EditSSAORange.Text, 20);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAODepthMulChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAODepthMul := StrToFloatDef(EditSSAODepthMul.Text, 0.25);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAODepthToleranceChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAODepthTolerance := StrToFloatDef(EditSSAODepthTolerance.Text, 0);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.EditSSAOToneHDRIntMulChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAOToneHDRIntMul := StrToFloatDef(EditSSAOToneHDRIntMul.Text, 1.2);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.SpeedButtonSSAOColorClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(SelectedHDR) then
  begin
    X := SelectedHDR.SSAOColor[0];
    Y := SelectedHDR.SSAOColor[1];
    Z := SelectedHDR.SSAOColor[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SelectedHDR.SSAOColor := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSSAOColor, Format('(%g; %g; %g)',
        [SelectedHDR.SSAOColor[0], SelectedHDR.SSAOColor[1], SelectedHDR.SSAOColor[2]]));
      if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
    end;
  end;
end;

procedure TDOFShaderForm.CheckBoxSSAOEnableClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SSAOEnable := CheckBoxSSAOEnable.Checked;
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TDOFShaderForm.CheckBoxFXAAEnableClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.FXAAEnable := CheckBoxFXAAEnable.Checked;
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

initialization
finalization
  ReleaseDOFShaderForm;

end.
