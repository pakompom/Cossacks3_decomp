unit frmScenarios;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, Buttons, ComCtrls, XScenario;

type
  TFormScenarios = class(TForm) // @size $348
  published
    LabelScenarioList: TLabel; // @offset $2F8
    ListBoxScenarioList: TListBox; // @offset $2FC
    ButtonAdd: TButton; // @offset $300
    ButtonRemove: TButton; // @offset $304
    ButtonEdit: TButton; // @offset $308
    LabelCurrentScenario: TLabel; // @offset $30C
    ButtonStateMachine: TButton; // @offset $310
    ButtonLoad: TButton; // @offset $314
    ButtonSave: TButton; // @offset $318
    ComboBoxCurrentScenario: TComboBox; // @offset $31C
    ProgressBar: TProgressBar; // @offset $320
    ButtonPlay: TButton; // @offset $324
    ButtonStop: TButton; // @offset $328
    ButtonPause: TButton; // @offset $32C
    ButtonRecord: TButton; // @offset $330
    SpeedButtonStayOnTop: TSpeedButton; // @offset $334
    OpenDialog: TOpenDialog; // @offset $338
    SaveDialog: TSaveDialog; // @offset $33C
    ButtonMerge: TButton; // @offset $340
    procedure ListBoxScenarioListClick(Sender: TObject); // @addr $71DA18
    procedure ComboBoxCurrentScenarioChange(Sender: TObject); // @addr $71DA60
    procedure ButtonPlayClick(Sender: TObject); // @addr $71DABC
    procedure ButtonStopClick(Sender: TObject); // @addr $71DB28
    procedure ButtonPauseClick(Sender: TObject); // @addr $71DBC8
    procedure ButtonRecordClick(Sender: TObject); // @addr $71DC60
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $71DCCC
    procedure FormHide(Sender: TObject); // @addr $71DCEC
    procedure FormShow(Sender: TObject); // @addr $71DD08
    procedure ButtonStateMachineClick(Sender: TObject); // @addr $71DD28
    procedure ButtonLoadClick(Sender: TObject); // @addr $71DD78
    procedure ButtonSaveClick(Sender: TObject); // @addr $71DDF4
    procedure ButtonMergeClick(Sender: TObject); // @addr $71DE60
    procedure ButtonAddClick(Sender: TObject); // @addr $71DEDC
    procedure ButtonRemoveClick(Sender: TObject); // @addr $71DFE0
    procedure ButtonEditClick(Sender: TObject); // @addr $71E04C
  private
    FScenarios: TXScenarioList; // @offset $344
  public
    procedure SetScenarios(Value: TXScenarioList); // @addr $71D3E4
    function SelectedScenario: TXScenario; // @addr $71D454
    function ComboScenario: TXScenario; // @addr $71D4B8
    procedure RecordingAction(Sender: TObject); // @addr $71D520
    procedure PlayingAction(Sender: TObject); // @addr $71D580
    procedure EnableControls; // @addr $71D5CC
    procedure DisableControls; // @addr $71D62C
    procedure RefreshList; // @addr $71D68C
    procedure RefreshCombo; // @addr $71D704
    procedure DisablePlayback; // @addr $71D7E4
    procedure RefreshPlayback; // @addr $71D820
    procedure Playing; // @addr $71D880
    procedure Stopped; // @addr $71D8D0
    procedure Paused; // @addr $71D920
    procedure Recording; // @addr $71D954
    procedure RefreshProgress; // @addr $71D9A4
  published
    property ScenarioList: TXScenarioList read FScenarios write SetScenarios;
    property CurrentScenarioListBox: TXScenario read SelectedScenario;
    property CurrentScenarioComboBox: TXScenario read ComboScenario;
  end;

procedure ReleaseFormScenarios; // @addr $71D3C8
function FormScenarios: TFormScenarios; // @addr $71D3A4

var
  vFormScenarios: TFormScenarios; // @addr $A3A188

implementation

uses SysUtils, frmScenario, frmAIXEditor;

{$R *.dfm}

