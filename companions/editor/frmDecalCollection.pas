unit frmDecalCollection;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, Menus, XDecal;

type
  TFormDecalCollection = class(TForm) // @size $348
  published
    ButtonDecalEdit: TButton; // @offset $2F8
    ButtonDecalAdd: TButton; // @offset $2FC
    ButtonDecalRemove: TButton; // @offset $300
    ListBoxDecalCollection: TListBox; // @offset $304
    MainMenuDecalCollection: TMainMenu; // @offset $308
    DecalCollectionFile: TMenuItem; // @offset $30C
    DecalCollectionOpen: TMenuItem; // @offset $310
    DecalCollectionSaveAs: TMenuItem; // @offset $314
    LabelDecalCollectionItems: TLabel; // @offset $318
    OpenDialogDecalCollection: TOpenDialog; // @offset $31C
    SaveDialogDecalCollection: TSaveDialog; // @offset $320
    ButtonDecalNameEdit: TButton; // @offset $324
    ButtonDecalMaterialLibraryInterfaceEdit: TButton; // @offset $328
    LabelDecalCollcetionMaterialLibraryInterface: TLabel; // @offset $32C
    EditDecalCollectionMaterialLibraryInterface: TEdit; // @offset $330
    DecalCollectionLoadMaterial: TMenuItem; // @offset $334
    OpenDialogDecalCollectionLoadMaterial: TOpenDialog; // @offset $338
    procedure DecalCollectionOpenClick(Sender: TObject); // @addr $62D498
    procedure DecalCollectionSaveAsClick(Sender: TObject); // @addr $62D5BC
    procedure ButtonDecalNameEditClick(Sender: TObject); // @addr $62D5C4
    procedure ButtonDecalAddClick(Sender: TObject); // @addr $62D6B4
    procedure ButtonDecalRemoveClick(Sender: TObject); // @addr $62D7AC
    procedure EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject); // @addr $62D824
    procedure ListBoxDecalCollectionClick(Sender: TObject); // @addr $62D82C
    procedure DecalCollectionLoadMaterialClick(Sender: TObject); // @addr $62D894
    procedure ButtonDecalEditClick(Sender: TObject); // @addr $62D928
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $62D97C
    procedure ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject); // @addr $62D9EC
  private
    FFilename: AnsiString; // @offset $33C
    FChanged: Boolean; // @offset $340
    FDecalCollection: TXDecalCollection; // @offset $344
    procedure SetDecalCollection(Value: TXDecalCollection); // @addr $62D1EC
    procedure Save; // @addr $62D278
    procedure SaveAs; // @addr $62D28C
    procedure RefreshDecalCollectionList; // @addr $62D39C
    procedure DecalDisable; // @addr $62D3F0
    procedure DecalEnable; // @addr $62D444
  published
    property DecalCollection: TXDecalCollection read FDecalCollection write SetDecalCollection;
    property Filename: AnsiString read FFilename write FFilename;
  end;

function FormDecalCollection: TFormDecalCollection; // @addr $62D1AC
procedure ReleaseFormDecalCollection; // @addr $62D1D0

var
  vFormDecalCollection: TFormDecalCollection; // @addr $A39480

implementation

uses Windows, SysUtils, frmDecalEdit, frmMaterialLibrary;

{$R *.dfm}

{ @routine $62D1AC FormDecalCollection }
function FormDecalCollection: TFormDecalCollection;
begin
  if vFormDecalCollection = nil then vFormDecalCollection := TFormDecalCollection.Create(nil);
  Result := vFormDecalCollection;
end;
{ @end $62D1AC }

{ @routine $62D1D0 ReleaseFormDecalCollection }
procedure ReleaseFormDecalCollection;
begin
  if vFormDecalCollection <> nil then
  begin
    vFormDecalCollection.Free;
    vFormDecalCollection := nil;
  end;
end;
{ @end $62D1D0 }

