unit frmMaterialLibraryInterfaceCollection;

interface

uses Classes, Controls, Forms, StdCtrls, Dialogs, XProject, XMaterialLibraryInterface;

type
  TFormMaterialLibraryInterfaceCollection = class(TForm) // @size $330
  published
    ListBoxMaterialLibraryInterface: TListBox; // @offset $2F8
    ButtonOpen: TButton; // @offset $2FC
    ButtonSave: TButton; // @offset $300
    LabelName: TLabel; // @offset $304
    EditName: TEdit; // @offset $308
    LabelFileName: TLabel; // @offset $30C
    EditFileName: TEdit; // @offset $310
    CheckBoxLoaded: TCheckBox; // @offset $314
    ButtonMaterialLibrary: TButton; // @offset $318
    ButtonAdd: TButton; // @offset $31C
    ButtonRemove: TButton; // @offset $320
    OpenDialog: TOpenDialog; // @offset $324
    SaveDialog: TSaveDialog; // @offset $328
    procedure FormCreate(Sender: TObject); // @addr $62118C
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $621194
    procedure ListBoxMaterialLibraryInterfaceClick(Sender: TObject); // @addr $621228
    procedure EditNameChange(Sender: TObject); // @addr $6212B4
    procedure EditFileNameChange(Sender: TObject); // @addr $621318
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $62137C
    procedure ButtonAddClick(Sender: TObject); // @addr $621400
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6214FC
    procedure ButtonOpenClick(Sender: TObject); // @addr $621598
    procedure ButtonSaveClick(Sender: TObject); // @addr $62161C
    procedure FormShow(Sender: TObject); // @addr $621690
  private
    FProject: TXProject; // @offset $32C
    procedure SetProject(Value: TXProject); // @addr $620FB0
    function GetSelected: TXMaterialLibraryInterfaceItem; // @addr $6210F0
    procedure RefreshList; // @addr $621124
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXMaterialLibraryInterfaceItem read GetSelected;
  end;

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection; // @addr $620F70
procedure ReleaseFormMaterialLibraryInterfaceCollection; // @addr $620F94

var
  vFormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection; // @addr $A39440

implementation

uses SysUtils, frmMaterialLibrary;

{$R *.dfm}

resourcestring
  SSaveProject = 'Save changes to project ?';

function FormMaterialLibraryInterfaceCollection: TFormMaterialLibraryInterfaceCollection;
begin
  if vFormMaterialLibraryInterfaceCollection = nil then
    vFormMaterialLibraryInterfaceCollection := TFormMaterialLibraryInterfaceCollection.Create(nil);
  Result := vFormMaterialLibraryInterfaceCollection;
end;

procedure ReleaseFormMaterialLibraryInterfaceCollection;
begin
  if vFormMaterialLibraryInterfaceCollection <> nil then
  begin
    vFormMaterialLibraryInterfaceCollection.Free;
    vFormMaterialLibraryInterfaceCollection := nil;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.SetProject(Value: TXProject);
var
  I: Integer;
begin
  FProject := nil;
  ListBoxMaterialLibraryInterface.Clear;
  EditName.Text := '';
  EditFileName.Text := '';
  CheckBoxLoaded.Checked := False;
  ListBoxMaterialLibraryInterface.Enabled := False;
  EditName.Enabled := False;
  EditFileName.Enabled := False;
  CheckBoxLoaded.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  ButtonMaterialLibrary.Enabled := False;
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  if Value <> nil then
  begin
    for I := 0 to Value.Resources.MaterialLibraryInterfaceCollection.Count - 1 do
      ListBoxMaterialLibraryInterface.Items.Add(
        Value.Resources.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterfaceName);
    ListBoxMaterialLibraryInterface.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    ButtonAdd.Enabled := True;
    FProject := Value;
  end;
end;

function TFormMaterialLibraryInterfaceCollection.GetSelected: TXMaterialLibraryInterfaceItem;
begin
  if FProject <> nil then
    Result := FProject.Resources.MaterialLibraryInterfaceCollection.GetItems(ListBoxMaterialLibraryInterface.ItemIndex)
  else Result := nil;
end;

procedure TFormMaterialLibraryInterfaceCollection.RefreshList;
var
  I: Integer;
begin
  ListBoxMaterialLibraryInterface.Clear;
  if FProject <> nil then
    for I := 0 to FProject.Resources.MaterialLibraryInterfaceCollection.Count - 1 do
      ListBoxMaterialLibraryInterface.Items.Add(
        FProject.Resources.MaterialLibraryInterfaceCollection.GetItems(I).MaterialLibraryInterfaceName);
end;

procedure TFormMaterialLibraryInterfaceCollection.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormMaterialLibraryInterfaceCollection.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
    case MessageDlg(SSaveProject, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FProject.Resources.MaterialLibraryInterfaceCollection.SaveToFile(
        FProject.Resources.MaterialLibraryInterfaceCollectionFileName);
      mrCancel: Action := caNone;
    end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ListBoxMaterialLibraryInterfaceClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    EditName.Text := Selected.MaterialLibraryInterfaceName;
    EditName.Enabled := True;
    EditFileName.Text := Selected.MaterialLibraryInterfaceFileName;
    EditFileName.Enabled := True;
    CheckBoxLoaded.Checked := Selected.MaterialLibraryInterfaceLoaded;
    ButtonMaterialLibrary.Enabled := True;
    ButtonRemove.Enabled := True;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.EditNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.MaterialLibraryInterfaceName := EditName.Text;
end;

procedure TFormMaterialLibraryInterfaceCollection.EditFileNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.MaterialLibraryInterfaceFileName := EditFileName.Text;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Selected <> nil then
    if not Selected.MaterialLibraryInterfaceLoaded then
    begin
      Selected.MaterialLibraryInterfaceLoaded := True;
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
      Selected.MaterialLibraryInterfaceLoaded := False;
    end
    else
    begin
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
    end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonAddClick(Sender: TObject);
var
  S: AnsiString;
  Item: TXMaterialLibraryInterfaceItem;
begin
  if FProject <> nil then
  begin
    S := 'MaterialLibraryInterfaceName' + IntToStr(FProject.Resources.MaterialLibraryInterfaceCollection.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      Item := FProject.Resources.MaterialLibraryInterfaceCollection.Add;
      Item.MaterialLibraryInterfaceName := S;
      RefreshList;
    end;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FProject.Resources.MaterialLibraryInterfaceCollection.Delete(Selected.Index);
    RefreshList;
    EditName.Text := '';
    EditName.Enabled := False;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    CheckBoxLoaded.Checked := False;
    ButtonMaterialLibrary.Enabled := False;
    ButtonRemove.Enabled := False;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonOpenClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.MaterialLibraryInterfaceCollection.LoadFromFile(OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormMaterialLibraryInterfaceCollection.ButtonSaveClick(Sender: TObject);
begin
  if (FProject <> nil) and SaveDialog.Execute then
    FProject.Resources.MaterialLibraryInterfaceCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMaterialLibraryInterfaceCollection.FormShow(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

initialization
finalization
  ReleaseFormMaterialLibraryInterfaceCollection;
end.
