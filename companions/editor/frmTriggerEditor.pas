unit frmTriggerEditor;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XProject, XTrigger;

type
  TFormTriggerEditor = class(TForm) // @size $38C
  published
    LabelTrigger: TLabel; // @offset $2F8
    ListBoxTrigger: TListBox; // @offset $2FC
    ButtonTriggerAdd: TButton; // @offset $300
    ButtonTriggerRemove: TButton; // @offset $304
    LabelTriggerEvents: TLabel; // @offset $308
    ListBoxTriggerEvents: TListBox; // @offset $30C
    ButtonAddTriggerEvent: TButton; // @offset $310
    ButtonRemoveTriggerEvent: TButton; // @offset $314
    CheckBoxEnabled: TCheckBox; // @offset $318
    CheckBoxFreeEventOnEnd: TCheckBox; // @offset $31C
    ButtonStateMachine: TButton; // @offset $320
    LabelTriggerName: TLabel; // @offset $324
    EditTriggerName: TEdit; // @offset $328
    LabelTriggerDescription: TLabel; // @offset $32C
    MemoTriggerDescription: TMemo; // @offset $330
    LabelEventStartTime: TLabel; // @offset $334
    EditEventStartTime: TEdit; // @offset $338
    LabelEventEndTime: TLabel; // @offset $33C
    LabelEventName: TLabel; // @offset $340
    EditEventName: TEdit; // @offset $344
    EditEventEndTime: TEdit; // @offset $348
    LabelEventPeriod: TLabel; // @offset $34C
    EditEventPeriod: TEdit; // @offset $350
    LabelEventType: TLabel; // @offset $354
    ComboBoxEventType: TComboBox; // @offset $358
    LabelEventMode: TLabel; // @offset $35C
    ComboBoxEventMode: TComboBox; // @offset $360
    LabelOnEventState: TLabel; // @offset $364
    EditEventOnEventState: TEdit; // @offset $368
    CheckBoxEventEnabled: TCheckBox; // @offset $36C
    OpenDialog: TOpenDialog; // @offset $370
    SaveDialog: TSaveDialog; // @offset $374
    ButtonExportBin: TButton; // @offset $378
    ButtonImportBin: TButton; // @offset $37C
    ButtonExportText: TButton; // @offset $380
    ButtonImportText: TButton; // @offset $384
    procedure ListBoxTriggerClick(Sender: TObject); // @addr $6D8554
    procedure ButtonTriggerAddClick(Sender: TObject); // @addr $6D877C
    procedure ButtonTriggerRemoveClick(Sender: TObject); // @addr $6D8868
    procedure ListBoxTriggerEventsClick(Sender: TObject); // @addr $6D889C
    procedure CheckBoxEnabledClick(Sender: TObject); // @addr $6D8A1C
    procedure CheckBoxFreeEventOnEndClick(Sender: TObject); // @addr $6D8A48
    procedure ButtonStateMachineClick(Sender: TObject); // @addr $6D8A74
    procedure EditTriggerNameChange(Sender: TObject); // @addr $6D8AC0
    procedure MemoTriggerDescriptionChange(Sender: TObject); // @addr $6D8B50
    procedure ButtonAddTriggerEventClick(Sender: TObject); // @addr $6D8BB4
    procedure ButtonRemoveTriggerEventClick(Sender: TObject); // @addr $6D8CB8
    procedure EditEventNameChange(Sender: TObject); // @addr $6D8CF4
    procedure EditEventStartTimeChange(Sender: TObject); // @addr $6D8D94
    procedure SpeedButtonEventStartTimeClick(Sender: TObject); // @addr $6D8E40
    procedure SpeedButtonEventEndTimeClick(Sender: TObject); // @addr $6D8EF0
    procedure CheckBoxEventEnabledClick(Sender: TObject); // @addr $6D8EF4
    procedure EditEventPeriodChange(Sender: TObject); // @addr $6D8F20
    procedure SpeedButtonEventPeriodClick(Sender: TObject); // @addr $6D8FCC
    procedure ComboBoxEventTypeChange(Sender: TObject); // @addr $6D8FD0
    procedure ComboBoxEventModeChange(Sender: TObject); // @addr $6D9060
    procedure EditEventOnEventStateChange(Sender: TObject); // @addr $6D90F0
    procedure EditEventEndTimeChange(Sender: TObject); // @addr $6D8E44
    procedure ButtonExportBinClick(Sender: TObject); // @addr $6D9154
    procedure ButtonImportBinClick(Sender: TObject); // @addr $6D91C4
    procedure ButtonExportTextClick(Sender: TObject); // @addr $6D9244
    procedure ButtonImportTextClick(Sender: TObject); // @addr $6D92B4
  private
    FProject: TXProject; // @offset $388
  public
    procedure DetachEvents; // @addr $6D8084
    procedure AttachEvents; // @addr $6D81A0
    function GetTriggerManager: TXTriggerManager; // @addr $6D82D8
    function GetSelectedTrigger: TXTrigger; // @addr $6D82F0
    function GetSelectedEvent: TXTriggerEvent; // @addr $6D8320
    procedure SetProject(Value: TXProject); // @addr $6D8354
  published
    property TriggerManager: TXTriggerManager read GetTriggerManager;
    property Project: TXProject read FProject write SetProject;
    property SelectedTrigger: TXTrigger read GetSelectedTrigger;
    property SelectedEvent: TXTriggerEvent read GetSelectedEvent;
  end;

