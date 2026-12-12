unit frmPlayers;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XPlayer;

type
  TFormPlayers = class(TForm) // @size $3BC
  published
    ListBoxPlayers: TListBox; // @offset $2F8
    LabelPlayers: TLabel; // @offset $2FC
    CheckBoxPlayersEnabled: TCheckBox; // @offset $300
    ButtonPlayersAdd: TButton; // @offset $304
    ButtonPlayersRemove: TButton; // @offset $308
    EditPlayersName: TEdit; // @offset $30C
    LabelPlayersName: TLabel; // @offset $310
    ComboBoxPlayersRace: TComboBox; // @offset $314
    LabelPlayersRace: TLabel; // @offset $318
    ComboBoxPlayersControlMode: TComboBox; // @offset $31C
    LabelPlayersControlMode: TLabel; // @offset $320
    EditPlayersPriority: TEdit; // @offset $324
    LabelPlayersPriority: TLabel; // @offset $328
    CheckBoxPlayersGlobalStateMachineEnabled: TCheckBox; // @offset $32C
    ButtonPlayersGlobalStateMachine: TButton; // @offset $330
    ButtonPlayersGroupsStateMachine: TButton; // @offset $334
    CheckBoxPlayersGroupsStateMachineEnabled: TCheckBox; // @offset $338
    EditGlobalStateMachineInterval: TEdit; // @offset $33C
    EditPlayersGroupsStateMachineInterval: TEdit; // @offset $340
    LabelPlayersGlobalStateMachineInterval: TLabel; // @offset $344
    LabelPlayersGroupsStateMachineInterval: TLabel; // @offset $348
    ListBoxPlayersFriends: TListBox; // @offset $34C
    ListBoxPlayersNeutral: TListBox; // @offset $350
    ListBoxPlayersEnemys: TListBox; // @offset $354
    LabelPlayersFriends: TLabel; // @offset $358
    LabelPlayersNeutralPlayers: TLabel; // @offset $35C
    LabelPlayersEnemy: TLabel; // @offset $360
    ButtonPlayersIncludeFriendPlayer: TButton; // @offset $364
    ButtonPlayersExcludeFriendPlayer: TButton; // @offset $368
    ButtonPlayersIncludeEnemyPlayer: TButton; // @offset $36C
    ButtonPlayersExcludeEnemyPlayer: TButton; // @offset $370
    LabelGlobalAfterLoadStateName: TLabel; // @offset $374
    EditGlobalAfterLoadStateName: TEdit; // @offset $378
    LabelGlobalBeforeSaveStateName: TLabel; // @offset $37C
    EditGlobalBeforeSaveStateName: TEdit; // @offset $380
    LabelGroupsAfterLoadStateName: TLabel; // @offset $384
    EditGroupsAfterLoadStateName: TEdit; // @offset $388
    LabelGroupsBeforeSaveStateName: TLabel; // @offset $38C
    EditGroupsBeforeSaveStateName: TEdit; // @offset $390
    ButtonPlayersArmies: TButton; // @offset $394
    ButtonImport: TButton; // @offset $398
    ButtonExport: TButton; // @offset $39C
    SaveDialog: TSaveDialog; // @offset $3A0
    OpenDialog: TOpenDialog; // @offset $3A4
    LabelDefaultPlayer: TLabel; // @offset $3A8
    ComboBoxGUIPlayer: TComboBox; // @offset $3AC
    ButtonMoveToPlayer: TButton; // @offset $3B0
    cbStaticPlayer: TCheckBox; // @offset $3B4
    procedure EditPlayersPriorityChange(Sender: TObject); // @addr $711570
    procedure EditPlayersNameChange(Sender: TObject); // @addr $7115F0
    procedure ComboBoxPlayersRaceChange(Sender: TObject); // @addr $7116A8
    procedure ComboBoxPlayersControlModeChange(Sender: TObject); // @addr $711744
    procedure CheckBoxPlayersEnabledClick(Sender: TObject); // @addr $7117E4
    procedure EditGlobalStateMachineIntervalChange(Sender: TObject); // @addr $711820
    procedure CheckBoxPlayersGroupsStateMachineEnabledClick(Sender: TObject); // @addr $71189C
    procedure EditPlayersGroupsStateMachineIntervalChange(Sender: TObject); // @addr $7118D8
    procedure CheckBoxPlayersGlobalStateMachineEnabledClick(Sender: TObject); // @addr $711954
    procedure ListBoxPlayersClick(Sender: TObject); // @addr $711990
    procedure ButtonPlayersGlobalStateMachineClick(Sender: TObject); // @addr $7119F8
    procedure ButtonPlayersGroupsStateMachineClick(Sender: TObject); // @addr $711A54
    procedure ButtonPlayersAddClick(Sender: TObject); // @addr $711AB0
    procedure ButtonPlayersRemoveClick(Sender: TObject); // @addr $711BC8
    procedure ListBoxPlayersFriendsClick(Sender: TObject); // @addr $711C08
    procedure ListBoxPlayersNeutralClick(Sender: TObject); // @addr $711C5C
    procedure ListBoxPlayersEnemysClick(Sender: TObject); // @addr $711CF8
    procedure ButtonPlayersIncludeFriendPlayerClick(Sender: TObject); // @addr $711D4C
    procedure ButtonPlayersExcludeFriendPlayerClick(Sender: TObject); // @addr $711DF8
    procedure ButtonPlayersIncludeEnemyPlayerClick(Sender: TObject); // @addr $711EA4
    procedure ButtonPlayersExcludeEnemyPlayerClick(Sender: TObject); // @addr $711F50
    procedure EditGlobalAfterLoadStateNameChange(Sender: TObject); // @addr $711FFC
    procedure EditGlobalBeforeSaveStateNameChange(Sender: TObject); // @addr $712074
    procedure EditGroupsAfterLoadStateNameChange(Sender: TObject); // @addr $7120EC
    procedure EditGroupsBeforeSaveStateNameChange(Sender: TObject); // @addr $712164
    procedure ButtonPlayersArmiesClick(Sender: TObject); // @addr $7121DC
    procedure ButtonExportClick(Sender: TObject); // @addr $712240
    procedure ButtonImportClick(Sender: TObject); // @addr $7122C4
    procedure ComboBoxGUIPlayerChange(Sender: TObject); // @addr $712348
    procedure ButtonMoveToPlayerClick(Sender: TObject); // @addr $7123C8
    procedure cbStaticPlayerClick(Sender: TObject); // @addr $7124E8
  private
    FPlayers: TXPlayers; // @offset $3B8
  public
    procedure RefreshPlayers; // @addr $7108A4
    procedure DisableControls; // @addr $710A30
    procedure EnableControls; // @addr $710DE4
    procedure RefreshPlayer; // @addr $710FA4
    procedure DisableRelationButtons; // @addr $7112E8
    procedure RefreshNeutral; // @addr $711324
    procedure RefreshEnemies; // @addr $7113FC
    procedure RefreshFriends; // @addr $711478
    procedure SetPlayers(Value: TXPlayers); // @addr $7114F4
  end;

