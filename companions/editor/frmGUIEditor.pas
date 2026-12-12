unit frmGUIEditor;

interface

uses Classes, Forms, Controls, Dialogs, Buttons, ExtCtrls, StdCtrls, ComCtrls, Spin, XGui;

type
  TGUIEditor = class(TForm) // @size $418
  published
    PageControlSetup: TPageControl; // @offset $2F8
    TabSheet1: TTabSheet; // @offset $2FC
    LabelStateCreateGUI: TLabel; // @offset $300
    LabelStateDestroyGUI: TLabel; // @offset $304
    LabelStateUpdateGUI: TLabel; // @offset $308
    LabelStateOnPressGUI: TLabel; // @offset $30C
    LabelStateOnUnPressGUI: TLabel; // @offset $310
    LabelStateProgressGUI: TLabel; // @offset $314
    LabelStateResizeGUI: TLabel; // @offset $318
    LabelProgressInterval: TLabel; // @offset $31C
    LabelStateOnMouseEnterGUI: TLabel; // @offset $320
    LabelStateOnMouseLeaveGUI: TLabel; // @offset $324
    EditStateCreateGUI: TEdit; // @offset $328
    EditStateDestroyGUI: TEdit; // @offset $32C
    EditStateUpdateGUI: TEdit; // @offset $330
    EditStateOnPressGUI: TEdit; // @offset $334
    EditStateOnUnPressGUI: TEdit; // @offset $338
    EditStateProgressGUI: TEdit; // @offset $33C
    EditStateResizeGUI: TEdit; // @offset $340
    EditProgressInterval: TEdit; // @offset $344
    EditStateOnMouseEnterGUI: TEdit; // @offset $348
    EditStateOnMouseLeaveGUI: TEdit; // @offset $34C
    TabSheet2: TTabSheet; // @offset $350
    LabelDefaultIndex: TLabel; // @offset $354
    SpinEditDefaultCursorIndex: TSpinEdit; // @offset $358
    PanelCommon: TPanel; // @offset $35C
    ButtonOpen: TButton; // @offset $360
    ButtonSave: TButton; // @offset $364
    PanelFileSetup: TPanel; // @offset $368
    ButtonStateMachine: TButton; // @offset $36C
    EditStateMachineFileName: TEdit; // @offset $370
    LabelStateMachineFileName: TLabel; // @offset $374
    OpenDialog: TOpenDialog; // @offset $378
    SaveDialog: TSaveDialog; // @offset $37C
    LabelStateOnPressMiniMap: TLabel; // @offset $380
    EditStateOnPressMiniMap: TEdit; // @offset $384
    ButtonMiniMap: TButton; // @offset $388
    PanelDecorDivide: TPanel; // @offset $38C
    LabelStateOnEndSelection: TLabel; // @offset $390
    EditStateOnEndSelection: TEdit; // @offset $394
    EditStateOnBeginSelection: TEdit; // @offset $398
    LabelStateOnBeginSelection: TLabel; // @offset $39C
    EditStateOnProcessSelection: TEdit; // @offset $3A0
    LabelStateOnProcessSelection: TLabel; // @offset $3A4
    CheckBoxProgressEnabled: TCheckBox; // @offset $3A8
    LabelStateOnKeyDown: TLabel; // @offset $3AC
    EditStateOnKeyDown: TEdit; // @offset $3B0
    EditKeyRepeatDelay: TEdit; // @offset $3B4
    LabelKeyRepeatDelay: TLabel; // @offset $3B8
    LabelKeyDoubleDelay: TLabel; // @offset $3BC
    EditKeyDoubleDelay: TEdit; // @offset $3C0
    LabelStateOnHintGUI: TLabel; // @offset $3C4
    EditStateOnHintGUI: TEdit; // @offset $3C8
    EditHintWaitDelay: TEdit; // @offset $3CC
    LabelHintWaitDelay: TLabel; // @offset $3D0
    LabelStateOnMouseMove: TLabel; // @offset $3D4
    EditStateOnMouseMove: TEdit; // @offset $3D8
    LabelStateOnCmdExecute: TLabel; // @offset $3DC
    EditStateOnCmdExecute: TEdit; // @offset $3E0
    LabelStateOnChange: TLabel; // @offset $3E4
    EditStateOnChange: TEdit; // @offset $3E8
    LabelStateOnClick: TLabel; // @offset $3EC
    EditStateOnClick: TEdit; // @offset $3F0
    LabelStateOnGUIHookEvent: TLabel; // @offset $3F4
    EditStateOnGUIHookEvent: TEdit; // @offset $3F8
    LabelStateOnLanChange: TLabel; // @offset $3FC
    EditStateOnLanChange: TEdit; // @offset $400
    EditStateOnBeforeCmdExecute: TEdit; // @offset $404
    LabelStateOnBeforeCmdExecute: TLabel; // @offset $408
    SpeedButtonStayOnTop: TSpeedButton; // @offset $40C
    ButtonStateMachineNoModal: TButton; // @offset $410
    procedure EditStateMachineFileNameChange(Sender: TObject); // @addr $7163E8
    procedure ButtonStateMachineClick(Sender: TObject); // @addr $716444
    procedure EditStateCreateGUIChange(Sender: TObject); // @addr $7164A0
    procedure EditStateDestroyGUIChange(Sender: TObject); // @addr $716518
    procedure EditStateUpdateGUIChange(Sender: TObject); // @addr $716590
    procedure EditStateOnPressGUIChange(Sender: TObject); // @addr $716608
    procedure EditStateOnUnPressGUIChange(Sender: TObject); // @addr $716860
    procedure EditStateOnPressMiniMapChange(Sender: TObject); // @addr $7168D8
    procedure ButtonMiniMapClick(Sender: TObject); // @addr $716950
    procedure EditStateProgressGUIChange(Sender: TObject); // @addr $716984
    procedure EditStateResizeGUIChange(Sender: TObject); // @addr $7169FC
    procedure EditProgressIntervalChange(Sender: TObject); // @addr $716A74
    procedure CheckBoxProgressEnabledClick(Sender: TObject); // @addr $716AD8
    procedure ButtonOpenClick(Sender: TObject); // @addr $716B00
    procedure ButtonSaveClick(Sender: TObject); // @addr $716B78
    procedure EditStateOnMouseEnterGUIChange(Sender: TObject); // @addr $716770
    procedure EditStateOnMouseLeaveGUIChange(Sender: TObject); // @addr $7167E8
    procedure SpinEditDefaultCursorIndexChange(Sender: TObject); // @addr $716BE4
    procedure EditStateOnBeginSelectionChange(Sender: TObject); // @addr $716C4C
    procedure EditStateOnEndSelectionChange(Sender: TObject); // @addr $716CC4
    procedure EditStateOnProcessSelectionChange(Sender: TObject); // @addr $716D3C
    procedure EditStateOnKeyDownChange(Sender: TObject); // @addr $716DB4
    procedure EditKeyRepeatDelayChange(Sender: TObject); // @addr $716E2C
    procedure EditKeyDoubleDelayChange(Sender: TObject); // @addr $716EA0
    procedure EditStateOnHintGUIChange(Sender: TObject); // @addr $716F10
    procedure EditHintWaitDelayChange(Sender: TObject); // @addr $716F88
    procedure EditStateOnMouseMoveChange(Sender: TObject); // @addr $716FF8
    procedure EditStateOnCmdExecuteChange(Sender: TObject); // @addr $717070
    procedure EditStateOnChangeChange(Sender: TObject); // @addr $717160
    procedure EditStateOnClickChange(Sender: TObject); // @addr $716680
    procedure EditStateOnGUIHookEventChange(Sender: TObject); // @addr $7166F8
    procedure EditStateOnLanChangeChange(Sender: TObject); // @addr $7171D8
    procedure EditStateOnBeforeCmdExecuteChange(Sender: TObject); // @addr $7170E8
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $717250
    procedure ButtonStateMachineNoModalClick(Sender: TObject); // @addr $717270
  private
    FBaseControl: TXBaseControl; // @offset $414
    procedure SetBaseControl(Value: TXBaseControl); // @addr $715C28
  published
    property BaseControl: TXBaseControl read FBaseControl write SetBaseControl;
  end;

