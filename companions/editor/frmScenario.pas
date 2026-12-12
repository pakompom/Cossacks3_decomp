unit frmScenario;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XScenario;

type
  TFormScenario = class(TForm) // @size $3CC
  published
    ListBoxActions: TListBox; // @offset $2F8
    ButtonAddActionCamera: TButton; // @offset $2FC
    ButtonRemoveAction: TButton; // @offset $300
    ButtonAddActionCameraTrack: TButton; // @offset $304
    ButtonAddActionGroup: TButton; // @offset $308
    ButtonInsertActionCameraTrack: TButton; // @offset $30C
    ButtonInsertActionGroup: TButton; // @offset $310
    ButtonInsertActionCamera: TButton; // @offset $314
    ButtonClearActions: TButton; // @offset $318
    LabelOffsetFrom: TLabel; // @offset $31C
    EditOffsetFrom: TEdit; // @offset $320
    LabelOffsetTo: TLabel; // @offset $324
    EditOffsetTo: TEdit; // @offset $328
    LabelOffsetDeltaTime: TLabel; // @offset $32C
    EditOffsetDeltaTime: TEdit; // @offset $330
    ButtonOffsetDeltaTime: TButton; // @offset $334
    LabelDeltaTime: TLabel; // @offset $338
    EditDeltaTime: TEdit; // @offset $33C
    LabelScenarioStateName: TLabel; // @offset $340
    EditScenarioStateName: TEdit; // @offset $344
    GroupBoxCamera: TGroupBox; // @offset $348
    LabelCameraName: TLabel; // @offset $34C
    EditCameraName: TEdit; // @offset $350
    GroupBoxCameraTrack: TGroupBox; // @offset $354
    LabelCameraTrackName: TLabel; // @offset $358
    EditCameraTrackName: TEdit; // @offset $35C
    GroupBoxGroup: TGroupBox; // @offset $360
    LabelGroupName: TLabel; // @offset $364
    EditGroupName: TEdit; // @offset $368
    LabelPlayerName: TLabel; // @offset $36C
    EditPlayerName: TEdit; // @offset $370
    LabelStateName: TLabel; // @offset $374
    EditSMStateName: TEdit; // @offset $378
    CheckBoxGREnabled: TCheckBox; // @offset $37C
    LabelGRStateTargetObjectPlayerName: TLabel; // @offset $380
    EditGRStateTargetObjectPlayerName: TEdit; // @offset $384
    LabelGRStateTargetObjectGroupName: TLabel; // @offset $388
    EditGRStateTargetObjectGroupName: TEdit; // @offset $38C
    LabelGRStateTargetObjectCustomName: TLabel; // @offset $390
    EditGRStateTargetObjectCustomName: TEdit; // @offset $394
    MemoSMVariables: TMemo; // @offset $398
    LabelSMVariables: TLabel; // @offset $39C
    LabelGRStateTargetPosition: TLabel; // @offset $3A0
    EditGRStateTargetPosition: TEdit; // @offset $3A4
    ButtonGRStateTargetPosition: TButton; // @offset $3A8
    ButtonOpen: TButton; // @offset $3AC
    ButtonSave: TButton; // @offset $3B0
    ButtonMerge: TButton; // @offset $3B4
    OpenDialog: TOpenDialog; // @offset $3B8
    SaveDialog: TSaveDialog; // @offset $3BC
    ButtonAddAction: TButton; // @offset $3C0
    CheckBoxCanPlayImmediately: TCheckBox; // @offset $3C4
    procedure ListBoxActionsClick(Sender: TObject); // @addr $71BD50
    procedure ButtonAddActionCameraClick(Sender: TObject); // @addr $71C3E4
    procedure ButtonAddActionCameraTrackClick(Sender: TObject); // @addr $71C408
    procedure ButtonAddActionGroupClick(Sender: TObject); // @addr $71C42C
    procedure ButtonInsertActionCameraClick(Sender: TObject); // @addr $71C450
    procedure ButtonInsertActionCameraTrackClick(Sender: TObject); // @addr $71C488
    procedure ButtonInsertActionGroupClick(Sender: TObject); // @addr $71C4C0
    procedure ButtonRemoveActionClick(Sender: TObject); // @addr $71C4F8
    procedure ButtonClearActionsClick(Sender: TObject); // @addr $71C52C
    procedure ButtonOffsetDeltaTimeClick(Sender: TObject); // @addr $71C548
    procedure EditDeltaTimeChange(Sender: TObject); // @addr $71C618
    procedure EditScenarioStateNameChange(Sender: TObject); // @addr $71C690
    procedure EditCameraNameChange(Sender: TObject); // @addr $71C6FC
    procedure EditCameraTrackNameChange(Sender: TObject); // @addr $71C774
    procedure EditGroupNameChange(Sender: TObject); // @addr $71C7EC
    procedure EditPlayerNameChange(Sender: TObject); // @addr $71C864
    procedure EditSMStateNameChange(Sender: TObject); // @addr $71C8DC
    procedure MemoSMVariablesChange(Sender: TObject); // @addr $71C954
    procedure EditGRStateTargetObjectPlayerNameChange(Sender: TObject); // @addr $71C9CC
    procedure EditGRStateTargetObjectGroupNameChange(Sender: TObject); // @addr $71CA44
    procedure EditGRStateTargetObjectCustomNameChange(Sender: TObject); // @addr $71CABC
    procedure ButtonGRStateTargetPositionClick(Sender: TObject); // @addr $71CB34
    procedure CheckBoxGREnabledClick(Sender: TObject); // @addr $71CC40
    procedure ButtonOpenClick(Sender: TObject); // @addr $71CC7C
    procedure ButtonMergeClick(Sender: TObject); // @addr $71CCF8
    procedure ButtonSaveClick(Sender: TObject); // @addr $71CD74
    procedure ButtonAddActionClick(Sender: TObject); // @addr $71CDE0
    procedure CheckBoxCanPlayImmediatelyClick(Sender: TObject); // @addr $71CE04
  private
    FScenario: TXScenario; // @offset $3C8
  public
    procedure EnableControls; // @addr $71B0F4
    procedure DisableControls; // @addr $71B324
    procedure RefreshActions; // @addr $71B554
    procedure RefreshSelectedAction; // @addr $71B920
    procedure SetScenario(Value: TXScenario); // @addr $71BBF0
    function SelectedAction: TXAction; // @addr $71BC18
    procedure SelectAction(Value: TXAction); // @addr $71BC7C
    function IsGroup: Boolean; // @addr $71BCB8
    function IsCamera: Boolean; // @addr $71BCE0
    function GetIsAction: Boolean; // @addr $71BD08
    function IsCameraTrack: Boolean; // @addr $71BD28
  published
    property Scenario: TXScenario read FScenario write SetScenario;
    property Action: TXAction read SelectedAction write SelectAction;
    property IsGroupAction: Boolean read IsGroup;
    property IsCameraAction: Boolean read IsCamera;
    property IsCameraTrackAction: Boolean read IsCameraTrack;
    property IsAction: Boolean read GetIsAction;
  end;