procedure ReleaseFormPlayers; // @addr $710888
function FormPlayers: TFormPlayers; // @addr $710864

var
  vFormPlayers: TFormPlayers; // @addr $A3A148

implementation

uses SysUtils, Math, XProject, XTypes, frmTools, frmAIXEditor, frmArmy;

{$R *.dfm}

function FormPlayers: TFormPlayers;
begin
  if vFormPlayers = nil then vFormPlayers := TFormPlayers.Create(nil);
  Result := vFormPlayers;
end;

procedure ReleaseFormPlayers;
begin
  if vFormPlayers <> nil then
  begin
    vFormPlayers.Free;
    vFormPlayers := nil;
  end;
end;

procedure TFormPlayers.RefreshPlayers;
var
  I, Index: Integer;
begin
  Index := ListBoxPlayers.ItemIndex;
  if Index = -1 then Index := 0;
  ComboBoxGUIPlayer.Clear;
  ListBoxPlayers.Clear;
  for I := 0 to FPlayers.Count - 1 do
  begin
    ListBoxPlayers.Items.Add(FPlayers.GetPlayer(I).FCurrentPlayerName);
    if FPlayers.GetPlayer(I).FControlModeInt = cmPlayer then
      ComboBoxGUIPlayer.AddItem(FPlayers.GetPlayer(I).FCurrentPlayerName, nil);
  end;
  if (TXProject(FPlayers.Project).FGameManager.FPlayer <> nil) and
    (ComboBoxGUIPlayer.Items.IndexOf(TXProject(FPlayers.Project).FGameManager.FPlayer.FCurrentPlayerName) < 0) then
    ComboBoxGUIPlayer.AddItem(TXProject(FPlayers.Project).FGameManager.FPlayer.FCurrentPlayerName, nil);
  if TXProject(FPlayers.Project).FGameManager.FPlayer <> nil then
    ComboBoxGUIPlayer.ItemIndex := ComboBoxGUIPlayer.Items.IndexOf(
      TXProject(FPlayers.Project).FGameManager.FPlayer.FCurrentPlayerName);
  ListBoxPlayers.ItemIndex := Math.Min(Index, ListBoxPlayers.Count - 1);
  if ListBoxPlayers.ItemIndex = -1 then DisableControls
  else ListBoxPlayersClick(ListBoxPlayers);
