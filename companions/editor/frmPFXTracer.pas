unit frmPFXTracer;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls, Buttons, FRColorEditor,
  framePFXTracePreset, XTracerFX, OSWGeometry;

type
  TFormPFXTracer = class(TForm) // @size $3F4
  published
    ButtonApply: TButton; // @offset $2F8
    EditMaxPoints: TEdit; // @offset $2FC
    LabelMaxPoints: TLabel; // @offset $300
    EditMinStep: TEdit; // @offset $304
    LabelMinStep: TLabel; // @offset $308
    LabelOffset: TLabel; // @offset $30C
    EditOffset: TEdit; // @offset $310
    SpeedButtonOffset: TSpeedButton; // @offset $314
    ComboBoxFXMode: TComboBox; // @offset $318
    LabelFXRenderMode: TLabel; // @offset $31C
    CheckBoxAutoDivideParticle: TCheckBox; // @offset $320
    CheckBoxRayCast: TCheckBox; // @offset $324
    LabelUpVector: TLabel; // @offset $328
    SpeedButtonUpVector: TSpeedButton; // @offset $32C
    EditUpVector: TEdit; // @offset $330
    LabelUpVectorCameraFactor: TLabel; // @offset $334
    EditUpVectorCameraFactor: TEdit; // @offset $338
    LabelMaterialName: TLabel; // @offset $33C
    EditMaterialName: TEdit; // @offset $340
    CheckBoxRepeatable: TCheckBox; // @offset $344
    CheckBoxUseSorting: TCheckBox; // @offset $348
    CheckBoxWriteZ: TCheckBox; // @offset $34C
    SpeedButtonAddPreset: TSpeedButton; // @offset $350
    SpeedButtonDeletePreset: TSpeedButton; // @offset $354
    PageControlPresets: TPageControl; // @offset $358
    LabelMatScrollSpeed: TLabel; // @offset $35C
    EditMatScrollSpeed: TEdit; // @offset $360
    LabelFrequency: TLabel; // @offset $364
    EditFrequency: TEdit; // @offset $368
    LabelLineWidth: TLabel; // @offset $36C
    EditLineWidth: TEdit; // @offset $370
    GroupBoxDispersion: TGroupBox; // @offset $374
    FramePFXTraceParticlePresetDispersion: TFramePFXTraceParticlePreset; // @offset $378
    LabelDispersionFreq: TLabel; // @offset $37C
    EditDispersionFrequency: TEdit; // @offset $380
    LabelDispersionOffset: TLabel; // @offset $384
    SpeedButtonDispersionOffset: TSpeedButton; // @offset $388
    EditDispersionOffset: TEdit; // @offset $38C
    LabelDispersionMatScrollSpeed: TLabel; // @offset $390
    EditDispersionMatScrollSpeed: TEdit; // @offset $394
    LabelDispersionLineWidth: TLabel; // @offset $398
    EditDispersionLineWidth: TEdit; // @offset $39C
    LabelDispersionPhaseOffset: TLabel; // @offset $3A0
    EditDispersionPhaseOffset: TEdit; // @offset $3A4
    LabelDispersionMatOffset: TLabel; // @offset $3A8
    EditDispersionMatOffset: TEdit; // @offset $3AC
    LabelSmoothAlphaStartLength: TLabel; // @offset $3B0
    EditSmoothAlphaStartLength: TEdit; // @offset $3B4
    LabelSmoothAlphaEndLength: TLabel; // @offset $3B8
    EditSmoothAlphaEndLength: TEdit; // @offset $3BC
    RColorEditorSmoothAlphaStartColor: TRColorEditor; // @offset $3C0
    RColorEditorSmoothAlphaEndColor: TRColorEditor; // @offset $3C4
    CheckBoxUseInternSorting: TCheckBox; // @offset $3C8
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $6629C0
    procedure ButtonApplyClick(Sender: TObject); // @addr $6629D4
    procedure SpeedButtonOffsetClick(Sender: TObject); // @addr $662DD4
    procedure SpeedButtonUpVectorClick(Sender: TObject); // @addr $662EBC
    procedure EditDispersionFrequencyChange(Sender: TObject); // @addr $662F30
    procedure SpeedButtonAddPresetClick(Sender: TObject); // @addr $662F74
    procedure SpeedButtonDeletePresetClick(Sender: TObject); // @addr $662FC8
    procedure SpeedButtonDispersionOffsetClick(Sender: TObject); // @addr $662E48
  private
    FManager: TXTracerFXManager; // @offset $3CC
    FOffset, FDispersionOffset, FUpVector: TAffineVector;
    procedure SetManager(Value: TXTracerFXManager); // @addr $662444
  public
    constructor Create(AOwner: TComponent); override; // @addr $662380
    destructor Destroy; override; // @addr $662410
    property Manager: TXTracerFXManager read FManager write SetManager;
  end;

function FormPFXTracer: TFormPFXTracer; // @addr $66235C
implementation

uses Math, Graphics, SysUtils, XMisc, frmTools, FVectorEditor;

{$R *.dfm}

