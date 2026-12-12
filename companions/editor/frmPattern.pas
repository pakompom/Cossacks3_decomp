unit frmPattern;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls, XPattern;

type
  TPatternForm = class(TForm) // @size $3C4
  published
    CheckBoxGameObjectsStand: TCheckBox; // @offset $2F8
    CheckBoxTilesStand: TCheckBox; // @offset $2FC
    CheckBoxHeightFieldStand: TCheckBox; // @offset $300
    CheckBoxHeightFieldReplace: TCheckBox; // @offset $304
    CheckBoxPatternMaskStand: TCheckBox; // @offset $308
    CheckBoxHeightFieldSmooth: TCheckBox; // @offset $30C
    TrackBarHeightFieldSmoothRadius: TTrackBar; // @offset $310
    TrackBarHeightFieldSmoothFactor: TTrackBar; // @offset $314
    LabelSmoothRadius: TLabel; // @offset $318
    LabelSmoothFacktor: TLabel; // @offset $31C
    LabelHeightFieldMin: TLabel; // @offset $320
    LabelHeightFieldMax: TLabel; // @offset $324
    LabelHeightFieldOffset: TLabel; // @offset $328
    LabelHeightFieldMaxValue: TLabel; // @offset $32C
    LabelHeightFieldMinValue: TLabel; // @offset $330
    EditHeightFieldOffset: TEdit; // @offset $334
    CheckBoxPatternMaskReverceStand: TCheckBox; // @offset $338
    CheckBoxHeightFieldUseRndScale: TCheckBox; // @offset $33C
    LabelHeightFieldMinScale: TLabel; // @offset $340
    EditHeightFieldMinScale: TEdit; // @offset $344
    LabelHeightFieldMaxScale: TLabel; // @offset $348
    EditHeightFieldMaxScale: TEdit; // @offset $34C
    LabelHeightFieldScale: TLabel; // @offset $350
    EditHeightFieldScale: TEdit; // @offset $354
    CheckBoxCollisionStand: TCheckBox; // @offset $358
    ComboBoxNativeSeason: TComboBox; // @offset $35C
    LabelNativeSeason: TLabel; // @offset $360
    CheckBoxSummer: TCheckBox; // @offset $364
    CheckBoxAutumn: TCheckBox; // @offset $368
    CheckBoxWinter: TCheckBox; // @offset $36C
    CheckBoxSpring: TCheckBox; // @offset $370
    CheckBoxHeightFieldReplaceForWater: TCheckBox; // @offset $374
    CheckBoxChangeSeason: TCheckBox; // @offset $378
    LabelTerrainScale: TLabel; // @offset $37C
    EditTerrainScale: TEdit; // @offset $380
    LabelObjectsScale: TLabel; // @offset $384
    EditObjectsScale: TEdit; // @offset $388
    LabelRotationAngle: TLabel; // @offset $38C
    EditRotationAngle: TEdit; // @offset $390
    LabelOffsetX: TLabel; // @offset $394
    LabelOffsetZ: TLabel; // @offset $398
    EditOffsetX: TEdit; // @offset $39C
    EditOffsetZ: TEdit; // @offset $3A0
    CheckBoxObjectsOffset: TCheckBox; // @offset $3A4
    CheckBoxIgnoreMatrix: TCheckBox; // @offset $3A8
    EditHeightFieldSmoothOffset: TEdit; // @offset $3AC
    LabelHeightFieldSmoothOffset: TLabel; // @offset $3B0
    CheckBoxDecalsStand: TCheckBox; // @offset $3B4
    CheckBoxObjectsHeightOffset: TCheckBox; // @offset $3B8
    CheckBoxObjectsAutoOffset: TCheckBox; // @offset $3BC
    procedure CheckBoxGameObjectsStandClick(Sender: TObject); // @addr $70149C
    procedure CheckBoxDecalsStandClick(Sender: TObject); // @addr $7014C4
    procedure CheckBoxTilesStandClick(Sender: TObject); // @addr $7014EC
    procedure CheckBoxHeightFieldStandClick(Sender: TObject); // @addr $701514
    procedure CheckBoxHeightFieldReplaceClick(Sender: TObject); // @addr $70153C
    procedure CheckBoxPatternMaskStandClick(Sender: TObject); // @addr $701564
    procedure TrackBarHeightFieldSmoothRadiusChange(Sender: TObject); // @addr $70158C
    procedure TrackBarHeightFieldSmoothFactorChange(Sender: TObject); // @addr $7015A8
    procedure CheckBoxHeightFieldSmoothClick(Sender: TObject); // @addr $7015C4
    procedure EditHeightFieldOffsetChange(Sender: TObject); // @addr $7015EC
    procedure CheckBoxPatternMaskReverceStandClick(Sender: TObject); // @addr $701654
    procedure CheckBoxHeightFieldUseRndScaleClick(Sender: TObject); // @addr $70167C
    procedure EditHeightFieldMaxScaleChange(Sender: TObject); // @addr $7016A4
    procedure EditHeightFieldMinScaleChange(Sender: TObject); // @addr $701710
    procedure EditHeightFieldScaleChange(Sender: TObject); // @addr $70177C
    procedure CheckBoxCollisionStandClick(Sender: TObject); // @addr $7017E8
    procedure ComboBoxNativeSeasonChange(Sender: TObject); // @addr $701810
    procedure CheckBoxSummerClick(Sender: TObject); // @addr $701878
    procedure CheckBoxAutumnClick(Sender: TObject); // @addr $7018A0
    procedure CheckBoxWinterClick(Sender: TObject); // @addr $7018C8
    procedure CheckBoxSpringClick(Sender: TObject); // @addr $7018F0
    procedure CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject); // @addr $701918
    procedure CheckBoxChangeSeasonClick(Sender: TObject); // @addr $701940
    procedure EditTerrainScaleChange(Sender: TObject); // @addr $701968
    procedure EditObjectsScaleChange(Sender: TObject); // @addr $7019D4
    procedure EditRotationAngleChange(Sender: TObject); // @addr $701A40
    procedure EditOffsetXChange(Sender: TObject); // @addr $701AA8
    procedure EditOffsetZChange(Sender: TObject); // @addr $701B10
    procedure CheckBoxObjectsOffsetClick(Sender: TObject); // @addr $701B78
    procedure CheckBoxIgnoreMatrixClick(Sender: TObject); // @addr $701BA0
    procedure EditHeightFieldSmoothOffsetChange(Sender: TObject); // @addr $701BC8
    procedure CheckBoxObjectsHeightOffsetClick(Sender: TObject); // @addr $701C2C
    procedure CheckBoxObjectsAutoOffsetClick(Sender: TObject); // @addr $701C54
  private
    FPattern: TXPattern; // @offset $3C0
  public
    procedure SetPattern(Value: TXPattern); // @addr $70101C
    procedure UpdateData; // @addr $701028
    property Pattern: TXPattern read FPattern write SetPattern;
  end;