{ @routine $62D1EC TFormDecalCollection_SetDecalCollection }
procedure TFormDecalCollection.SetDecalCollection(Value: TXDecalCollection);
begin
  FDecalCollection := Value;
  if DecalCollection <> nil then
  begin
    Filename := DecalCollection.FileName;
    FChanged := False;
    RefreshDecalCollectionList;
    DecalDisable;
    DecalCollectionLoadMaterial.Enabled := False;
    if ListBoxDecalCollection.Count >= 1 then
    begin
      DecalCollectionLoadMaterial.Enabled := True;
      DecalCollectionSaveAs.Enabled := True;
    end
    else
    begin
      EditDecalCollectionMaterialLibraryInterface.Text := '';
      DecalCollectionSaveAs.Enabled := False;
    end;
  end;
end;
{ @end $62D1EC }

{ @routine $62D278 TFormDecalCollection_Save }
procedure TFormDecalCollection.Save;
begin
  DecalCollection.SaveToFile(Filename);
end;
{ @end $62D278 }

{ @routine $62D28C TFormDecalCollection_SaveAs }
procedure TFormDecalCollection.SaveAs;
var
  BaseDir: AnsiString;
begin
  if (DecalCollection <> nil) and SaveDialogDecalCollection.Execute then
  begin
    Filename := SaveDialogDecalCollection.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    DecalCollection.SaveToFile(Filename);
    SetDecalCollection(DecalCollection);
  end;
end;
{ @end $62D28C }

{ @routine $62D39C TFormDecalCollection_RefreshDecalCollectionList }
procedure TFormDecalCollection.RefreshDecalCollectionList;
var
  I: Integer;
begin
  ListBoxDecalCollection.Clear;
  for I := 0 to DecalCollection.Count - 1 do
    ListBoxDecalCollection.Items.Add(TXDecalItem(DecalCollection.Items[I]).Name);
end;
{ @end $62D39C }

{ @routine $62D3F0 TFormDecalCollection_DecalDisable }
procedure TFormDecalCollection.DecalDisable;
begin
  ButtonDecalNameEdit.Enabled := False;
  ButtonDecalRemove.Enabled := False;
  ButtonDecalEdit.Enabled := False;
  LabelDecalCollcetionMaterialLibraryInterface.Enabled := False;
  EditDecalCollectionMaterialLibraryInterface.Enabled := False;
  ButtonDecalMaterialLibraryInterfaceEdit.Enabled := False;
end;
{ @end $62D3F0 }

{ @routine $62D444 TFormDecalCollection_DecalEnable }
procedure TFormDecalCollection.DecalEnable;
begin
  ButtonDecalNameEdit.Enabled := True;
  ButtonDecalRemove.Enabled := True;
  ButtonDecalEdit.Enabled := True;
  LabelDecalCollcetionMaterialLibraryInterface.Enabled := True;
  EditDecalCollectionMaterialLibraryInterface.Enabled := True;
  ButtonDecalMaterialLibraryInterfaceEdit.Enabled := True;
end;
{ @end $62D444 }

{ @routine $62D498 TFormDecalCollection_DecalCollectionOpenClick }
procedure TFormDecalCollection.DecalCollectionOpenClick(Sender: TObject);
var
  BaseDir: AnsiString;
begin
  if (DecalCollection <> nil) and OpenDialogDecalCollection.Execute then
  begin
    Filename := OpenDialogDecalCollection.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    DecalCollection.LoadFromFile(Filename);
    DecalCollectionLoadMaterial.Enabled := True;
    DecalCollectionSaveAs.Enabled := True;
    RefreshDecalCollectionList;
  end;
end;
{ @end $62D498 }

{ @routine $62D5BC TFormDecalCollection_DecalCollectionSaveAsClick }
procedure TFormDecalCollection.DecalCollectionSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;
{ @end $62D5BC }

{ @routine $62D5C4 TFormDecalCollection_ButtonDecalNameEditClick }
procedure TFormDecalCollection.ButtonDecalNameEditClick(Sender: TObject);
var
  S: AnsiString;
begin
  if DecalCollection <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      TXDecalItem(DecalCollection.Items[ListBoxDecalCollection.ItemIndex]).Name := S;
      ListBoxDecalCollection.Items[ListBoxDecalCollection.ItemIndex] := S;
      FChanged := True;
    end;
  end;
