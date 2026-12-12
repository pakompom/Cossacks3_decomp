unit frmCameraTrackPointEdit;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, XCameraTrack, OSWScene;

type
  TCameraTrackPointEdit = class(TForm) // @size $370
  published
    LabelRotationMode: TLabel; // @offset $2F8
    ComboBoxRotationMode: TComboBox; // @offset $2FC
    GroupBoxMove: TGroupBox; // @offset $300
    ComboBoxAccelerationModeMove: TComboBox; // @offset $304
    LabelAccelerationModeMove: TLabel; // @offset $308
    LabelTargetCoord: TLabel; // @offset $30C
    EditTargetCoord: TEdit; // @offset $310
    SpeedButtonTargetCoord: TSpeedButton; // @offset $314
    ButtonGetCurrentTargetCoord: TButton; // @offset $318
    GroupBoxLocalMove: TGroupBox; // @offset $31C
    LabelAccelerationModeLocalMove: TLabel; // @offset $320
    LabelLocalEyeCoord: TLabel; // @offset $324
    SpeedButtonLocalEyeCoord: TSpeedButton; // @offset $328
    ComboBoxAccelerationModeLocalMove: TComboBox; // @offset $32C
    EditLocalEyeCoord: TEdit; // @offset $330
    ButtonGetCurrentLocalEyeCoord: TButton; // @offset $334
    EditMoveStepInterval: TEdit; // @offset $338
    LabelMoveStepInterval: TLabel; // @offset $33C
    LabelMoveStep: TLabel; // @offset $340
    EditMoveStep: TEdit; // @offset $344
    LabelLocalMoveStepInterval: TLabel; // @offset $348
    EditLocalMoveStepInterval: TEdit; // @offset $34C
    LabelLocalMoveStep: TLabel; // @offset $350
    EditLocalMoveStep: TEdit; // @offset $354
    LabelLerpModeLocalMove: TLabel; // @offset $358
    ComboBoxLerpModeLocalMove: TComboBox; // @offset $35C
    LabelLerpModeMove: TLabel; // @offset $360
    ComboBoxLerpModeMove: TComboBox; // @offset $364
    procedure ComboBoxRotationModeChange(Sender: TObject); // @addr $6D9D70
    procedure ComboBoxAccelerationModeMoveChange(Sender: TObject); // @addr $6D9DCC
    procedure SpeedButtonTargetCoordClick(Sender: TObject); // @addr $6D9E28
    procedure ButtonGetCurrentTargetCoordClick(Sender: TObject); // @addr $6D9F10
    procedure EditMoveStepIntervalChange(Sender: TObject); // @addr $6D9FAC
    procedure EditMoveStepChange(Sender: TObject); // @addr $6DA010
    procedure ComboBoxAccelerationModeLocalMoveChange(Sender: TObject); // @addr $6DA07C
    procedure SpeedButtonLocalEyeCoordClick(Sender: TObject); // @addr $6DA0D8
    procedure ButtonGetCurrentLocalEyeCoordClick(Sender: TObject); // @addr $6DA1C0
    procedure EditLocalMoveStepIntervalChange(Sender: TObject); // @addr $6DA250
    procedure EditLocalMoveStepChange(Sender: TObject); // @addr $6DA2B4
    procedure ComboBoxLerpModeLocalMoveChange(Sender: TObject); // @addr $6DA320
    procedure ComboBoxLerpModeMoveChange(Sender: TObject); // @addr $6DA35C
  private
    FPoint: TXCameraTrackPoint; // @offset $368
    FCamera: TOSWCamera; // @offset $36C
  public
    procedure RefreshPoint; // @addr $6D9AA4
    procedure SetPoint(Value: TXCameraTrackPoint); // @addr $6D9D5C
    procedure SetCamera(Value: TOSWCamera); // @addr $6D9D68
  published
    property CameraTrackPoint: TXCameraTrackPoint read FPoint write SetPoint;
    property CurrentCamera: TOSWCamera read FCamera write SetCamera;
  end;

procedure ReleaseCameraTrackPointEdit; // @addr $6D9A64
function CameraTrackPointEdit: TCameraTrackPointEdit; // @addr $6D9A80