function FormScenario: TFormScenario; // @addr $71B0D0

var
  vFormScenario: TFormScenario; // @addr $A3A180

implementation

uses SysUtils, frmTools, FVectorEditor;

{$R *.dfm}

function FormScenario: TFormScenario;
begin
  if vFormScenario = nil then vFormScenario := TFormScenario.Create(nil);
  Result := vFormScenario;
end;

procedure TFormScenario.EnableControls;
begin
  ListBoxActions.Clear;
  ListBoxActions.Enabled := True;
  ButtonAddActionCamera.Enabled := True;
  ButtonRemoveAction.Enabled := False;
  ButtonAddActionCameraTrack.Enabled := True;
  ButtonAddActionGroup.Enabled := True;
  ButtonInsertActionCameraTrack.Enabled := False;
  ButtonInsertActionGroup.Enabled := False;
  ButtonInsertActionCamera.Enabled := False;
  ButtonClearActions.Enabled := True;
  EditOffsetFrom.Text := '0';
  EditOffsetFrom.Enabled := True;
  EditOffsetTo.Text := '0';
  EditOffsetTo.Enabled := True;
  EditOffsetDeltaTime.Text := '0';
  EditOffsetDeltaTime.Enabled := True;
  ButtonOffsetDeltaTime.Enabled := True;
  EditDeltaTime.Text := '0';
  EditDeltaTime.Enabled := False;
  EditScenarioStateName.Text := '';
  EditScenarioStateName.Enabled := False;
  TXFrmTools.SetValue(CheckBoxCanPlayImmediately, False);
  CheckBoxCanPlayImmediately.Enabled := False;
  GroupBoxCamera.Enabled := False;
  EditCameraName.Text := '';
  GroupBoxCameraTrack.Enabled := False;
  EditCameraTrackName.Text := '';
  GroupBoxGroup.Enabled := False;
  EditGroupName.Text := '';
  EditPlayerName.Text := '';
  EditSMStateName.Text := '';
  CheckBoxGREnabled.Checked := False;
  EditGRStateTargetObjectPlayerName.Text := '';
  EditGRStateTargetObjectGroupName.Text := '';
  EditGRStateTargetObjectCustomName.Text := '';
  MemoSMVariables.Text := '';
  EditGRStateTargetPosition.Text := '';
  ButtonOpen.Enabled := True;
  ButtonSave.Enabled := True;
  ButtonMerge.Enabled := True;