end;

procedure TFormPlayers.DisableControls;
begin
  ButtonPlayersRemove.Enabled := False;
  CheckBoxPlayersEnabled.OnClick := nil;
  CheckBoxPlayersEnabled.Checked := False;
  CheckBoxPlayersEnabled.Enabled := False;
  CheckBoxPlayersEnabled.OnClick := CheckBoxPlayersEnabledClick;
  LabelPlayersName.Enabled := False;
  EditPlayersName.OnChange := nil;
  EditPlayersName.Text := '';
  EditPlayersName.Enabled := False;
  EditPlayersName.OnChange := EditPlayersNameChange;
  LabelPlayersPriority.Enabled := False;
  EditPlayersPriority.OnChange := nil;
  EditPlayersPriority.Text := '';
  EditPlayersPriority.OnChange := EditPlayersPriorityChange;
  EditPlayersPriority.Enabled := False;
  LabelPlayersRace.Enabled := False;
  ComboBoxPlayersRace.OnChange := nil;
  ComboBoxPlayersRace.ItemIndex := -1;
  ComboBoxPlayersRace.Enabled := False;
  ComboBoxPlayersRace.OnChange := ComboBoxPlayersRaceChange;
  LabelPlayersControlMode.Enabled := False;
  ComboBoxPlayersControlMode.OnChange := nil;
  ComboBoxPlayersControlMode.ItemIndex := -1;
  ComboBoxPlayersControlMode.Enabled := False;
  ComboBoxPlayersControlMode.OnChange := ComboBoxPlayersControlModeChange;
  CheckBoxPlayersGlobalStateMachineEnabled.OnClick := nil;
  CheckBoxPlayersGlobalStateMachineEnabled.Checked := False;
  CheckBoxPlayersGlobalStateMachineEnabled.Enabled := False;
  CheckBoxPlayersGlobalStateMachineEnabled.OnClick := CheckBoxPlayersGlobalStateMachineEnabledClick;
  ButtonPlayersGlobalStateMachine.Enabled := False;
  LabelPlayersGlobalStateMachineInterval.Enabled := False;
  EditGlobalStateMachineInterval.OnChange := nil;
  EditGlobalStateMachineInterval.Text := '';
  EditGlobalStateMachineInterval.Enabled := False;
  EditGlobalStateMachineInterval.OnChange := EditGlobalStateMachineIntervalChange;
  CheckBoxPlayersGroupsStateMachineEnabled.OnClick := nil;
  CheckBoxPlayersGroupsStateMachineEnabled.Checked := False;
  CheckBoxPlayersGroupsStateMachineEnabled.Enabled := False;
  CheckBoxPlayersGroupsStateMachineEnabled.OnClick := CheckBoxPlayersGroupsStateMachineEnabledClick;
  ButtonPlayersGroupsStateMachine.Enabled := False;
  LabelPlayersGroupsStateMachineInterval.Enabled := False;
  EditPlayersGroupsStateMachineInterval.OnChange := nil;
  EditPlayersGroupsStateMachineInterval.Text := '';
  EditPlayersGroupsStateMachineInterval.Enabled := False;
  EditPlayersGroupsStateMachineInterval.OnChange := EditPlayersGroupsStateMachineIntervalChange;
  LabelGlobalAfterLoadStateName.Enabled := False;
  EditGlobalAfterLoadStateName.Enabled := False;
  LabelGlobalBeforeSaveStateName.Enabled := False;
  EditGlobalBeforeSaveStateName.Enabled := False;
  LabelGroupsAfterLoadStateName.Enabled := False;
  EditGroupsAfterLoadStateName.Enabled := False;
  LabelGroupsBeforeSaveStateName.Enabled := False;
  EditGroupsBeforeSaveStateName.Enabled := False;
  ButtonImport.Enabled := False;
  ButtonExport.Enabled := False;
  LabelPlayersFriends.Enabled := False;
  ListBoxPlayersFriends.Clear;
  ListBoxPlayersFriends.Enabled := False;
  LabelPlayersNeutralPlayers.Enabled := False;
  ListBoxPlayersNeutral.Clear;
  ListBoxPlayersNeutral.Enabled := False;
  ListBoxPlayersEnemys.Clear;
  LabelPlayersEnemy.Enabled := False;
  ListBoxPlayersEnemys.Enabled := False;