var
  vCameraTrackPointEdit: TCameraTrackPointEdit; // @addr $A3A008

implementation

uses SysUtils, XTypes, FVectorEditor;

{$R *.dfm}

procedure ReleaseCameraTrackPointEdit;
begin
  if vCameraTrackPointEdit <> nil then
  begin
    vCameraTrackPointEdit.Free;
    vCameraTrackPointEdit := nil;
  end;
end;

function CameraTrackPointEdit: TCameraTrackPointEdit;
begin
  if vCameraTrackPointEdit = nil then vCameraTrackPointEdit := TCameraTrackPointEdit.Create(nil);
  Result := vCameraTrackPointEdit;
end;

procedure TCameraTrackPointEdit.RefreshPoint;
begin
  if FPoint <> nil then
  begin
    case FPoint.RotationMode of
      rmNone: ComboBoxRotationMode.ItemIndex := 0;
      rmBeforeMove: ComboBoxRotationMode.ItemIndex := 1;
      rmAfterMove: ComboBoxRotationMode.ItemIndex := 2;
      rmSameTimeMove: ComboBoxRotationMode.ItemIndex := 3;
    end;
    case FPoint.LerpModeMove of
      lmLerp: ComboBoxLerpModeMove.ItemIndex := 0;
      lmSpline: ComboBoxLerpModeMove.ItemIndex := 1;
    end;
    case FPoint.LerpModeLocalMove of
      lmLerp: ComboBoxLerpModeLocalMove.ItemIndex := 0;
      lmSpline: ComboBoxLerpModeLocalMove.ItemIndex := 1;
    end;
    case FPoint.AccelerationModeMove of
      amLinear: ComboBoxAccelerationModeMove.ItemIndex := 0;
      amSin: ComboBoxAccelerationModeMove.ItemIndex := 1;
      amSqr: ComboBoxAccelerationModeMove.ItemIndex := 2;
      amSqrt: ComboBoxAccelerationModeMove.ItemIndex := 3;
    end;
    EditTargetCoord.Text := FPoint.TargetCoord.AsString;
    EditMoveStepInterval.Text := IntToStr(FPoint.MoveStepInterval);
    EditMoveStep.Text := FloatToStr(FPoint.MoveStep);
    case FPoint.AccelerationModeLocalMove of
      amLinear: ComboBoxAccelerationModeLocalMove.ItemIndex := 0;
      amSin: ComboBoxAccelerationModeLocalMove.ItemIndex := 1;
      amSqr: ComboBoxAccelerationModeLocalMove.ItemIndex := 2;
      amSqrt: ComboBoxAccelerationModeLocalMove.ItemIndex := 3;
    end;
    EditLocalEyeCoord.Text := FPoint.LocalEyeCoord.AsString;
    EditLocalMoveStepInterval.Text := IntToStr(FPoint.LocalMoveStepInterval);
    EditLocalMoveStep.Text := FloatToStr(FPoint.LocalMoveStep);
  end;
end;

procedure TCameraTrackPointEdit.SetPoint(Value: TXCameraTrackPoint);
begin
  FPoint := Value;
  RefreshPoint;
end;

procedure TCameraTrackPointEdit.SetCamera(Value: TOSWCamera);
begin
  FCamera := Value;
end;

procedure TCameraTrackPointEdit.ComboBoxRotationModeChange(Sender: TObject);
begin
  if FPoint <> nil then
    case ComboBoxRotationMode.ItemIndex of
      0: FPoint.RotationMode := rmNone;
      1: FPoint.RotationMode := rmBeforeMove;
      2: FPoint.RotationMode := rmAfterMove;
      3: FPoint.RotationMode := rmSameTimeMove;
    end;
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeMoveChange(Sender: TObject);
begin
  if FPoint <> nil then
    case ComboBoxAccelerationModeMove.ItemIndex of
      0: FPoint.AccelerationModeMove := amLinear;
      1: FPoint.AccelerationModeMove := amSin;
      2: FPoint.AccelerationModeMove := amSqr;
      3: FPoint.AccelerationModeMove := amSqrt;
    end;
end;

