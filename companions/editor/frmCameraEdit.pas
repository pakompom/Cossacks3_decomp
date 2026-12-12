unit frmCameraEdit;

interface

uses Classes, Forms, Controls, StdCtrls, Types, ExtCtrls, ComCtrls, Dialogs, Buttons, XCamera;

type
  TCameraEditForm = class(TForm) // @size $4C0
  published
    ButtonOK: TButton; // @offset $2F8
    BevelCameraRestrict: TBevel; // @offset $2FC
    BevelButtonsPanel: TBevel; // @offset $300
    LabelRestrictLeftX: TLabel; // @offset $304
    EditRestrictLeftX: TEdit; // @offset $308
    LabelRestrictRightX: TLabel; // @offset $30C
    LabelRestrictTopY: TLabel; // @offset $310
    LabelRestrictBottomY: TLabel; // @offset $314
    LabelRestrictTargetHeightMin: TLabel; // @offset $318
    LabelElasticMaxVelocity: TLabel; // @offset $31C
    LabelElasticTargetOffset: TLabel; // @offset $320
    LabelElasticCameraOffset: TLabel; // @offset $324
    LabelElasticAccelStep: TLabel; // @offset $328
    EditRestrictRightX: TEdit; // @offset $32C
    EditRestrictTopY: TEdit; // @offset $330
    EditRestrictBottomY: TEdit; // @offset $334
    EditRestrictTargetHeightMin: TEdit; // @offset $338
    EditElasticMoveVelocity: TEdit; // @offset $33C
    EditElasticTargetOffset: TEdit; // @offset $340
    EditElasticCameraOffset: TEdit; // @offset $344
    EditElasticAccelStep: TEdit; // @offset $348
    LabelElasticDecelStep: TLabel; // @offset $34C
    LabelElasticInterpolationStep: TLabel; // @offset $350
    LabelElasticTOffsStep: TLabel; // @offset $354
    LabelElasticCOffsStep: TLabel; // @offset $358
    LabelElasticDistanceStep: TLabel; // @offset $35C
    EditElasticDecelStep: TEdit; // @offset $360
    EditElasticInterpolationStep: TEdit; // @offset $364
    EditElasticTOffsStep: TEdit; // @offset $368
    EditElasticCOffsStep: TEdit; // @offset $36C
    EditElasticDistanceStep: TEdit; // @offset $370
    LabelRestrictHint: TLabel; // @offset $374
    LabelElasticHint: TLabel; // @offset $378
    ButtonRefresh: TButton; // @offset $37C
    LabelRestrictSphereHeight: TLabel; // @offset $380
    EditRestrictSphereHeight: TEdit; // @offset $384
    LabelRestrictSphereHeightMin: TLabel; // @offset $388
    EditRestrictSphereHeightMin: TEdit; // @offset $38C
    LabelRestrictSphereLengthMin: TLabel; // @offset $390
    EditRestrictSphereLengthMin: TEdit; // @offset $394
    LabelRestrictSphereLength: TLabel; // @offset $398
    EditRestrictSphereLength: TEdit; // @offset $39C
    CheckBoxElasticEnableTargetRaycast: TCheckBox; // @offset $3A0
    CheckBoxElasticEnableCameraRaycast: TCheckBox; // @offset $3A4
    CheckBoxElasticEnableCameraRestrict: TCheckBox; // @offset $3A8
    LabelLabelRestrictTargetHeight: TLabel; // @offset $3AC
    EditRestrictTargetHeight: TEdit; // @offset $3B0
    LabelElasticInterval: TLabel; // @offset $3B4
    EditElasticIntervalTime: TEdit; // @offset $3B8
    BevelCameraElastic: TBevel; // @offset $3BC
    LabelElasticRotationStep: TLabel; // @offset $3C0
    EditElasticRotationStep: TEdit; // @offset $3C4
    LabelElasticMoveStep: TLabel; // @offset $3C8
    EditElasticMoveStep: TEdit; // @offset $3CC
    OpenDialog: TOpenDialog; // @offset $3D0
    SaveDialog: TSaveDialog; // @offset $3D4
    ButtonSaveToFile: TButton; // @offset $3D8
    ButtonLoadFromFile: TButton; // @offset $3DC
    EditElasticRotationVelocity: TEdit; // @offset $3E0
    LabelElasticRotationVelocity: TLabel; // @offset $3E4
    EditElasticHeightVelocityFactor: TEdit; // @offset $3E8
    LabelElasticHeightVelocityFactor: TLabel; // @offset $3EC
    Bevel1: TBevel; // @offset $3F0
    CheckBoxBounded: TCheckBox; // @offset $3F4
    EditDistToGroups: TEdit; // @offset $3F8
    LabelRestrictDistance: TLabel; // @offset $3FC
    CheckBoxElasticEnableFreeRotation: TCheckBox; // @offset $400
    LabelFreeRotation: TLabel; // @offset $404
    EditMinHeightMinAngle: TEdit; // @offset $408
    LabelMinHeightMinAngle: TLabel; // @offset $40C
    EditMinHeightMaxAngle: TEdit; // @offset $410
    LabelMinHeightMaxAngle: TLabel; // @offset $414
    EditMaxHeightMinAngle: TEdit; // @offset $418
    EditMaxHeightMaxAngle: TEdit; // @offset $41C
    LabelMaxHeightMinAngle: TLabel; // @offset $420
    LabelMaxHeightMaxAngle: TLabel; // @offset $424
    EditMinDistToTargetObject: TEdit; // @offset $428
    LabelMinDistToTargetObject: TLabel; // @offset $42C
    EditMaxDistToTargetObject: TEdit; // @offset $430
    LabelMaxDistToTargetObject: TLabel; // @offset $434
    EditMinFocalLength: TEdit; // @offset $438
    LabelMinFocalLength: TLabel; // @offset $43C
    EditMaxFocalLength: TEdit; // @offset $440
    LabelMaxFocalLength: TLabel; // @offset $444
    EditFocalLengthPower: TEdit; // @offset $448
    LabelFocalLengthPower: TLabel; // @offset $44C
    EditAngleLerpPower: TEdit; // @offset $450
    LabelAngleLerpPower: TLabel; // @offset $454
    EditMaxHeightLerpFactor: TEdit; // @offset $458
    LabelMaxHeightLerpFactor: TLabel; // @offset $45C
    LabelPowerDOF: TLabel; // @offset $460
    LabelMinLengthDOF: TLabel; // @offset $464
    LabelMaxLengthDOF: TLabel; // @offset $468
    LabelMinNearDOF: TLabel; // @offset $46C
    LabelMaxNearDOF: TLabel; // @offset $470
    LabelMinFarDOF: TLabel; // @offset $474
    LabelMaxFarDOF: TLabel; // @offset $478
    EditPowerDOF: TEdit; // @offset $47C
    EditMinLengthDOF: TEdit; // @offset $480
    EditMaxLengthDOF: TEdit; // @offset $484
    EditMinNearDOF: TEdit; // @offset $488
    EditMaxNearDOF: TEdit; // @offset $48C
    EditMinFarDOF: TEdit; // @offset $490
    EditMaxFarDOF: TEdit; // @offset $494
    procedure ButtonOKClick(Sender: TObject); // @addr $705A94
    procedure ButtonCancelClick(Sender: TObject); // @addr $705AA8
    procedure EditIntegerKeyPress(Sender: TObject; var Key: Char); // @addr $705AB0
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $705ACC
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $705AF4
    procedure ButtonRefreshClick(Sender: TObject); // @addr $705C6C
    procedure EditRestrictLeftXChange(Sender: TObject); // @addr $705C74
    procedure ButtonSaveToFileClick(Sender: TObject); // @addr $705C84
    procedure ButtonLoadFromFileClick(Sender: TObject); // @addr $705CE8
  private
    FReserved: array[0..$23] of Byte; // @offset $498
    FCamera: TXCamera; // @offset $4BC
  public
    procedure SetCamera(Value: TXCamera); // @addr $7047DC
    procedure RefreshCamera; // @addr $7047E8
    procedure ApplyData; // @addr $70535C
    property Camera: TXCamera read FCamera write SetCamera;
  end;