end;

procedure TFormPlayers.EnableControls;
begin
  ButtonPlayersRemove.Enabled := True;
  CheckBoxPlayersEnabled.Enabled := True;
  LabelPlayersName.Enabled := True;
  EditPlayersName.Enabled := True;
  LabelPlayersPriority.Enabled := True;
  EditPlayersPriority.Enabled := True;
  LabelPlayersRace.Enabled := True;
  ComboBoxPlayersRace.Enabled := True;
  LabelPlayersControlMode.Enabled := True;
  ComboBoxPlayersControlMode.Enabled := True;
  CheckBoxPlayersGlobalStateMachineEnabled.Enabled := True;
  LabelPlayersGlobalStateMachineInterval.Enabled := True;
  ButtonPlayersGlobalStateMachine.Enabled := True;
  EditGlobalStateMachineInterval.Enabled := True;
  CheckBoxPlayersGroupsStateMachineEnabled.Enabled := True;
  LabelPlayersGroupsStateMachineInterval.Enabled := True;
  ButtonPlayersGroupsStateMachine.Enabled := True;
  EditPlayersGroupsStateMachineInterval.Enabled := True;
  LabelGlobalAfterLoadStateName.Enabled := True;
  EditGlobalAfterLoadStateName.Enabled := True;
  LabelGlobalBeforeSaveStateName.Enabled := True;
  EditGlobalBeforeSaveStateName.Enabled := True;
  LabelGroupsAfterLoadStateName.Enabled := True;
  EditGroupsAfterLoadStateName.Enabled := True;
  LabelGroupsBeforeSaveStateName.Enabled := True;
  EditGroupsBeforeSaveStateName.Enabled := True;
  ButtonImport.Enabled := True;
  ButtonExport.Enabled := True;
  LabelPlayersFriends.Enabled := True;
  ListBoxPlayersFriends.Enabled := True;
  LabelPlayersNeutralPlayers.Enabled := True;
  ListBoxPlayersNeutral.Enabled := True;
  LabelPlayersEnemy.Enabled := True;
  ListBoxPlayersEnemys.Enabled := True;
end;

procedure TFormPlayers.RefreshPlayer;
var
  Index: Integer;