function PatternForm: TPatternForm; // @addr $700FDC
procedure ReleasePatternForm; // @addr $701000

var
  vPatternForm: TPatternForm; // @addr $A3A104

implementation

uses SysUtils, XSeasonType;

{$R *.dfm}

{ @routine $700FDC PatternForm }
function PatternForm: TPatternForm;
begin
  if vPatternForm = nil then vPatternForm := TPatternForm.Create(nil);
  Result := vPatternForm;
end;
{ @end $700FDC }

{ @routine $701000 ReleasePatternForm }
procedure ReleasePatternForm;
begin
  if vPatternForm <> nil then
  begin
    vPatternForm.Free;
    vPatternForm := nil;
  end;
end;
{ @end $701000 }

{ @routine $70101C TPatternForm_SetPattern }
procedure TPatternForm.SetPattern(Value: TXPattern);
begin
  FPattern := Value;
  UpdateData;
end;
{ @end $70101C }

{ @routine $701028 TPatternForm_UpdateData }
procedure TPatternForm.UpdateData;
begin
  if FPattern = nil then Exit;
  CheckBoxGameObjectsStand.Checked := FPattern.FGameObjectsStand;
  CheckBoxDecalsStand.Checked := FPattern.FDecalsStand;
  CheckBoxTilesStand.Checked := FPattern.FTilesStand;
  CheckBoxHeightFieldStand.Checked := FPattern.FHeightFieldStand;
  CheckBoxHeightFieldReplace.Checked := FPattern.FHeightFieldReplace;
  CheckBoxHeightFieldReplaceForWater.Checked := FPattern.FHeightFieldReplaceForWater;
  CheckBoxHeightFieldSmooth.Checked := FPattern.FHeightFieldSmooth;
  TrackBarHeightFieldSmoothRadius.Position := FPattern.FHeightFieldSmoothRadius;
  TrackBarHeightFieldSmoothFactor.Position := FPattern.FHeightFieldSmoothFactor;
  EditHeightFieldSmoothOffset.Text := IntToStr(FPattern.FHeightFieldSmoothOffset);
  LabelHeightFieldMinValue.Caption := Format('%0.3f', [FPattern.FHeightFieldMin]);
  LabelHeightFieldMaxValue.Caption := Format('%0.3f', [FPattern.FHeightFieldMax]);
  EditHeightFieldOffset.Text := Format('%0.3f', [FPattern.FHeightFieldOffset]);
  CheckBoxHeightFieldUseRndScale.Checked := FPattern.FHeightFieldUseRndScale;
  EditHeightFieldMinScale.Text := FloatToStr(FPattern.FHeightFieldMinScale);
  EditHeightFieldMaxScale.Text := FloatToStr(FPattern.FHeightFieldMaxScale);
  EditHeightFieldScale.Text := FloatToStr(FPattern.FHeightFieldScale);
  EditTerrainScale.Text := FloatToStr(FPattern.FTerrainScale);
  EditObjectsScale.Text := FloatToStr(FPattern.FObjectsScale);
  EditRotationAngle.Text := FloatToStr(FPattern.FRotationAngle);
  EditOffsetX.Text := FloatToStr(FPattern.FOffsetX);
  EditOffsetZ.Text := FloatToStr(FPattern.FOffsetZ);
  CheckBoxObjectsOffset.Checked := FPattern.FObjectsOffset;
  CheckBoxObjectsHeightOffset.Checked := FPattern.FObjectsHeightOffset;
  CheckBoxIgnoreMatrix.Checked := FPattern.FIgnoreMatrix;
  CheckBoxObjectsAutoOffset.Checked := FPattern.FObjAutoOffset;
  CheckBoxPatternMaskStand.Checked := FPattern.FPatternMaskStand;
  CheckBoxPatternMaskReverceStand.Checked := FPattern.FPatternMaskReverceStand;
  CheckBoxChangeSeason.Checked := FPattern.FEnabled;
  ComboBoxNativeSeason.ItemIndex := Ord(FPattern.FNativeSeason);
  CheckBoxSummer.Checked := FPattern.FSummer;
  CheckBoxAutumn.Checked := FPattern.FAutumn;
  CheckBoxWinter.Checked := FPattern.FWinter;
  CheckBoxSpring.Checked := FPattern.FSpring;
