unit frmCursorCollection;

interface

uses Classes, Forms, Controls, Dialogs, ExtDlgs, ExtCtrls, StdCtrls, Menus, Buttons, Spin, XCursor;

type
  TFormCursorCollection = class(TForm) // @size $390
  published
    OpenDialogCursorCollection: TOpenDialog; // @offset $2F8
    SaveDialogCursorCollection: TSaveDialog; // @offset $2FC
    MainMenuCursorCollection: TMainMenu; // @offset $300
    MainMenuFile: TMenuItem; // @offset $304
    MainMenuFileOpen: TMenuItem; // @offset $308
    MainMenuSaveAs: TMenuItem; // @offset $30C
    ListBoxCursorList: TListBox; // @offset $310
    LabelCursorName: TLabel; // @offset $314
    BtnAddNewCursor: TButton; // @offset $318
    BtnDeleteCursor: TButton; // @offset $31C
    LabelCursorBitmapFile: TLabel; // @offset $320
    TextCursorIconFile: TStaticText; // @offset $324
    PanelCursorIcon: TPanel; // @offset $328
    ImageCursorIcon: TImage; // @offset $32C
    MainMenuCursor: TMenuItem; // @offset $330
    MainMenuSelectCursor: TMenuItem; // @offset $334
    SpinEditCursorId: TSpinEdit; // @offset $338
    OpenDialogCurFile: TOpenDialog; // @offset $33C
    EditCursorName: TEdit; // @offset $340
    LabelCursorId: TLabel; // @offset $344
    Label1: TLabel; // @offset $348
    TextCursorTextureFile: TStaticText; // @offset $34C
    PanelCursorTexture: TPanel; // @offset $350
    ImageCursorTexture: TImage; // @offset $354
    OpenPictureDialog: TOpenPictureDialog; // @offset $358
    CheckBoxUseIconCursors: TCheckBox; // @offset $35C
    ButtonTextureMatSetup: TButton; // @offset $360
    SpinEditTextureCurWidth: TSpinEdit; // @offset $364
    SpinEditTextureCurHeight: TSpinEdit; // @offset $368
    LabelCurTextureWidth: TLabel; // @offset $36C
    LabelCurTextureHeight: TLabel; // @offset $370
    Label2: TLabel; // @offset $374
    SpinEditSpotX: TSpinEdit; // @offset $378
    Label3: TLabel; // @offset $37C
    SpinEditSpotY: TSpinEdit; // @offset $380
    procedure MainMenuFileOpenClick(Sender: TObject); // @addr $621DC8
    procedure MainMenuSaveAsClick(Sender: TObject); // @addr $621E88
    procedure ListBoxCursorListClick(Sender: TObject); // @addr $6220D4
    procedure OnKeyPress_DoApply(Sender: TObject; var Key: Char); // @addr $622118
    procedure OnExit_DoApply(Sender: TObject); // @addr $622128
    procedure BtnAddNewCursorClick(Sender: TObject); // @addr $6222A4
    procedure BtnDeleteCursorClick(Sender: TObject); // @addr $6222C4
    procedure MainMenuSelectCursorClick(Sender: TObject); // @addr $6222E4
    procedure TextCursorTextureFileDblClick(Sender: TObject); // @addr $622690
    procedure CheckBoxUseIconCursorsClick(Sender: TObject); // @addr $622740
    procedure ButtonTextureMatSetupClick(Sender: TObject); // @addr $622768
  private
    FFileName: AnsiString; // @offset $384
    FChanged: Boolean; // @offset $388
    FCursorCollection: TXCursorsCollection; // @offset $38C
    procedure SetCursorCollection(Value: TXCursorsCollection); // @addr $621DB8
    procedure RefreshList(SelectItem: TXCursorItem = nil); // @addr $621F40
    function GetSelected: TXCursorItem; // @addr $6220DC
    procedure ApplyChanges; // @addr $622130
    procedure RefreshCursor; // @addr $622394
  published
    property CursorCollection: TXCursorsCollection read FCursorCollection write SetCursorCollection;
    property FileName: AnsiString read FFileName write FFileName;
  end;