function GUIEditor: TGUIEditor; // @addr $715BE8
procedure ReleaseGUIEditor; // @addr $715C0C

var
  vGUIEditor: TGUIEditor; // @addr $A3A160

implementation

uses SysUtils, frmTools, frmAIXEditor, frmMiniMapEditor;

{$R *.dfm}

function GUIEditor: TGUIEditor;
begin
  if vGUIEditor = nil then vGUIEditor := TGUIEditor.Create(nil);
  Result := vGUIEditor;
end;

procedure ReleaseGUIEditor;
begin
  if vGUIEditor <> nil then
  begin
    vGUIEditor.Free;
    vGUIEditor := nil;
  end;
end;

procedure TGUIEditor.SetBaseControl(Value: TXBaseControl);
begin
  FBaseControl := nil;
  EditStateMachineFileName.Enabled := False;
  EditStateMachineFileName.Text := '';
  ButtonStateMachine.Enabled := False;
  EditStateCreateGUI.Enabled := False;
  EditStateCreateGUI.Text := '';
  EditStateDestroyGUI.Enabled := False;
  EditStateDestroyGUI.Text := '';
  EditStateUpdateGUI.Enabled := False;
  EditStateUpdateGUI.Text := '';
  EditStateOnPressGUI.Enabled := False;
  EditStateOnPressGUI.Text := '';
  EditStateOnUnPressGUI.Enabled := False;
  EditStateOnUnPressGUI.Text := '';
  EditStateOnClick.Enabled := False;
  EditStateOnClick.Text := '';
  EditStateOnGUIHookEvent.Enabled := False;
  EditStateOnGUIHookEvent.Text := '';
  EditStateOnMouseEnterGUI.Enabled := False;
  EditStateOnMouseEnterGUI.Text := '';
  EditStateOnMouseLeaveGUI.Enabled := False;
  EditStateOnMouseLeaveGUI.Text := '';
  EditStateOnProcessSelection.Enabled := False;
  EditStateOnProcessSelection.Text := '';
  EditStateOnBeginSelection.Enabled := False;
  EditStateOnBeginSelection.Text := '';
  EditStateOnEndSelection.Enabled := False;
  EditStateOnEndSelection.Text := '';
  EditStateOnKeyDown.Enabled := False;
  EditStateOnKeyDown.Text := '';
  EditStateProgressGUI.Enabled := False;
  EditStateProgressGUI.Text := '';
  EditStateOnPressMiniMap.Enabled := False;
  EditStateOnPressMiniMap.Text := '';
  EditStateResizeGUI.Enabled := False;
  EditStateResizeGUI.Text := '';
  EditProgressInterval.Enabled := False;
  EditProgressInterval.Text := '';
  CheckBoxProgressEnabled.Enabled := False;
  CheckBoxProgressEnabled.Checked := False;
  ButtonMiniMap.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  SpinEditDefaultCursorIndex.Value := 0;
  SpinEditDefaultCursorIndex.Enabled := False;
  EditKeyRepeatDelay.Enabled := False;
  EditKeyDoubleDelay.Enabled := False;
  TXFrmTools.SetValue(EditKeyRepeatDelay, '');
  TXFrmTools.SetValue(EditKeyDoubleDelay, '');
  EditStateOnHintGUI.Enabled := False;
  TXFrmTools.SetValue(EditStateOnHintGUI, '');
  EditHintWaitDelay.Enabled := False;
  TXFrmTools.SetValue(EditHintWaitDelay, '');
  EditStateOnMouseMove.Enabled := False;
  TXFrmTools.SetValue(EditStateOnMouseMove, '');
  EditStateOnCmdExecute.Enabled := False;
  TXFrmTools.SetValue(EditStateOnCmdExecute, '');
  EditStateOnBeforeCmdExecute.Enabled := False;
  TXFrmTools.SetValue(EditStateOnBeforeCmdExecute, '');
  EditStateOnChange.Enabled := False;
  TXFrmTools.SetValue(EditStateOnChange, '');
  EditStateOnLanChange.Enabled := False;
  TXFrmTools.SetValue(EditStateOnLanChange, '');
  if Value <> nil then
  begin
    EditStateMachineFileName.Enabled := True;
    EditStateMachineFileName.Text := Value.GetStateMachineFileName;
    ButtonStateMachine.Enabled := True;
    EditStateCreateGUI.Enabled := True;
    EditStateCreateGUI.Text := Value.FStateOnCreateGUI;
    EditStateDestroyGUI.Enabled := True;
    EditStateDestroyGUI.Text := Value.FStateOnDestroyGUI;
    EditStateUpdateGUI.Enabled := True;
    EditStateUpdateGUI.Text := Value.FStateOnUpdateGUI;
    EditStateOnPressGUI.Enabled := True;
    EditStateOnPressGUI.Text := Value.FStateOnPressGUI;
    EditStateOnUnPressGUI.Enabled := True;
    EditStateOnUnPressGUI.Text := Value.FStateOnUnPressGUI;
    EditStateOnClick.Enabled := True;
    EditStateOnClick.Text := Value.FStateOnClickGUI;
    EditStateOnGUIHookEvent.Enabled := True;
    EditStateOnGUIHookEvent.Text := Value.FStateOnGUIHookEvent;
    EditStateOnMouseEnterGUI.Enabled := True;
    EditStateOnMouseEnterGUI.Text := Value.FStateOnMouseEnterGUI;
    EditStateOnMouseLeaveGUI.Enabled := True;
    EditStateOnMouseLeaveGUI.Text := Value.FStateOnMouseLeaveGUI;
    EditStateOnProcessSelection.Enabled := True;
    EditStateOnProcessSelection.Text := Value.FStateOnProcessSelection;
    EditStateOnBeginSelection.Enabled := True;
    EditStateOnBeginSelection.Text := Value.FStateOnBeginSelection;
    EditStateOnEndSelection.Enabled := True;
    EditStateOnEndSelection.Text := Value.FStateOnEndSelection;
    EditStateOnKeyDown.Enabled := True;
    EditStateOnKeyDown.Text := Value.FStateOnKeyDown;
    EditStateProgressGUI.Enabled := True;
    EditStateProgressGUI.Text := Value.FStateOnProgressGUI;
    EditStateOnPressMiniMap.Enabled := True;
    EditStateOnPressMiniMap.Text := Value.FStateOnPressMiniMap;
    EditStateResizeGUI.Enabled := True;
    EditStateResizeGUI.Text := Value.FStateOnResizeGUI;
    EditProgressInterval.Enabled := True;
    EditProgressInterval.Text := IntToStr(Value.FProgressInterval);
    CheckBoxProgressEnabled.Enabled := True;
    CheckBoxProgressEnabled.Checked := Value.FProgressEnabled;
    ButtonMiniMap.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    SpinEditDefaultCursorIndex.Value := Value.FDefaultCursorIndex;
    SpinEditDefaultCursorIndex.Enabled := True;
    EditKeyRepeatDelay.Enabled := True;
    EditKeyDoubleDelay.Enabled := True;
    TXFrmTools.SetValue(EditKeyRepeatDelay, Value.FKeyRepeatDelay, '%0.4f');
    TXFrmTools.SetValue(EditKeyDoubleDelay, Value.FKeyDoubleDelay, '%0.4f');
    EditStateOnHintGUI.Enabled := True;
    TXFrmTools.SetValue(EditStateOnHintGUI, Value.FStateOnHintGUI);
    EditStateOnMouseMove.Enabled := True;
    TXFrmTools.SetValue(EditStateOnMouseMove, Value.FStateOnMouseMove);
    EditStateOnCmdExecute.Enabled := True;
    TXFrmTools.SetValue(EditStateOnCmdExecute, Value.FStateOnCmdExecute);
    EditStateOnBeforeCmdExecute.Enabled := True;
    TXFrmTools.SetValue(EditStateOnBeforeCmdExecute, Value.FStateOnBeforeCmdExecute);
    EditStateOnChange.Enabled := True;
    TXFrmTools.SetValue(EditStateOnChange, Value.FStateOnChange);
    EditStateOnLanChange.Enabled := True;
    TXFrmTools.SetValue(EditStateOnLanChange, Value.FStateOnLanChange);
    EditHintWaitDelay.Enabled := True;
    TXFrmTools.SetValue(EditHintWaitDelay, Value.FHintWaitDelay, '%0.4f');
  end;
  FBaseControl := Value;
