unit frmCameraInfoEdit;

interface

uses Types, Classes, Forms, Controls, StdCtrls, ExtCtrls, ComCtrls, Buttons, OSWGeometry, XCamera;

type
  TCameraInfoEditForm = class(TForm) // @size $3C4
  published
    EditCameraName: TEdit; // @offset $2F8
    LabelCameraName: TLabel; // @offset $2FC
    LabelFocalLength: TLabel; // @offset $300
    LabelDepthOfView: TLabel; // @offset $304
    EditFocalLength: TEdit; // @offset $308
    EditDepthOfView: TEdit; // @offset $30C
    UpDownFocalLength: TUpDown; // @offset $310
    UpDownDepthOfView: TUpDown; // @offset $314
    ButtonOK: TButton; // @offset $318
    ButtonCancel: TButton; // @offset $31C
    ButtonSet: TButton; // @offset $320
    ButtonGet: TButton; // @offset $324
    LabelMarkObject: TLabel; // @offset $328
    LabelPlayer: TLabel; // @offset $32C
    ComboBoxMarkObject: TComboBox; // @offset $330
    ComboBoxPlayer: TComboBox; // @offset $334
    CheckBoxMoveToMarkObject: TCheckBox; // @offset $338
    CheckBoxTurnToMarkObject: TCheckBox; // @offset $33C
    ComboBoxRelativeMarkQuarter: TComboBox; // @offset $340
    CheckBoxAutoRayCast: TCheckBox; // @offset $344
    LabelRelativeMarkQuarter: TLabel; // @offset $348
    LabelMoveSpeedToMark: TLabel; // @offset $34C
    LabelTurnSpeedToMark: TLabel; // @offset $350
    LabelRadPerSec: TLabel; // @offset $354
    LabelMetersPerSec: TLabel; // @offset $358
    EditMoveSpeedToMark: TEdit; // @offset $35C
    EditTurnSpeedToMark: TEdit; // @offset $360
    CheckBoxTracking: TCheckBox; // @offset $364
    EditTrackingDistance: TEdit; // @offset $368
    Label1: TLabel; // @offset $36C
    SpeedButtonTargetPosition: TSpeedButton; // @offset $370
    EditTargetPosition: TEdit; // @offset $374
    LabelTargetPosition: TLabel; // @offset $378
    SpeedButtonPosition: TSpeedButton; // @offset $37C
    EditPosition: TEdit; // @offset $380
    Position: TLabel; // @offset $384
    SpeedButtonTrackingOffset: TSpeedButton; // @offset $388
    EditTrackingOffset: TEdit; // @offset $38C
    LabelTrackingOffset: TLabel; // @offset $390
    BevelCameraInfo: TBevel; // @offset $394
    BevelButtonsPanel: TBevel; // @offset $398
    procedure ButtonOKClick(Sender: TObject); // @addr $702A90
    procedure ButtonCancelClick(Sender: TObject); // @addr $702AA4
    procedure ButtonSetClick(Sender: TObject); // @addr $702AAC
    procedure ButtonGetClick(Sender: TObject); // @addr $702AD0
    procedure ComboBoxPlayerChange(Sender: TObject); // @addr $702B14
    procedure SpeedButtonTargetPositionClick(Sender: TObject); // @addr $702C10
    procedure SpeedButtonPositionClick(Sender: TObject); // @addr $702CB4
    procedure SpeedButtonTrackingOffsetClick(Sender: TObject); // @addr $702D58
    procedure EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char); // @addr $702DFC
    procedure EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char); // @addr $702E24
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $702E40
  private
    FTargetPosition: TAffineVector; // @offset $39C
    FPosition: TAffineVector; // @offset $3A8
    FTrackingOffset: TAffineVector; // @offset $3B4
    FCameraInfo: PXCameraInfo; // @offset $3C0
  public
    procedure SetPCameraInfo(Value: PXCameraInfo); // @addr $7023B0
    procedure UpdateData; // @addr $7023BC
    procedure LoadData; // @addr $702780
    property PCameraInfo: PXCameraInfo read FCameraInfo write SetPCameraInfo;
  end;

