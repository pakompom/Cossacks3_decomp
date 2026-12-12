unit frmRaceList;

interface

uses Classes, Forms, Controls, Dialogs, Menus, StdCtrls, XRace;

type
  TFormRaceList = class(TForm) // @size $390
  published
    ListBoxRaceList: TListBox; // @offset $2F8
    LabelRaceName: TLabel; // @offset $2FC
    ButtonRaceAdd: TButton; // @offset $300
    ButtonRaceNameEdit: TButton; // @offset $304
    ButtonRaceRemove: TButton; // @offset $308
    MemoRaceListDescription: TMemo; // @offset $30C
    MainMenuRaceList: TMainMenu; // @offset $310
    OpenDialogRaceList: TOpenDialog; // @offset $314
    SaveDialogRaceList: TSaveDialog; // @offset $318
    RaceListFile: TMenuItem; // @offset $31C
    RaceListOpen: TMenuItem; // @offset $320
    RaceListSaveAs: TMenuItem; // @offset $324
    LabelRaceListDescription: TLabel; // @offset $328
    EditRaceListPriority: TEdit; // @offset $32C
    LabelRaceListPriority: TLabel; // @offset $330
    CheckBoxRaceEnabled: TCheckBox; // @offset $334
    CheckBoxRaceListGlobalStateMachineEnabled: TCheckBox; // @offset $338
    CheckBoxRaceListGroupsStateMachineEnabled: TCheckBox; // @offset $33C
    LabelRaceListGlobalStateMachine: TLabel; // @offset $340
    EditRaceListGlobalStateMachine: TEdit; // @offset $344
    LabelRaceListGroupsStateMachine: TLabel; // @offset $348
    EditRaceListGroupsStateMachine: TEdit; // @offset $34C
    LabelRaceListGlobalStateMachineInterval: TLabel; // @offset $350
    EditRaceListGlobalStateMachineInterval: TEdit; // @offset $354
    EditRaceListGroupsStateMachineInterval: TEdit; // @offset $358
    LabelRaceListGroupsStateMachineInterval: TLabel; // @offset $35C
    ButtonRaceListGlobalStateMachineEdit: TButton; // @offset $360
    ButtonRaceListGroupsStateMachineEdit: TButton; // @offset $364
    LabelRaceListObjectCollection: TLabel; // @offset $368
    EditRaceListObjectCollection: TEdit; // @offset $36C
    ButtonRaceListObjectCollectionEdit: TButton; // @offset $370
    LabelTag: TLabel; // @offset $374
    EditTag: TEdit; // @offset $378
    procedure RaceListOpenClick(Sender: TObject); // @addr $6E0674
    procedure ListBoxRaceListClick(Sender: TObject); // @addr $6E0790
    procedure RaceListSaveAsClick(Sender: TObject); // @addr $6E07DC
    procedure EditRaceListPriorityChange(Sender: TObject); // @addr $6E07E4
    procedure CheckBoxRaceEnabledClick(Sender: TObject); // @addr $6E089C
    procedure MemoRaceListDescriptionChange(Sender: TObject); // @addr $6E0918
    procedure CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject); // @addr $6E09CC
    procedure EditRaceListGlobalStateMachineIntervalChange(Sender: TObject); // @addr $6E0A48
    procedure CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject); // @addr $6E0B00
    procedure EditRaceListGroupsStateMachineIntervalChange(Sender: TObject); // @addr $6E0B7C
    procedure ButtonRaceAddClick(Sender: TObject); // @addr $6E0C34
    procedure ButtonRaceNameEditClick(Sender: TObject); // @addr $6E0D20
    procedure ButtonRaceRemoveClick(Sender: TObject); // @addr $6E0E10
    procedure ButtonRaceListObjectCollectionEditClick(Sender: TObject); // @addr $6E0E70
    procedure ButtonRaceListGlobalStateMachineEditClick(Sender: TObject); // @addr $6E0F0C
    procedure ButtonRaceListGroupsStateMachineEditClick(Sender: TObject); // @addr $6E0F68
    procedure EditRaceListObjectCollectionChange(Sender: TObject); // @addr $6E0FC4
    procedure EditRaceListGlobalStateMachineChange(Sender: TObject); // @addr $6E1094
    procedure EditRaceListGroupsStateMachineChange(Sender: TObject); // @addr $6E1164
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $6E1234
    procedure EditTagChange(Sender: TObject); // @addr $6E12A4
  private
    FFilename: AnsiString; // @offset $37C
    FChanged: Boolean; // @offset $380
    FReserved: Integer; // @offset $384
    FRaces: TXRaces; // @offset $388
    FReserved2: Integer; // @offset $38C
    procedure SetClassRaces(Value: TXRaces); // @addr $6DFD64
    procedure SaveAs; // @addr $6DFDB8
    procedure Save; // @addr $6DFEC8
    procedure RefreshList; // @addr $6DFEE0
    procedure DisableControls; // @addr $6DFF34
    procedure DisableEvents; // @addr $6E0118
    procedure EnableEvents; // @addr $6E01F8
    procedure EnableControls; // @addr $6E02EC
  published
    property ClassRaces: TXRaces read FRaces write SetClassRaces;
    property Filename: AnsiString read FFilename write FFilename;
  end;

