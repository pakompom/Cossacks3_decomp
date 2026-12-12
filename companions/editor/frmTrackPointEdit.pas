unit frmTrackPointEdit;

interface

uses Classes, Forms, Controls, StdCtrls, XTrackPoint;

type
  TTrackPointEditForm = class(TForm) // @size $384
  published
    LabelMoveStepInterval: TLabel; // @offset $2F8
    EditMoveStepInterval: TEdit; // @offset $2FC
    LabelMoveStep: TLabel; // @offset $300
    EditMoveStep: TEdit; // @offset $304
    LabelTurnStepInterval: TLabel; // @offset $308
    EditTurnStepInterval: TEdit; // @offset $30C
    LabelTurnStep: TLabel; // @offset $310
    EditTurnStep: TEdit; // @offset $314
    LabelAnimationNameMove: TLabel; // @offset $318
    EditAnimationNameMove: TEdit; // @offset $31C
    LabelAnimationNameStand: TLabel; // @offset $320
    EditAnimationNameStand: TEdit; // @offset $324
    CheckBoxUseAnimationCycles: TCheckBox; // @offset $328
    LabelCurrentAnimation: TLabel; // @offset $32C
    EditCurrentAnimation: TEdit; // @offset $330
    ComboBoxMovementMode: TComboBox; // @offset $334
    LabelCurrentPointIndex: TLabel; // @offset $338
    EditCurrentPointIndex: TEdit; // @offset $33C
    EditEpsilonDistance: TEdit; // @offset $340
    LabelEpsilonDistance: TLabel; // @offset $344
    EditEpsilonAngle: TEdit; // @offset $348
    LabelEpsilonAngle: TLabel; // @offset $34C
    ListBoxPoints: TListBox; // @offset $350
    ButtonAdd: TButton; // @offset $354
    ButtonInsert: TButton; // @offset $358
    ButtonDelete: TButton; // @offset $35C
    ButtonClear: TButton; // @offset $360
    LabelMovementMode: TLabel; // @offset $364
    CheckBoxVisible: TCheckBox; // @offset $368
    EditExtPoint: TEdit; // @offset $36C
    CheckBoxUseExtPoint: TCheckBox; // @offset $370
    ButtonAddCurr: TButton; // @offset $374
    ButtonInsCurr: TButton; // @offset $378
    procedure EditMoveStepIntervalChange(Sender: TObject); // @addr $66848C
    procedure EditMoveStepChange(Sender: TObject); // @addr $6684F0
    procedure EditTurnStepIntervalChange(Sender: TObject); // @addr $668564
    procedure EditTurnStepChange(Sender: TObject); // @addr $6685C8
    procedure EditAnimationNameMoveChange(Sender: TObject); // @addr $668634
    procedure EditAnimationNameStandChange(Sender: TObject); // @addr $668694
    procedure CheckBoxUseAnimationCyclesClick(Sender: TObject); // @addr $6686FC
    procedure ComboBoxMovementModeChange(Sender: TObject); // @addr $66874C
    procedure EditCurrentPointIndexChange(Sender: TObject); // @addr $66877C
    procedure EditEpsilonDistanceChange(Sender: TObject); // @addr $6687E0
    procedure EditEpsilonAngleChange(Sender: TObject); // @addr $668840
    procedure ButtonAddClick(Sender: TObject); // @addr $6688A0
    procedure ButtonInsertClick(Sender: TObject); // @addr $668940
    procedure ButtonDeleteClick(Sender: TObject); // @addr $668A28
    procedure ButtonClearClick(Sender: TObject); // @addr $668A6C
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $668A88
    procedure EditExtPointChange(Sender: TObject); // @addr $668AC0
    procedure CheckBoxUseExtPointClick(Sender: TObject); // @addr $668B24
    procedure ButtonAddCurrClick(Sender: TObject); // @addr $6688FC
    procedure ButtonInsCurrClick(Sender: TObject); // @addr $6689C0
  private
    FTrack: TXTrackPoint; // @offset $37C
    FUpdating: Boolean; // @offset $380
  public
    procedure SetTrack(Value: TXTrackPoint); // @addr $6681C4
    procedure RefreshTrack; // @addr $668214
  end;