end;
{ @end $701028 }

{ @routine $70149C TPatternForm_CheckBoxGameObjectsStandClick }
procedure TPatternForm.CheckBoxGameObjectsStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FGameObjectsStand := CheckBoxGameObjectsStand.Checked;
end;
{ @end $70149C }

{ @routine $7014C4 TPatternForm_CheckBoxDecalsStandClick }
procedure TPatternForm.CheckBoxDecalsStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FDecalsStand := CheckBoxDecalsStand.Checked;
end;
{ @end $7014C4 }

{ @routine $7014EC TPatternForm_CheckBoxTilesStandClick }
procedure TPatternForm.CheckBoxTilesStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FTilesStand := CheckBoxTilesStand.Checked;
end;
{ @end $7014EC }

{ @routine $701514 TPatternForm_CheckBoxHeightFieldStandClick }
procedure TPatternForm.CheckBoxHeightFieldStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldStand := CheckBoxHeightFieldStand.Checked;
end;
{ @end $701514 }

{ @routine $70153C TPatternForm_CheckBoxHeightFieldReplaceClick }
procedure TPatternForm.CheckBoxHeightFieldReplaceClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldReplace := CheckBoxHeightFieldReplace.Checked;
end;
{ @end $70153C }

{ @routine $701564 TPatternForm_CheckBoxPatternMaskStandClick }
procedure TPatternForm.CheckBoxPatternMaskStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FPatternMaskStand := CheckBoxPatternMaskStand.Checked;
end;
{ @end $701564 }

