unit frmFontCollection;

interface

uses Classes, Forms, Controls, Dialogs, ExtDlgs, ExtCtrls, StdCtrls, Menus, Buttons, Spin, CheckLst, XFont;

type
  TFormFontCollection = class(TForm) // @size $374
  published
    OpenDialogFontCollection: TOpenDialog; // @offset $2F8
    SaveDialogFontCollection: TSaveDialog; // @offset $2FC
    MainMenuFontCollection: TMainMenu; // @offset $300
    MainMenuFile: TMenuItem; // @offset $304
    MainMenuFileOpen: TMenuItem; // @offset $308
    MainMenuSaveAs: TMenuItem; // @offset $30C
    ListBoxFontList: TListBox; // @offset $310
    EditFontName: TEdit; // @offset $314
    LabelFontName: TLabel; // @offset $318
    BtnAddNewFont: TButton; // @offset $31C
    BtnDeleteFont: TButton; // @offset $320
    LabelFontBitmapFile: TLabel; // @offset $324
    TextFontBitmapFile: TStaticText; // @offset $328
    Panel1: TPanel; // @offset $32C
    ImageBitmapFont: TImage; // @offset $330
    MainMenuFont: TMenuItem; // @offset $334
    MainMenuGenerateFontAndSave: TMenuItem; // @offset $338
    MainMenuSelectFont: TMenuItem; // @offset $33C
    OpenPictureDialog: TOpenPictureDialog; // @offset $340
    SpinEditHSpace: TSpinEdit; // @offset $344
    LabelHSpace: TLabel; // @offset $348
    SpinEditVSpace: TSpinEdit; // @offset $34C
    LabelVSpace: TLabel; // @offset $350
    ButtonSetupMaterial: TButton; // @offset $354
    SavePictureDialog: TSavePictureDialog; // @offset $358
    CheckListBoxChars: TCheckListBox; // @offset $35C
    SpeedButtonSetWidth: TSpeedButton; // @offset $360
    SpinEditCharsWidth: TSpinEdit; // @offset $364
    procedure MainMenuFileOpenClick(Sender: TObject); // @addr $6F99B0
    procedure MainMenuSaveAsClick(Sender: TObject); // @addr $6F9A70
    procedure ListBoxFontListClick(Sender: TObject); // @addr $6F9C44
    procedure OnKeyPress_DoApply(Sender: TObject; var Key: Char); // @addr $6F9F24
    procedure OnExit_DoApply(Sender: TObject); // @addr $6F9F34
    procedure BtnAddNewFontClick(Sender: TObject); // @addr $6F9FC4
    procedure BtnDeleteFontClick(Sender: TObject); // @addr $6F9FE4
    procedure MainMenuSelectFontClick(Sender: TObject); // @addr $6FA004
    procedure MainMenuGenerateFontAndSaveClick(Sender: TObject); // @addr $6FA0B8
    procedure SpinEditHSpaceChange(Sender: TObject); // @addr $6FA1E4
    procedure SpinEditVSpaceChange(Sender: TObject); // @addr $6FA254
    procedure ButtonSetupMaterialClick(Sender: TObject); // @addr $6FA2C4
    procedure SpeedButtonSetWidthClick(Sender: TObject); // @addr $6FA2F0
  private
    FFileName: AnsiString; // @offset $368
    FChanged: Boolean; // @offset $36C
    FFontCollection: TXFontCollection; // @offset $370
    procedure SetFontCollection(Value: TXFontCollection); // @addr $6F99A0
    procedure RefreshList(SelectItem: TXFontItem = nil); // @addr $6F9B28
    function GetSelected: TXFontItem; // @addr $6F9EE8
    procedure ApplyChanges; // @addr $6F9F3C
  published
    property FontCollection: TXFontCollection read FFontCollection write SetFontCollection;
    property FileName: AnsiString read FFileName write FFileName;
  end;

function FormFontCollection: TFormFontCollection; // @addr $6F997C