end;

procedure TFormScenario.DisableControls;
begin
  ListBoxActions.Clear;
  ListBoxActions.Enabled := False;
  ButtonAddActionCamera.Enabled := False;
  ButtonRemoveAction.Enabled := False;
  ButtonAddActionCameraTrack.Enabled := False;
  ButtonAddActionGroup.Enabled := False;
  ButtonInsertActionCameraTrack.Enabled := False;
  ButtonInsertActionGroup.Enabled := False;
  ButtonInsertActionCamera.Enabled := False;
  ButtonClearActions.Enabled := False;
  EditOffsetFrom.Text := '0';
  EditOffsetFrom.Enabled := False;
  EditOffsetTo.Text := '0';
  EditOffsetTo.Enabled := False;
  EditOffsetDeltaTime.Text := '0';
  EditOffsetDeltaTime.Enabled := False;
  ButtonOffsetDeltaTime.Enabled := False;
  EditDeltaTime.Text := '0';
  EditDeltaTime.Enabled := False;
  EditScenarioStateName.Text := '';
  EditScenarioStateName.Enabled := False;
  GroupBoxCamera.Enabled := False;
  EditCameraName.Text := '';
  TXFrmTools.SetValue(CheckBoxCanPlayImmediately, False);
  CheckBoxCanPlayImmediately.Enabled := False;
  GroupBoxCameraTrack.Enabled := False;
  EditCameraTrackName.Text := '';
  GroupBoxGroup.Enabled := False;
  EditGroupName.Text := '';
  EditPlayerName.Text := '';
  EditSMStateName.Text := '';
  CheckBoxGREnabled.Checked := False;
  EditGRStateTargetObjectPlayerName.Text := '';
  EditGRStateTargetObjectGroupName.Text := '';
  EditGRStateTargetObjectCustomName.Text := '';
  MemoSMVariables.Text := '';
  EditGRStateTargetPosition.Text := '';
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  ButtonMerge.Enabled := False;
end;

procedure TFormScenario.RefreshActions;
var
  I: Integer;
begin
  if FScenario <> nil then
  begin
    SelectAction(nil);
    EnableControls;
    for I := 0 to FScenario.CountActions - 1 do
    begin
      if FScenario.GetAction(I) is TXActionCamera then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s',
          [FScenario.GetAction(I).DeltaTime, 'Camera',
           TXActionCamera(FScenario.GetAction(I)).CameraName,
           FScenario.GetAction(I).ScenarioStateName]))
      else if FScenario.GetAction(I) is TXActionCameraTrack then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s',
          [FScenario.GetAction(I).DeltaTime, 'CameraTrack',
           TXActionCameraTrack(FScenario.GetAction(I)).CameraTrackName,
           FScenario.GetAction(I).ScenarioStateName]))
      else if FScenario.GetAction(I) is TXActionGroup then
        ListBoxActions.Items.Add(Format('%.2f;%s;%s;%s;%s;%s',
          [FScenario.GetAction(I).DeltaTime, 'Group',
           TXActionGroup(FScenario.GetAction(I)).GroupName,
           TXActionGroup(FScenario.GetAction(I)).PlayerName,
           TXActionGroup(FScenario.GetAction(I)).SMStateName,
           FScenario.GetAction(I).ScenarioStateName]))
      else
        ListBoxActions.Items.Add(Format('%.2f;%s;%s',
          [FScenario.GetAction(I).DeltaTime, 'Action',
           FScenario.GetAction(I).ScenarioStateName]));
    end;
  end
  else DisableControls;
end;

procedure TFormScenario.RefreshSelectedAction;
var
  S: AnsiString;