var
  Editor: TFormPFXTracer;

function FormPFXTracer: TFormPFXTracer;
begin
  if Editor = nil then Editor := TFormPFXTracer.Create(nil);
  Result := Editor;
end;

constructor TFormPFXTracer.Create(AOwner: TComponent);
var
  Mode: TXTracerFXMode;
begin
  inherited Create(AOwner);
  ComboBoxFXMode.Clear;
  for Mode := Low(TXTracerFXMode) to High(TXTracerFXMode) do
    ComboBoxFXMode.AddItem(cTXTracerFXMode[Mode], nil);
  ComboBoxFXMode.ItemIndex := 0;
end;

destructor TFormPFXTracer.Destroy;
begin
  if Self = Editor then Editor := nil;
  inherited Destroy;
end;

procedure TFormPFXTracer.SetManager(Value: TXTracerFXManager);
var
  I: Integer;
  Page: TTabSheet;
  Preset: TFramePFXTraceParticlePreset;
begin
  FManager := Value;
  if FManager <> nil then
  begin
    for I := PageControlPresets.PageCount - 1 downto FManager.GetPresetsCount do
      PageControlPresets.Pages[I].Free;
    for I := 0 to FManager.GetPresetsCount - 1 do
    begin
      if I >= PageControlPresets.PageCount then
      begin
        Page := TTabSheet.Create(PageControlPresets);
        Page.PageControl := PageControlPresets;
        Page.ParentWindow := PageControlPresets.Handle;
        Page.Parent := PageControlPresets;
        Preset := TFramePFXTraceParticlePreset.Create(Page);
        Preset.ParentWindow := Page.Handle;
        Preset.Parent := Page;
        Page.Tag := Integer(Preset);
      end
      else
      begin
        Page := PageControlPresets.Pages[I];
        Preset := TFramePFXTraceParticlePreset(Page.Tag);
      end;
      Page.Caption := 'Preset ' + IntToStr(I);
      Preset.SetPreset(FManager.GetPresetByIndex(I));
    end;
    TXFrmTools.SetIntValue(EditMaxPoints, FManager.MaxPoints);
    TXFrmTools.SetFloatValue(EditMinStep, FManager.MinStep, '%0.4f');
    FOffset := FManager.Offset;
    TXFrmTools.SetValue(EditOffset, VectorAsString(FOffset));
    CheckBoxAutoDivideParticle.Checked := FManager.AutoDivide;
    FUpVector := FManager.UpVector;
    TXFrmTools.SetValue(EditUpVector, VectorAsString(FUpVector));
    TXFrmTools.SetFloatValue(EditUpVectorCameraFactor, FManager.UpVectorCameraFactor, '%0.4f');
    TXFrmTools.SetFloatValue(EditFrequency, FManager.Frequency, '%0.4f');
    TXFrmTools.SetFloatValue(EditLineWidth, FManager.LineWidth, '%0.4f');
    CheckBoxRayCast.Checked := FManager.RayCast;
    CheckBoxRepeatable.Checked := FManager.Repeatable;
    CheckBoxUseSorting.Checked := FManager.UseSorting;
    CheckBoxUseInternSorting.Checked := FManager.InternSorting;
    CheckBoxWriteZ.Checked := FManager.WriteZ;
    ComboBoxFXMode.ItemIndex := Ord(FManager.FXRenderMode);
    EditMaterialName.Text := FManager.GetMaterialName;
    TXFrmTools.SetFloatValue(EditMatScrollSpeed, FManager.MatScrollSpeed, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionLineWidth, FManager.DispersionLineWidth, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionMatScrollSpeed, FManager.DispersionMatScrollSpeed, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionFrequency, FManager.DispersionFrequency, '%0.4f');
    FDispersionOffset := FManager.DispersionOffset;
    TXFrmTools.SetValue(EditDispersionOffset, VectorAsString(FDispersionOffset));
    FramePFXTraceParticlePresetDispersion.SetPreset(FManager.DispersionPreset);
    TXFrmTools.SetFloatValue(EditDispersionMatOffset, FManager.DispersionMatOffset, '%0.4f');
    TXFrmTools.SetFloatValue(EditDispersionPhaseOffset, FManager.DispersionPhaseOffset, '%0.4f');
    TXFrmTools.SetFloatValue(EditSmoothAlphaStartLength, FManager.SmoothAlphaStartLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditSmoothAlphaEndLength, FManager.SmoothAlphaEndLength, '%0.4f');
    RColorEditorSmoothAlphaStartColor.SetColor(FManager.SmoothStartColor);
    RColorEditorSmoothAlphaEndColor.SetColor(FManager.SmoothEndColor);
    TXFrmTools.SetColorByTag(Self, clWindow, -1);
  end
  else
    for I := PageControlPresets.PageCount - 1 downto 0 do
      PageControlPresets.Pages[I].Free;
end;

procedure TFormPFXTracer.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TFormPFXTracer.ButtonApplyClick(Sender: TObject);
var
  I: Integer;
