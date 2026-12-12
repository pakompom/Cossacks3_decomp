unit frmPHDR;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XPHDR;

type
  TPHDRForm = class(TForm) // @size $464
  published
    CheckBoxEnabled: TCheckBox; // @offset $2F8
    LabelBlurNumPasses: TLabel; // @offset $2FC
    TrackBarBlurNumPasses: TTrackBar; // @offset $300
    EditBlurNumPasses: TEdit; // @offset $304
    LabelHDRNumPasses: TLabel; // @offset $308
    TrackBarHDRNumPasses: TTrackBar; // @offset $30C
    EditHDRNumPasses: TEdit; // @offset $310
    LabelBlurOpacity: TLabel; // @offset $314
    TrackBarBlurOpacity: TTrackBar; // @offset $318
    EditBlurOpacity: TEdit; // @offset $31C
    LabelHDRIntencity: TLabel; // @offset $320
    TrackBarHDRIntencity: TTrackBar; // @offset $324
    EditHDRIntencity: TEdit; // @offset $328
    LabelFilterColorR: TLabel; // @offset $32C
    LabelFilterColorG: TLabel; // @offset $330
    LabelFilterColorB: TLabel; // @offset $334
    LabelFilterColor: TLabel; // @offset $338
    EditFilterColorR: TEdit; // @offset $33C
    EditFilterColorG: TEdit; // @offset $340
    EditFilterColorB: TEdit; // @offset $344
    UpDownFilterColorR: TUpDown; // @offset $348
    UpDownFilterColorG: TUpDown; // @offset $34C
    UpDownFilterColorB: TUpDown; // @offset $350
    ButtonFilterColorCustom: TButton; // @offset $354
    PanelFilterColorView: TPanel; // @offset $358
    ColorDialogAll: TColorDialog; // @offset $35C
    LabelMulColorR: TLabel; // @offset $360
    LabelMulColorG: TLabel; // @offset $364
    LabelMulColorB: TLabel; // @offset $368
    LabelMulColor: TLabel; // @offset $36C
    EditMulColorR: TEdit; // @offset $370
    EditMulColorG: TEdit; // @offset $374
    EditMulColorB: TEdit; // @offset $378
    UpDownMulColorR: TUpDown; // @offset $37C
    UpDownMulColorG: TUpDown; // @offset $380
    UpDownMulColorB: TUpDown; // @offset $384
    ButtonMulColorCustom: TButton; // @offset $388
    PanelMulColorView: TPanel; // @offset $38C
    LabelHDRs: TLabel; // @offset $390
    LabelCurrentHDR: TLabel; // @offset $394
    ListBoxHDRs: TListBox; // @offset $398
    ComboBoxCurrentHDR: TComboBox; // @offset $39C
    ButtonAddHDR: TButton; // @offset $3A0
    ButtonRemoveHDR: TButton; // @offset $3A4
    ButtonOpen: TButton; // @offset $3A8
    ButtonSave: TButton; // @offset $3AC
    OpenDialog: TOpenDialog; // @offset $3B0
    SaveDialog: TSaveDialog; // @offset $3B4
    LabelBlurOffset: TLabel; // @offset $3B8
    TrackBarBlurOffset: TTrackBar; // @offset $3BC
    EditBlurOffset: TEdit; // @offset $3C0
    LabelContrastSaturate: TLabel; // @offset $3C4
    LabelContrastBright: TLabel; // @offset $3C8
    LabelBrightMax: TLabel; // @offset $3CC
    EditBrightMax: TEdit; // @offset $3D0
    LabelFilterStart: TLabel; // @offset $3D4
    EditFilterStart: TEdit; // @offset $3D8
    LabelFilterEnd: TLabel; // @offset $3DC
    EditFilterEnd: TEdit; // @offset $3E0
    LabelSmoothStart: TLabel; // @offset $3E4
    EditSmoothStart: TEdit; // @offset $3E8
    LabelSmoothEnd: TLabel; // @offset $3EC
    EditSmoothEnd: TEdit; // @offset $3F0
    CheckBoxContrastEnabled: TCheckBox; // @offset $3F4
    CheckBoxTwoSideHDREnabled: TCheckBox; // @offset $3F8
    LabelSecondHDRIndex: TLabel; // @offset $3FC
    EditSecondHDRIndex: TEdit; // @offset $400
    ButtonDOFSettings: TButton; // @offset $404
    LabelContrastContrast: TLabel; // @offset $408
    LabelContrastAvgLumR: TLabel; // @offset $40C
    LabelContrastAvgLumG: TLabel; // @offset $410
    LabelContrastAvgLumB: TLabel; // @offset $414
    EditContrastBright: TEdit; // @offset $418
    EditContrastSaturate: TEdit; // @offset $41C
    EditContrastContrast: TEdit; // @offset $420
    EditContrastAvgLumR: TEdit; // @offset $424
    EditContrastAvgLumG: TEdit; // @offset $428
    EditContrastAvgLumB: TEdit; // @offset $42C
    ButtonGammaCorrection: TButton; // @offset $430
    ButtonReloadShaderLib: TButton; // @offset $434
    LabelContrastAfterBlur: TLabel; // @offset $438
    EditContrastAfterBlur: TEdit; // @offset $43C
    LabelContrastVignetteInner: TLabel; // @offset $440
    EditContrastVignetteInner: TEdit; // @offset $444
    LabelContrastVignetteOuter: TLabel; // @offset $448
    EditContrastVignetteOuter: TEdit; // @offset $44C
    LabelContrastVignetteAdjust: TLabel; // @offset $450
    EditContrastVignetteAdjust: TEdit; // @offset $454
    procedure CheckBoxEnabledClick(Sender: TObject); // @addr $72D56C
    procedure TrackBarBlurNumPassesChange(Sender: TObject); // @addr $72D6EC
    procedure TrackBarHDRNumPassesChange(Sender: TObject); // @addr $72D80C
    procedure TrackBarBlurOpacityChange(Sender: TObject); // @addr $72D5A8
    procedure TrackBarHDRIntencityChange(Sender: TObject); // @addr $72D770
    procedure EditFilterColorRChange(Sender: TObject); // @addr $72D890
    procedure ButtonFilterColorCustomClick(Sender: TObject); // @addr $72D974
    procedure EditMulColorRChange(Sender: TObject); // @addr $72DA10
    procedure ButtonMulColorCustomClick(Sender: TObject); // @addr $72DAF4
    procedure ButtonAddHDRClick(Sender: TObject); // @addr $72DB90
    procedure ButtonRemoveHDRClick(Sender: TObject); // @addr $72DC60
    procedure TrackBarBlurOffsetChange(Sender: TObject); // @addr $72D648
    procedure ListBoxHDRsClick(Sender: TObject); // @addr $72DCD4
    procedure ComboBoxCurrentHDRChange(Sender: TObject); // @addr $72DD04
    procedure ButtonSaveClick(Sender: TObject); // @addr $72DD44
    procedure ButtonOpenClick(Sender: TObject); // @addr $72DDB0
    procedure EditBlurOpacityChange(Sender: TObject); // @addr $72DE28
    procedure EditBlurOffsetChange(Sender: TObject); // @addr $72DED0
    procedure EditBlurNumPassesChange(Sender: TObject); // @addr $72DF88
    procedure EditHDRIntencityChange(Sender: TObject); // @addr $72E030
    procedure EditHDRNumPassesChange(Sender: TObject); // @addr $72E0E0
    procedure EditFilterStartChange(Sender: TObject); // @addr $72E188
    procedure EditSmoothStartChange(Sender: TObject); // @addr $72E204
    procedure EditFilterEndChange(Sender: TObject); // @addr $72E288
    procedure EditSmoothEndChange(Sender: TObject); // @addr $72E30C
    procedure EditBrightMaxChange(Sender: TObject); // @addr $72E390
    procedure CheckBoxContrastEnabledClick(Sender: TObject); // @addr $72E414
    procedure CheckBoxTwoSideHDREnabledClick(Sender: TObject); // @addr $72E454
    procedure EditSecondHDRIndexChange(Sender: TObject); // @addr $72E494
    procedure ButtonDOFSettingsClick(Sender: TObject); // @addr $72E510
    procedure EditContrastBrightChange(Sender: TObject); // @addr $72E55C
    procedure EditContrastSaturateChange(Sender: TObject); // @addr $72E5E0
    procedure EditContrastContrastChange(Sender: TObject); // @addr $72E664
    procedure EditContrastAvgLumRChange(Sender: TObject); // @addr $72E6E8
    procedure EditContrastAvgLumGChange(Sender: TObject); // @addr $72E76C
    procedure EditContrastAvgLumBChange(Sender: TObject); // @addr $72E7F0
    procedure ButtonGammaCorrectionClick(Sender: TObject); // @addr $72EA7C
    procedure ButtonReloadShaderLibClick(Sender: TObject); // @addr $72EAC8
    procedure EditContrastAfterBlurChange(Sender: TObject); // @addr $72E874
    procedure EditContrastVignetteInnerChange(Sender: TObject); // @addr $72E8F0
    procedure EditContrastVignetteOuterChange(Sender: TObject); // @addr $72E974
    procedure EditContrastVignetteAdjustChange(Sender: TObject); // @addr $72E9F8
  private
    FPHDRCollection: TXPHDRCollection; // @offset $458
    FSelectedHDR: TXPHDRItem; // @offset $45C
    FCurrentHDR: TXPHDRItem; // @offset $460
    procedure SetPHDRCollection(Value: TXPHDRCollection); // @addr $72CA24
    procedure UpdateList; // @addr $72CA44
    procedure UpdateData; // @addr $72CB14
    procedure EnableControls(Value: Boolean); // @addr $72D3C0
  public
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write SetPHDRCollection;
    property SelectedHDR: TXPHDRItem read FSelectedHDR;
    property CurrentHDR: TXPHDRItem read FCurrentHDR;
  end;