function FormCursorCollection: TFormCursorCollection; // @addr $621D94

implementation

uses Windows, SysUtils, Graphics, Math, OSWApplicationFileIO, OSWGraphicsFormats,
  XMisc, FMaterialEditorForm;

{$R *.dfm}

var
  vFormCursorCollection: TFormCursorCollection; // @addr $A3944C

function FormCursorCollection: TFormCursorCollection;
begin
  if vFormCursorCollection = nil then vFormCursorCollection := TFormCursorCollection.Create(nil);
  Result := vFormCursorCollection;
end;

procedure TFormCursorCollection.SetCursorCollection(Value: TXCursorsCollection);
begin
  FCursorCollection := Value;
  RefreshList;
end;

procedure TFormCursorCollection.MainMenuFileOpenClick(Sender: TObject);
begin
  if (FCursorCollection <> nil) and OpenDialogCursorCollection.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialogCursorCollection.FileName);
    FCursorCollection.LoadFromFile(FileName);
    RefreshList;
    FChanged := False;
  end;
end;

procedure TFormCursorCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  if (FCursorCollection <> nil) and SaveDialogCursorCollection.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, SaveDialogCursorCollection.FileName);
    FChanged := False;
    FCursorCollection.SaveToFile(FileName);
  end;
end;

procedure TFormCursorCollection.RefreshList(SelectItem: TXCursorItem);
var
  I, OldTop, Index: Integer;
  Item: TXCursorItem;
begin
  Index := ListBoxCursorList.ItemIndex;
  OldTop := ListBoxCursorList.TopIndex;
  ListBoxCursorList.Items.BeginUpdate;
  ListBoxCursorList.Clear;
  if FCursorCollection <> nil then
  begin
    for I := 0 to FCursorCollection.Count - 1 do
    begin
      Item := FCursorCollection.GetCursorItem(I);
      ListBoxCursorList.AddItem(Item.Name + ' : ' + IntToStr(Item.Cursor), Item);
    end;
    CheckBoxUseIconCursors.Checked := FCursorCollection.UseIconCursors;
  end;
  if SelectItem <> nil then Index := ListBoxCursorList.Items.IndexOfObject(SelectItem);
  Index := Max(0, Index);
  ListBoxCursorList.TopIndex := OldTop;
  with ListBoxCursorList do ItemIndex := Min(Count - 1, Index);
  ListBoxCursorListClick(nil);
  ListBoxCursorList.Items.EndUpdate;
end;

procedure TFormCursorCollection.ListBoxCursorListClick(Sender: TObject);
begin
  RefreshCursor;
end;

function TFormCursorCollection.GetSelected: TXCursorItem;
begin
  Result := nil;
  if ListBoxCursorList.ItemIndex >= 0 then
    Result := TXCursorItem(ListBoxCursorList.Items.Objects[ListBoxCursorList.ItemIndex]);
end;

procedure TFormCursorCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    ApplyChanges;
  end;
end;

procedure TFormCursorCollection.OnExit_DoApply(Sender: TObject);
begin
  ApplyChanges;
end;

procedure TFormCursorCollection.ApplyChanges;
var
  Item: TXCursorItem;
begin
  if FCursorCollection <> nil then
  begin
    Item := GetSelected;
    if Item <> nil then
    begin
      Item.Cursor := StrToIntDef(SpinEditCursorId.Text, 0);
      Item.Name := EditCursorName.Text;
      Item.CursorWidth := StrToIntDef(SpinEditTextureCurWidth.Text, 16);
      Item.CursorHeight := StrToIntDef(SpinEditTextureCurHeight.Text, 16);
      Item.SpotX := StrToIntDef(SpinEditSpotX.Text, 0);
      Item.SpotY := StrToIntDef(SpinEditSpotY.Text, 0);
      ListBoxCursorList.Items[ListBoxCursorList.ItemIndex] := Item.Name + ' : ' + IntToStr(Item.Cursor);
      RefreshCursor;
    end;
  end;
end;

procedure TFormCursorCollection.BtnAddNewCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  if FCursorCollection <> nil then
  begin
    Item := FCursorCollection.AddCursorItem;
    RefreshList(Item);
  end;