procedure ReleaseTrackPointEditForm; // @addr $668184
function TrackPointEditForm: TTrackPointEditForm; // @addr $6681A0

var
  vTrackPointEditForm: TTrackPointEditForm; // @addr $A39A84

implementation

uses SysUtils, OSWGeometry, XTypes, XMisc, FVectorEditor;

{$R *.dfm}

procedure ReleaseTrackPointEditForm;
begin
  if vTrackPointEditForm <> nil then
  begin
    vTrackPointEditForm.Free;
    vTrackPointEditForm := nil;
  end;
end;

function TrackPointEditForm: TTrackPointEditForm;
begin
  if vTrackPointEditForm = nil then vTrackPointEditForm := TTrackPointEditForm.Create(nil);
  Result := vTrackPointEditForm;
end;

procedure TTrackPointEditForm.SetTrack(Value: TXTrackPoint);
var
  Mode: TXMovementMode;
begin
  ComboBoxMovementMode.Clear;
  for Mode := Low(TXMovementMode) to High(TXMovementMode) do
    ComboBoxMovementMode.AddItem(cMovementMode[Mode], nil);
  FTrack := Value;
  RefreshTrack;
end;

procedure TTrackPointEditForm.RefreshTrack;
var
  I: Integer;
begin
  FUpdating := True;
  if FTrack <> nil then
  begin
    EditMoveStepInterval.Text := IntToStr(FTrack.FMoveRate);
    EditMoveStep.Text := FloatToStr(FTrack.FSpeed);
    EditTurnStepInterval.Text := IntToStr(FTrack.FTurnRate);
    EditTurnStep.Text := FloatToStr(FTrack.FTurnSpeed);
    EditAnimationNameMove.Text := FTrack.FMoveAnimation;
    EditAnimationNameStand.Text := FTrack.FStopAnimation;
    CheckBoxUseAnimationCycles.Checked := tpsUseTreeCycles in FTrack.FTurnMode;
    ComboBoxMovementMode.ItemIndex := Ord(FTrack.GetMovementMode);
    EditCurrentAnimation.Text := FTrack.GetCurrentAnimation;
    EditCurrentPointIndex.Text := IntToStr(Integer(FTrack.FCurrentIndex));
    EditEpsilonDistance.Text := FloatToStr(FTrack.FArrivalRadius);
    EditEpsilonAngle.Text := FloatToStr(FTrack.FDirectionCosine);
    ListBoxPoints.Items.Clear;
    for I := 0 to FTrack.GetPointCount - 1 do
      ListBoxPoints.Items.Add(VectorAsString(FTrack.GetPointsInfo(I).Position));
    CheckBoxVisible.Checked := FTrack.FMoveFlag;
    CheckBoxUseExtPoint.Checked := FTrack.FUseOverride;
    EditExtPoint.Text := VectorAsString(FTrack.FOverridePosition);
  end;
  FUpdating := False;
end;

procedure TTrackPointEditForm.EditMoveStepIntervalChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FMoveRate := StrToIntDef(EditMoveStepInterval.Text, 1000);
end;

procedure TTrackPointEditForm.EditMoveStepChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.SetMoveStep(StrToFloatDef(EditMoveStep.Text, 1));
end;

procedure TTrackPointEditForm.EditTurnStepIntervalChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FTurnRate := StrToIntDef(EditTurnStepInterval.Text, 1000);
end;

procedure TTrackPointEditForm.EditTurnStepChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FTurnSpeed := StrToFloatDef(EditTurnStep.Text, 10);
end;