function PHDRForm: TPHDRForm; // @addr $72CA00
procedure ReleasePHDRForm; // @addr $72C9E4

var
  VPHDRForm: TPHDRForm; // @addr $A3A6CC

implementation

uses Windows, SysUtils, OSWGeometry, frmDOFShader, frmGammaShader;

{$R *.dfm}

procedure ReleasePHDRForm;
begin
  if VPHDRForm <> nil then
  begin
    VPHDRForm.Free;
    VPHDRForm := nil;
  end;
end;

function PHDRForm: TPHDRForm;
begin
  if VPHDRForm = nil then VPHDRForm := TPHDRForm.Create(nil);
  Result := VPHDRForm;
end;

procedure TPHDRForm.SetPHDRCollection(Value: TXPHDRCollection);
begin
  if Assigned(Value) then
  begin
    FPHDRCollection := Value;
    UpdateList;
    UpdateData;
  end;
end;

procedure TPHDRForm.UpdateList;
var
  I: Integer;
begin
  if Assigned(PHDRCollection) then
  begin
    ListBoxHDRs.Clear;
    ComboBoxCurrentHDR.Clear;
    ComboBoxCurrentHDR.Items.Add('');
    for I := 0 to PHDRCollection.Count - 1 do
    begin
      ListBoxHDRs.Items.Add(PHDRCollection.GetIndexed(I).Name);
      ComboBoxCurrentHDR.Items.Add(PHDRCollection.GetIndexed(I).Name);
    end;
    ComboBoxCurrentHDR.ItemIndex := PHDRCollection.CurrentHDRIndex + 1;
    FCurrentHDR := PHDRCollection.Get(PHDRCollection.CurrentHDRIndex);
  end;