begin
  if SelectedAction <> nil then
  begin
    if SelectedAction is TXActionCamera then
      S := Format('%.2f;%s;%s;%s',
        [SelectedAction.DeltaTime, 'Camera',
         TXActionCamera(SelectedAction).CameraName,
         SelectedAction.ScenarioStateName])
    else if SelectedAction is TXActionCameraTrack then
      S := Format('%.2f;%s;%s;%s',
        [SelectedAction.DeltaTime, 'CameraTrack',
         TXActionCameraTrack(SelectedAction).CameraTrackName,
         SelectedAction.ScenarioStateName])
    else if SelectedAction is TXActionGroup then
      S := Format('%.2f;%s;%s;%s;%s;%s',
        [SelectedAction.DeltaTime, 'Group',
         TXActionGroup(SelectedAction).GroupName,
         TXActionGroup(SelectedAction).PlayerName,
         TXActionGroup(SelectedAction).SMStateName,
         SelectedAction.ScenarioStateName])
    else
      S := Format('%.2f;%s;%s',
        [SelectedAction.DeltaTime, 'Action',
         SelectedAction.ScenarioStateName]);
    ListBoxActions.Items[ListBoxActions.ItemIndex] := S;
  end;
end;

procedure TFormScenario.SetScenario(Value: TXScenario);
begin
  FScenario := Value;
  if FScenario <> nil then
  begin
    EnableControls;
    RefreshActions;
  end
  else DisableControls;
end;

function TFormScenario.SelectedAction: TXAction;
begin
  if (FScenario <> nil) and (ListBoxActions.ItemIndex >= 0) and
    (ListBoxActions.ItemIndex < FScenario.CountActions) then
    Result := FScenario.GetAction(ListBoxActions.ItemIndex)
  else Result := nil;
end;

procedure TFormScenario.SelectAction(Value: TXAction);
var
  I: Integer;
begin
  if FScenario <> nil then
  begin
    I := FScenario.IndexOf(Value);
    if I >= 0 then
    begin
      ListBoxActions.ItemIndex := I;
      ListBoxActionsClick(Self);
    end
    else EnableControls;
  end;
end;

function TFormScenario.IsGroup: Boolean;
begin
  if SelectedAction <> nil then Result := SelectedAction is TXActionGroup
  else Result := False;
end;

function TFormScenario.IsCamera: Boolean;
begin
  if SelectedAction <> nil then Result := SelectedAction is TXActionCamera
  else Result := False;
end;

function TFormScenario.GetIsAction: Boolean;
begin
  if SelectedAction <> nil then Result := SelectedAction <> nil
  else Result := False;
end;

function TFormScenario.IsCameraTrack: Boolean;
begin
  if SelectedAction <> nil then Result := SelectedAction is TXActionCameraTrack
  else Result := False;
end;