function FormScenarios: TFormScenarios;
begin
  if vFormScenarios = nil then vFormScenarios := TFormScenarios.Create(nil);
  Result := vFormScenarios;
end;

procedure ReleaseFormScenarios;
begin
  if vFormScenarios <> nil then
  begin
    vFormScenarios.Free;
    vFormScenarios := nil;
  end;
end;

procedure TFormScenarios.SetScenarios(Value: TXScenarioList);
begin
  FScenarios := Value;
  if FScenarios <> nil then
  begin
    EnableControls;
    RefreshList;
    RefreshCombo;
    FScenarios.OnCurrentScenarioPlayingActionEvent := PlayingAction;
    FScenarios.OnCurrentScenarioRecordingActionEvent := RecordingAction;
  end
  else
  begin
    DisableControls;
    RefreshList;
    RefreshCombo;
    FScenarios.OnCurrentScenarioPlayingActionEvent := nil;
    FScenarios.OnCurrentScenarioRecordingActionEvent := nil;
  end;
end;

function TFormScenarios.SelectedScenario: TXScenario;
begin
  Result := nil;
  if (FScenarios <> nil) and (ListBoxScenarioList.ItemIndex >= 0) and
    (ListBoxScenarioList.ItemIndex < FScenarios.CountScenarios) then
    Result := FScenarios.GetScenario(ListBoxScenarioList.ItemIndex);
end;

function TFormScenarios.ComboScenario: TXScenario;
begin
  Result := nil;
  if (FScenarios <> nil) and (ComboBoxCurrentScenario.ItemIndex > 0) and
    (ComboBoxCurrentScenario.ItemIndex <= FScenarios.CountScenarios) then
    Result := FScenarios.GetScenario(ComboBoxCurrentScenario.ItemIndex - 1);
end;

procedure TFormScenarios.RecordingAction(Sender: TObject);
begin
  ProgressBar.Max := TXScenario(Sender).CountActions;
  if ProgressBar.Position < ProgressBar.Max then
    ProgressBar.Position := ProgressBar.Position + 1
  else ProgressBar.Position := 0;
end;

procedure TFormScenarios.PlayingAction(Sender: TObject);
begin
  if ProgressBar.Max < TXScenario(Sender).PlayingActionIndex then
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := TXScenario(Sender).CountActions;
  end;
  ProgressBar.Position := TXScenario(Sender).PlayingActionIndex;
end;

procedure TFormScenarios.EnableControls;
begin
  ButtonAdd.Enabled := True;
  ButtonRemove.Enabled := False;
  ButtonEdit.Enabled := False;
  ButtonStateMachine.Enabled := True;
  ButtonLoad.Enabled := True;
  ButtonMerge.Enabled := True;
  ButtonSave.Enabled := True;
end;

procedure TFormScenarios.DisableControls;
begin
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonEdit.Enabled := False;
  ButtonStateMachine.Enabled := False;
  ButtonLoad.Enabled := False;
  ButtonMerge.Enabled := False;
  ButtonSave.Enabled := False;
end;

procedure TFormScenarios.RefreshList;
var
  I: Integer;
begin
  ListBoxScenarioList.Clear;
  if FScenarios <> nil then
  begin
    ListBoxScenarioList.Enabled := True;
    for I := 0 to FScenarios.CountScenarios - 1 do
      ListBoxScenarioList.Items.Add(FScenarios.GetScenario(I).ScenarioName);
  end
  else ListBoxScenarioList.Enabled := False;
end;

procedure TFormScenarios.RefreshCombo;
var
  I: Integer;
begin
  ComboBoxCurrentScenario.Clear;
  if FScenarios <> nil then
  begin
    ComboBoxCurrentScenario.Enabled := True;
    ComboBoxCurrentScenario.Items.Add('');
    for I := 0 to FScenarios.CountScenarios - 1 do
      ComboBoxCurrentScenario.Items.Add(FScenarios.GetScenario(I).ScenarioName);
    ComboBoxCurrentScenario.ItemIndex := 0;
    if FScenarios.CurrentScenario <> nil then
      ComboBoxCurrentScenario.ItemIndex := FScenarios.CurrentScenarioIndex + 1;
  end
  else
  begin
    ComboBoxCurrentScenario.Enabled := False;
    ComboBoxCurrentScenario.ItemIndex := 0;
  end;
  RefreshPlayback;