end;

procedure TPHDRForm.UpdateData;
begin
  if Assigned(SelectedHDR) then
  begin
    CheckBoxEnabled.Checked := SelectedHDR.Enabled;
    CheckBoxContrastEnabled.Checked := SelectedHDR.ContrastEnabled;
    CheckBoxTwoSideHDREnabled.Checked := SelectedHDR.TwoSideHDREnabled;
    EditSecondHDRIndex.Text := IntToStr(SelectedHDR.SecondHDRIndex);
    TrackBarBlurOpacity.Position := System.Round(SelectedHDR.TMBlurOpacity * 256);
    TrackBarBlurOffset.Position := System.Round(SelectedHDR.BlurOffset * 2 * 255);
    TrackBarBlurNumPasses.Position := SelectedHDR.BlurNumPasses;
    TrackBarHDRIntencity.Position := System.Round(SelectedHDR.TMHDRIntensity * 10);
    TrackBarHDRNumPasses.Position := SelectedHDR.HDRNumPasses;
    EditFilterColorR.OnChange := nil;
    EditFilterColorG.OnChange := nil;
    EditFilterColorB.OnChange := nil;
    UpDownFilterColorR.Position := System.Round(SelectedHDR.HDRFilterColor[0] * 255);
    UpDownFilterColorG.Position := System.Round(SelectedHDR.HDRFilterColor[1] * 255);
    UpDownFilterColorB.Position := System.Round(SelectedHDR.HDRFilterColor[2] * 255);
    PanelFilterColorView.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
    EditFilterColorR.OnChange := EditFilterColorRChange;
    EditFilterColorG.OnChange := EditFilterColorRChange;
    EditFilterColorB.OnChange := EditFilterColorRChange;
    EditMulColorR.OnChange := nil;
    EditMulColorG.OnChange := nil;
    EditMulColorB.OnChange := nil;
    UpDownMulColorR.Position := System.Round(SelectedHDR.TMMulColor[0] * 255);
    UpDownMulColorG.Position := System.Round(SelectedHDR.TMMulColor[1] * 255);
    UpDownMulColorB.Position := System.Round(SelectedHDR.TMMulColor[2] * 255);
    PanelMulColorView.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
    EditMulColorR.OnChange := EditMulColorRChange;
    EditMulColorG.OnChange := EditMulColorRChange;
    EditMulColorB.OnChange := EditMulColorRChange;
    EditBrightMax.OnChange := nil;
    EditFilterStart.OnChange := nil;
    EditFilterEnd.OnChange := nil;
    EditSmoothStart.OnChange := nil;
    EditSmoothEnd.OnChange := nil;
    EditBrightMax.Text := FloatToStr(SelectedHDR.TMBrightMax);
    EditFilterStart.Text := FloatToStr(SelectedHDR.HDRFilterStart);
    EditFilterEnd.Text := FloatToStr(SelectedHDR.HDRFilterEnd);
    EditSmoothStart.Text := FloatToStr(SelectedHDR.HDRSmoothStart);
    EditSmoothEnd.Text := FloatToStr(SelectedHDR.HDRSmoothEnd);
    EditBrightMax.OnChange := EditBrightMaxChange;
    EditFilterStart.OnChange := EditFilterStartChange;
    EditFilterEnd.OnChange := EditFilterEndChange;
    EditSmoothStart.OnChange := EditSmoothStartChange;
    EditSmoothEnd.OnChange := EditSmoothEndChange;
    DOFShaderForm.PHDRCollection := PHDRCollection;
    DOFShaderForm.SelectedHDR := SelectedHDR;
    DOFShaderForm.CurrentHDR := CurrentHDR;
    GammaShaderForm.PHDRCollection := PHDRCollection;
    GammaShaderForm.SelectedHDR := SelectedHDR;
    GammaShaderForm.CurrentHDR := CurrentHDR;
    EditContrastBright.OnChange := nil;
    EditContrastSaturate.OnChange := nil;
    EditContrastContrast.OnChange := nil;
    EditContrastAvgLumR.OnChange := nil;
    EditContrastAvgLumG.OnChange := nil;
    EditContrastAvgLumB.OnChange := nil;
    EditContrastAfterBlur.OnChange := nil;
    EditContrastVignetteInner.OnChange := nil;
    EditContrastVignetteOuter.OnChange := nil;
    EditContrastVignetteAdjust.OnChange := nil;
    EditContrastBright.Text := FloatToStr(SelectedHDR.ContrastBright);
    EditContrastSaturate.Text := FloatToStr(SelectedHDR.ContrastSaturate);
    EditContrastContrast.Text := FloatToStr(SelectedHDR.ContrastContrast);
    EditContrastAvgLumR.Text := FloatToStr(SelectedHDR.ContrastAvgLumR);
    EditContrastAvgLumG.Text := FloatToStr(SelectedHDR.ContrastAvgLumG);
    EditContrastAvgLumB.Text := FloatToStr(SelectedHDR.ContrastAvgLumB);
    EditContrastAfterBlur.Text := FloatToStr(SelectedHDR.ContrastAfterBlur);
    EditContrastVignetteInner.Text := FloatToStr(SelectedHDR.ContrastVignetteInner);
    EditContrastVignetteOuter.Text := FloatToStr(SelectedHDR.ContrastVignetteOuter);
    EditContrastVignetteAdjust.Text := FloatToStr(SelectedHDR.ContrastVignetteAdjust);
    EditContrastBright.OnChange := EditContrastBrightChange;
    EditContrastSaturate.OnChange := EditContrastSaturateChange;
    EditContrastContrast.OnChange := EditContrastContrastChange;
    EditContrastAvgLumR.OnChange := EditContrastAvgLumRChange;
    EditContrastAvgLumG.OnChange := EditContrastAvgLumGChange;
    EditContrastAvgLumB.OnChange := EditContrastAvgLumBChange;
    EditContrastAfterBlur.OnChange := EditContrastAfterBlurChange;
    EditContrastVignetteInner.OnChange := EditContrastVignetteInnerChange;
    EditContrastVignetteOuter.OnChange := EditContrastVignetteOuterChange;
    EditContrastVignetteAdjust.OnChange := EditContrastVignetteAdjustChange;
  end;
