unit frmCameraTrackEdit;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls, XCameraTrack;

type
  TCameraTrackEditForm = class(TForm) // @size $37C
  published
    ListBoxCameraTrackPoints: TListBox; // @offset $2F8
    ButtonAdd: TButton; // @offset $2FC
    ButtonDelete: TButton; // @offset $300
    ButtonIncert: TButton; // @offset $304
    ButtonClear: TButton; // @offset $308
    LabelMovementMode: TLabel; // @offset $30C
    ComboBoxMovementMode: TComboBox; // @offset $310
    ButtonEdit: TButton; // @offset $314
    ButtonView: TButton; // @offset $318
    LabelName: TLabel; // @offset $31C
    EditName: TEdit; // @offset $320
    EditAccelerationFactor: TEdit; // @offset $324
    LabelAccelerationFactor: TLabel; // @offset $328
    LabelSmoothMoveStepInterval: TLabel; // @offset $32C
    EditSmoothMoveStepInterval: TEdit; // @offset $330
    LabelSmoothMoveStep: TLabel; // @offset $334
    EditSmoothMoveStep: TEdit; // @offset $338
    LabelSmoothLocalMoveStepInterval: TLabel; // @offset $33C
    EditSmoothLocalMoveStepInterval: TEdit; // @offset $340
    LabelSmoothLocalMoveStep: TLabel; // @offset $344
    EditSmoothLocalMoveStep: TEdit; // @offset $348
    CheckBoxSmooth: TCheckBox; // @offset $34C
    EditSmoothStartPoint: TEdit; // @offset $350
    EditSmoothEndPoint: TEdit; // @offset $354
    LabelSmoothEndPoint: TLabel; // @offset $358
    LabelSmoothStartPoint: TLabel; // @offset $35C
    UpDownSmoothStartPoint: TUpDown; // @offset $360
    UpDownSmoothEndPoint: TUpDown; // @offset $364
    EditSmoothMoveTime: TEdit; // @offset $368
    LabelSmoothMoveTime: TLabel; // @offset $36C
    EditSmoothLocalMoveTime: TEdit; // @offset $370
    Label1: TLabel; // @offset $374
    procedure ComboBoxMovementModeChange(Sender: TObject); // @addr $6DAEFC
    procedure EditNameChange(Sender: TObject); // @addr $6DAF84
    procedure ButtonAddClick(Sender: TObject); // @addr $6DAFE4
    procedure ButtonDeleteClick(Sender: TObject); // @addr $6DB03C
    procedure ButtonIncertClick(Sender: TObject); // @addr $6DB08C
    procedure ButtonClearClick(Sender: TObject); // @addr $6DB108
    procedure ButtonEditClick(Sender: TObject); // @addr $6DB124
    procedure ListBoxCameraTrackPointsClick(Sender: TObject); // @addr $6DB198
    procedure ButtonViewClick(Sender: TObject); // @addr $6DB1A0
    procedure ListBoxCameraTrackPointsDblClick(Sender: TObject); // @addr $6DB1F8
    procedure FormHide(Sender: TObject); // @addr $6DB200
    procedure EditAccelerationFactorChange(Sender: TObject); // @addr $6DB20C
    procedure EditSmoothMoveStepIntervalChange(Sender: TObject); // @addr $6DB368
    procedure EditSmoothMoveStepChange(Sender: TObject); // @addr $6DB450
    procedure EditSmoothLocalMoveStepIntervalChange(Sender: TObject); // @addr $6DB540
    procedure EditSmoothLocalMoveStepChange(Sender: TObject); // @addr $6DB628
    procedure CheckBoxSmoothClick(Sender: TObject); // @addr $6DB718
    procedure EditSmoothStartPointChange(Sender: TObject); // @addr $6DB740
    procedure EditSmoothEndPointChange(Sender: TObject); // @addr $6DB884
    procedure EditSmoothMoveTimeChange(Sender: TObject); // @addr $6DB9C8
    procedure EditSmoothLocalMoveTimeChange(Sender: TObject); // @addr $6DBABC
  private
    FTrack: TXCameraTrack; // @offset $378
  public
    procedure SetTrack(Value: TXCameraTrack); // @addr $6DAB8C
    procedure RefreshTrack; // @addr $6DAB98
  published
    property CameraTrack: TXCameraTrack read FTrack write SetTrack;
  end;

