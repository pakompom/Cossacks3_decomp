unit frmTexturesLibrary;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, OSWTexture, FRTextureEdit;

type
  TFormTexturesLibrary = class(TForm) // @size $328
  published
    ListBoxTextures: TListBox; // @offset $2F8
    RTextureEdit: TRTextureEdit; // @offset $2FC
    LabelTextureName: TLabel; // @offset $300
    EditTextureName: TEdit; // @offset $304
    ButtonAdd: TButton; // @offset $308
    ButtonRemove: TButton; // @offset $30C
    ButtonSave: TButton; // @offset $310
    SaveDialog: TSaveDialog; // @offset $314
    ButtonReload: TButton; // @offset $318
    ButtonApply: TButton; // @offset $31C
    procedure ListBoxTexturesClick(Sender: TObject); // @addr $61C7CC
    procedure EditTextureNameChange(Sender: TObject); // @addr $61C868
    procedure ButtonSaveClick(Sender: TObject); // @addr $61C914
    procedure ButtonRemoveClick(Sender: TObject); // @addr $61C978
    procedure ButtonAddClick(Sender: TObject); // @addr $61CA44
    procedure ButtonReloadClick(Sender: TObject); // @addr $61CAF8
    procedure ButtonApplyClick(Sender: TObject); // @addr $61CB04
  private
    FLibrary: TOSWTextureLibrary; // @offset $320
    FChanged: Boolean; // @offset $324
    procedure RefreshList; // @addr $61C6E0
    function GetSelected: TOSWLibTexture; // @addr $61C82C
    property Selected: TOSWLibTexture read GetSelected;
  public
    class procedure Execute(Value: TOSWTextureLibrary); // @addr $61C6A8
  end;

implementation

uses SysUtils, Math, frmTools;

{$R *.dfm}

class procedure TFormTexturesLibrary.Execute(Value: TOSWTextureLibrary);
begin
  with TFormTexturesLibrary.Create(nil) do
  begin
    FLibrary := Value;
    FChanged := False;
    RefreshList;
    ShowModal;
  end;
end;

procedure TFormTexturesLibrary.RefreshList;
var
  Top, Index, I: Integer;
begin
  Top := ListBoxTextures.TopIndex;
  Index := ListBoxTextures.ItemIndex;
  ListBoxTextures.Items.BeginUpdate;
  ListBoxTextures.Clear;
  for I := 0 to FLibrary.Count - 1 do
    ListBoxTextures.AddItem(FLibrary.GetLibTextureByIndex(I).Name, FLibrary.GetLibTextureByIndex(I));
  ListBoxTextures.Items.EndUpdate;
  with ListBoxTextures do ItemIndex := Min(Index, Count - 1);
  ListBoxTextures.TopIndex := Top;
  ListBoxTexturesClick(ListBoxTextures);
end;

procedure TFormTexturesLibrary.ListBoxTexturesClick(Sender: TObject);
begin
  if Selected = nil then
  begin
    RTextureEdit.Texture := nil;
    TXFrmTools.SetValue(EditTextureName, '');
  end
  else
  begin
    RTextureEdit.Texture := Selected.Texture;
    TXFrmTools.SetValue(EditTextureName, Selected.Name);
  end;
end;

function TFormTexturesLibrary.GetSelected: TOSWLibTexture;
begin
  Result := nil;
  if ListBoxTextures.ItemIndex >= 0 then
    Result := TOSWLibTexture(ListBoxTextures.Items.Objects[ListBoxTextures.ItemIndex]);
end;

procedure TFormTexturesLibrary.EditTextureNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := Trim(EditTextureName.Text);
    with ListBoxTextures do Items[ItemIndex] := Self.Selected.Name;
    FChanged := True;
  end;
end;

procedure TFormTexturesLibrary.ButtonSaveClick(Sender: TObject);
begin
  if SaveDialog.Execute then FLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormTexturesLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
    if Selected.FUserCount > 0 then
      ShowMessage('Can''t remove texture ''' + Selected.Name + ''' it in usage now')
    else
    begin
      Selected.Free;
      RefreshList;
    end;
end;

procedure TFormTexturesLibrary.ButtonAddClick(Sender: TObject);
var
  Item: TOSWLibTexture;
begin
  Item := FLibrary.Add;
  Item.Name := 'libtexture' + IntToStr(FLibrary.Count);
  RefreshList;
  with ListBoxTextures do ItemIndex := Items.IndexOfObject(Item);
  ListBoxTexturesClick(ListBoxTextures);
end;

procedure TFormTexturesLibrary.ButtonReloadClick(Sender: TObject);
begin
  FLibrary.ReloadTextures;
end;

procedure TFormTexturesLibrary.ButtonApplyClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Texture.Assign(RTextureEdit.Texture);
    FChanged := True;
  end;
end;

end.