end;

procedure TPHDRForm.EnableControls(Value: Boolean);
begin
  CheckBoxEnabled.Enabled := Value;
  CheckBoxContrastEnabled.Enabled := Value;
  CheckBoxTwoSideHDREnabled.Enabled := Value;
  EditSecondHDRIndex.Enabled := Value;
  TrackBarBlurOpacity.Enabled := Value;
  TrackBarBlurOffset.Enabled := Value;
  TrackBarBlurNumPasses.Enabled := Value;
  TrackBarHDRIntencity.Enabled := Value;
  TrackBarHDRNumPasses.Enabled := Value;
  UpDownFilterColorR.Enabled := Value;
  UpDownFilterColorG.Enabled := Value;
  UpDownFilterColorB.Enabled := Value;
  PanelFilterColorView.Enabled := Value;
  UpDownMulColorR.Enabled := Value;
  UpDownMulColorG.Enabled := Value;
  UpDownMulColorB.Enabled := Value;
  PanelMulColorView.Enabled := Value;
  EditBrightMax.Enabled := Value;
  EditFilterStart.Enabled := Value;
  EditFilterEnd.Enabled := Value;
  EditSmoothStart.Enabled := Value;
  EditSmoothEnd.Enabled := Value;
  EditContrastBright.Enabled := Value;
  EditContrastSaturate.Enabled := Value;
  EditContrastContrast.Enabled := Value;
  EditContrastAvgLumR.Enabled := Value;
  EditContrastAvgLumG.Enabled := Value;
  EditContrastAvgLumB.Enabled := Value;
  EditContrastAfterBlur.Enabled := Value;
  EditContrastVignetteInner.Enabled := Value;
  EditContrastVignetteOuter.Enabled := Value;
  EditContrastVignetteAdjust.Enabled := Value;