procedure ReleaseCameraEditForm; // @addr $70479C
function CameraEditForm: TCameraEditForm; // @addr $7047B8

var
  vCameraEditForm: TCameraEditForm; // @addr $A3A11C

implementation

uses Graphics, SysUtils;

{$R *.dfm}

{ @routine $70479C ReleaseCameraEditForm }
procedure ReleaseCameraEditForm;
begin
  if vCameraEditForm <> nil then
  begin
    vCameraEditForm.Free;
    vCameraEditForm := nil;
  end;
end;
{ @end $70479C }

{ @routine $7047B8 CameraEditForm }
function CameraEditForm: TCameraEditForm;
begin
  if vCameraEditForm = nil then vCameraEditForm := TCameraEditForm.Create(nil);
  Result := vCameraEditForm;
end;
{ @end $7047B8 }

{ @routine $7047DC TCameraEditForm_SetCamera }
procedure TCameraEditForm.SetCamera(Value: TXCamera);
begin
  FCamera := Value;
  RefreshCamera;
end;
{ @end $7047DC }

{ @routine $7047E8 TCameraEditForm_RefreshCamera }
procedure TCameraEditForm.RefreshCamera;
var
  I: Integer;
begin
  Enabled := FCamera <> nil;
  if FCamera <> nil then
  begin
    EditRestrictLeftX.Text := Format('%0.7f', [FCamera.FRestrictInfo.MinX]);
    EditRestrictRightX.Text := Format('%0.7f', [FCamera.FRestrictInfo.MaxX]);
    EditRestrictTopY.Text := Format('%0.7f', [FCamera.FRestrictInfo.MinZ]);
    EditRestrictBottomY.Text := Format('%0.7f', [FCamera.FRestrictInfo.MaxZ]);
    EditRestrictTargetHeightMin.Text := Format('%0.7f', [FCamera.FRestrictInfo.MinTargetHeight]);
    EditRestrictTargetHeight.Text := Format('%0.7f', [FCamera.FHeightTarget]);
    EditRestrictSphereHeight.Text := Format('%0.7f', [FCamera.FRestrictInfo.SphereHeight]);
    EditRestrictSphereHeightMin.Text := Format('%0.7f', [FCamera.FRestrictInfo.MinSphereHeight]);
    EditRestrictSphereLength.Text := Format('%0.7f', [FCamera.FRestrictInfo.SphereLength]);
    EditRestrictSphereLengthMin.Text := Format('%0.7f', [FCamera.FRestrictInfo.MinSphereLength]);
    EditElasticMoveVelocity.Text := Format('%0.7f', [FCamera.FElasticInfo.MoveVelocity]);
    EditElasticHeightVelocityFactor.Text := Format('%0.7f', [FCamera.FElasticInfo.HeightVelocityFactor]);
    EditElasticRotationVelocity.Text := Format('%0.7f', [FCamera.FElasticInfo.RotationVelocity]);
    EditElasticTargetOffset.Text := Format('%0.7f', [FCamera.FElasticInfo.TargetOffset]);
    EditElasticCameraOffset.Text := Format('%0.7f', [FCamera.FElasticInfo.CameraOffset]);
    EditElasticIntervalTime.Text := IntToStr(FCamera.FElasticInfo.IntervalTime);
    EditElasticMoveStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeMove]);
    EditElasticInterpolationStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeMoveDirection]);
    EditElasticAccelStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeMoveAccel]);
    EditElasticDecelStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeMoveDecel]);
    EditElasticRotationStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeRotation]);
    EditElasticTOffsStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeTargetRaycast]);
    EditElasticCOffsStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeCameraRaycast]);
    EditElasticDistanceStep.Text := Format('%0.7f', [FCamera.FElasticInfo.StepTimeCameraDistance]);
    EditMinHeightMinAngle.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MinHeightMinAngle]);
    EditMinHeightMaxAngle.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MinHeightMaxAngle]);
    EditMaxHeightMinAngle.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MaxHeightMinAngle]);
    EditMaxHeightMaxAngle.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MaxHeightMaxAngle]);
    EditAngleLerpPower.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.AngleLerpPower]);
    EditMinDistToTargetObject.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MinDistToTargetObject]);
    EditMaxDistToTargetObject.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MaxDistToTargetObject]);
    EditMaxHeightLerpFactor.Text := Format('%0.7f', [FCamera.FFreeRotationInfo.MaxHeightLerpFactor]);
    CheckBoxElasticEnableTargetRaycast.Checked := FCamera.GetElasticTargetRaycastMode;
    CheckBoxElasticEnableCameraRaycast.Checked := FCamera.GetElasticCameraRaycastMode;
    CheckBoxElasticEnableCameraRestrict.Checked := FCamera.GetElasticCameraRastrictMode;
    CheckBoxElasticEnableFreeRotation.Checked := FCamera.FFreeRotation;
    CheckBoxBounded.Checked := FCamera.FBounded;
    EditDistToGroups.Text := Format('%0.7f', [FCamera.FDistToGroups]);
    EditMinFocalLength.Text := Format('%0.7f', [FCamera.FMinFocalLength]);
    EditMaxFocalLength.Text := Format('%0.7f', [FCamera.FMaxFocalLength]);
    EditFocalLengthPower.Text := Format('%0.7f', [FCamera.FFocalLengthPower]);
    EditPowerDOF.Text := Format('%0.7f', [FCamera.FPowerDOF]);
    EditMinLengthDOF.Text := Format('%0.7f', [FCamera.FMinLengthDOF]);
    EditMaxLengthDOF.Text := Format('%0.7f', [FCamera.FMaxLengthDOF]);
    EditMinNearDOF.Text := Format('%0.7f', [FCamera.FMinNearDOF]);
    EditMaxNearDOF.Text := Format('%0.7f', [FCamera.FMaxNearDOF]);
    EditMinFarDOF.Text := Format('%0.7f', [FCamera.FMinFarDOF]);
    EditMaxFarDOF.Text := Format('%0.7f', [FCamera.FMaxFarDOF]);
    for I := 0 to ComponentCount - 1 do
      if Components[I] is TEdit then TEdit(Components[I]).Color := clWindow;
  end;