end;

procedure TFormScenarios.DisablePlayback;
begin
  ButtonPlay.Enabled := False;
  ButtonStop.Enabled := False;
  ButtonPause.Enabled := False;
  ButtonRecord.Enabled := False;
end;

procedure TFormScenarios.RefreshPlayback;
begin
  if ComboScenario <> nil then
  begin
    if ComboScenario.ScenarioProgressMode = spmNone then Stopped
    else if ComboScenario.ScenarioProgressMode = spmPlaying then Playing
    else if ComboScenario.ScenarioProgressMode = spmRecording then Recording;
  end
  else DisablePlayback;
  RefreshProgress;
end;

procedure TFormScenarios.Playing;
begin
  if ComboScenario <> nil then
  begin
    ButtonPlay.Enabled := False;
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := True;
    ButtonRecord.Enabled := False;
  end
  else DisablePlayback;
end;

procedure TFormScenarios.Stopped;
begin
  if ComboScenario <> nil then
  begin
    ButtonPlay.Enabled := True;
    ButtonStop.Enabled := False;
    ButtonPause.Enabled := False;
    ButtonRecord.Enabled := True;
  end
  else DisablePlayback;
end;

procedure TFormScenarios.Paused;
begin
  if ComboScenario <> nil then
  begin
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := False;
  end
  else DisablePlayback;
end;

procedure TFormScenarios.Recording;
begin
  if ComboScenario <> nil then
  begin
    ButtonPlay.Enabled := False;
    ButtonStop.Enabled := True;
    ButtonPause.Enabled := True;
    ButtonRecord.Enabled := False;
  end
  else DisablePlayback;
end;

procedure TFormScenarios.RefreshProgress;
begin
  if ComboScenario <> nil then
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := ComboScenario.CountActions;
    ProgressBar.Position := ComboScenario.PlayingActionIndex;
  end
  else
  begin
    ProgressBar.Min := 0;
    ProgressBar.Max := 0;
    ProgressBar.Position := 0;
  end;
end;

procedure TFormScenarios.ListBoxScenarioListClick(Sender: TObject);
begin
  if SelectedScenario <> nil then
  begin
    ButtonRemove.Enabled := True;
    ButtonEdit.Enabled := True;
  end
  else
  begin
    ButtonRemove.Enabled := False;
    ButtonEdit.Enabled := False;
  end;
end;

procedure TFormScenarios.ComboBoxCurrentScenarioChange(Sender: TObject);
begin
  if (ComboScenario <> nil) and (FScenarios.CurrentScenario <> ComboScenario) then
  begin
    FScenarios.CurrentScenario := ComboScenario;
    RefreshPlayback;
  end
  else if ComboScenario = nil then RefreshPlayback;
end;

procedure TFormScenarios.ButtonPlayClick(Sender: TObject);
begin
  if (ComboScenario <> nil) and (FScenarios.CurrentScenario = ComboScenario) then
  begin
    if not ButtonRecord.Enabled then FScenarios.CurrentScenario.ContinuePlayingScenario
    else FScenarios.CurrentScenario.BeginPlayingScenario;
    Playing;
  end;
  RefreshProgress;
end;

procedure TFormScenarios.ButtonStopClick(Sender: TObject);
begin
  if (ComboScenario <> nil) and (FScenarios.CurrentScenario = ComboScenario) then
  begin
    Stopped;
    if FScenarios.CurrentScenarioProgressMode = spmRecording then
      FScenarios.CurrentScenario.EndRecordingScenario
    else if FScenarios.CurrentScenarioProgressMode = spmPlaying then
      FScenarios.CurrentScenario.EndPlayingScenario
    else
    begin
      FScenarios.CurrentScenario.EndRecordingScenario;
      FScenarios.CurrentScenario.EndPlayingScenario;
    end;
  end;
  RefreshProgress;