begin
  CheckBoxPlayersEnabled.OnClick := nil;
  CheckBoxPlayersEnabled.Checked := FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).GetEnabled;
  CheckBoxPlayersEnabled.OnClick := CheckBoxPlayersEnabledClick;
  EditPlayersName.OnChange := nil;
  EditPlayersName.Text := FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FCurrentPlayerName;
  EditPlayersName.OnChange := EditPlayersNameChange;
  EditPlayersPriority.OnChange := nil;
  EditPlayersPriority.Text := IntToStr(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FProgressCounter);
  EditPlayersPriority.OnChange := EditPlayersPriorityChange;
  TXFrmTools.SetValue(EditGlobalAfterLoadStateName, FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGlobalAfterLoadStateName);
  TXFrmTools.SetValue(EditGlobalBeforeSaveStateName, FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGlobalBeforeSaveStateName);
  TXFrmTools.SetValue(EditGroupsAfterLoadStateName, FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsAfterLoadStateName);
  TXFrmTools.SetValue(EditGroupsBeforeSaveStateName, FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsBeforeSaveStateName);
  Index := ComboBoxPlayersRace.Items.IndexOf(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FRace.FName);
  if Index >= 0 then ComboBoxPlayersRace.ItemIndex := Index
  else ComboBoxPlayersRace.ItemIndex := -1;
  ComboBoxPlayersControlMode.ItemIndex := Ord(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FControlModeInt);
  CheckBoxPlayersGlobalStateMachineEnabled.Checked := FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FsGlobalStateMachineEnabled;
  EditGlobalStateMachineInterval.Text := IntToStr(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGlobalStateMachineInterval);
  CheckBoxPlayersGroupsStateMachineEnabled.Checked := FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsStateMachineEnabled;
  EditPlayersGroupsStateMachineInterval.Text := IntToStr(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsStateMachineInterval);
end;

procedure TFormPlayers.DisableRelationButtons;
begin
  ButtonPlayersIncludeFriendPlayer.Enabled := False;
  ButtonPlayersExcludeFriendPlayer.Enabled := False;
  ButtonPlayersIncludeEnemyPlayer.Enabled := False;
  ButtonPlayersExcludeEnemyPlayer.Enabled := False;
end;

procedure TFormPlayers.RefreshNeutral;
var
  I: Integer;
begin
  ListBoxPlayersNeutral.Clear;
  for I := 0 to FPlayers.Count - 1 do
    if (I <> ListBoxPlayers.ItemIndex) and
      not FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).IsEnemyPlayer(FPlayers.GetPlayer(I)) and
      not FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).IsFriendPlayer(FPlayers.GetPlayer(I)) then
      ListBoxPlayersNeutral.Items.Add(FPlayers.GetPlayer(I).FCurrentPlayerName);
end;

procedure TFormPlayers.RefreshEnemies;
var
  I: Integer;
begin
  ListBoxPlayersEnemys.Clear;
  for I := 0 to FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).CountOfEnemyPlayers - 1 do
    ListBoxPlayersEnemys.Items.Add(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).GetEnemyPlayer(I).FCurrentPlayerName);
end;

procedure TFormPlayers.RefreshFriends;
var
  I: Integer;
begin
  ListBoxPlayersFriends.Clear;
  for I := 0 to FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).CountOfFriendPlayers - 1 do
    ListBoxPlayersFriends.Items.Add(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).GetFriendPlayer(I).FCurrentPlayerName);
end;

procedure TFormPlayers.SetPlayers(Value: TXPlayers);
var
  I: Integer;
begin
  FPlayers := Value;
  if FPlayers <> nil then
  begin
    ComboBoxPlayersRace.Clear;
    for I := 0 to FPlayers.GetRaces.Count - 1 do
      ComboBoxPlayersRace.Items.Add(FPlayers.GetRaces.GetRaceByIndex(I).FName);
    DisableControls;
    DisableRelationButtons;
    RefreshPlayers;
  end;
end;

procedure TFormPlayers.EditPlayersPriorityChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FProgressCounter := StrToIntDef(EditPlayersPriority.Text, 100);
end;