procedure ReleaseCameraInfoEditForm; // @addr $702370
function CameraInfoEditForm: TCameraInfoEditForm; // @addr $70238C

var
  vCameraInfoEditForm: TCameraInfoEditForm; // @addr $A3A10C

implementation

uses SysUtils, XMisc, XProject, XTypes, FVectorEditor;

{$R *.dfm}

{ @routine $702370 ReleaseCameraInfoEditForm }
procedure ReleaseCameraInfoEditForm;
begin
  if vCameraInfoEditForm <> nil then
  begin
    vCameraInfoEditForm.Free;
    vCameraInfoEditForm := nil;
  end;
end;
{ @end $702370 }

{ @routine $70238C CameraInfoEditForm }
function CameraInfoEditForm: TCameraInfoEditForm;
begin
  if vCameraInfoEditForm = nil then vCameraInfoEditForm := TCameraInfoEditForm.Create(nil);
  Result := vCameraInfoEditForm;
end;
{ @end $70238C }

{ @routine $7023B0 TCameraInfoEditForm_SetPCameraInfo }
procedure TCameraInfoEditForm.SetPCameraInfo(Value: PXCameraInfo);
begin
  FCameraInfo := Value;
  UpdateData;
end;
{ @end $7023B0 }

{ @routine $7023BC TCameraInfoEditForm_UpdateData }
procedure TCameraInfoEditForm.UpdateData;
var
  I: Integer;
begin
  if FCameraInfo <> nil then
  begin
    EditCameraName.Text := FCameraInfo^.Name;
    SetVector(FTargetPosition, FCameraInfo^.TargetX, FCameraInfo^.TargetY, FCameraInfo^.TargetZ);
    EditTargetPosition.Text := VectorAsString(FTargetPosition);
    SetVector(FPosition, FCameraInfo^.PosX, FCameraInfo^.PosY, FCameraInfo^.PosZ);
    EditPosition.Text := VectorAsString(FPosition);
    UpDownFocalLength.Position := OSWGeometry.Round(FCameraInfo^.FocalLength);
    UpDownDepthOfView.Position := OSWGeometry.Round(FCameraInfo^.DepthOfView);
    ComboBoxPlayer.Clear;
    ComboBoxMarkObject.Clear;
    if gProject.Players.Count >= 0 then
    begin
      for I := 0 to gProject.Players.Count - 1 do
        ComboBoxPlayer.Items.Add(gProject.Players.GetPlayer(I).FCurrentPlayerName);
      ComboBoxPlayer.ItemIndex := ComboBoxPlayer.Items.IndexOf(FCameraInfo^.FollowGroupName);
    end;
    if ComboBoxPlayer.ItemIndex >= 0 then
    begin
      for I := 0 to gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).CountOfGameObject - 1 do
        ComboBoxMarkObject.Items.Add(gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).GetGameObject(I).GetCustomName);
      ComboBoxMarkObject.ItemIndex := ComboBoxMarkObject.Items.IndexOf(FCameraInfo^.FollowObjectName);
    end;
    EditMoveSpeedToMark.Text := FloatToStr(FCameraInfo^.MoveScale);
    EditTurnSpeedToMark.Text := FloatToStr(FCameraInfo^.RotateScale);
    CheckBoxMoveToMarkObject.Checked := FCameraInfo^.MoveToMarkObject;
    CheckBoxTurnToMarkObject.Checked := FCameraInfo^.TurnToMarkObject;
    CheckBoxAutoRayCast.Checked := FCameraInfo^.FollowEnabled;
    CheckBoxTracking.Checked := FCameraInfo^.Tracking;
    EditTrackingDistance.Text := FloatToStr(FCameraInfo^.FollowDistance);
    SetVector(FTrackingOffset, FCameraInfo^.TrackingOffsetX, FCameraInfo^.TrackingOffsetY, FCameraInfo^.TrackingOffsetZ);
    EditTrackingOffset.Text := VectorAsString(FTrackingOffset);
    case FCameraInfo^.RelativeMarkQuarter of
      rqBack: ComboBoxRelativeMarkQuarter.ItemIndex := 0;
      rqLeft: ComboBoxRelativeMarkQuarter.ItemIndex := 1;
      rqFront: ComboBoxRelativeMarkQuarter.ItemIndex := 2;
      rqRight: ComboBoxRelativeMarkQuarter.ItemIndex := 3;
    end;
  end;
