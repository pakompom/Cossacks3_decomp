unit frmInitMachine;

interface

uses Classes, Forms, Controls, StdCtrls, XProject;

type
  TFormInitMachine = class(TForm) // @size $344
  published
    ButtonAIXEditor: TButton; // @offset $2F8
    EditInitState: TEdit; // @offset $2FC
    LabelInitState: TLabel; // @offset $300
    LabelSaveState: TLabel; // @offset $304
    EditSaveState: TEdit; // @offset $308
    LabelLoadState: TLabel; // @offset $30C
    EditLoadState: TEdit; // @offset $310
    CheckBoxStateMachineStore: TCheckBox; // @offset $314
    CheckBoxStackStore: TCheckBox; // @offset $318
    CheckBoxStateMachineReset: TCheckBox; // @offset $31C
    CheckBoxInfoStructStore: TCheckBox; // @offset $320
    CheckBoxInfoStructReset: TCheckBox; // @offset $324
    ButtonInfoStruct: TButton; // @offset $328
    ButtonRecordStruct: TButton; // @offset $32C
    ButtonGlobalStruct: TButton; // @offset $330
    LabelLoadFullState: TLabel; // @offset $334
    EditLoadFullState: TEdit; // @offset $338
    LabelStateMachineFileName: TLabel; // @offset $33C
    procedure ButtonAIXEditorClick(Sender: TObject); // @addr $6DCF78
    procedure EditInitStateChange(Sender: TObject); // @addr $6DD018
    procedure FormCreate(Sender: TObject); // @addr $6DCFE4
    procedure EditSaveStateChange(Sender: TObject); // @addr $6DD07C
    procedure EditLoadStateChange(Sender: TObject); // @addr $6DD0E0
    procedure CheckBoxStateMachineStoreClick(Sender: TObject); // @addr $6DD1A8
    procedure CheckBoxStackStoreClick(Sender: TObject); // @addr $6DD1D0
    procedure CheckBoxStateMachineResetClick(Sender: TObject); // @addr $6DD1F8
    procedure CheckBoxInfoStructStoreClick(Sender: TObject); // @addr $6DD220
    procedure CheckBoxInfoStructResetClick(Sender: TObject); // @addr $6DD24C
    procedure ButtonInfoStructClick(Sender: TObject); // @addr $6DD278
    procedure ButtonRecordStructClick(Sender: TObject); // @addr $6DD314
    procedure ButtonGlobalStructClick(Sender: TObject); // @addr $6DD3B0
    procedure EditLoadFullStateChange(Sender: TObject); // @addr $6DD144
  private
    FProject: TXProject; // @offset $340
  public
    procedure SetProject(Value: TXProject); // @addr $6DC914
    procedure ApplyInfoStruct(Sender: TObject); // @addr $6DCC18
    procedure ApplyRecordStruct(Sender: TObject); // @addr $6DCD40
    procedure ApplyGlobalStruct(Sender: TObject); // @addr $6DCE68
  end;

procedure ReleaseFormInitMachine; // @addr $6DC8D4
function FormInitMachine: TFormInitMachine; // @addr $6DC8F0

var
  vFormInitMachine: TFormInitMachine; // @addr $A3A020

implementation

uses frmAIXEditor, frmMemoEditor, OSWSerializer, XDMScript;

{$R *.dfm}

procedure ReleaseFormInitMachine;
begin
  if vFormInitMachine <> nil then
  begin
    vFormInitMachine.Free;
    vFormInitMachine := nil;
  end;
end;

function FormInitMachine: TFormInitMachine;
begin
  if vFormInitMachine = nil then vFormInitMachine := TFormInitMachine.Create(nil);
  Result := vFormInitMachine;
end;