end;
{ @end $7047E8 }

{ @routine $70535C TCameraEditForm_ApplyData }
procedure TCameraEditForm.ApplyData;
var
  Bounds: TXCameraRestrictInfo;
  Elastic: TXCameraElasticInfo;
  Rotation: TXCameraFreeRotationInfo;
begin
  if FCamera <> nil then
  begin
    Bounds := FCamera.FRestrictInfo;
    Rotation := FCamera.FFreeRotationInfo;
    Bounds.MinX := StrToFloat(EditRestrictLeftX.Text);
    Bounds.MaxX := StrToFloat(EditRestrictRightX.Text);
    Bounds.MinZ := StrToFloat(EditRestrictTopY.Text);
    Bounds.MaxZ := StrToFloat(EditRestrictBottomY.Text);
    Bounds.MinTargetHeight := StrToFloat(EditRestrictTargetHeightMin.Text);
    FCamera.SetHeightTarget(StrToFloat(EditRestrictTargetHeight.Text));
    Bounds.SphereHeight := StrToFloat(EditRestrictSphereHeight.Text);
    Bounds.MinSphereHeight := StrToFloat(EditRestrictSphereHeightMin.Text);
    Bounds.SphereLength := StrToFloat(EditRestrictSphereLength.Text);
    Bounds.MinSphereLength := StrToFloat(EditRestrictSphereLengthMin.Text);
    FCamera.SetRestrictInfo(Bounds);
    Elastic := FCamera.FElasticInfo;
    Elastic.MoveVelocity := StrToFloat(EditElasticMoveVelocity.Text);
    Elastic.HeightVelocityFactor := StrToFloat(EditElasticHeightVelocityFactor.Text);
    Elastic.RotationVelocity := StrToFloat(EditElasticRotationVelocity.Text);
    Elastic.TargetOffset := StrToFloat(EditElasticTargetOffset.Text);
    Elastic.CameraOffset := StrToFloat(EditElasticCameraOffset.Text);
    // The original reads the interval twice before applying the settings.
    Elastic.IntervalTime := StrToInt(EditElasticIntervalTime.Text);
    Elastic.IntervalTime := StrToInt(EditElasticIntervalTime.Text);
    Elastic.StepTimeMove := StrToFloat(EditElasticMoveStep.Text);
    Elastic.StepTimeMoveDirection := StrToFloat(EditElasticInterpolationStep.Text);
    Elastic.StepTimeMoveAccel := StrToFloat(EditElasticAccelStep.Text);
    Elastic.StepTimeMoveDecel := StrToFloat(EditElasticDecelStep.Text);
    Elastic.StepTimeRotation := StrToFloat(EditElasticRotationStep.Text);
    Elastic.StepTimeTargetRaycast := StrToFloat(EditElasticTOffsStep.Text);
    Elastic.StepTimeCameraRaycast := StrToFloat(EditElasticCOffsStep.Text);
    Elastic.StepTimeCameraDistance := StrToFloat(EditElasticDistanceStep.Text);
    Rotation.MinHeightMinAngle := StrToFloat(EditMinHeightMinAngle.Text);
    Rotation.MinHeightMaxAngle := StrToFloat(EditMinHeightMaxAngle.Text);
    Rotation.MaxHeightMinAngle := StrToFloat(EditMaxHeightMinAngle.Text);
    Rotation.MaxHeightMaxAngle := StrToFloat(EditMaxHeightMaxAngle.Text);
    Rotation.AngleLerpPower := StrToFloat(EditAngleLerpPower.Text);
    Rotation.MinDistToTargetObject := StrToFloat(EditMinDistToTargetObject.Text);
    Rotation.MaxDistToTargetObject := StrToFloat(EditMaxDistToTargetObject.Text);
    Rotation.MaxHeightLerpFactor := StrToFloat(EditMaxHeightLerpFactor.Text);
    FCamera.SetElasticTargetRaycastMode(CheckBoxElasticEnableTargetRaycast.Checked);
    FCamera.SetElasticCameraRaycastMode(CheckBoxElasticEnableCameraRaycast.Checked);
    FCamera.SetElasticCameraRastrictMode(CheckBoxElasticEnableCameraRestrict.Checked);
    FCamera.SetBounded(CheckBoxBounded.Checked);
    FCamera.FOwner.DistToGroups := StrToFloat(EditDistToGroups.Text);
    FCamera.FMinFocalLength := StrToFloat(EditMinFocalLength.Text);
    FCamera.FMaxFocalLength := StrToFloat(EditMaxFocalLength.Text);
    FCamera.FFocalLengthPower := StrToFloat(EditFocalLengthPower.Text);
    FCamera.FElasticInfo := Elastic;
    FCamera.FFreeRotationInfo := Rotation;
    FCamera.SetFreeRotationMode(CheckBoxElasticEnableFreeRotation.Checked);
    FCamera.FPowerDOF := StrToFloat(EditPowerDOF.Text);
    FCamera.FMinLengthDOF := StrToFloat(EditMinLengthDOF.Text);
    FCamera.FMaxLengthDOF := StrToFloat(EditMaxLengthDOF.Text);
    FCamera.FMinNearDOF := StrToFloat(EditMinNearDOF.Text);
    FCamera.FMaxNearDOF := StrToFloat(EditMaxNearDOF.Text);
    FCamera.FMinFarDOF := StrToFloat(EditMinFarDOF.Text);
    FCamera.FMaxFarDOF := StrToFloat(EditMaxFarDOF.Text);
  end;