{ @routine $70158C TPatternForm_TrackBarHeightFieldSmoothRadiusChange }
procedure TPatternForm.TrackBarHeightFieldSmoothRadiusChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldSmoothRadius := TrackBarHeightFieldSmoothRadius.Position;
end;
{ @end $70158C }

{ @routine $7015A8 TPatternForm_TrackBarHeightFieldSmoothFactorChange }
procedure TPatternForm.TrackBarHeightFieldSmoothFactorChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldSmoothFactor := TrackBarHeightFieldSmoothFactor.Position;
end;
{ @end $7015A8 }

{ @routine $7015C4 TPatternForm_CheckBoxHeightFieldSmoothClick }
procedure TPatternForm.CheckBoxHeightFieldSmoothClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldSmooth := CheckBoxHeightFieldSmooth.Checked;
end;
{ @end $7015C4 }

{ @routine $7015EC TPatternForm_EditHeightFieldOffsetChange }
procedure TPatternForm.EditHeightFieldOffsetChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldOffset := StrToFloatDef(EditHeightFieldOffset.Text, 0);
end;
{ @end $7015EC }

{ @routine $701654 TPatternForm_CheckBoxPatternMaskReverceStandClick }
procedure TPatternForm.CheckBoxPatternMaskReverceStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FPatternMaskReverceStand := CheckBoxPatternMaskReverceStand.Checked;
end;
{ @end $701654 }

{ @routine $70167C TPatternForm_CheckBoxHeightFieldUseRndScaleClick }
procedure TPatternForm.CheckBoxHeightFieldUseRndScaleClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldUseRndScale := CheckBoxHeightFieldUseRndScale.Checked;
end;
{ @end $70167C }

{ @routine $7016A4 TPatternForm_EditHeightFieldMaxScaleChange }
procedure TPatternForm.EditHeightFieldMaxScaleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldMaxScale := StrToFloatDef(EditHeightFieldMaxScale.Text, 1);
end;
{ @end $7016A4 }

{ @routine $701710 TPatternForm_EditHeightFieldMinScaleChange }
procedure TPatternForm.EditHeightFieldMinScaleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldMinScale := StrToFloatDef(EditHeightFieldMinScale.Text, 1);
end;
{ @end $701710 }

{ @routine $70177C TPatternForm_EditHeightFieldScaleChange }
procedure TPatternForm.EditHeightFieldScaleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldScale := StrToFloatDef(EditHeightFieldScale.Text, 1);
end;
{ @end $70177C }

{ @routine $7017E8 TPatternForm_CheckBoxCollisionStandClick }
procedure TPatternForm.CheckBoxCollisionStandClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FCollisionStand := CheckBoxCollisionStand.Checked;
end;
{ @end $7017E8 }

{ @routine $701810 TPatternForm_ComboBoxNativeSeasonChange }
procedure TPatternForm.ComboBoxNativeSeasonChange(Sender: TObject);
begin
  if FPattern <> nil then
    case ComboBoxNativeSeason.ItemIndex of
      0: FPattern.FNativeSeason := stSummer;
      1: FPattern.FNativeSeason := stAutumn;
      2: FPattern.FNativeSeason := stWinter;
      3: FPattern.FNativeSeason := stSpring;
    end;
end;
{ @end $701810 }

{ @routine $701878 TPatternForm_CheckBoxSummerClick }
procedure TPatternForm.CheckBoxSummerClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FSummer := CheckBoxSummer.Checked;
end;
{ @end $701878 }