implementation

uses SysUtils, Graphics, Math, OSWGraphics, OSWWindowsFont, XMisc, FMaterialEditorForm,
  frmFontGenerator;

{$R *.dfm}

const
  GL_TEXTURE_2D = $0DE1;

var
  vFormFontCollection: TFormFontCollection; // @addr $A3A0D0

function FormFontCollection: TFormFontCollection;
begin
  if vFormFontCollection = nil then vFormFontCollection := TFormFontCollection.Create(nil);
  Result := vFormFontCollection;
end;

procedure TFormFontCollection.SetFontCollection(Value: TXFontCollection);
begin
  FFontCollection := Value;
  RefreshList;
end;

procedure TFormFontCollection.MainMenuFileOpenClick(Sender: TObject);
begin
  if (FFontCollection <> nil) and OpenDialogFontCollection.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialogFontCollection.FileName);
    FFontCollection.LoadFromFile(FileName);
    RefreshList;
    FChanged := False;
  end;
end;

procedure TFormFontCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  if (FFontCollection <> nil) and SaveDialogFontCollection.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, SaveDialogFontCollection.FileName);
    FChanged := False;
    FFontCollection.SaveToFile(FileName);
  end;
end;

procedure TFormFontCollection.RefreshList(SelectItem: TXFontItem);
var
  I, OldTop, Index: Integer;
  Item: TXFontItem;
begin
  Index := ListBoxFontList.ItemIndex;
  OldTop := ListBoxFontList.TopIndex;
  ListBoxFontList.Items.BeginUpdate;
  ListBoxFontList.Clear;
  if FFontCollection <> nil then
  begin
    for I := 0 to FFontCollection.Count - 1 do
    begin
      Item := FFontCollection.GetFontItem(I);
      ListBoxFontList.AddItem(Item.Name, Item);
    end;
  end;
  if SelectItem <> nil then Index := ListBoxFontList.Items.IndexOfObject(SelectItem);
  Index := Max(0, Index);
  ListBoxFontList.TopIndex := OldTop;
  with ListBoxFontList do ItemIndex := Min(Count - 1, Index);
  ListBoxFontListClick(nil);
  ListBoxFontList.Items.EndUpdate;
end;

procedure TFormFontCollection.ListBoxFontListClick(Sender: TObject);
var
  Item: TXFontItem;
  Bitmap32: TOSWBitmap32;
  Bitmap: TBitmap;
  I: Integer;
begin
  if FFontCollection <> nil then
  begin
    Item := GetSelected;
    EditFontName.Enabled := Item <> nil;
    EditFontName.Text := '';
    TextFontBitmapFile.Caption := '';
    TextFontBitmapFile.Enabled := Item <> nil;
    if Item <> nil then
    begin
      EditFontName.Text := Item.Name;
      TextFontBitmapFile.Caption := Item.FontFile;
      Bitmap32 := Item.Font.FMaterial.Texture.Image.GetBitmap32(GL_TEXTURE_2D);
      if Bitmap32 <> nil then
      begin
        Bitmap := nil;
        try
          Bitmap := Bitmap32.Create32BitsBitmap;
          ImageBitmapFont.Picture.Assign(Bitmap);
          ImageBitmapFont.Visible := True;
        finally
          Bitmap.Free;
        end;
      end
      else ImageBitmapFont.Visible := False;
      SpinEditHSpace.OnChange := nil;
      SpinEditHSpace.Value := Item.Font.HSpace;
      SpinEditHSpace.OnChange := SpinEditHSpaceChange;
      SpinEditVSpace.OnChange := nil;
      SpinEditVSpace.Value := Item.Font.VSpace;
      SpinEditVSpace.OnChange := SpinEditVSpaceChange;
      CheckListBoxChars.Items.BeginUpdate;
      CheckListBoxChars.Clear;
      for I := 0 to Item.Font.MaxChar - 1 do
        if Item.Font.GetCharWidth(I) > 0 then
          CheckListBoxChars.AddItem(IntToStr(I) + ' - ' + Char(I), Pointer(I));
      CheckListBoxChars.Items.EndUpdate;
    end;
  end;