end;

procedure TPHDRForm.CheckBoxEnabledClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.Enabled := CheckBoxEnabled.Checked;
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurOpacityChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.TMBlurOpacity := TrackBarBlurOpacity.Position / 255;
    EditBlurOpacity.Text := FloatToStr(TrackBarBlurOpacity.Position);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurOffsetChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.BlurOffset := TrackBarBlurOffset.Position / 2 / 255;
    EditBlurOffset.Text := FloatToStr(SelectedHDR.BlurOffset);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarBlurNumPassesChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.BlurNumPasses := TrackBarBlurNumPasses.Position;
    EditBlurNumPasses.Text := IntToStr(SelectedHDR.BlurNumPasses);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarHDRIntencityChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.TMHDRIntensity := TrackBarHDRIntencity.Position / 10;
    EditHDRIntencity.Text := FloatToStr(SelectedHDR.TMHDRIntensity);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.TrackBarHDRNumPassesChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.HDRNumPasses := TrackBarHDRNumPasses.Position;
    EditHDRNumPasses.Text := IntToStr(SelectedHDR.HDRNumPasses);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterColorRChange(Sender: TObject);
var
  Value: TVector;
begin
  if Assigned(SelectedHDR) then
  begin
    Value[0] := UpDownFilterColorR.Position / 255;
    Value[1] := UpDownFilterColorG.Position / 255;
    Value[2] := UpDownFilterColorB.Position / 255;
    Value[3] := 1;
    SelectedHDR.HDRFilterColor := Value;
    PanelFilterColorView.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonFilterColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownFilterColorR.Position, UpDownFilterColorG.Position, UpDownFilterColorB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownFilterColorR.Position := GetRValue(ColorDialogAll.Color);
    UpDownFilterColorG.Position := GetGValue(ColorDialogAll.Color);
    UpDownFilterColorB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TPHDRForm.EditMulColorRChange(Sender: TObject);