function FormRaceList: TFormRaceList; // @addr $6DFD24
procedure ReleaseFormRaceList; // @addr $6DFD48

var
  vFormRaceList: TFormRaceList; // @addr $A3A040

implementation

uses Windows, SysUtils, frmAIXEditor, frmObjectCollection;

{$R *.dfm}

function FormRaceList: TFormRaceList;
begin
  if vFormRaceList = nil then vFormRaceList := TFormRaceList.Create(nil);
  Result := vFormRaceList;
end;

procedure ReleaseFormRaceList;
begin
  if vFormRaceList <> nil then
  begin
    vFormRaceList.Free;
    vFormRaceList := nil;
  end;
end;

procedure TFormRaceList.SetClassRaces(Value: TXRaces);
begin
  FRaces := Value;
  if FRaces <> nil then
  begin
    FChanged := False;
    RefreshList;
    DisableControls;
    if ListBoxRaceList.Count > 0 then RaceListSaveAs.Enabled := True
    else RaceListSaveAs.Enabled := False;
  end;
end;

procedure TFormRaceList.SaveAs;
var
  BaseDir: AnsiString;
begin
  if (FRaces <> nil) and SaveDialogRaceList.Execute then
  begin
    Filename := SaveDialogRaceList.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FRaces.SaveToFile(Filename);
    ClassRaces := FRaces;
  end;
end;

procedure TFormRaceList.Save;
begin
  if FRaces <> nil then FRaces.SaveToFile(Filename);
end;

procedure TFormRaceList.RefreshList;
var
  I: Integer;
begin
  ListBoxRaceList.Clear;
  for I := 0 to FRaces.Count - 1 do
    ListBoxRaceList.Items.Add(FRaces.GetRaceByIndex(I).Name);
end;

procedure TFormRaceList.DisableControls;
begin
  DisableEvents;
  CheckBoxRaceEnabled.Checked := False;
  CheckBoxRaceEnabled.Enabled := False;
  LabelRaceListDescription.Enabled := False;
  MemoRaceListDescription.Clear;
  MemoRaceListDescription.Enabled := False;
  ButtonRaceNameEdit.Enabled := False;
  ButtonRaceRemove.Enabled := False;
  LabelRaceListPriority.Enabled := False;
  EditRaceListPriority.Text := '';
  EditRaceListPriority.Enabled := False;
  LabelTag.Enabled := False;
  EditTag.Text := '';
  EditTag.Enabled := False;
  LabelRaceListObjectCollection.Enabled := False;
  EditRaceListObjectCollection.Text := '';
  EditRaceListObjectCollection.Enabled := False;
  ButtonRaceListObjectCollectionEdit.Enabled := False;
  CheckBoxRaceListGlobalStateMachineEnabled.Checked := False;
  CheckBoxRaceListGlobalStateMachineEnabled.Enabled := False;
  LabelRaceListGlobalStateMachine.Enabled := False;
  EditRaceListGlobalStateMachine.Text := '';
  EditRaceListGlobalStateMachine.Enabled := False;
  ButtonRaceListGlobalStateMachineEdit.Enabled := False;
  LabelRaceListGlobalStateMachineInterval.Enabled := False;
  EditRaceListGlobalStateMachineInterval.Text := '';
  EditRaceListGlobalStateMachineInterval.Enabled := False;
  CheckBoxRaceListGroupsStateMachineEnabled.Checked := False;
  CheckBoxRaceListGroupsStateMachineEnabled.Enabled := False;
  LabelRaceListGroupsStateMachine.Enabled := False;
  EditRaceListGroupsStateMachine.Text := '';
  EditRaceListGroupsStateMachine.Enabled := False;
  ButtonRaceListGroupsStateMachineEdit.Enabled := False;
  LabelRaceListGroupsStateMachineInterval.Enabled := False;
  EditRaceListGroupsStateMachineInterval.Text := '';
  EditRaceListGroupsStateMachineInterval.Enabled := False;
  EnableEvents;
