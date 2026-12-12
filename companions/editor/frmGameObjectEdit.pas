unit frmGameObjectEdit;

interface

uses Classes, Controls, Forms, StdCtrls, Buttons, XGameObject;

type
  TfrmGameObjectEditor = class(TForm) // @size $31C
  published
    ButtonStateMachineEdit: TButton; // @offset $2F8
    LabelCurrentState: TLabel; // @offset $2FC
    ComboBoxCurrentState: TComboBox; // @offset $300
    CheckBoxStateMachineActive: TCheckBox; // @offset $304
    LabelStateTargetPosition: TLabel; // @offset $308
    EditTargetPosition: TEdit; // @offset $30C
    SpeedButtonTargetPosition: TSpeedButton; // @offset $310
    ButtonRunState: TButton; // @offset $314
    procedure ComboBoxCurrentStateChange(Sender: TObject); // @addr $68F4FC
    procedure CheckBoxStateMachineActiveClick(Sender: TObject); // @addr $68F558
    procedure SpeedButtonTargetPositionClick(Sender: TObject); // @addr $68F580
    procedure ButtonStateMachineEditClick(Sender: TObject); // @addr $68F648
    procedure ButtonRunStateClick(Sender: TObject); // @addr $68F6B8
  private
    FGameObject: TXGameObject; // @offset $318
    procedure SetGameObject(Value: TXGameObject); // @addr $68F2E0
  published
    property GameObject: TXGameObject read FGameObject write SetGameObject;
  end;

function GameObjectEditorForm: TfrmGameObjectEditor; // @addr $68F2A0
procedure ReleaseGameObjectEditorForm; // @addr $68F2C4

var
  vGameObjectEditorForm: TfrmGameObjectEditor; // @addr $A39AD0

implementation

uses OSWGeometry, XMisc, XProperty, XStateMachine, FVectorEditor, frmAIXEditor;

{$R *.dfm}

function GameObjectEditorForm: TfrmGameObjectEditor;
begin
  if vGameObjectEditorForm = nil then vGameObjectEditorForm := TfrmGameObjectEditor.Create(nil);
  Result := vGameObjectEditorForm;
end;

procedure ReleaseGameObjectEditorForm;
begin
  if vGameObjectEditorForm <> nil then
  begin
    vGameObjectEditorForm.Free;
    vGameObjectEditorForm := nil;
  end;
end;

procedure TfrmGameObjectEditor.SetGameObject(Value: TXGameObject);
var
  I: Integer;
begin
  ComboBoxCurrentState.OnChange := nil;
  CheckBoxStateMachineActive.OnClick := nil;
  FGameObject := Value;
  ButtonStateMachineEdit.Enabled := False;
  ComboBoxCurrentState.Clear;
  ComboBoxCurrentState.Enabled := False;
  CheckBoxStateMachineActive.Enabled := False;
  EditTargetPosition.Enabled := False;
  SpeedButtonTargetPosition.Enabled := False;
  if (FGameObject <> nil) and FGameObject.GetStateMachineEnabled then
  begin
    ButtonStateMachineEdit.Enabled := True;
    ComboBoxCurrentState.Enabled := True;
    CheckBoxStateMachineActive.Enabled := True;
    EditTargetPosition.Enabled := True;
    SpeedButtonTargetPosition.Enabled := True;
    ComboBoxCurrentState.Items.Add(' ');
    for I := 0 to FGameObject.FObjectData.FStateMachine.FStateMachine.StateCount - 1 do
      ComboBoxCurrentState.Items.Add(FGameObject.FObjectData.FStateMachine.FStateMachine.GetStates(I).FName);
    if FGameObject.FObjectData.FStateMachine.FStateMachine.FCurrentStateIndex >= 0 then
      ComboBoxCurrentState.ItemIndex := FGameObject.FObjectData.FStateMachine.FStateMachine.FCurrentStateIndex + 1;
    CheckBoxStateMachineActive.Checked := FGameObject.GetStateMachineActive;
    EditTargetPosition.Text := VectorAsString(FGameObject.FStateTargetPosition);
  end;
  ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
  CheckBoxStateMachineActive.OnClick := CheckBoxStateMachineActiveClick;
end;

procedure TfrmGameObjectEditor.ComboBoxCurrentStateChange(Sender: TObject);
begin
  if FGameObject <> nil then FGameObject.SwitchToState(ComboBoxCurrentState.Text);
end;

procedure TfrmGameObjectEditor.CheckBoxStateMachineActiveClick(Sender: TObject);
begin
  if FGameObject <> nil then FGameObject.SetStateMachineActive(CheckBoxStateMachineActive.Checked);
end;

procedure TfrmGameObjectEditor.SpeedButtonTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FGameObject <> nil then
  begin
    X := FGameObject.FStateTargetPosition[0];
    Y := FGameObject.FStateTargetPosition[1];
    Z := FGameObject.FStateTargetPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FGameObject.SetStateTargetPosition(AffineVectorMake(X, Y, Z));
      EditTargetPosition.Text := VectorAsString(FGameObject.FStateTargetPosition);
    end;
  end;
end;

procedure TfrmGameObjectEditor.ButtonStateMachineEditClick(Sender: TObject);
begin
  if FGameObject <> nil then
  begin
    AIXEditor.SetStateMachine(FGameObject.FObjectData.FStateMachine.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
    FGameObject.FObjectData.FStateMachine.FStateMachine.Flush;
    SetGameObject(FGameObject);
  end;
end;

procedure TfrmGameObjectEditor.ButtonRunStateClick(Sender: TObject);
begin
  if FGameObject <> nil then FGameObject.ExecuteState(FGameObject.GetCurrentStateName);
end;

initialization
finalization
  ReleaseGameObjectEditorForm;
end.