{ @routine $7018A0 TPatternForm_CheckBoxAutumnClick }
procedure TPatternForm.CheckBoxAutumnClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FAutumn := CheckBoxAutumn.Checked;
end;
{ @end $7018A0 }

{ @routine $7018C8 TPatternForm_CheckBoxWinterClick }
procedure TPatternForm.CheckBoxWinterClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FWinter := CheckBoxWinter.Checked;
end;
{ @end $7018C8 }

{ @routine $7018F0 TPatternForm_CheckBoxSpringClick }
procedure TPatternForm.CheckBoxSpringClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FSpring := CheckBoxSpring.Checked;
end;
{ @end $7018F0 }

{ @routine $701918 TPatternForm_CheckBoxHeightFieldReplaceForWaterClick }
procedure TPatternForm.CheckBoxHeightFieldReplaceForWaterClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldReplaceForWater := CheckBoxHeightFieldReplaceForWater.Checked;
end;
{ @end $701918 }

{ @routine $701940 TPatternForm_CheckBoxChangeSeasonClick }
procedure TPatternForm.CheckBoxChangeSeasonClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FEnabled := CheckBoxChangeSeason.Checked;
end;
{ @end $701940 }

{ @routine $701968 TPatternForm_EditTerrainScaleChange }
procedure TPatternForm.EditTerrainScaleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FTerrainScale := StrToFloatDef(EditTerrainScale.Text, 1);
end;
{ @end $701968 }

{ @routine $7019D4 TPatternForm_EditObjectsScaleChange }
procedure TPatternForm.EditObjectsScaleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FObjectsScale := StrToFloatDef(EditObjectsScale.Text, 1);
end;
{ @end $7019D4 }

{ @routine $701A40 TPatternForm_EditRotationAngleChange }
procedure TPatternForm.EditRotationAngleChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FRotationAngle := StrToFloatDef(EditRotationAngle.Text, 0);
end;
{ @end $701A40 }

{ @routine $701AA8 TPatternForm_EditOffsetXChange }
procedure TPatternForm.EditOffsetXChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FOffsetX := StrToFloatDef(EditOffsetX.Text, 0);
end;
{ @end $701AA8 }

{ @routine $701B10 TPatternForm_EditOffsetZChange }
procedure TPatternForm.EditOffsetZChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FOffsetZ := StrToFloatDef(EditOffsetZ.Text, 0);
end;
{ @end $701B10 }

{ @routine $701B78 TPatternForm_CheckBoxObjectsOffsetClick }
procedure TPatternForm.CheckBoxObjectsOffsetClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FObjectsOffset := CheckBoxObjectsOffset.Checked;
end;
{ @end $701B78 }

{ @routine $701BA0 TPatternForm_CheckBoxIgnoreMatrixClick }
procedure TPatternForm.CheckBoxIgnoreMatrixClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FIgnoreMatrix := CheckBoxIgnoreMatrix.Checked;
end;
{ @end $701BA0 }

{ @routine $701BC8 TPatternForm_EditHeightFieldSmoothOffsetChange }
procedure TPatternForm.EditHeightFieldSmoothOffsetChange(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FHeightFieldSmoothOffset := StrToIntDef(EditHeightFieldSmoothOffset.Text, 2);
end;
{ @end $701BC8 }

{ @routine $701C2C TPatternForm_CheckBoxObjectsHeightOffsetClick }
procedure TPatternForm.CheckBoxObjectsHeightOffsetClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FObjectsHeightOffset := CheckBoxObjectsHeightOffset.Checked;
end;
{ @end $701C2C }

{ @routine $701C54 TPatternForm_CheckBoxObjectsAutoOffsetClick }
procedure TPatternForm.CheckBoxObjectsAutoOffsetClick(Sender: TObject);
begin
  if FPattern <> nil then FPattern.FObjAutoOffset := CheckBoxObjectsAutoOffset.Checked;
end;
{ @end $701C54 }

initialization
finalization
  ReleasePatternForm;
end.