end;
{ @end $62D5C4 }

{ @routine $62D6B4 TFormDecalCollection_ButtonDecalAddClick }
procedure TFormDecalCollection.ButtonDecalAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if DecalCollection <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      DecalCollection.AddDecalItem;
      with DecalCollection do TXDecalItem(Items[Count - 1]).Name := S;
      RefreshDecalCollectionList;
      DecalCollectionLoadMaterial.Enabled := True;
      DecalCollectionSaveAs.Enabled := True;
      FChanged := True;
    end;
  end;
end;
{ @end $62D6B4 }

{ @routine $62D7AC TFormDecalCollection_ButtonDecalRemoveClick }
procedure TFormDecalCollection.ButtonDecalRemoveClick(Sender: TObject);
begin
  if DecalCollection <> nil then
  begin
    FChanged := True;
    DecalCollection.DeleteDecalItem(ListBoxDecalCollection.ItemIndex);
    RefreshDecalCollectionList;
    DecalDisable;
    if ListBoxDecalCollection.Count = 0 then
    begin
      DecalCollectionLoadMaterial.Enabled := False;
      EditDecalCollectionMaterialLibraryInterface.Text := '';
      DecalCollectionSaveAs.Enabled := False;
    end;
  end;
end;
{ @end $62D7AC }

{ @routine $62D824 TFormDecalCollection_EditDecalCollectionMaterialLibraryInterfaceChange }
procedure TFormDecalCollection.EditDecalCollectionMaterialLibraryInterfaceChange(Sender: TObject);
begin
  if DecalCollection <> nil then Exit;
end;
{ @end $62D824 }

{ @routine $62D82C TFormDecalCollection_ListBoxDecalCollectionClick }
procedure TFormDecalCollection.ListBoxDecalCollectionClick(Sender: TObject);
begin
  if (DecalCollection <> nil) and (ListBoxDecalCollection.ItemIndex >= 0) and
    (ListBoxDecalCollection.ItemIndex < ListBoxDecalCollection.Count) then
  begin
    DecalEnable;
    DecalCollectionLoadMaterial.Enabled := True;
    DecalCollectionSaveAs.Enabled := True;
  end;
end;
{ @end $62D82C }

{ @routine $62D894 TFormDecalCollection_DecalCollectionLoadMaterialClick }
procedure TFormDecalCollection.DecalCollectionLoadMaterialClick(Sender: TObject);
begin
  if (DecalCollection <> nil) and OpenDialogDecalCollectionLoadMaterial.Execute then
  begin
    DecalCollection.MaterialLibraryInterface.LoadFromFile(OpenDialogDecalCollectionLoadMaterial.FileName);
    EditDecalCollectionMaterialLibraryInterface.Text := OpenDialogDecalCollectionLoadMaterial.FileName;
  end;
end;
{ @end $62D894 }

{ @routine $62D928 TFormDecalCollection_ButtonDecalEditClick }
procedure TFormDecalCollection.ButtonDecalEditClick(Sender: TObject);
begin
  if DecalCollection <> nil then
  begin
    FormDecalEdit.Decal := DecalCollection.GetDecal(ListBoxDecalCollection.ItemIndex);
    if FormDecalEdit.Decal <> nil then FormDecalEdit.Show;
    FChanged := True;
  end;
end;
{ @end $62D928 }

{ @routine $62D97C TFormDecalCollection_FormCloseQuery }
procedure TFormDecalCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (DecalCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if Filename = '' then SaveAs else Save;
end;
{ @end $62D97C }

{ @routine $62D9EC TFormDecalCollection_ButtonDecalMaterialLibraryInterfaceEditClick }
procedure TFormDecalCollection.ButtonDecalMaterialLibraryInterfaceEditClick(Sender: TObject);
begin
  FormMaterialLibrary.ClassMaterialLibrary := DecalCollection.MaterialLibraryInterface;
  FormMaterialLibrary.Show;
end;
{ @end $62D9EC }

initialization
finalization
  ReleaseFormDecalCollection;
end.