procedure TFormScenario.ListBoxActionsClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    ButtonRemoveAction.Enabled := True;
    ButtonInsertActionCameraTrack.Enabled := True;
    ButtonInsertActionGroup.Enabled := True;
    ButtonInsertActionCamera.Enabled := True;
    EditDeltaTime.Enabled := True;
    EditDeltaTime.OnChange := nil;
    EditDeltaTime.Text := FloatToStr(SelectedAction.DeltaTime);
    EditDeltaTime.OnChange := EditDeltaTimeChange;
    EditScenarioStateName.Enabled := True;
    EditScenarioStateName.OnChange := nil;
    EditScenarioStateName.Text := SelectedAction.ScenarioStateName;
    EditScenarioStateName.OnChange := EditScenarioStateNameChange;
    TXFrmTools.SetValue(CheckBoxCanPlayImmediately, SelectedAction.CanPlayImmediately);
    CheckBoxCanPlayImmediately.Enabled := True;

    GroupBoxCamera.Enabled := False;
    EditCameraName.OnChange := nil;
    EditCameraName.Text := '';
    EditCameraName.OnChange := EditCameraNameChange;
    GroupBoxCameraTrack.Enabled := False;
    EditCameraTrackName.OnChange := nil;
    EditCameraTrackName.Text := '';
    EditCameraTrackName.OnChange := EditCameraTrackNameChange;
    GroupBoxGroup.Enabled := False;
    EditGroupName.OnChange := nil;
    EditPlayerName.OnChange := nil;
    EditSMStateName.OnChange := nil;
    CheckBoxGREnabled.OnClick := nil;
    EditGRStateTargetObjectPlayerName.OnChange := nil;
    EditGRStateTargetObjectGroupName.OnChange := nil;
    EditGRStateTargetObjectCustomName.OnChange := nil;
    MemoSMVariables.OnChange := nil;
    EditGroupName.Text := '';
    EditPlayerName.Text := '';
    EditSMStateName.Text := '';
    CheckBoxGREnabled.Checked := False;
    EditGRStateTargetObjectPlayerName.Text := '';
    EditGRStateTargetObjectGroupName.Text := '';
    EditGRStateTargetObjectCustomName.Text := '';
    MemoSMVariables.Text := '';
    EditGRStateTargetPosition.Text := '';
    EditGroupName.OnChange := EditGroupNameChange;
    EditPlayerName.OnChange := EditPlayerNameChange;
    EditSMStateName.OnChange := EditSMStateNameChange;
    CheckBoxGREnabled.OnClick := CheckBoxGREnabledClick;
    EditGRStateTargetObjectPlayerName.OnChange := EditGRStateTargetObjectPlayerNameChange;
    EditGRStateTargetObjectGroupName.OnChange := EditGRStateTargetObjectGroupNameChange;
    EditGRStateTargetObjectCustomName.OnChange := EditGRStateTargetObjectCustomNameChange;
    MemoSMVariables.OnChange := MemoSMVariablesChange;

    if IsCamera then
    begin
      GroupBoxCamera.Enabled := True;
      EditCameraName.OnChange := nil;
      EditCameraName.Text := TXActionCamera(SelectedAction).CameraName;
      EditCameraName.OnChange := EditCameraNameChange;
    end
    else if IsCameraTrack then
    begin
      GroupBoxCameraTrack.Enabled := True;
      EditCameraTrackName.OnChange := nil;
      EditCameraTrackName.Text := TXActionCameraTrack(SelectedAction).CameraTrackName;
      EditCameraTrackName.OnChange := EditCameraTrackNameChange;
    end
    else if IsGroup then
    begin
      GroupBoxGroup.Enabled := True;
      EditGroupName.OnChange := nil;
      EditPlayerName.OnChange := nil;
      EditSMStateName.OnChange := nil;
      CheckBoxGREnabled.OnClick := nil;
      EditGRStateTargetObjectPlayerName.OnChange := nil;
      EditGRStateTargetObjectGroupName.OnChange := nil;
      EditGRStateTargetObjectCustomName.OnChange := nil;
      MemoSMVariables.OnChange := nil;
      EditGroupName.Text := TXActionGroup(SelectedAction).GroupName;
      EditPlayerName.Text := TXActionGroup(SelectedAction).PlayerName;
      EditSMStateName.Text := TXActionGroup(SelectedAction).SMStateName;
      CheckBoxGREnabled.Checked := TXActionGroup(SelectedAction).GREnabled;
      EditGRStateTargetObjectPlayerName.Text := TXActionGroup(SelectedAction).GRStateTargetObjectPlayerName;
      EditGRStateTargetObjectGroupName.Text := TXActionGroup(SelectedAction).GRStateTargetObjectGroupName;
      EditGRStateTargetObjectCustomName.Text := TXActionGroup(SelectedAction).GRStateTargetObjectCustomName;
      MemoSMVariables.Text := TXActionGroup(SelectedAction).SMVariables.Text;
      EditGRStateTargetPosition.Text := TXActionGroup(SelectedAction).GRStateTargetPosition.AsString;
      EditGroupName.OnChange := EditGroupNameChange;
      EditPlayerName.OnChange := EditPlayerNameChange;
      EditSMStateName.OnChange := EditSMStateNameChange;
      CheckBoxGREnabled.OnClick := CheckBoxGREnabledClick;
      EditGRStateTargetObjectPlayerName.OnChange := EditGRStateTargetObjectPlayerNameChange;
      EditGRStateTargetObjectGroupName.OnChange := EditGRStateTargetObjectGroupNameChange;
      EditGRStateTargetObjectCustomName.OnChange := EditGRStateTargetObjectCustomNameChange;
      MemoSMVariables.OnChange := MemoSMVariablesChange;
    end;
  end;
end;