end;
{ @end $70535C }

{ @routine $705A94 TCameraEditForm_ButtonOKClick }
procedure TCameraEditForm.ButtonOKClick(Sender: TObject);
begin
  ApplyData;
  RefreshCamera;
end;
{ @end $705A94 }

{ @routine $705AA8 TCameraEditForm_ButtonCancelClick }
procedure TCameraEditForm.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;
{ @end $705AA8 }

{ @routine $705AB0 TCameraEditForm_EditIntegerKeyPress }
procedure TCameraEditForm.EditIntegerKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.', 'a'..'z', 'A'..'Z'] then Key := #0;
end;
{ @end $705AB0 }

{ @routine $705ACC TCameraEditForm_EditFloatKeyPress }
procedure TCameraEditForm.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator
  else if Key in ['a'..'z', 'A'..'Z'] then Key := #0;
end;
{ @end $705ACC }

{ @routine $705AF4 TCameraEditForm_FormMouseWheel }
procedure TCameraEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint; var Handled: Boolean);
var
  N: Integer;
  V: Single;
begin
  if (ActiveControl <> nil) and (ActiveControl is TEdit) then
  begin
    if (ActiveControl.Tag = 100) and TryStrToInt(TEdit(ActiveControl).Text, N) then
    begin
      if WheelDelta > 0 then Inc(N, 10) else Dec(N, 10);
      TEdit(ActiveControl).Text := IntToStr(N);
    end
    else if (ActiveControl.Tag = 200) and TryStrToFloat(TEdit(ActiveControl).Text, V) then
    begin
      if WheelDelta > 0 then V := V + 0.1 else V := V - 0.1;
      TEdit(ActiveControl).Text := Format('%0.7f', [V]);
    end;
  end;
end;
{ @end $705AF4 }

{ @routine $705C6C TCameraEditForm_ButtonRefreshClick }
procedure TCameraEditForm.ButtonRefreshClick(Sender: TObject);
begin
  RefreshCamera;
end;
{ @end $705C6C }

{ @routine $705C74 TCameraEditForm_EditRestrictLeftXChange }
procedure TCameraEditForm.EditRestrictLeftXChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;
{ @end $705C74 }

{ @routine $705C84 TCameraEditForm_ButtonSaveToFileClick }
procedure TCameraEditForm.ButtonSaveToFileClick(Sender: TObject);
begin
  if SaveDialog.Execute then FCamera.SaveToFile(SaveDialog.FileName);
end;
{ @end $705C84 }

{ @routine $705CE8 TCameraEditForm_ButtonLoadFromFileClick }
procedure TCameraEditForm.ButtonLoadFromFileClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    FCamera.LoadFromFile(OpenDialog.FileName);
    RefreshCamera;
  end;
end;
{ @end $705CE8 }

initialization
finalization
  ReleaseCameraEditForm;
end.