var
  Value: TVector;
begin
  if Assigned(SelectedHDR) then
  begin
    Value[0] := UpDownMulColorR.Position / 255;
    Value[1] := UpDownMulColorG.Position / 255;
    Value[2] := UpDownMulColorB.Position / 255;
    Value[3] := 1;
    SelectedHDR.TMMulColor := Value;
    PanelMulColorView.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonMulColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownMulColorR.Position, UpDownMulColorG.Position, UpDownMulColorB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownMulColorR.Position := GetRValue(ColorDialogAll.Color);
    UpDownMulColorG.Position := GetGValue(ColorDialogAll.Color);
    UpDownMulColorB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TPHDRForm.ButtonAddHDRClick(Sender: TObject);
var
  HDRName: string;
  Item: TXPHDRItem;
begin
  if Assigned(PHDRCollection) then
  begin
    HDRName := 'HDR' + IntToStr(PHDRCollection.Count);
    if InputQuery('Input Box', 'Prompt', HDRName) then
    begin
      Item := PHDRCollection.Add;
      Item.Name := HDRName;
      UpdateList;
    end;
  end;
end;

procedure TPHDRForm.ButtonRemoveHDRClick(Sender: TObject);
begin
  if Assigned(PHDRCollection) and (ListBoxHDRs.ItemIndex >= 0) and
    (ListBoxHDRs.ItemIndex < ListBoxHDRs.Items.Count) then
  begin
    PHDRCollection.Delete(ListBoxHDRs.ItemIndex);
    EnableControls(False);
    UpdateList;
  end;
end;

procedure TPHDRForm.ListBoxHDRsClick(Sender: TObject);
begin
  FSelectedHDR := PHDRCollection.GetIndexed(ListBoxHDRs.ItemIndex);
  UpdateData;
end;

procedure TPHDRForm.ComboBoxCurrentHDRChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    PHDRCollection.CurrentHDRIndex := ComboBoxCurrentHDR.ItemIndex - 1;
    FCurrentHDR := PHDRCollection.Get(PHDRCollection.CurrentHDRIndex);
  end;
end;

procedure TPHDRForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(PHDRCollection) and SaveDialog.Execute then PHDRCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TPHDRForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(PHDRCollection) and OpenDialog.Execute then
  begin
    PHDRCollection.LoadFromFile(OpenDialog.FileName);
    SetPHDRCollection(PHDRCollection);
  end;
end;