procedure TFormScenario.ButtonAddActionCameraClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionCamera);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonAddActionCameraTrackClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionCameraTrack);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonAddActionGroupClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXActionGroup);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonInsertActionCameraClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionCamera);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonInsertActionCameraTrackClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionCameraTrack);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonInsertActionGroupClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    FScenario.InsertAction(ListBoxActions.ItemIndex, TXActionGroup);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonRemoveActionClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    FScenario.DeleteAction(ListBoxActions.ItemIndex);
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonClearActionsClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.ClearActions;
    RefreshActions;
  end;
end;

procedure TFormScenario.ButtonOffsetDeltaTimeClick(Sender: TObject);
var
  First, Last: Integer;
  Offset: Double;
begin
  if FScenario <> nil then
  begin
    First := StrToIntDef(EditOffsetFrom.Text, 0);
    Last := StrToIntDef(EditOffsetTo.Text, FScenario.CountActions - 1);
    Offset := StrToFloatDef(EditOffsetDeltaTime.Text, 0);
    FScenario.DoOffsetDeltaTime(Offset, First, Last);
    RefreshActions;
  end;
end;

procedure TFormScenario.EditDeltaTimeChange(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    SelectedAction.DeltaTime := StrToFloatDef(EditDeltaTime.Text, 0);
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditScenarioStateNameChange(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    SelectedAction.ScenarioStateName := EditScenarioStateName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditCameraNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionCamera then
  begin
    TXActionCamera(SelectedAction).CameraName := EditCameraName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditCameraTrackNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionCameraTrack then
  begin
    TXActionCameraTrack(SelectedAction).CameraTrackName := EditCameraTrackName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditGroupNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).GroupName := EditGroupName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditPlayerNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).PlayerName := EditPlayerName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditSMStateNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).SMStateName := EditSMStateName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.MemoSMVariablesChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).SMVariables.Text := MemoSMVariables.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectPlayerNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).GRStateTargetObjectPlayerName := EditGRStateTargetObjectPlayerName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectGroupNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).GRStateTargetObjectGroupName := EditGRStateTargetObjectGroupName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.EditGRStateTargetObjectCustomNameChange(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).GRStateTargetObjectCustomName := EditGRStateTargetObjectCustomName.Text;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.ButtonGRStateTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if SelectedAction is TXActionGroup then
  begin
    X := TXActionGroup(SelectedAction).GRStateTargetPosition.X;
    Y := TXActionGroup(SelectedAction).GRStateTargetPosition.Y;
    Z := TXActionGroup(SelectedAction).GRStateTargetPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TXActionGroup(SelectedAction).GRStateTargetPosition.X := X;
      TXActionGroup(SelectedAction).GRStateTargetPosition.Y := Y;
      TXActionGroup(SelectedAction).GRStateTargetPosition.Z := Z;
      EditGRStateTargetPosition.Text := TXActionGroup(SelectedAction).GRStateTargetPosition.AsString;
      RefreshSelectedAction;
    end;
  end;
end;

procedure TFormScenario.CheckBoxGREnabledClick(Sender: TObject);
begin
  if SelectedAction is TXActionGroup then
  begin
    TXActionGroup(SelectedAction).GREnabled := CheckBoxGREnabled.Checked;
    RefreshSelectedAction;
  end;
end;

procedure TFormScenario.ButtonOpenClick(Sender: TObject);
begin
  if (FScenario <> nil) and OpenDialog.Execute then
  begin
    FScenario.LoadFromTextFile(OpenDialog.FileName, False);
    SetScenario(FScenario);
  end;
end;

procedure TFormScenario.ButtonMergeClick(Sender: TObject);
begin
  if (FScenario <> nil) and OpenDialog.Execute then
  begin
    FScenario.LoadFromTextFile(OpenDialog.FileName, True);
    SetScenario(FScenario);
  end;
end;

procedure TFormScenario.ButtonSaveClick(Sender: TObject);
begin
  if (FScenario <> nil) and SaveDialog.Execute then
    FScenario.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormScenario.ButtonAddActionClick(Sender: TObject);
begin
  if FScenario <> nil then
  begin
    FScenario.AddAction(TXAction);
    RefreshActions;
  end;
end;

procedure TFormScenario.CheckBoxCanPlayImmediatelyClick(Sender: TObject);
begin
  if SelectedAction <> nil then
  begin
    SelectedAction.CanPlayImmediately := CheckBoxCanPlayImmediately.Checked;
    RefreshSelectedAction;
  end;
end;

end.