end;

procedure TFormScenarios.ButtonPauseClick(Sender: TObject);
begin
  if (ComboScenario <> nil) and (FScenarios.CurrentScenario = ComboScenario) then
  begin
    Paused;
    // The editor checks recording mode in both branches.
    if FScenarios.CurrentScenarioProgressMode = spmRecording then
    begin
      FScenarios.CurrentScenario.ScenarioProgressMode := spmNone;
      ButtonRecord.Enabled := True;
    end
    else if FScenarios.CurrentScenarioProgressMode = spmRecording then
    begin
      FScenarios.CurrentScenario.ScenarioProgressMode := spmNone;
      ButtonPlay.Enabled := True;
    end;
  end;
  RefreshProgress;
end;

procedure TFormScenarios.ButtonRecordClick(Sender: TObject);
begin
  if (ComboScenario <> nil) and (FScenarios.CurrentScenario = ComboScenario) then
  begin
    if not ButtonPlay.Enabled then FScenarios.CurrentScenario.ContinueRecordingScenario
    else FScenarios.CurrentScenario.BeginRecordingScenario;
    Recording;
  end;
  RefreshProgress;
end;

procedure TFormScenarios.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

procedure TFormScenarios.FormHide(Sender: TObject);
begin
  if FScenarios <> nil then
  begin
    FScenarios.OnCurrentScenarioPlayingActionEvent := nil;
    FScenarios.OnCurrentScenarioRecordingActionEvent := nil;
  end;
end;

procedure TFormScenarios.FormShow(Sender: TObject);
begin
  if FScenarios <> nil then
  begin
    FScenarios.OnCurrentScenarioPlayingActionEvent := PlayingAction;
    FScenarios.OnCurrentScenarioRecordingActionEvent := RecordingAction;
  end;
end;

procedure TFormScenarios.ButtonStateMachineClick(Sender: TObject);
begin
  if FScenarios <> nil then
  begin
    AIXEditor.SetStateMachine(FScenarios.StateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
    AIXEditor.SetStateMachine(nil);
  end;
end;

procedure TFormScenarios.ButtonLoadClick(Sender: TObject);
begin
  if (FScenarios <> nil) and OpenDialog.Execute then
  begin
    FScenarios.LoadFromTextFile(OpenDialog.FileName, False);
    SetScenarios(FScenarios);
  end;
end;

procedure TFormScenarios.ButtonSaveClick(Sender: TObject);
begin
  if (FScenarios <> nil) and SaveDialog.Execute then
    FScenarios.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormScenarios.ButtonMergeClick(Sender: TObject);
begin
  if (FScenarios <> nil) and OpenDialog.Execute then
  begin
    FScenarios.LoadFromTextFile(OpenDialog.FileName, True);
    SetScenarios(FScenarios);
  end;
end;

procedure TFormScenarios.ButtonAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FScenarios <> nil then
  begin
    S := 'Scenario' + IntToStr(FScenarios.CountScenarios);
    if not InputQuery('Input Box', 'Prompt', S) then Exit;
    with FScenarios do AddScenario;
    FScenarios.GetScenario(FScenarios.CountScenarios - 1).ScenarioName := S;
    RefreshList;
    ListBoxScenarioListClick(Sender);
    RefreshCombo;
  end;
end;

procedure TFormScenarios.ButtonRemoveClick(Sender: TObject);
begin
  if SelectedScenario <> nil then
  begin
    FScenarios.RemoveScenario(SelectedScenario);
    ListBoxScenarioList.ItemIndex := -1;
    ComboBoxCurrentScenario.ItemIndex := FScenarios.CurrentScenarioIndex;
    RefreshList;
    ListBoxScenarioListClick(Sender);
    RefreshCombo;
  end;
end;

procedure TFormScenarios.ButtonEditClick(Sender: TObject);
begin
  if SelectedScenario <> nil then
  begin
    FormScenario.SetScenario(SelectedScenario);
    FormScenario.ShowModal;
  end;
end;

initialization
finalization
  ReleaseFormScenarios;
end.