procedure TFormInitMachine.SetProject(Value: TXProject);
begin
  FProject := nil;
  ButtonAIXEditor.Enabled := False;
  EditInitState.Enabled := False;
  EditInitState.Text := '';
  EditSaveState.Enabled := False;
  EditSaveState.Text := '';
  EditLoadState.Enabled := False;
  EditLoadState.Text := '';
  EditLoadFullState.Enabled := False;
  EditLoadFullState.Text := '';
  LabelStateMachineFileName.Caption := '';
  CheckBoxStateMachineStore.Enabled := False;
  CheckBoxStateMachineStore.Checked := False;
  CheckBoxStackStore.Enabled := False;
  CheckBoxStackStore.Checked := False;
  CheckBoxStateMachineReset.Enabled := False;
  CheckBoxStateMachineReset.Checked := False;
  CheckBoxInfoStructStore.Enabled := False;
  CheckBoxInfoStructStore.Checked := False;
  CheckBoxInfoStructReset.Enabled := False;
  CheckBoxInfoStructReset.Checked := False;
  ButtonInfoStruct.Enabled := False;
  ButtonRecordStruct.Enabled := False;
  ButtonGlobalStruct.Enabled := False;
  FProject := Value;
  if FProject <> nil then
  begin
    ButtonAIXEditor.Enabled := True;
    EditInitState.Enabled := True;
    EditInitState.Text := FProject.Map.FInitState;
    EditSaveState.Enabled := True;
    EditSaveState.Text := FProject.Map.FSaveState;
    EditLoadState.Enabled := True;
    EditLoadState.Text := FProject.Map.FLoadState;
    EditLoadFullState.Enabled := True;
    EditLoadFullState.Text := FProject.Map.FLoadFullState;
    LabelStateMachineFileName.Caption := FProject.Map.FStateMachine.FFileScript;
    CheckBoxStateMachineStore.Enabled := True;
    CheckBoxStateMachineStore.Checked := FProject.Map.FStateMachineStore;
    CheckBoxStackStore.Enabled := True;
    CheckBoxStackStore.Checked := FProject.Map.FStackStore;
    CheckBoxStateMachineReset.Enabled := True;
    CheckBoxStateMachineReset.Checked := FProject.Map.FStateMachineReset;
    CheckBoxInfoStructStore.Enabled := True;
    CheckBoxInfoStructStore.Checked := FProject.Map.FInfoStructStore;
    CheckBoxInfoStructReset.Enabled := True;
    CheckBoxInfoStructReset.Checked := FProject.Map.FInfoStructReset;
    ButtonInfoStruct.Enabled := True;
    ButtonRecordStruct.Enabled := True;
    ButtonGlobalStruct.Enabled := True;
  end;
end;

procedure TFormInitMachine.ApplyInfoStruct(Sender: TObject);
var
  Stream: TStringStream;
  Node: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(Int64(0), soBeginning);
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    FProject.Map.FParserSelectMap.Clear;
    FProject.Map.FParserSelectMap.Assign(Node, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormInitMachine.ApplyRecordStruct(Sender: TObject);
var
  Stream: TStringStream;
  Node: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(Int64(0), soBeginning);
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    FProject.RecordManager.FParserSelectRecordManager.Clear;
    FProject.RecordManager.FParserSelectRecordManager.Assign(Node, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormInitMachine.ApplyGlobalStruct(Sender: TObject);
var
  Stream: TStringStream;
  Node: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(Int64(0), soBeginning);
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    DMScript.Parser.Clear;
    DMScript.Parser.Assign(Node, False);
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormInitMachine.ButtonAIXEditorClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    AIXEditor.SetStateMachine(FProject.Map.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
    AIXEditor.SetStateMachine(nil);
    LabelStateMachineFileName.Caption := FProject.Map.FStateMachine.FFileScript;
  end;
end;

procedure TFormInitMachine.FormCreate(Sender: TObject);
begin
  FProject := nil;
  ButtonAIXEditor.Enabled := False;
  EditInitState.Text := '';
  EditInitState.Enabled := False;
end;

procedure TFormInitMachine.EditInitStateChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FInitState := EditInitState.Text;
end;

procedure TFormInitMachine.EditSaveStateChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FSaveState := EditSaveState.Text;
end;

procedure TFormInitMachine.EditLoadStateChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FLoadState := EditLoadState.Text;
end;

procedure TFormInitMachine.EditLoadFullStateChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FLoadFullState := EditLoadFullState.Text;
end;

procedure TFormInitMachine.CheckBoxStateMachineStoreClick(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FStateMachineStore := CheckBoxStateMachineStore.Checked;
end;

procedure TFormInitMachine.CheckBoxStackStoreClick(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FStackStore := CheckBoxStackStore.Checked;
end;

procedure TFormInitMachine.CheckBoxStateMachineResetClick(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FStateMachineReset := CheckBoxStateMachineReset.Checked;
end;

procedure TFormInitMachine.CheckBoxInfoStructStoreClick(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FInfoStructStore := CheckBoxInfoStructStore.Checked;
end;

procedure TFormInitMachine.CheckBoxInfoStructResetClick(Sender: TObject);
begin
  if FProject <> nil then FProject.Map.FInfoStructReset := CheckBoxInfoStructReset.Checked;
end;

procedure TFormInitMachine.ButtonInfoStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Parser.AddSection(nil, '', '', '').Assign(FProject.Map.FParserSelectMap, False);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyInfoStruct;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormInitMachine.ButtonRecordStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Parser.AddSection(nil, '', '', '').Assign(FProject.RecordManager.FParserSelectRecordManager, False);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyRecordStruct;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormInitMachine.ButtonGlobalStructClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if FProject <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    Node.Assign(DMScript.Parser, False);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyGlobalStruct;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

initialization
finalization
  ReleaseFormInitMachine;
end.