procedure TFormPlayers.EditPlayersNameChange(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FCurrentPlayerName := EditPlayersName.Text;
    ListBoxPlayers.Items[ListBoxPlayers.ItemIndex] := FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FCurrentPlayerName;
  end;
end;

procedure TFormPlayers.ComboBoxPlayersRaceChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetPlayerRace(FPlayers.GetRaces.GetRaceByName(
      ComboBoxPlayersRace.Items[ComboBoxPlayersRace.ItemIndex]));
end;

procedure TFormPlayers.ComboBoxPlayersControlModeChange(Sender: TObject);
begin
  if FPlayers <> nil then
    case ComboBoxPlayersControlMode.ItemIndex of
      0: FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetControlMode(cmNone);
      1: FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetControlMode(cmPC);
      2: FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetControlMode(cmPlayer);
    end;
  RefreshPlayers;
end;

procedure TFormPlayers.CheckBoxPlayersEnabledClick(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FEnabled := CheckBoxPlayersEnabled.Checked;
end;

procedure TFormPlayers.EditGlobalStateMachineIntervalChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetGlobalStateMachineInterval(
      StrToIntDef(EditGlobalStateMachineInterval.Text, 500));
end;

procedure TFormPlayers.CheckBoxPlayersGroupsStateMachineEnabledClick(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsStateMachineEnabled := CheckBoxPlayersGroupsStateMachineEnabled.Checked;
end;

procedure TFormPlayers.EditPlayersGroupsStateMachineIntervalChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SetGroupsStateMachineInterval(
      StrToIntDef(EditPlayersGroupsStateMachineInterval.Text, 500));
end;

procedure TFormPlayers.CheckBoxPlayersGlobalStateMachineEnabledClick(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FsGlobalStateMachineEnabled := CheckBoxPlayersGlobalStateMachineEnabled.Checked;
end;

procedure TFormPlayers.ListBoxPlayersClick(Sender: TObject);
begin
  if (FPlayers <> nil) and (ListBoxPlayers.ItemIndex >= 0) and
    (ListBoxPlayers.ItemIndex < ListBoxPlayers.Count) then EnableControls;
  RefreshPlayer;
  RefreshNeutral;
  RefreshEnemies;
  RefreshFriends;
end;

procedure TFormPlayers.ButtonPlayersGlobalStateMachineClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    AIXEditor.SetStateMachine(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TFormPlayers.ButtonPlayersGroupsStateMachineClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    AIXEditor.SetStateMachine(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TFormPlayers.ButtonPlayersAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FPlayers <> nil then
  begin
    S := 'Player' + IntToStr(FPlayers.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FPlayers.Add;
      FPlayers.GetPlayer(FPlayers.Count - 1).FCurrentPlayerName := S;
      RefreshPlayers;
      ListBoxPlayers.ItemIndex := FPlayers.Count - 1;
      ListBoxPlayersClick(ListBoxPlayers);
    end;
  end;
end;

procedure TFormPlayers.ButtonPlayersRemoveClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.Delete(ListBoxPlayers.ItemIndex);
    RefreshPlayers;
    DisableControls;
    DisableRelationButtons;
  end;
end;

procedure TFormPlayers.ListBoxPlayersFriendsClick(Sender: TObject);
begin
  if (FPlayers <> nil) and (ListBoxPlayersFriends.ItemIndex >= 0) and
    (ListBoxPlayersFriends.ItemIndex < ListBoxPlayersFriends.Count) then
    ButtonPlayersExcludeFriendPlayer.Enabled := True;
end;

procedure TFormPlayers.ListBoxPlayersNeutralClick(Sender: TObject);
begin
  if (FPlayers <> nil) and (ListBoxPlayersNeutral.ItemIndex >= 0) and
    (ListBoxPlayersNeutral.ItemIndex < ListBoxPlayersNeutral.Count) then
    ButtonPlayersIncludeFriendPlayer.Enabled := True;
  ButtonPlayersIncludeEnemyPlayer.Enabled := True;
  if ListBoxPlayersFriends.ItemIndex < 0 then ButtonPlayersExcludeFriendPlayer.Enabled := False;
  if ListBoxPlayersEnemys.ItemIndex < 0 then ButtonPlayersExcludeEnemyPlayer.Enabled := False;
end;

procedure TFormPlayers.ListBoxPlayersEnemysClick(Sender: TObject);
begin
  if (FPlayers <> nil) and (ListBoxPlayersEnemys.ItemIndex >= 0) and
    (ListBoxPlayersEnemys.ItemIndex < ListBoxPlayersEnemys.Count) then
    ButtonPlayersExcludeEnemyPlayer.Enabled := True;
end;

procedure TFormPlayers.ButtonPlayersIncludeFriendPlayerClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).IncludeFriendPlayer(
      FPlayers.GetPlayerByName(ListBoxPlayersNeutral.Items[ListBoxPlayersNeutral.ItemIndex]));
    RefreshFriends;
    RefreshNeutral;
    DisableRelationButtons;
  end;
end;

procedure TFormPlayers.ButtonPlayersExcludeFriendPlayerClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).ExcludeFriendPlayer(
      FPlayers.GetPlayerByName(ListBoxPlayersFriends.Items[ListBoxPlayersFriends.ItemIndex]));
    RefreshFriends;
    RefreshNeutral;
    DisableRelationButtons;
  end;
end;

procedure TFormPlayers.ButtonPlayersIncludeEnemyPlayerClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).IncludeEnemyPlayer(
      FPlayers.GetPlayerByName(ListBoxPlayersNeutral.Items[ListBoxPlayersNeutral.ItemIndex]));
    RefreshEnemies;
    RefreshNeutral;
    DisableRelationButtons;
  end;
end;

procedure TFormPlayers.ButtonPlayersExcludeEnemyPlayerClick(Sender: TObject);
begin
  if FPlayers <> nil then
  begin
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).ExcludeEnemyPlayer(
      FPlayers.GetPlayerByName(ListBoxPlayersEnemys.Items[ListBoxPlayersEnemys.ItemIndex]));
    RefreshEnemies;
    RefreshNeutral;
    DisableRelationButtons;
  end;
end;

procedure TFormPlayers.EditGlobalAfterLoadStateNameChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGlobalAfterLoadStateName := EditGlobalAfterLoadStateName.Text;
end;

procedure TFormPlayers.EditGlobalBeforeSaveStateNameChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGlobalBeforeSaveStateName := EditGlobalBeforeSaveStateName.Text;
end;

procedure TFormPlayers.EditGroupsAfterLoadStateNameChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsAfterLoadStateName := EditGroupsAfterLoadStateName.Text;
end;

procedure TFormPlayers.EditGroupsBeforeSaveStateNameChange(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FGroupsBeforeSaveStateName := EditGroupsBeforeSaveStateName.Text;
end;

procedure TFormPlayers.ButtonPlayersArmiesClick(Sender: TObject);
begin
  if (FPlayers <> nil) and (FPlayers.GetPlayer(ListBoxPlayers.ItemIndex) <> nil) then
  begin
    FormArmy.SetArmies(FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).Armies);
    FormArmy.ShowModal;
  end;
end;

procedure TFormPlayers.ButtonExportClick(Sender: TObject);
begin
  if (FPlayers <> nil) and SaveDialog.Execute then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormPlayers.ButtonImportClick(Sender: TObject);
begin
  if (FPlayers <> nil) and OpenDialog.Execute then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).LoadFromBinFile(OpenDialog.FileName);
end;

procedure TFormPlayers.ComboBoxGUIPlayerChange(Sender: TObject);
begin
  if (FPlayers <> nil) and (ComboBoxGUIPlayer.ItemIndex >= 0) then
    TXProject(FPlayers.Project).FGameManager.SetPlayer(FPlayers.GetPlayerByName(ComboBoxGUIPlayer.Text));
end;

procedure TFormPlayers.ButtonMoveToPlayerClick(Sender: TObject);
var
  S: AnsiString;
  Target: TXPlayer;
begin
  if (FPlayers <> nil) and (ListBoxPlayers.ItemIndex >= 0) and
    (ListBoxPlayers.ItemIndex < FPlayers.Count) then
  begin
    S := 'type player name ...';
    if InputQuery('Move Selected Player to', 'Prompt', S) then
    begin
      Target := FPlayers.GetPlayerByName(S);
      if Target <> nil then FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).MoveToPlayer(Target);
    end;
  end;
end;

procedure TFormPlayers.cbStaticPlayerClick(Sender: TObject);
begin
  if FPlayers <> nil then
    FPlayers.GetPlayer(ListBoxPlayers.ItemIndex).FSkipSave := cbStaticPlayer.Checked;
end;

initialization
finalization
  ReleaseFormPlayers;
end.