procedure ReleaseFormTriggerEditor; // @addr $6D8068
function FormTriggerEditor: TFormTriggerEditor; // @addr $6D8044

var
  vFormTriggerEditor: TFormTriggerEditor; // @addr $A3A000

implementation

uses SysUtils, frmAIXEditor;

{$R *.dfm}

function FormTriggerEditor: TFormTriggerEditor;
begin
  if vFormTriggerEditor = nil then vFormTriggerEditor := TFormTriggerEditor.Create(nil);
  Result := vFormTriggerEditor;
end;

procedure ReleaseFormTriggerEditor;
begin
  if vFormTriggerEditor <> nil then
  begin
    vFormTriggerEditor.Free;
    vFormTriggerEditor := nil;
  end;
end;

procedure TFormTriggerEditor.DetachEvents;
begin
  ListBoxTrigger.OnClick := nil;
  ListBoxTriggerEvents.OnClick := nil;
  CheckBoxEnabled.OnClick := nil;
  CheckBoxFreeEventOnEnd.OnClick := nil;
  EditTriggerName.OnChange := nil;
  MemoTriggerDescription.OnChange := nil;
  EditEventName.OnChange := nil;
  EditEventStartTime.OnChange := nil;
  CheckBoxEventEnabled.OnClick := nil;
  EditEventPeriod.OnChange := nil;
  ComboBoxEventType.OnChange := nil;
  ComboBoxEventMode.OnChange := nil;
  EditEventOnEventState.OnChange := nil;
  EditEventEndTime.OnChange := nil;
end;

procedure TFormTriggerEditor.AttachEvents;
begin
  ListBoxTrigger.OnClick := ListBoxTriggerClick;
  ListBoxTriggerEvents.OnClick := ListBoxTriggerEventsClick;
  CheckBoxEnabled.OnClick := CheckBoxEnabledClick;
  CheckBoxFreeEventOnEnd.OnClick := CheckBoxFreeEventOnEndClick;
  EditTriggerName.OnChange := EditTriggerNameChange;
  MemoTriggerDescription.OnChange := MemoTriggerDescriptionChange;
  EditEventName.OnChange := EditEventNameChange;
  EditEventStartTime.OnChange := EditEventStartTimeChange;
  CheckBoxEventEnabled.OnClick := CheckBoxEventEnabledClick;
  EditEventPeriod.OnChange := EditEventPeriodChange;
  ComboBoxEventType.OnChange := ComboBoxEventTypeChange;
  ComboBoxEventMode.OnChange := ComboBoxEventModeChange;
  EditEventOnEventState.OnChange := EditEventOnEventStateChange;
  EditEventEndTime.OnChange := EditEventEndTimeChange;
end;

function TFormTriggerEditor.GetTriggerManager: TXTriggerManager;
begin
  if FProject <> nil then Result := FProject.TriggerManager else Result := nil;
end;

function TFormTriggerEditor.GetSelectedTrigger: TXTrigger;
begin
  if TriggerManager <> nil then Result := TriggerManager.GetTrigger(ListBoxTrigger.ItemIndex)
  else Result := nil;
end;

function TFormTriggerEditor.GetSelectedEvent: TXTriggerEvent;
begin
  if SelectedTrigger <> nil then Result := SelectedTrigger.TriggerEvents.GetItems(ListBoxTriggerEvents.ItemIndex)
  else Result := nil;
end;

procedure TFormTriggerEditor.SetProject(Value: TXProject);
var
  I: Integer;
