unit frmSoundCollection;

interface

uses Buttons, Classes, Controls, Dialogs, Forms, Menus, StdCtrls, XSoundLibrary;

type
  TFormSoundCollection = class(TForm) // @size $340
  published
    OpenDialogSoundCollection: TOpenDialog; // @offset $2F8
    SaveDialogSoundCollection: TSaveDialog; // @offset $2FC
    MainMenuSoundCollection: TMainMenu; // @offset $300
    MainMenuSoundCollectionFile: TMenuItem; // @offset $304
    MainMenuSoundCollectionOpen: TMenuItem; // @offset $308
    MainMenuSoundCollectionSaveAs: TMenuItem; // @offset $30C
    ListBoxSoundCollection: TListBox; // @offset $310
    ButtonSoundLibraryAdd: TButton; // @offset $314
    ButtonSoundLibraryRemove: TButton; // @offset $318
    LabelSoundLibraryName: TLabel; // @offset $31C
    EditSoundLibraryName: TEdit; // @offset $320
    ButtonSoundLibraryEdit: TButton; // @offset $324
    LabelSoundLibraryList: TLabel; // @offset $328
    SpeedButtonStayOnTop: TSpeedButton; // @offset $32C
    ButtonSoundLibraryReload: TButton; // @offset $330
    procedure MainMenuSoundCollectionOpenClick(Sender: TObject); // @addr $629A34
    procedure MainMenuSoundCollectionSaveAsClick(Sender: TObject); // @addr $629B50
    procedure ButtonSoundLibraryAddClick(Sender: TObject); // @addr $629B60
    procedure ButtonSoundLibraryRemoveClick(Sender: TObject); // @addr $629C48
    procedure ListBoxSoundCollectionClick(Sender: TObject); // @addr $629CA4
    procedure EditSoundLibraryNameChange(Sender: TObject); // @addr $629CB4
    procedure ButtonSoundLibraryEditClick(Sender: TObject); // @addr $629D74
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $629DB0
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $629E20
    procedure ButtonSoundLibraryReloadClick(Sender: TObject); // @addr $629E40
  private
    FSoundCollection: TXSoundLibraryCollection; // @offset $334
    FFileName: string; // @offset $338
    FChanged: Boolean; // @offset $33C
    procedure SetSoundCollection(Value: TXSoundLibraryCollection); // @addr $629700
    procedure RefreshList; // @addr $6299A0
    procedure EnableEdits; // @addr $62972C
    procedure DisableEdits; // @addr $629800
    procedure SaveAs; // @addr $629878
    procedure Save; // @addr $629988
  published
    property ClassSoundCollection: TXSoundLibraryCollection read FSoundCollection write SetSoundCollection;
  end;

function FormSoundCollection: TFormSoundCollection; // @addr $6296C0
procedure ReleaseFormSoundCollection; // @addr $6296E4

var
  VFormSoundCollection: TFormSoundCollection; // @addr $A39468

implementation

uses Windows, SysUtils, OSWSound, frmSoundLibrary;

{$R *.dfm}

function FormSoundCollection: TFormSoundCollection;
begin
  if VFormSoundCollection = nil then VFormSoundCollection := TFormSoundCollection.Create(nil);
  Result := VFormSoundCollection;
end;

procedure ReleaseFormSoundCollection;
begin
  if VFormSoundCollection <> nil then
  begin
    VFormSoundCollection.Free;
    VFormSoundCollection := nil;
  end;
end;

procedure TFormSoundCollection.SetSoundCollection(Value: TXSoundLibraryCollection);
begin
  FSoundCollection := Value;
  if FSoundCollection <> nil then
  begin
    MainMenuSoundCollectionSaveAs.Enabled := False;
    RefreshList;
    DisableEdits;
  end;
end;

procedure TFormSoundCollection.EnableEdits;
begin
  ButtonSoundLibraryRemove.Enabled := True;
  LabelSoundLibraryName.Enabled := True;
  EditSoundLibraryName.Enabled := True;
  EditSoundLibraryName.OnChange := nil;
  EditSoundLibraryName.Text := ClassSoundCollection.GetItems(ListBoxSoundCollection.ItemIndex).NameLibrary;
  EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
  ButtonSoundLibraryEdit.Enabled := True;
  ButtonSoundLibraryReload.Enabled := True;