procedure ReleaseCameraTrackEditForm; // @addr $6DAB4C
function CameraTrackEditForm: TCameraTrackEditForm; // @addr $6DAB68

var
  vCameraTrackEditForm: TCameraTrackEditForm; // @addr $A3A010

implementation

uses SysUtils, XTypes, frmCameraTrackPointEdit;

{$R *.dfm}

procedure ReleaseCameraTrackEditForm;
begin
  if vCameraTrackEditForm <> nil then
  begin
    vCameraTrackEditForm.Free;
    vCameraTrackEditForm := nil;
  end;
end;

function CameraTrackEditForm: TCameraTrackEditForm;
begin
  if vCameraTrackEditForm = nil then vCameraTrackEditForm := TCameraTrackEditForm.Create(nil);
  Result := vCameraTrackEditForm;
end;

procedure TCameraTrackEditForm.SetTrack(Value: TXCameraTrack);
begin
  FTrack := Value;
  RefreshTrack;
end;

procedure TCameraTrackEditForm.RefreshTrack;
var
  I: Integer;
begin
  if FTrack <> nil then
  begin
    ListBoxCameraTrackPoints.Clear;
    for I := 0 to FTrack.Count - 1 do ListBoxCameraTrackPoints.Items.Add(IntToStr(I));
    case FTrack.MovementMode of
      mmNone: ComboBoxMovementMode.ItemIndex := 0;
      mmDoTrackOnce: ComboBoxMovementMode.ItemIndex := 1;
      mmDoTrackListLoop: ComboBoxMovementMode.ItemIndex := 2;
      mmDoTrackListBounceForward: ComboBoxMovementMode.ItemIndex := 3;
      mmDoTrackListBounceBackward: ComboBoxMovementMode.ItemIndex := 4;
    end;
    EditName.Text := FTrack.Name;
    EditSmoothMoveStepInterval.Text := IntToStr(FTrack.SmoothMoveStepInterval);
    EditSmoothMoveStep.Text := FloatToStr(FTrack.SmoothMoveStep);
    EditSmoothLocalMoveStepInterval.Text := IntToStr(FTrack.SmoothLocalMoveStepInterval);
    EditSmoothLocalMoveStep.Text := FloatToStr(FTrack.SmoothLocalMoveStep);
    CheckBoxSmooth.Checked := FTrack.Smooth;
    UpDownSmoothStartPoint.Position := FTrack.SmoothStartPoint;
    UpDownSmoothStartPoint.Min := 0;
    UpDownSmoothStartPoint.Max := FTrack.Count - 1;
    UpDownSmoothEndPoint.Position := FTrack.SmoothEndPoint;
    UpDownSmoothEndPoint.Min := 0;
    UpDownSmoothEndPoint.Max := FTrack.Count - 1;
    EditAccelerationFactor.Text := FloatToStr(FTrack.AccelerationFactor);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.ComboBoxMovementModeChange(Sender: TObject);
begin
  if FTrack <> nil then
    case ComboBoxMovementMode.ItemIndex of
      0: FTrack.MovementMode := mmNone;
      1: FTrack.MovementMode := mmDoTrackOnce;
      2: FTrack.MovementMode := mmDoTrackListLoop;
      3: FTrack.MovementMode := mmDoTrackListBounceForward;
      4: FTrack.MovementMode := mmDoTrackListBounceBackward;
    end;
end;

procedure TCameraTrackEditForm.EditNameChange(Sender: TObject);
begin
  if FTrack <> nil then FTrack.Name := EditName.Text;
end;