begin
  DetachEvents;
  ListBoxTrigger.Clear;
  ListBoxTrigger.Enabled := False;
  ButtonTriggerAdd.Enabled := False;
  ButtonTriggerRemove.Enabled := False;
  ListBoxTriggerEvents.Clear;
  ListBoxTriggerEvents.Enabled := False;
  ButtonAddTriggerEvent.Enabled := False;
  ButtonRemoveTriggerEvent.Enabled := False;
  CheckBoxEnabled.Enabled := False;
  CheckBoxFreeEventOnEnd.Enabled := False;
  ButtonStateMachine.Enabled := False;
  EditTriggerName.Text := '';
  EditTriggerName.Enabled := False;
  MemoTriggerDescription.Text := '';
  MemoTriggerDescription.Enabled := False;
  EditEventStartTime.Text := '';
  EditEventStartTime.Enabled := False;
  EditEventName.Text := '';
  EditEventName.Enabled := False;
  EditEventEndTime.Text := '';
  EditEventEndTime.Enabled := False;
  EditEventPeriod.Text := '';
  EditEventPeriod.Enabled := False;
  ComboBoxEventType.Enabled := False;
  ComboBoxEventMode.Enabled := False;
  EditEventOnEventState.Text := '';
  EditEventOnEventState.Enabled := False;
  CheckBoxEventEnabled.Enabled := False;
  FProject := Value;
  if FProject <> nil then
  begin
    ListBoxTrigger.Enabled := True;
    ButtonTriggerAdd.Enabled := True;
    ButtonTriggerRemove.Enabled := True;
    for I := 0 to FProject.TriggerManager.Count - 1 do
      ListBoxTrigger.Items.Add(FProject.TriggerManager.GetTrigger(I).TriggerName);
  end;
  AttachEvents;
end;

procedure TFormTriggerEditor.ListBoxTriggerClick(Sender: TObject);
var
  I: Integer;
begin
  DetachEvents;
  if SelectedTrigger <> nil then
  begin
    ListBoxTriggerEvents.Clear;
    ListBoxTriggerEvents.Enabled := True;
    for I := 0 to SelectedTrigger.TriggerEvents.Count - 1 do
      ListBoxTriggerEvents.Items.Add(SelectedTrigger.TriggerEvents.GetItems(I).DisplayName);
    ButtonAddTriggerEvent.Enabled := True;
    ButtonRemoveTriggerEvent.Enabled := True;
    CheckBoxEnabled.Enabled := True;
    CheckBoxEnabled.Checked := SelectedTrigger.Enabled;
    CheckBoxFreeEventOnEnd.Enabled := True;
    CheckBoxFreeEventOnEnd.Checked := SelectedTrigger.FreeEventOnEnd;
    ButtonStateMachine.Enabled := True;
    EditTriggerName.Enabled := True;
    EditTriggerName.Text := SelectedTrigger.TriggerName;
    MemoTriggerDescription.Enabled := True;
    MemoTriggerDescription.Text := SelectedTrigger.TriggerDescription;
    EditEventStartTime.Text := '';
    EditEventStartTime.Enabled := False;
    EditEventName.Text := '';
    EditEventName.Enabled := False;
    EditEventEndTime.Text := '';
    EditEventEndTime.Enabled := False;
    EditEventPeriod.Text := '';
    EditEventPeriod.Enabled := False;
    ComboBoxEventType.Enabled := False;
    ComboBoxEventMode.Enabled := False;
    EditEventOnEventState.Text := '';
    EditEventOnEventState.Enabled := False;
    CheckBoxEventEnabled.Enabled := False;
  end;
  AttachEvents;
end;

procedure TFormTriggerEditor.ButtonTriggerAddClick(Sender: TObject);
var
  S: AnsiString;
  Trigger: TXTrigger;
begin
  if TriggerManager <> nil then
  begin
    S := Format('Trigger%d', [TriggerManager.Count]);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      Trigger := TriggerManager.Add;
      Trigger.TriggerName := S;
      ListBoxTrigger.Items.Add(Trigger.TriggerName);
    end;
  end;
end;

procedure TFormTriggerEditor.ButtonTriggerRemoveClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    TriggerManager.Remove(SelectedTrigger);
    SetProject(FProject);
  end;
end;

procedure TFormTriggerEditor.ListBoxTriggerEventsClick(Sender: TObject);
var
  Event: TXTriggerEvent;
begin
  DetachEvents;
  Event := SelectedEvent;
  if Event <> nil then
  begin
    EditEventStartTime.Enabled := True;
    EditEventStartTime.Text := FloatToStr(Event.StartTime);
    EditEventName.Enabled := True;
    EditEventName.Text := Event.Name;
    EditEventEndTime.Enabled := True;
    EditEventEndTime.Text := FloatToStr(Event.EndTime);
    EditEventPeriod.Enabled := True;
    EditEventPeriod.Text := FloatToStr(Event.Period);
    ComboBoxEventType.Enabled := True;
    ComboBoxEventType.ItemIndex := Ord(Event.EventType);
    ComboBoxEventMode.Enabled := True;
    ComboBoxEventMode.ItemIndex := Ord(Event.EventMode);
    EditEventOnEventState.Enabled := True;
    EditEventOnEventState.Text := Event.OnEventState;
    CheckBoxEventEnabled.Enabled := True;
    CheckBoxEventEnabled.Checked := Event.Enabled;
  end;
  AttachEvents;