end;

procedure TFormSoundCollection.DisableEdits;
begin
  ButtonSoundLibraryRemove.Enabled := False;
  LabelSoundLibraryName.Enabled := False;
  EditSoundLibraryName.OnChange := nil;
  EditSoundLibraryName.Text := '';
  EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
  EditSoundLibraryName.Enabled := False;
  ButtonSoundLibraryEdit.Enabled := False;
  ButtonSoundLibraryReload.Enabled := False;
end;

procedure TFormSoundCollection.SaveAs;
var
  Dir: string;
begin
  if (ClassSoundCollection <> nil) and SaveDialogSoundCollection.Execute then
  begin
    FFileName := SaveDialogSoundCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    ClassSoundCollection.SaveToFile(FFileName);
    SetSoundCollection(ClassSoundCollection);
  end;
end;

procedure TFormSoundCollection.Save;
begin
  if ClassSoundCollection <> nil then ClassSoundCollection.SaveToFile(FFileName);
end;

procedure TFormSoundCollection.RefreshList;
var
  I: Integer;
begin
  if ClassSoundCollection <> nil then
  begin
    ListBoxSoundCollection.Clear;
    for I := 0 to ClassSoundCollection.Count - 1 do
      ListBoxSoundCollection.Items.Add(ClassSoundCollection.GetItems(I).NameLibrary);
  end;
end;

procedure TFormSoundCollection.MainMenuSoundCollectionOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (ClassSoundCollection <> nil) and OpenDialogSoundCollection.Execute then
  begin
    FFileName := OpenDialogSoundCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    ClassSoundCollection.LoadFromFile(FFileName);
    SetSoundCollection(ClassSoundCollection);
    MainMenuSoundCollectionSaveAs.Enabled := True;
  end;
end;

procedure TFormSoundCollection.MainMenuSoundCollectionSaveAsClick(Sender: TObject);
begin
  if ClassSoundCollection <> nil then SaveAs;
end;

procedure TFormSoundCollection.ButtonSoundLibraryAddClick(Sender: TObject);
var
  ItemName: string;
begin
  if ClassSoundCollection <> nil then ItemName := 'Default String';
  if InputQuery('Input Box', 'Prompt', ItemName) then
  begin
    ClassSoundCollection.Add;
    ClassSoundCollection.GetItems(ClassSoundCollection.Count - 1).NameLibrary := ItemName;
    RefreshList;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ButtonSoundLibraryRemoveClick(Sender: TObject);
begin
  if ClassSoundCollection <> nil then
  begin
    ClassSoundCollection.Delete(ListBoxSoundCollection.ItemIndex);
    RefreshList;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    ListBoxSoundCollection.ItemIndex := -1;
    DisableEdits;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ListBoxSoundCollectionClick(Sender: TObject);
begin
  if ClassSoundCollection <> nil then EnableEdits;
end;

procedure TFormSoundCollection.EditSoundLibraryNameChange(Sender: TObject);
begin
  if ClassSoundCollection <> nil then
  begin
    ClassSoundCollection.GetItems(ListBoxSoundCollection.ItemIndex).NameLibrary := EditSoundLibraryName.Text;
    ListBoxSoundCollection.Items[ListBoxSoundCollection.ItemIndex] := EditSoundLibraryName.Text;
    MainMenuSoundCollectionSaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundCollection.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := ClassSoundCollection.GetItems(ListBoxSoundCollection.ItemIndex).SoundLibrary;
  FormSoundLibrary.ShowModal;
end;

procedure TFormSoundCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ClassSoundCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

procedure TFormSoundCollection.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop
  else FormStyle := fsNormal;
end;

procedure TFormSoundCollection.ButtonSoundLibraryReloadClick(Sender: TObject);
begin
  if ListBoxSoundCollection.ItemIndex >= 0 then
    ClassSoundCollection.GetItems(ListBoxSoundCollection.ItemIndex).SoundLibrary.FSamples.ReloadSoundSamples;
end;

initialization
finalization
  ReleaseFormSoundCollection;

end.