end;

procedure TFormCursorCollection.BtnDeleteCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := GetSelected;
  if Item <> nil then
  begin
    Item.Free;
    RefreshList;
  end;
end;

procedure TFormCursorCollection.MainMenuSelectCursorClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := GetSelected;
  if (Item <> nil) and OpenDialogCurFile.Execute then
  begin
    Item.FileIcon := OptimizeFilePath(Application.ExeName, OpenDialogCurFile.FileName);
    Item.ReloadCursor;
    RefreshCursor;
  end;
end;

procedure TFormCursorCollection.RefreshCursor;
var
  Item: TXCursorItem;
  Icon: TIcon;
begin
  Item := GetSelected;
  if Item = nil then
  begin
    ImageCursorIcon.Visible := False;
    ImageCursorTexture.Visible := False;
    EditCursorName.Text := '';
    EditCursorName.Enabled := False;
    SpinEditCursorId.Value := 0;
    SpinEditCursorId.Enabled := False;
    TextCursorIconFile.Caption := '';
    TextCursorIconFile.Enabled := False;
    TextCursorTextureFile.Caption := '';
    TextCursorTextureFile.Enabled := False;
    BtnDeleteCursor.Enabled := False;
    ButtonTextureMatSetup.Enabled := False;
    SpinEditTextureCurWidth.Value := 0;
    SpinEditTextureCurWidth.Enabled := False;
    SpinEditTextureCurHeight.Value := 0;
    SpinEditTextureCurHeight.Enabled := False;
    SpinEditSpotX.Enabled := False;
    SpinEditSpotX.Value := 0;
    SpinEditSpotY.Enabled := False;
    SpinEditSpotY.Value := 0;
  end
  else
  begin
    ImageCursorIcon.Visible := True;
    ImageCursorTexture.Visible := True;
    EditCursorName.Enabled := True;
    SpinEditCursorId.Enabled := True;
    TextCursorIconFile.Enabled := True;
    TextCursorTextureFile.Enabled := True;
    BtnDeleteCursor.Enabled := True;
    ButtonTextureMatSetup.Enabled := True;
    SpinEditTextureCurWidth.Enabled := True;
    SpinEditTextureCurHeight.Enabled := True;
    SpinEditSpotX.Enabled := True;
    SpinEditSpotY.Enabled := True;
    SpinEditCursorId.Value := Item.Cursor;
    TextCursorIconFile.Caption := Item.FileIcon;
    TextCursorTextureFile.Caption := Item.FileTexture;
    EditCursorName.Text := Item.Name;
    SpinEditTextureCurWidth.Value := Item.CursorWidth;
    SpinEditTextureCurHeight.Value := Item.CursorHeight;
    SpinEditSpotX.Text := IntToStr(Item.SpotX);
    SpinEditSpotY.Text := IntToStr(Item.SpotY);
    Icon := TIcon.Create;
    Icon.Handle := CopyIcon(Screen.Cursors[Item.Cursor]);
    ImageCursorIcon.Picture.Assign(Icon);
    Icon.Free;
    if FileStreamExists(Item.FileTexture) then
      TOSWGraphicFormats.LoadPictureFromFileStream(Item.FileTexture, ImageCursorTexture.Picture, nil)
    else ImageCursorTexture.Visible := False;
  end;
end;

procedure TFormCursorCollection.TextCursorTextureFileDblClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := GetSelected;
  if (Item <> nil) and OpenPictureDialog.Execute then
  begin
    Item.FileTexture := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    Item.ReloadCursor;
    RefreshCursor;
  end;
end;

procedure TFormCursorCollection.CheckBoxUseIconCursorsClick(Sender: TObject);
begin
  if FCursorCollection <> nil then FCursorCollection.UseIconCursors := CheckBoxUseIconCursors.Checked;
end;

procedure TFormCursorCollection.ButtonTextureMatSetupClick(Sender: TObject);
var
  Item: TXCursorItem;
begin
  Item := GetSelected;
  if Item <> nil then MaterialEditorForm.Execute(Item.Material.Material);
end;

end.
