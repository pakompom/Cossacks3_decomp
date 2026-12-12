unit frmProject;

interface

uses Classes, Forms, Controls, Dialogs, Buttons, StdCtrls, XProject;

type
  TFormProject = class(TForm) // @size $330
  published
    LabelProjectName: TLabel; // @offset $2F8
    EditProjectName: TEdit; // @offset $2FC
    LabelResource: TLabel; // @offset $300
    EditResource: TEdit; // @offset $304
    LabelProfile: TLabel; // @offset $308
    LabelProjectFileName: TLabel; // @offset $30C
    ButtonResource: TButton; // @offset $310
    OpenDialog: TOpenDialog; // @offset $314
    SaveDialog: TSaveDialog; // @offset $318
    ComboBoxProfile: TComboBox; // @offset $31C
    SpeedButtonCreateProfile: TSpeedButton; // @offset $320
    SpeedButtonDeleteProfile: TSpeedButton; // @offset $324
    ButtonStateMachine: TButton; // @offset $328
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $6DE130
    procedure FormCreate(Sender: TObject); // @addr $6DE014
    procedure EditProjectNameChange(Sender: TObject); // @addr $6DE01C
    procedure ButtonResourceClick(Sender: TObject); // @addr $6DE07C
    procedure FormShow(Sender: TObject); // @addr $6DE1B8
    procedure ComboBoxProfileChange(Sender: TObject); // @addr $6DE1C0
    procedure SpeedButtonCreateProfileClick(Sender: TObject); // @addr $6DE220
    procedure SpeedButtonDeleteProfileClick(Sender: TObject); // @addr $6DE2D4
    procedure ButtonStateMachineClick(Sender: TObject); // @addr $6DE328
  private
    FProject: TXProject; // @offset $32C
    procedure SetProject(Value: TXProject); // @addr $6DDE2C
  published
    property Project: TXProject read FProject write SetProject;
  end;

function FormProject: TFormProject; // @addr $6DDDEC
procedure ReleaseFormProject; // @addr $6DDE10

var
  vFormProject: TFormProject; // @addr $A3A030

implementation

uses SysUtils, XMisc, frmAIXEditor;

{$R *.dfm}

resourcestring
  SSaveProject = 'Save changes to project ?';

function FormProject: TFormProject;
begin
  if vFormProject = nil then vFormProject := TFormProject.Create(nil);
  Result := vFormProject;
end;

procedure ReleaseFormProject;
begin
  if vFormProject <> nil then
  begin
    vFormProject.Free;
    vFormProject := nil;
  end;
end;

procedure TFormProject.SetProject(Value: TXProject);
var
  I: Integer;
begin
  FProject := nil;
  ComboBoxProfile.OnChange := nil;
  ComboBoxProfile.Clear;
  EditProjectName.Enabled := False;
  EditResource.Enabled := False;
  ComboBoxProfile.Enabled := False;
  EditProjectName.Text := '';
  EditResource.Text := '';
  ComboBoxProfile.Clear;
  ButtonResource.Enabled := False;
  LabelProjectFileName.Caption := '';
  if Value <> nil then
  begin
    EditProjectName.Enabled := True;
    EditResource.Enabled := True;
    EditProjectName.Text := Value.FProjectName;
    EditResource.Text := Value.Resources.FileName;
    LabelProjectFileName.Caption := Value.FProjectFileName;
    ButtonResource.Enabled := True;
    ComboBoxProfile.Enabled := True;
    Value.UserProfile.RefreshProfilesList;
    for I := 0 to Value.UserProfile.GetProfilesCount - 1 do
    begin
      ComboBoxProfile.AddItem(Value.UserProfile.GetProfileNameByIndex(I), nil);
      if SameText(Value.UserProfile.GetProfileNameByIndex(I), Value.UserProfile.FProfileName) then
        ComboBoxProfile.ItemIndex := I;
    end;
    ComboBoxProfile.OnChange := ComboBoxProfileChange;
    FProject := Value;
  end;
end;

procedure TFormProject.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormProject.EditProjectNameChange(Sender: TObject);
begin
  if FProject <> nil then FProject.FProjectName := EditProjectName.Text;
end;

procedure TFormProject.ButtonResourceClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormProject.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
    case MessageDlg(SSaveProject, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FProject.SaveToFileProject(FProject.FProjectFileName);
      mrCancel: Action := caNone;
    end;
end;

procedure TFormProject.FormShow(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormProject.ComboBoxProfileChange(Sender: TObject);
begin
  if FProject <> nil then FProject.UserProfile.SelectProfile(ComboBoxProfile.Text);
end;

procedure TFormProject.SpeedButtonCreateProfileClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProject <> nil then
  begin
    S := '';
    if InputQuery('Create new profile', 'Profile name', S) then
    begin
      FProject.UserProfile.CreateProfile(S);
      Project := FProject;
    end;
  end;
end;

procedure TFormProject.SpeedButtonDeleteProfileClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.UserProfile.DeleteProfile(FProject.UserProfile.FProfileName);
    FProject.UserProfile.SelectProfile('player0');
    Project := FProject;
  end;
end;

procedure TFormProject.ButtonStateMachineClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    AIXEditor.SetStateMachine(FProject.UserProfile.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

initialization
finalization
  ReleaseFormProject;
end.