end;

procedure TFormRaceList.DisableEvents;
begin
  CheckBoxRaceEnabled.OnClick := nil;
  CheckBoxRaceListGlobalStateMachineEnabled.OnClick := nil;
  CheckBoxRaceListGroupsStateMachineEnabled.OnClick := nil;
  MemoRaceListDescription.OnChange := nil;
  EditRaceListPriority.OnChange := nil;
  EditRaceListObjectCollection.OnChange := nil;
  EditRaceListGlobalStateMachine.OnChange := nil;
  EditRaceListGlobalStateMachineInterval.OnChange := nil;
  EditRaceListGroupsStateMachine.OnChange := nil;
  EditRaceListGroupsStateMachineInterval.OnChange := nil;
  EditTag.OnChange := nil;
end;

procedure TFormRaceList.EnableEvents;
begin
  CheckBoxRaceEnabled.OnClick := CheckBoxRaceEnabledClick;
  CheckBoxRaceListGlobalStateMachineEnabled.OnClick := CheckBoxRaceListGlobalStateMachineEnabledClick;
  CheckBoxRaceListGroupsStateMachineEnabled.OnClick := CheckBoxRaceListGroupsStateMachineEnabledClick;
  MemoRaceListDescription.OnChange := MemoRaceListDescriptionChange;
  EditRaceListPriority.OnChange := EditRaceListPriorityChange;
  EditRaceListObjectCollection.OnChange := EditRaceListObjectCollectionChange;
  EditRaceListGlobalStateMachine.OnChange := EditRaceListGlobalStateMachineChange;
  EditRaceListGlobalStateMachineInterval.OnChange := EditRaceListGlobalStateMachineIntervalChange;
  EditRaceListGroupsStateMachine.OnChange := EditRaceListGroupsStateMachineChange;
  EditRaceListGroupsStateMachineInterval.OnChange := EditRaceListGroupsStateMachineIntervalChange;
  EditTag.OnChange := EditTagChange;
end;

procedure TFormRaceList.EnableControls;
begin
  DisableEvents;
  CheckBoxRaceEnabled.Enabled := True;
  CheckBoxRaceEnabled.Checked := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Enabled;
  LabelRaceListDescription.Enabled := True;
  MemoRaceListDescription.Text := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Description;
  MemoRaceListDescription.Enabled := True;
  ButtonRaceNameEdit.Enabled := True;
  ButtonRaceRemove.Enabled := True;
  LabelRaceListPriority.Enabled := True;
  EditRaceListPriority.Enabled := True;
  EditRaceListPriority.Text := IntToStr(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Priority);
  LabelTag.Enabled := True;
  EditTag.Enabled := True;
  EditTag.Text := IntToStr(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Tag);
  LabelRaceListObjectCollection.Enabled := True;
  EditRaceListObjectCollection.Text := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).ObjectCollection.FileName;
  EditRaceListObjectCollection.Enabled := True;
  ButtonRaceListObjectCollectionEdit.Enabled := True;
  CheckBoxRaceListGlobalStateMachineEnabled.Enabled := True;
  CheckBoxRaceListGlobalStateMachineEnabled.Checked := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachineEnabled;
  LabelRaceListGlobalStateMachine.Enabled := True;
  EditRaceListGlobalStateMachine.Enabled := True;
  EditRaceListGlobalStateMachine.Text := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachine.FFileScript;
  ButtonRaceListGlobalStateMachineEdit.Enabled := True;
  LabelRaceListGlobalStateMachineInterval.Enabled := True;
  EditRaceListGlobalStateMachineInterval.Enabled := True;
  EditRaceListGlobalStateMachineInterval.Text := IntToStr(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachineInterval);
  CheckBoxRaceListGroupsStateMachineEnabled.Enabled := True;
  CheckBoxRaceListGroupsStateMachineEnabled.Checked := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachineEnabled;
  LabelRaceListGroupsStateMachine.Enabled := True;
  EditRaceListGroupsStateMachine.Enabled := True;
  EditRaceListGroupsStateMachine.Text := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachine.FFileScript;
  ButtonRaceListGroupsStateMachineEdit.Enabled := True;
  LabelRaceListGroupsStateMachineInterval.Enabled := True;
  EditRaceListGroupsStateMachineInterval.Enabled := True;
  EditRaceListGroupsStateMachineInterval.Text := IntToStr(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachineInterval);
  EnableEvents;