procedure TTrackPointEditForm.EditAnimationNameMoveChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FMoveAnimation := EditAnimationNameMove.Text;
end;

procedure TTrackPointEditForm.EditAnimationNameStandChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.FStopAnimation := EditAnimationNameStand.Text;
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.CheckBoxUseAnimationCyclesClick(Sender: TObject);
begin
  if FTrack <> nil then
    if CheckBoxUseAnimationCycles.Checked then
      FTrack.FTurnMode := FTrack.FTurnMode + [tpsUseTreeCycles]
    else
      FTrack.FTurnMode := FTrack.FTurnMode - [tpsUseTreeCycles];
end;

procedure TTrackPointEditForm.ComboBoxMovementModeChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SetMovementMode(TXMovementMode(ComboBoxMovementMode.ItemIndex));
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.EditCurrentPointIndexChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.SetCurrentPointIndex(StrToInt(EditCurrentPointIndex.Text));
end;

procedure TTrackPointEditForm.EditEpsilonDistanceChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FArrivalRadius := StrToFloat(EditEpsilonDistance.Text);
end;

procedure TTrackPointEditForm.EditEpsilonAngleChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.FDirectionCosine := StrToFloat(EditEpsilonAngle.Text);
end;

procedure TTrackPointEditForm.ButtonAddClick(Sender: TObject);
var
  P: TAffineVector;
begin
  if FTrack <> nil then
  begin
    P := NullVector;
    if VectorEditorForm.Execute(P[0], P[1], P[2]) then
    begin
      FTrack.AddPoint(P);
      RefreshTrack;
    end;
  end;
end;

procedure TTrackPointEditForm.ButtonAddCurrClick(Sender: TObject);
var
  P: TAffineVector;
begin
  if FTrack <> nil then
  begin
    P := FTrack.FOwner.LocalToAbsolute(NullVector);
    P[1] := 0;
    FTrack.AddPoint(P);
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.ButtonInsertClick(Sender: TObject);
var
  P: TAffineVector;
begin
  if (FTrack <> nil) and (ListBoxPoints.ItemIndex >= 0) then
  begin
    P := NullVector;
    if VectorEditorForm.Execute(P[0], P[1], P[2]) then
    begin
      FTrack.InsertPoint(ListBoxPoints.ItemIndex, P);
      RefreshTrack;
    end;
  end;
end;

procedure TTrackPointEditForm.ButtonInsCurrClick(Sender: TObject);
var
  P: TAffineVector;
begin
  if (FTrack <> nil) and (ListBoxPoints.ItemIndex >= 0) then
  begin
    P := FTrack.FOwner.LocalToAbsolute(NullVector);
    P[1] := 0;
    FTrack.InsertPoint(ListBoxPoints.ItemIndex, P);
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if (FTrack <> nil) and (ListBoxPoints.ItemIndex >= 0) then
  begin
    FTrack.DeletePoint(ListBoxPoints.ItemIndex);
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.ButtonClearClick(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.ClearPoints;
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if (FTrack <> nil) and not FUpdating then
  begin
    FTrack.FMoveFlag := CheckBoxVisible.Checked;
    RefreshTrack;
  end;
end;

procedure TTrackPointEditForm.EditExtPointChange(Sender: TObject);
var
  P: TAffineVector;
begin
  if (FTrack <> nil) and not FUpdating then
  begin
    P := FTrack.FOverridePosition;
    if VectorEditorForm.Execute(P[0], P[1], P[2]) then
    begin
      FTrack.SetExtPoint(P);
      RefreshTrack;
    end;
  end;
end;

procedure TTrackPointEditForm.CheckBoxUseExtPointClick(Sender: TObject);
begin
  if (FTrack <> nil) and not FUpdating then
    FTrack.SetExtPointEnabled(CheckBoxUseExtPoint.Checked);
end;

initialization
finalization
  ReleaseTrackPointEditForm;
end.