end;
{ @end $7023BC }

{ @routine $702780 TCameraInfoEditForm_LoadData }
procedure TCameraInfoEditForm.LoadData;
begin
  if FCameraInfo <> nil then
  begin
    FCameraInfo^.Name := EditCameraName.Text;
    FCameraInfo^.TargetX := FTargetPosition[0];
    FCameraInfo^.TargetY := FTargetPosition[1];
    FCameraInfo^.TargetZ := FTargetPosition[2];
    FCameraInfo^.PosX := FPosition[0];
    FCameraInfo^.PosY := FPosition[1];
    FCameraInfo^.PosZ := FPosition[2];
    FCameraInfo^.FocalLength := UpDownFocalLength.Position;
    FCameraInfo^.DepthOfView := UpDownDepthOfView.Position;
    if ComboBoxPlayer.ItemIndex >= 0 then
      FCameraInfo^.FollowGroupName := ComboBoxPlayer.Items[ComboBoxPlayer.ItemIndex];
    if ComboBoxMarkObject.ItemIndex >= 0 then
      FCameraInfo^.FollowObjectName := ComboBoxMarkObject.Items[ComboBoxMarkObject.ItemIndex];
    FCameraInfo^.MoveScale := StrToFloat(EditMoveSpeedToMark.Text);
    FCameraInfo^.RotateScale := StrToFloat(EditTurnSpeedToMark.Text);
    FCameraInfo^.MoveToMarkObject := CheckBoxMoveToMarkObject.Checked;
    FCameraInfo^.TurnToMarkObject := CheckBoxTurnToMarkObject.Checked;
    FCameraInfo^.FollowEnabled := CheckBoxAutoRayCast.Checked;
    FCameraInfo^.Tracking := CheckBoxTracking.Checked;
    FCameraInfo^.FollowDistance := StrToFloat(EditTrackingDistance.Text);
    FCameraInfo^.TrackingOffsetX := FTrackingOffset[0];
    FCameraInfo^.TrackingOffsetY := FTrackingOffset[1];
    FCameraInfo^.TrackingOffsetZ := FTrackingOffset[2];
    case ComboBoxRelativeMarkQuarter.ItemIndex of
      0: FCameraInfo^.RelativeMarkQuarter := rqBack;
      1: FCameraInfo^.RelativeMarkQuarter := rqLeft;
      2: FCameraInfo^.RelativeMarkQuarter := rqFront;
      3: FCameraInfo^.RelativeMarkQuarter := rqRight;
    end;
  end;
end;
{ @end $702780 }

{ @routine $702A90 TCameraInfoEditForm_ButtonOKClick }
procedure TCameraInfoEditForm.ButtonOKClick(Sender: TObject);
begin
  LoadData;
  Close;
end;
{ @end $702A90 }

{ @routine $702AA4 TCameraInfoEditForm_ButtonCancelClick }
procedure TCameraInfoEditForm.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;
{ @end $702AA4 }

{ @routine $702AAC TCameraInfoEditForm_ButtonSetClick }
procedure TCameraInfoEditForm.ButtonSetClick(Sender: TObject);
begin
  LoadData;
  gProject.CameraList.SetCurrentCamera(FCameraInfo);
end;
{ @end $702AAC }