end;

procedure TGUIEditor.EditStateMachineFileNameChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.SetStateMachineFileName(EditStateMachineFileName.Text);
end;

procedure TGUIEditor.ButtonStateMachineClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    AIXEditor.Hide;
    AIXEditor.FormStyle := fsNormal;
    AIXEditor.SetStateMachine(FBaseControl.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TGUIEditor.EditStateCreateGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnCreateGUI := Trim(EditStateCreateGUI.Text);
end;

procedure TGUIEditor.EditStateDestroyGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnDestroyGUI := Trim(EditStateDestroyGUI.Text);
end;

procedure TGUIEditor.EditStateUpdateGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnUpdateGUI := Trim(EditStateUpdateGUI.Text);
end;

procedure TGUIEditor.EditStateOnPressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnPressGUI := Trim(EditStateOnPressGUI.Text);
end;

procedure TGUIEditor.EditStateOnClickChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnClickGUI := Trim(EditStateOnClick.Text);
end;

procedure TGUIEditor.EditStateOnGUIHookEventChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnGUIHookEvent := Trim(EditStateOnGUIHookEvent.Text);
end;

procedure TGUIEditor.EditStateOnMouseEnterGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnMouseEnterGUI := Trim(EditStateOnMouseEnterGUI.Text);
end;

procedure TGUIEditor.EditStateOnMouseLeaveGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnMouseLeaveGUI := Trim(EditStateOnMouseLeaveGUI.Text);
end;

procedure TGUIEditor.EditStateOnUnPressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnUnPressGUI := Trim(EditStateOnUnPressGUI.Text);
end;

procedure TGUIEditor.EditStateOnPressMiniMapChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnPressMiniMap := Trim(EditStateOnPressMiniMap.Text);
end;

procedure TGUIEditor.ButtonMiniMapClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    MiniMapEditor.SetMiniMap(FBaseControl.FMiniMap);
    MiniMapEditor.ShowModal;
  end;
end;

procedure TGUIEditor.EditStateProgressGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnProgressGUI := Trim(EditStateProgressGUI.Text);
end;

procedure TGUIEditor.EditStateResizeGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnResizeGUI := Trim(EditStateResizeGUI.Text);
end;

procedure TGUIEditor.EditProgressIntervalChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FProgressInterval := StrToIntDef(EditProgressInterval.Text, 0);
end;

procedure TGUIEditor.CheckBoxProgressEnabledClick(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FProgressEnabled := CheckBoxProgressEnabled.Checked;
end;

procedure TGUIEditor.ButtonOpenClick(Sender: TObject);
begin
  if (FBaseControl <> nil) and OpenDialog.Execute then
  begin
    FBaseControl.LoadFromFile(OpenDialog.FileName);
    BaseControl := FBaseControl;
  end;
end;

procedure TGUIEditor.ButtonSaveClick(Sender: TObject);
begin
  if (FBaseControl <> nil) and SaveDialog.Execute then
    FBaseControl.SaveToFile(SaveDialog.FileName);
end;

procedure TGUIEditor.SpinEditDefaultCursorIndexChange(Sender: TObject);
begin
  if FBaseControl <> nil then
    FBaseControl.FDefaultCursorIndex := StrToIntDef(SpinEditDefaultCursorIndex.Text, 1);
end;

procedure TGUIEditor.EditStateOnBeginSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnBeginSelection := Trim(EditStateOnBeginSelection.Text);
end;

procedure TGUIEditor.EditStateOnEndSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnEndSelection := Trim(EditStateOnEndSelection.Text);
end;

procedure TGUIEditor.EditStateOnProcessSelectionChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnProcessSelection := Trim(EditStateOnProcessSelection.Text);
end;

procedure TGUIEditor.EditStateOnKeyDownChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnKeyDown := Trim(EditStateOnKeyDown.Text);
end;

procedure TGUIEditor.EditKeyRepeatDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FKeyRepeatDelay := StrToFloatDef(EditKeyRepeatDelay.Text, 0.2);
end;

procedure TGUIEditor.EditKeyDoubleDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FKeyDoubleDelay := StrToFloatDef(EditKeyDoubleDelay.Text, 0.5);
end;

procedure TGUIEditor.EditStateOnHintGUIChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnHintGUI := Trim(EditStateOnHintGUI.Text);
end;

procedure TGUIEditor.EditHintWaitDelayChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FHintWaitDelay := StrToFloatDef(EditHintWaitDelay.Text, 1);
end;

procedure TGUIEditor.EditStateOnMouseMoveChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnMouseMove := Trim(EditStateOnMouseMove.Text);
end;

procedure TGUIEditor.EditStateOnCmdExecuteChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnCmdExecute := Trim(EditStateOnCmdExecute.Text);
end;

procedure TGUIEditor.EditStateOnBeforeCmdExecuteChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnBeforeCmdExecute := Trim(EditStateOnBeforeCmdExecute.Text);
end;

procedure TGUIEditor.EditStateOnChangeChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnChange := Trim(EditStateOnChange.Text);
end;

procedure TGUIEditor.EditStateOnLanChangeChange(Sender: TObject);
begin
  if FBaseControl <> nil then FBaseControl.FStateOnLanChange := Trim(EditStateOnLanChange.Text);
end;

procedure TGUIEditor.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;

procedure TGUIEditor.ButtonStateMachineNoModalClick(Sender: TObject);
begin
  if FBaseControl <> nil then
  begin
    AIXEditor.SetStateMachine(FBaseControl.FStateMachine);
    AIXEditor.Show;
  end;
end;

initialization
finalization
  ReleaseGUIEditor;
end.