begin
  if FManager <> nil then
  begin
    FManager.MaxPoints := TXFrmTools.GetIntValue(EditMaxPoints, FManager.MaxPoints);
    FManager.MinStep := TXFrmTools.GetFloatValue(EditMinStep, FManager.MinStep);
    FManager.Offset := FOffset;
    FManager.SetUpVector(FUpVector);
    FManager.SetUpVectorCameraFactor(TXFrmTools.GetFloatValue(EditUpVectorCameraFactor, FManager.UpVectorCameraFactor));
    FManager.RayCast := CheckBoxRayCast.Checked;
    FManager.Repeatable := CheckBoxRepeatable.Checked;
    FManager.UseSorting := CheckBoxUseSorting.Checked;
    FManager.InternSorting := CheckBoxUseInternSorting.Checked;
    FManager.AutoDivide := CheckBoxAutoDivideParticle.Checked;
    FManager.WriteZ := CheckBoxWriteZ.Checked;
    FManager.FXRenderMode := TXTracerFXMode(ComboBoxFXMode.ItemIndex);
    FManager.SetMaterialName(Trim(EditMaterialName.Text));
    FManager.MatScrollSpeed := TXFrmTools.GetFloatValue(EditMatScrollSpeed, FManager.MatScrollSpeed);
    FManager.Frequency := TXFrmTools.GetFloatValue(EditFrequency, FManager.Frequency);
    FManager.LineWidth := TXFrmTools.GetFloatValue(EditLineWidth, FManager.LineWidth);
    for I := 0 to PageControlPresets.PageCount - 1 do
      TFramePFXTraceParticlePreset(PageControlPresets.Pages[I].Tag).Apply;
    for I := 0 to FManager.GetParticlesCount - 1 do
      FManager.SetupTracerPartice(FManager.GetParticleByIndex(I));
    FManager.DispersionLineWidth := TXFrmTools.GetFloatValue(EditDispersionLineWidth, FManager.DispersionLineWidth);
    FManager.DispersionMatScrollSpeed := TXFrmTools.GetFloatValue(EditDispersionMatScrollSpeed, FManager.DispersionMatScrollSpeed);
    FManager.DispersionFrequency := TXFrmTools.GetFloatValue(EditDispersionFrequency, FManager.DispersionFrequency);
    FManager.DispersionOffset := FDispersionOffset;
    FManager.DispersionMatOffset := TXFrmTools.GetFloatValue(EditDispersionMatOffset, FManager.DispersionMatOffset);
    FManager.DispersionPhaseOffset := TXFrmTools.GetFloatValue(EditDispersionPhaseOffset, FManager.DispersionPhaseOffset);
    FramePFXTraceParticlePresetDispersion.Apply;
    FManager.SmoothAlphaStartLength := TXFrmTools.GetFloatValue(EditSmoothAlphaStartLength, FManager.SmoothAlphaStartLength);
    FManager.SmoothAlphaEndLength := TXFrmTools.GetFloatValue(EditSmoothAlphaEndLength, FManager.SmoothAlphaEndLength);
    FManager.SmoothStartColor := RColorEditorSmoothAlphaStartColor.GetColor;
    FManager.SmoothEndColor := RColorEditorSmoothAlphaEndColor.GetColor;
    SetManager(FManager);
  end;
end;

procedure TFormPFXTracer.SpeedButtonOffsetClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FOffset[0], FOffset[1], FOffset[2]) then
    EditOffset.Text := VectorAsString(FOffset);
end;

procedure TFormPFXTracer.SpeedButtonDispersionOffsetClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FDispersionOffset[0], FDispersionOffset[1], FDispersionOffset[2]) then
    EditDispersionOffset.Text := VectorAsString(FDispersionOffset);
end;

procedure TFormPFXTracer.SpeedButtonUpVectorClick(Sender: TObject);
begin
  if VectorEditorForm.Execute(FUpVector[0], FUpVector[1], FUpVector[2]) then
    EditUpVector.Text := VectorAsString(FUpVector);
end;

procedure TFormPFXTracer.EditDispersionFrequencyChange(Sender: TObject);
begin
  if Sender is TEdit then TEdit(Sender).Color := clGray
  else if Sender is TComboBox then TComboBox(Sender).Color := clGray;
end;

procedure TFormPFXTracer.SpeedButtonAddPresetClick(Sender: TObject);
begin
  if FManager <> nil then
  begin
    ButtonApply.Click;
    FManager.AddPreset(-1);
    SetManager(FManager);
    PageControlPresets.ActivePageIndex := PageControlPresets.PageCount - 1;
  end;
end;

procedure TFormPFXTracer.SpeedButtonDeletePresetClick(Sender: TObject);
var
  I: Integer;
begin
  if (FManager <> nil) and (PageControlPresets.ActivePage <> nil) then
  begin
    I := PageControlPresets.ActivePageIndex;
    PageControlPresets.ActivePage.Free;
    FManager.DeletePreset(I);
    PageControlPresets.ActivePageIndex := Min(I, PageControlPresets.PageCount - 1);
  end;
end;

end.