{ @routine $702AD0 TCameraInfoEditForm_ButtonGetClick }
procedure TCameraInfoEditForm.ButtonGetClick(Sender: TObject);
begin
  gProject.GetCamera.SetPropertiesToInfo(FCameraInfo);
  UpdateData;
  LoadData;
  gProject.GetCamera.SetPropertiesFromInfo(FCameraInfo);
end;
{ @end $702AD0 }

{ @routine $702B14 TCameraInfoEditForm_ComboBoxPlayerChange }
procedure TCameraInfoEditForm.ComboBoxPlayerChange(Sender: TObject);
var
  I: Integer;
begin
  if ComboBoxPlayer.ItemIndex >= 0 then
  begin
    ComboBoxMarkObject.Clear;
    for I := 0 to gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).CountOfGameObject - 1 do
      ComboBoxMarkObject.Items.Add(gProject.Players.GetPlayer(ComboBoxPlayer.ItemIndex).GetGameObject(I).GetCustomName);
    ComboBoxMarkObject.ItemIndex := ComboBoxMarkObject.Items.IndexOf(FCameraInfo^.FollowObjectName);
  end;
end;
{ @end $702B14 }

{ @routine $702C10 TCameraInfoEditForm_SpeedButtonTargetPositionClick }
procedure TCameraInfoEditForm.SpeedButtonTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTargetPosition[0];
  Y := FTargetPosition[1];
  Z := FTargetPosition[2];
  if VectorEditorForm.Execute(X, Y, Z) then SetVector(FTargetPosition, X, Y, Z);
  EditTargetPosition.Text := VectorAsString(FTargetPosition);
end;
{ @end $702C10 }

{ @routine $702CB4 TCameraInfoEditForm_SpeedButtonPositionClick }
procedure TCameraInfoEditForm.SpeedButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FPosition[0];
  Y := FPosition[1];
  Z := FPosition[2];
  if VectorEditorForm.Execute(X, Y, Z) then SetVector(FPosition, X, Y, Z);
  EditPosition.Text := VectorAsString(FPosition);
end;
{ @end $702CB4 }

{ @routine $702D58 TCameraInfoEditForm_SpeedButtonTrackingOffsetClick }
procedure TCameraInfoEditForm.SpeedButtonTrackingOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTrackingOffset[0];
  Y := FTrackingOffset[1];
  Z := FTrackingOffset[2];
  if VectorEditorForm.Execute(X, Y, Z) then SetVector(FTrackingOffset, X, Y, Z);
  EditTrackingOffset.Text := VectorAsString(FTrackingOffset);
end;
{ @end $702D58 }

{ @routine $702DFC TCameraInfoEditForm_EditRestrictLeftXKeyPress }
procedure TCameraInfoEditForm.EditRestrictLeftXKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator
  else if Key in ['a'..'z', 'A'..'Z'] then Key := #0;
end;
{ @end $702DFC }

{ @routine $702E24 TCameraInfoEditForm_EditElasticAccelTimeKeyPress }
procedure TCameraInfoEditForm.EditElasticAccelTimeKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.', 'a'..'z', 'A'..'Z'] then Key := #0;
end;
{ @end $702E24 }

{ @routine $702E40 TCameraInfoEditForm_FormMouseWheel }
procedure TCameraInfoEditForm.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint; var Handled: Boolean);
var
  N: Integer;
  V: Single;
begin
  if (ActiveControl <> nil) and (ActiveControl is TEdit) and (ActiveControl.Tag = 100) then
  begin
    if TryStrToInt(TEdit(ActiveControl).Text, N) then
    begin
      if WheelDelta > 0 then Inc(N, 10) else Dec(N, 10);
      TEdit(ActiveControl).Text := IntToStr(N);
    end
    else if TryStrToFloat(TEdit(ActiveControl).Text, V) then
    begin
      if WheelDelta > 0 then V := V + 0.1 else V := V - 0.1;
      TEdit(ActiveControl).Text := FloatToStr(V);
    end;
  end;
end;
{ @end $702E40 }

initialization
finalization
  ReleaseCameraInfoEditForm;
end.