procedure TCameraTrackPointEdit.SpeedButtonTargetCoordClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FPoint <> nil then
  begin
    X := FPoint.TargetCoord.X;
    Y := FPoint.TargetCoord.Y;
    Z := FPoint.TargetCoord.Z;
    // Execute updates the coordinates only on acceptance.
    if VectorEditorForm.Execute(X, Y, Z) then ;
    FPoint.TargetCoord.X := X;
    FPoint.TargetCoord.Y := Y;
    FPoint.TargetCoord.Z := Z;
    EditTargetCoord.Text := FPoint.TargetCoord.AsString;
  end;
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentTargetCoordClick(Sender: TObject);
begin
  if (FPoint <> nil) and (FCamera <> nil) then
    if FCamera.TargetObject <> nil then
    begin
      FPoint.TargetCoord.AsAffineVector := FCamera.TargetObject.Position.AsAffineVector;
      EditTargetCoord.Text := FPoint.TargetCoord.AsString;
    end;
end;

procedure TCameraTrackPointEdit.EditMoveStepIntervalChange(Sender: TObject);
begin
  if FPoint <> nil then FPoint.MoveStepInterval := StrToIntDef(EditMoveStepInterval.Text, 100);
end;

procedure TCameraTrackPointEdit.EditMoveStepChange(Sender: TObject);
begin
  if FPoint <> nil then FPoint.MoveStep := StrToFloatDef(EditMoveStep.Text, 1);
end;

procedure TCameraTrackPointEdit.ComboBoxAccelerationModeLocalMoveChange(Sender: TObject);
begin
  if FPoint <> nil then
    case ComboBoxAccelerationModeLocalMove.ItemIndex of
      0: FPoint.AccelerationModeLocalMove := amLinear;
      1: FPoint.AccelerationModeLocalMove := amSin;
      2: FPoint.AccelerationModeLocalMove := amSqr;
      3: FPoint.AccelerationModeLocalMove := amSqrt;
    end;
end;

procedure TCameraTrackPointEdit.SpeedButtonLocalEyeCoordClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FPoint <> nil then
  begin
    X := FPoint.LocalEyeCoord.X;
    Y := FPoint.LocalEyeCoord.Y;
    Z := FPoint.LocalEyeCoord.Z;
    // Execute updates the coordinates only on acceptance.
    if VectorEditorForm.Execute(X, Y, Z) then ;
    FPoint.LocalEyeCoord.X := X;
    FPoint.LocalEyeCoord.Y := Y;
    FPoint.LocalEyeCoord.Z := Z;
    EditLocalEyeCoord.Text := FPoint.LocalEyeCoord.AsString;
  end;
end;

procedure TCameraTrackPointEdit.ButtonGetCurrentLocalEyeCoordClick(Sender: TObject);
begin
  if (FPoint <> nil) and (FCamera <> nil) then
  begin
    FPoint.LocalEyeCoord.AsAffineVector := FCamera.Position.AsAffineVector;
    EditLocalEyeCoord.Text := FPoint.LocalEyeCoord.AsString;
  end;
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepIntervalChange(Sender: TObject);
begin
  if FPoint <> nil then FPoint.LocalMoveStepInterval := StrToIntDef(EditLocalMoveStepInterval.Text, 100);
end;

procedure TCameraTrackPointEdit.EditLocalMoveStepChange(Sender: TObject);
begin
  if FPoint <> nil then FPoint.LocalMoveStep := StrToFloatDef(EditLocalMoveStep.Text, 1);
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeLocalMoveChange(Sender: TObject);
begin
  if FPoint <> nil then
    case ComboBoxLerpModeLocalMove.ItemIndex of
      0: FPoint.LerpModeLocalMove := lmLerp;
      1: FPoint.LerpModeLocalMove := lmSpline;
    end;
end;

procedure TCameraTrackPointEdit.ComboBoxLerpModeMoveChange(Sender: TObject);
begin
  if FPoint <> nil then
    case ComboBoxLerpModeMove.ItemIndex of
      0: FPoint.LerpModeMove := lmLerp;
      1: FPoint.LerpModeMove := lmSpline;
    end;
end;

initialization
finalization
  ReleaseCameraTrackPointEdit;
end.