procedure TPHDRForm.EditBlurOpacityChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    if EditBlurOpacity.Text <> '' then
      TrackBarBlurOpacity.Position := System.Round(StrToIntDef(EditBlurOpacity.Text, 0));
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBlurOffsetChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    if EditBlurOffset.Text <> '' then
      TrackBarBlurOffset.Position := System.Round(StrToFloatDef(EditBlurOffset.Text, 0) * 2 * 256);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBlurNumPassesChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    if EditBlurNumPasses.Text <> '' then
      TrackBarBlurNumPasses.Position := System.Round(StrToIntDef(EditBlurNumPasses.Text, 0));
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditHDRIntencityChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    if EditHDRIntencity.Text <> '' then
      TrackBarHDRIntencity.Position := System.Round(StrToFloatDef(EditHDRIntencity.Text, 0) * 10);
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditHDRNumPassesChange(Sender: TObject);
begin
  if Assigned(PHDRCollection) then
  begin
    if EditHDRNumPasses.Text <> '' then
      TrackBarHDRNumPasses.Position := System.Round(StrToIntDef(EditHDRNumPasses.Text, 0));
    if CurrentHDR = SelectedHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterStartChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.HDRFilterStart := StrToFloatDef(EditFilterStart.Text, 0);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSmoothStartChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.HDRSmoothStart := StrToFloatDef(EditSmoothStart.Text, 0.5);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditFilterEndChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.HDRFilterEnd := StrToFloatDef(EditFilterEnd.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSmoothEndChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.HDRSmoothEnd := StrToFloatDef(EditSmoothEnd.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditBrightMaxChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.TMBrightMax := StrToFloatDef(EditBrightMax.Text, 0.7);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.CheckBoxContrastEnabledClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastEnabled := CheckBoxContrastEnabled.Checked;
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.CheckBoxTwoSideHDREnabledClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.TwoSideHDREnabled := CheckBoxTwoSideHDREnabled.Checked;
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditSecondHDRIndexChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SecondHDRIndex := StrToIntDef(EditSecondHDRIndex.Text, -1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonDOFSettingsClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    DOFShaderForm.PHDRCollection := PHDRCollection;
    DOFShaderForm.SelectedHDR := SelectedHDR;
    DOFShaderForm.CurrentHDR := CurrentHDR;
    DOFShaderForm.Show;
  end;
end;

procedure TPHDRForm.EditContrastBrightChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastBright := StrToFloatDef(EditContrastBright.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastSaturateChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastSaturate := StrToFloatDef(EditContrastSaturate.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastContrastChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastContrast := StrToFloatDef(EditContrastContrast.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumRChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastAvgLumR := StrToFloatDef(EditContrastAvgLumR.Text, 0.5);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumGChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastAvgLumG := StrToFloatDef(EditContrastAvgLumG.Text, 0.5);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAvgLumBChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastAvgLumB := StrToFloatDef(EditContrastAvgLumB.Text, 0.5);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastAfterBlurChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastAfterBlur := StrToFloatDef(EditContrastAfterBlur.Text, 0);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteInnerChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastVignetteInner := StrToFloatDef(EditContrastVignetteInner.Text, 2);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteOuterChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastVignetteOuter := StrToFloatDef(EditContrastVignetteOuter.Text, 2);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.EditContrastVignetteAdjustChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.ContrastVignetteAdjust := StrToFloatDef(EditContrastVignetteAdjust.Text, 1);
    if SelectedHDR = CurrentHDR then PHDRCollection.ResetShaders;
  end;
end;

procedure TPHDRForm.ButtonGammaCorrectionClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    GammaShaderForm.PHDRCollection := PHDRCollection;
    GammaShaderForm.SelectedHDR := SelectedHDR;
    GammaShaderForm.CurrentHDR := CurrentHDR;
    GammaShaderForm.Show;
  end;
end;

procedure TPHDRForm.ButtonReloadShaderLibClick(Sender: TObject);
begin
  PHDRCollection.HDR.ReloadShaderLib;
end;

initialization
finalization
  ReleasePHDRForm;

end.