end;

procedure TFormRaceList.RaceListOpenClick(Sender: TObject);
var
  BaseDir: AnsiString;
begin
  if (FRaces <> nil) and OpenDialogRaceList.Execute then
  begin
    Filename := OpenDialogRaceList.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FRaces.LoadFromFile(Filename);
    ClassRaces := FRaces;
    RaceListSaveAs.Enabled := True;
  end;
end;

procedure TFormRaceList.ListBoxRaceListClick(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then EnableControls;
end;

procedure TFormRaceList.RaceListSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormRaceList.EditRaceListPriorityChange(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Priority := StrToIntDef(EditRaceListPriority.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceEnabledClick(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Enabled := CheckBoxRaceEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormRaceList.MemoRaceListDescriptionChange(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Description := MemoRaceListDescription.Text;
    FChanged := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceListGlobalStateMachineEnabledClick(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachineEnabled := CheckBoxRaceListGlobalStateMachineEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineIntervalChange(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachineInterval := StrToIntDef(EditRaceListGlobalStateMachineInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormRaceList.CheckBoxRaceListGroupsStateMachineEnabledClick(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachineEnabled := CheckBoxRaceListGroupsStateMachineEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineIntervalChange(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachineInterval := StrToIntDef(EditRaceListGroupsStateMachineInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormRaceList.ButtonRaceAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FRaces <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FRaces.AddRace;
      FRaces.GetRaceByIndex(FRaces.Count - 1).Name := S;
      RefreshList;
      RaceListSaveAs.Enabled := True;
      FChanged := True;
    end;
  end;
end;

procedure TFormRaceList.ButtonRaceNameEditClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FRaces <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FChanged := True;
      FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Name := S;
      ListBoxRaceList.Items[ListBoxRaceList.ItemIndex] := S;
    end;
  end;
end;

procedure TFormRaceList.ButtonRaceRemoveClick(Sender: TObject);
begin
  if FRaces <> nil then
  begin
    FChanged := True;
    FRaces.DeleteRace(ListBoxRaceList.ItemIndex);
    RefreshList;
    DisableControls;
    if ListBoxRaceList.Count = 0 then RaceListSaveAs.Enabled := False;
  end;
end;

procedure TFormRaceList.ButtonRaceListObjectCollectionEditClick(Sender: TObject);
begin
  if FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex) <> nil then
  begin
    FormObjectCollection.FileName := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).ObjectCollection.FileName;
    FormObjectCollection.ClassObjectCollection := FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).ObjectCollection;
    FormObjectCollection.ShowModal;
    ClassRaces := FRaces;
  end;
end;

procedure TFormRaceList.ButtonRaceListGlobalStateMachineEditClick(Sender: TObject);
begin
  if FRaces <> nil then
  begin
    AIXEditor.SetStateMachine(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TFormRaceList.ButtonRaceListGroupsStateMachineEditClick(Sender: TObject);
begin
  if FRaces <> nil then
  begin
    AIXEditor.SetStateMachine(FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TFormRaceList.EditRaceListObjectCollectionChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex) <> nil) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).ObjectCollection.FileName := EditRaceListObjectCollection.Text;
    FChanged := True;
  end;
end;

procedure TFormRaceList.EditRaceListGlobalStateMachineChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex) <> nil) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GlobalStateMachine.FFileScript := EditRaceListGlobalStateMachine.Text;
    FChanged := True;
  end;
end;

procedure TFormRaceList.EditRaceListGroupsStateMachineChange(Sender: TObject);
begin
  if (ListBoxRaceList.ItemIndex >= 0) and (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) and
    (FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex) <> nil) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).GroupsStateMachine.FFileScript := EditRaceListGroupsStateMachine.Text;
    FChanged := True;
  end;
end;

procedure TFormRaceList.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FRaces <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if Filename = '' then SaveAs else Save;
end;

procedure TFormRaceList.EditTagChange(Sender: TObject);
begin
  if (FRaces <> nil) and (ListBoxRaceList.ItemIndex >= 0) and
    (ListBoxRaceList.ItemIndex < ListBoxRaceList.Count) then
  begin
    FRaces.GetRaceByIndex(ListBoxRaceList.ItemIndex).Tag := StrToIntDef(EditTag.Text, 0);
    FChanged := True;
  end;
end;

initialization
finalization
  ReleaseFormRaceList;
end.