end;

procedure TFormTriggerEditor.CheckBoxEnabledClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then SelectedTrigger.Enabled := CheckBoxEnabled.Checked;
end;

procedure TFormTriggerEditor.CheckBoxFreeEventOnEndClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then SelectedTrigger.FreeEventOnEnd := CheckBoxFreeEventOnEnd.Checked;
end;

procedure TFormTriggerEditor.ButtonStateMachineClick(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    SetAIXEditor(GetAIXEditorList(SelectedTrigger.StateMachine, nil));
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditor.Show;
  end;
end;

procedure TFormTriggerEditor.EditTriggerNameChange(Sender: TObject);
begin
  if SelectedTrigger <> nil then
  begin
    SelectedTrigger.TriggerName := EditTriggerName.Text;
    ListBoxTrigger.Items[ListBoxTrigger.ItemIndex] := SelectedTrigger.TriggerName;
  end;
end;

procedure TFormTriggerEditor.MemoTriggerDescriptionChange(Sender: TObject);
begin
  if SelectedTrigger <> nil then SelectedTrigger.TriggerDescription := MemoTriggerDescription.Text;
end;

procedure TFormTriggerEditor.ButtonAddTriggerEventClick(Sender: TObject);
var
  S: AnsiString;
  Event: TXTriggerEvent;
begin
  if SelectedTrigger <> nil then
  begin
    S := Format('Event%d', [SelectedTrigger.TriggerEvents.Count]);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      Event := SelectedTrigger.TriggerEvents.Add;
      Event.Name := S;
      ListBoxTriggerEvents.Items.Add(Event.DisplayName);
    end;
  end;
end;

procedure TFormTriggerEditor.ButtonRemoveTriggerEventClick(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedTrigger.TriggerEvents.Delete(ListBoxTriggerEvents.ItemIndex);
    ListBoxTriggerClick(Sender);
  end;
end;

procedure TFormTriggerEditor.EditEventNameChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.Name := EditEventName.Text;
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.EditEventStartTimeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.StartTime := StrToFloatDef(EditEventStartTime.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventStartTimeClick(Sender: TObject);
begin
end;

procedure TFormTriggerEditor.EditEventEndTimeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EndTime := StrToFloatDef(EditEventEndTime.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventEndTimeClick(Sender: TObject);
begin
end;

procedure TFormTriggerEditor.CheckBoxEventEnabledClick(Sender: TObject);
begin
  if SelectedEvent <> nil then SelectedEvent.Enabled := CheckBoxEventEnabled.Checked;
end;

procedure TFormTriggerEditor.EditEventPeriodChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.Period := StrToFloatDef(EditEventPeriod.Text, 0);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.SpeedButtonEventPeriodClick(Sender: TObject);
begin
end;

procedure TFormTriggerEditor.ComboBoxEventTypeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EventType := TXTriggerEventType(ComboBoxEventType.ItemIndex);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.ComboBoxEventModeChange(Sender: TObject);
begin
  if SelectedEvent <> nil then
  begin
    SelectedEvent.EventMode := TXTriggerEventMode(ComboBoxEventMode.ItemIndex);
    ListBoxTriggerEvents.Items[ListBoxTriggerEvents.ItemIndex] := SelectedEvent.DisplayName;
  end;
end;

procedure TFormTriggerEditor.EditEventOnEventStateChange(Sender: TObject);
begin
  if SelectedEvent <> nil then SelectedEvent.OnEventState := EditEventOnEventState.Text;
end;

procedure TFormTriggerEditor.ButtonExportBinClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and SaveDialog.Execute then
    TriggerManager.SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormTriggerEditor.ButtonImportBinClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and OpenDialog.Execute then
  begin
    TriggerManager.LoadFromBinFile(OpenDialog.FileName);
    SetProject(FProject);
  end;
end;

procedure TFormTriggerEditor.ButtonExportTextClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and SaveDialog.Execute then
    TriggerManager.SaveToTextFile(SaveDialog.FileName);
end;

procedure TFormTriggerEditor.ButtonImportTextClick(Sender: TObject);
begin
  if (TriggerManager <> nil) and OpenDialog.Execute then
  begin
    TriggerManager.LoadFromTextFile(OpenDialog.FileName);
    SetProject(FProject);
  end;
end;

initialization
finalization
  ReleaseFormTriggerEditor;
end.