procedure TCameraTrackEditForm.ButtonAddClick(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    CameraTrackPointEdit.SetPoint(FTrack.Add);
    RefreshTrack;
    if FTrack.Owner <> nil then CameraTrackPointEdit.SetCamera(FTrack.Owner.Camera);
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if (FTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    FTrack.Delete(ListBoxCameraTrackPoints.ItemIndex);
    ListBoxCameraTrackPoints.DeleteSelected;
    RefreshTrack;
  end;
end;

procedure TCameraTrackEditForm.ButtonIncertClick(Sender: TObject);
begin
  if (FTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    CameraTrackPointEdit.SetPoint(FTrack.Insert(ListBoxCameraTrackPoints.ItemIndex));
    RefreshTrack;
    if FTrack.Owner <> nil then CameraTrackPointEdit.SetCamera(FTrack.Owner.Camera);
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ButtonClearClick(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.Clear;
    RefreshTrack;
  end;
end;

procedure TCameraTrackEditForm.ButtonEditClick(Sender: TObject);
begin
  if (FTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    CameraTrackPointEdit.SetPoint(FTrack.Points[ListBoxCameraTrackPoints.ItemIndex]);
    if FTrack.Owner <> nil then CameraTrackPointEdit.SetCamera(FTrack.Owner.Camera);
    CameraTrackPointEdit.Show;
  end;
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsClick(Sender: TObject);
begin
  ButtonViewClick(Sender);
end;

procedure TCameraTrackEditForm.ButtonViewClick(Sender: TObject);
begin
  if (FTrack <> nil) and (ListBoxCameraTrackPoints.ItemIndex >= 0) then
  begin
    FTrack.JumpCameraToTrackPoint(ListBoxCameraTrackPoints.ItemIndex);
    FTrack.CurrentTrackPointIndex := ListBoxCameraTrackPoints.ItemIndex;
  end;
end;

procedure TCameraTrackEditForm.ListBoxCameraTrackPointsDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

procedure TCameraTrackEditForm.FormHide(Sender: TObject);
begin
  CameraTrackPointEdit.Hide;
end;

procedure TCameraTrackEditForm.EditAccelerationFactorChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.AccelerationFactor := StrToFloatDef(EditAccelerationFactor.Text, 0.5);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepIntervalChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothMoveStepInterval := StrToIntDef(EditSmoothMoveStepInterval.Text, 100);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveStepChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothMoveStep := StrToFloatDef(EditSmoothMoveStep.Text, 1);
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepIntervalChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothLocalMoveStepInterval := StrToIntDef(EditSmoothLocalMoveStepInterval.Text, 100);
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveStepChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothLocalMoveStep := StrToFloatDef(EditSmoothLocalMoveStep.Text, 1);
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.CheckBoxSmoothClick(Sender: TObject);
begin
  if FTrack <> nil then FTrack.Smooth := CheckBoxSmooth.Checked;
end;

procedure TCameraTrackEditForm.EditSmoothStartPointChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothStartPoint := UpDownSmoothStartPoint.Position;
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothEndPointChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothEndPoint := UpDownSmoothEndPoint.Position;
    EditSmoothMoveTime.OnChange := nil;
    EditSmoothMoveTime.Text := FloatToStr(Round(FTrack.SmoothMoveTime * 1000) / 1000);
    EditSmoothMoveTime.OnChange := EditSmoothMoveTimeChange;
    EditSmoothLocalMoveTime.OnChange := nil;
    EditSmoothLocalMoveTime.Text := FloatToStr(Round(FTrack.SmoothLocalMoveTime * 1000) / 1000);
    EditSmoothLocalMoveTime.OnChange := EditSmoothLocalMoveTimeChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothMoveTimeChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothMoveTime := StrToFloatDef(EditSmoothMoveTime.Text, 1);
    EditSmoothMoveStep.OnChange := nil;
    EditSmoothMoveStep.Text := FloatToStr(Round(FTrack.SmoothMoveStep * 1000) / 1000);
    EditSmoothMoveStep.OnChange := EditSmoothMoveStepChange;
  end;
end;

procedure TCameraTrackEditForm.EditSmoothLocalMoveTimeChange(Sender: TObject);
begin
  if FTrack <> nil then
  begin
    FTrack.SmoothLocalMoveTime := StrToFloatDef(EditSmoothLocalMoveTime.Text, 1);
    EditSmoothLocalMoveStep.OnChange := nil;
    EditSmoothLocalMoveStep.Text := FloatToStr(Round(FTrack.SmoothLocalMoveStep * 1000) / 1000);
    EditSmoothLocalMoveStep.OnChange := EditSmoothLocalMoveStepChange;
  end;
end;

initialization
finalization
  ReleaseCameraTrackEditForm;
end.