end;

function TFormFontCollection.GetSelected: TXFontItem;
begin
  Result := nil;
  if ListBoxFontList.ItemIndex >= 0 then
    Result := TXFontItem(ListBoxFontList.Items.Objects[ListBoxFontList.ItemIndex]);
end;

procedure TFormFontCollection.OnKeyPress_DoApply(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    ApplyChanges;
  end;
end;

procedure TFormFontCollection.OnExit_DoApply(Sender: TObject);
begin
  ApplyChanges;
end;

procedure TFormFontCollection.ApplyChanges;
var
  Item: TXFontItem;
begin
  if FFontCollection <> nil then
  begin
    Item := GetSelected;
    if Item <> nil then
    begin
      Item.Name := Trim(EditFontName.Text);
      RefreshList(Item);
    end;
  end;
end;

procedure TFormFontCollection.BtnAddNewFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  if FFontCollection <> nil then
  begin
    Item := FFontCollection.AddFontItem;
    RefreshList(Item);
  end;
end;

procedure TFormFontCollection.BtnDeleteFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  Item := GetSelected;
  if Item <> nil then
  begin
    Item.Free;
    RefreshList;
  end;
end;

procedure TFormFontCollection.MainMenuSelectFontClick(Sender: TObject);
var
  Item: TXFontItem;
begin
  if OpenPictureDialog.Execute then
  begin
    Item := GetSelected;
    if Item <> nil then
    begin
      Item.FontFile := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
      Item.ReloadFont;
      ListBoxFontListClick(nil);
    end;
  end;
end;

procedure TFormFontCollection.MainMenuGenerateFontAndSaveClick(Sender: TObject);
var
  Generated: TOSWWindowsBitmapFont;
  Item: TXFontItem;
  Bitmap: TBitmap;
begin
  Generated := TFormFontGenerator.Execute;
  if (Generated <> nil) and SavePictureDialog.Execute then
  begin
    Item := GetSelected;
    Bitmap := Generated.FMaterial.Texture.Image.GetBitmap32(GL_TEXTURE_2D).Create32BitsBitmap;
    if Bitmap <> nil then
    begin
      Bitmap.SaveToFile(SavePictureDialog.FileName);
      Bitmap.Free;
    end;
    if Item <> nil then
    begin
      Item.FontFile := OptimizeFilePath(Application.ExeName, SavePictureDialog.FileName);
      Item.Font.Assign(Generated);
      Item.ReloadFont;
    end;
    ListBoxFontListClick(nil);
  end;
  Generated.Free;
end;

procedure TFormFontCollection.SpinEditHSpaceChange(Sender: TObject);
begin
  if GetSelected <> nil then GetSelected.Font.HSpace := StrToIntDef(SpinEditHSpace.Text, 1);
end;

procedure TFormFontCollection.SpinEditVSpaceChange(Sender: TObject);
begin
  if GetSelected <> nil then GetSelected.Font.VSpace := StrToIntDef(SpinEditVSpace.Text, 1);
end;

procedure TFormFontCollection.ButtonSetupMaterialClick(Sender: TObject);
begin
  if GetSelected <> nil then MaterialEditorForm.Execute(GetSelected.Font.FMaterial);
end;

procedure TFormFontCollection.SpeedButtonSetWidthClick(Sender: TObject);
var
  I, NewWidth: Integer;
begin
  if GetSelected <> nil then
  begin
    NewWidth := StrToIntDef(SpinEditCharsWidth.Text, -1);
    if NewWidth >= 1 then
      for I := 0 to CheckListBoxChars.Count - 1 do
        if CheckListBoxChars.Checked[I] then
          GetSelected.Font.SetCharWidth(Integer(CheckListBoxChars.Items.Objects[I]), NewWidth);
  end;
end;

end.
