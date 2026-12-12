unit frmOSWMaterialLibrary;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, Menus, Buttons, OSWTexture;

type
  TFormOSWMaterialLibrary = class(TForm) // @size $37C
  published
    MainMenuFrmOSWMaterialLibrary: TMainMenu; // @offset $2F8
    OpenDialogFrmOSWMaterialLibrary: TOpenDialog; // @offset $2FC
    SaveDialogFrmOSWMaterialLibrary: TSaveDialog; // @offset $300
    ButtonFrmOSWMaterialLibraryAdd: TButton; // @offset $304
    ButtonFrmOSWMaterialLibraryRemove: TButton; // @offset $308
    ButtonFrmOSWMaterialLibraryEdit: TButton; // @offset $30C
    ListBoxFrmOSWMaterialLibraryMaterials: TListBox; // @offset $310
    FrmOSWMaterialLibraryFile: TMenuItem; // @offset $314
    FrmOSWMaterialLibrarySearch: TMenuItem; // @offset $318
    FrmOSWMaterialLibrarySearchByMaterialName: TMenuItem; // @offset $31C
    FrmOSWMaterialLibraryFileOpen: TMenuItem; // @offset $320
    FrmOSWMaterialLibraryFileSaveAs: TMenuItem; // @offset $324
    LabelFrmOSWMaterialLibraryMaterialName: TLabel; // @offset $328
    EditFrmOSWMaterialLibraryMaterialName: TEdit; // @offset $32C
    LabelFrmOSWMaterialLibraryMaterialShader: TLabel; // @offset $330
    LabelFrmOSWMaterialLibraryMaterialTextureOffset: TLabel; // @offset $334
    LabelFrmOSWMaterialLibraryMaterialTextureScale: TLabel; // @offset $338
    LabelFrmOSWMaterialLibrarySecondaryTexture: TLabel; // @offset $33C
    EditFrmOSWMaterialLibraryMaterialShader: TEdit; // @offset $340
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture: TComboBox; // @offset $344
    EditFrmOSWMaterialLibraryMaterialTextureOffset: TEdit; // @offset $348
    EditFrmOSWMaterialLibraryMaterialScale: TEdit; // @offset $34C
    LabelFrmOSWMaterialLibraryMaterials: TLabel; // @offset $350
    SpeedButtonFrmOSWMaterialLibraryTextureScale: TSpeedButton; // @offset $354
    SpeedButtonFrmOSWMaterialLibraryTextureOffset: TSpeedButton; // @offset $358
    FrmOSWMaterialLibraryFileSave: TMenuItem; // @offset $35C
    ButtonReload: TButton; // @offset $360
    ButtonAssign: TButton; // @offset $364
    ComboBoxAssign: TComboBox; // @offset $368
    ButtonReloadLib: TButton; // @offset $36C
    procedure FrmOSWMaterialLibraryFileOpenClick(Sender: TObject); // @addr $6645C8
    procedure ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject); // @addr $6646FC
    procedure FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject); // @addr $664778
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $664788
    procedure EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject); // @addr $6647F8
    procedure EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject); // @addr $6648B4
    procedure SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject); // @addr $6648BC
    procedure EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject); // @addr $664A68
    procedure EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject); // @addr $664A70
    procedure SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject); // @addr $664A78
    procedure ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject); // @addr $664CE8
    procedure FrmOSWMaterialLibraryFileSaveClick(Sender: TObject); // @addr $664DB8
    procedure FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject); // @addr $664DD4
    procedure ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject); // @addr $664EC0
    procedure ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject); // @addr $664FA4
    procedure ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject); // @addr $665010
    procedure ButtonReloadClick(Sender: TObject); // @addr $665054
    procedure ButtonReloadLibClick(Sender: TObject); // @addr $665110
    procedure ButtonAssignClick(Sender: TObject); // @addr $665124
  private
    FLibrary: TOSWMaterialLibrary; // @offset $370
    FFilename: AnsiString; // @offset $374
    FChanged: Boolean; // @offset $378
    procedure RefreshMaterialList; // @addr $663EF8
    procedure MaterialDisable; // @addr $663F58
    procedure MaterialEnable; // @addr $6640A8
    procedure SecondaryTextureItems; // @addr $664294
    procedure SaveAs; // @addr $664408
    procedure Save; // @addr $6644FC
    procedure SetClassMaterialLibrary(Value: TOSWMaterialLibrary); // @addr $664510
  published
    property ClassMaterialLibrary: TOSWMaterialLibrary read FLibrary write SetClassMaterialLibrary;
    property Filename: AnsiString read FFilename write FFilename;
  end;

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary; // @addr $663EB8
procedure ReleaseFormOSWMaterialLibrary; // @addr $663EDC

var
  vFormOSWMaterialLibrary: TFormOSWMaterialLibrary; // @addr $A39A4C

implementation

uses Windows, SysUtils, FVectorEditor, FMaterialEditorForm;

{$R *.dfm}

function FormOSWMaterialLibrary: TFormOSWMaterialLibrary;
begin
  if vFormOSWMaterialLibrary = nil then vFormOSWMaterialLibrary := TFormOSWMaterialLibrary.Create(nil);
  Result := vFormOSWMaterialLibrary;
end;

procedure ReleaseFormOSWMaterialLibrary;
begin
  if vFormOSWMaterialLibrary <> nil then
  begin
    vFormOSWMaterialLibrary.Free;
    vFormOSWMaterialLibrary := nil;
  end;
end;

procedure TFormOSWMaterialLibrary.RefreshMaterialList;
var
  I: Integer;
begin
  if FLibrary <> nil then ListBoxFrmOSWMaterialLibraryMaterials.Clear;
  for I := 0 to FLibrary.Materials.Count - 1 do
    ListBoxFrmOSWMaterialLibraryMaterials.Items.Add(FLibrary.Materials.GetItems(I).Name);
end;

procedure TFormOSWMaterialLibrary.MaterialDisable;
begin
  ButtonFrmOSWMaterialLibraryRemove.Enabled := False;
  ButtonFrmOSWMaterialLibraryEdit.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialName.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialShader.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := False;
  LabelFrmOSWMaterialLibraryMaterialTextureScale.Enabled := False;
  LabelFrmOSWMaterialLibrarySecondaryTexture.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialName.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialShader.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialScale.Enabled := False;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Enabled := False;
  SpeedButtonFrmOSWMaterialLibraryTextureOffset.Enabled := False;
  SpeedButtonFrmOSWMaterialLibraryTextureScale.Enabled := False;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialName.Text := '';
  EditFrmOSWMaterialLibraryMaterialName.OnChange := EditFrmOSWMaterialLibraryMaterialNameChange;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Text := '';
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := EditFrmOSWMaterialLibraryMaterialTextureOffsetChange;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialScale.Text := '';
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := EditFrmOSWMaterialLibraryMaterialScaleChange;
end;

procedure TFormOSWMaterialLibrary.MaterialEnable;
begin
  ButtonFrmOSWMaterialLibraryRemove.Enabled := True;
  ButtonFrmOSWMaterialLibraryEdit.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialName.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := True;
  LabelFrmOSWMaterialLibraryMaterialTextureScale.Enabled := True;
  LabelFrmOSWMaterialLibrarySecondaryTexture.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialName.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialScale.Enabled := True;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Enabled := True;
  SpeedButtonFrmOSWMaterialLibraryTextureOffset.Enabled := True;
  SpeedButtonFrmOSWMaterialLibraryTextureScale.Enabled := True;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialName.Text := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Name;
  EditFrmOSWMaterialLibraryMaterialName.OnChange := EditFrmOSWMaterialLibraryMaterialNameChange;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.Text := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString;
  EditFrmOSWMaterialLibraryMaterialTextureOffset.OnChange := EditFrmOSWMaterialLibraryMaterialTextureOffsetChange;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmOSWMaterialLibraryMaterialScale.Text := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.AsString;
  EditFrmOSWMaterialLibraryMaterialScale.OnChange := EditFrmOSWMaterialLibraryMaterialScaleChange;
end;

procedure TFormOSWMaterialLibrary.SecondaryTextureItems;
var
  I: Integer;
begin
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Clear;
  ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.Add(' ');
  for I := 0 to FLibrary.Materials.Count - 1 do
    if LowerCase(FLibrary.Materials.GetItems(I).Name) <>
       LowerCase(ListBoxFrmOSWMaterialLibraryMaterials.Items[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex]) then
      ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.Add(FLibrary.Materials.GetItems(I).Name);
  I := ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.Items.IndexOf(
    FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Texture2Name);
  if I >= 0 then ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex := I
  else ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex := 0;
end;

procedure TFormOSWMaterialLibrary.SaveAs;
var
  BaseDir: AnsiString;
begin
  if SaveDialogFrmOSWMaterialLibrary.Execute then
  begin
    Filename := SaveDialogFrmOSWMaterialLibrary.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FLibrary.SaveToTextFile(Filename);
  end;
end;

procedure TFormOSWMaterialLibrary.Save;
begin
  FLibrary.SaveToTextFile(Filename);
end;

procedure TFormOSWMaterialLibrary.SetClassMaterialLibrary(Value: TOSWMaterialLibrary);
var
  I: Integer;
begin
  FLibrary := Value;
  if FLibrary <> nil then
  begin
    FChanged := False;
    RefreshMaterialList;
    MaterialDisable;
    if FLibrary.Materials.Count = 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := False;
      FrmOSWMaterialLibraryFileSave.Enabled := False;
    end;
    ComboBoxAssign.Clear;
    for I := 0 to FLibrary.Materials.Count - 1 do
      ComboBoxAssign.Items.Add(FLibrary.Materials.GetItems(I).Name);
    ComboBoxAssign.ItemIndex := 0;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileOpenClick(Sender: TObject);
var
  BaseDir: AnsiString;
begin
  if (FLibrary <> nil) and OpenDialogFrmOSWMaterialLibrary.Execute then
  begin
    Filename := OpenDialogFrmOSWMaterialLibrary.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FLibrary.LoadFromTextFile(Filename);
    RefreshMaterialList;
    if FLibrary.Materials.Count > 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := True;
      FrmOSWMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ListBoxFrmOSWMaterialLibraryMaterialsClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex < ListBoxFrmOSWMaterialLibraryMaterials.Count) then
  begin
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.OnChange := nil;
    MaterialEnable;
    SecondaryTextureItems;
    ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.OnChange :=
      ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveAsClick(Sender: TObject);
begin
  if FLibrary <> nil then SaveAs;
end;

procedure TFormOSWMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FLibrary <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if Filename = '' then SaveAs else Save;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialNameChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Name := EditFrmOSWMaterialLibraryMaterialName.Text;
    ListBoxFrmOSWMaterialLibraryMaterials.Items[ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex] :=
      FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Name;
    FChanged := True;
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialShaderChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLibrary <> nil then
  begin
    X := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.X;
    Y := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.Y;
    Z := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.X := X;
      FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.Y := Y;
      FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.Z := Z;
      EditFrmOSWMaterialLibraryMaterialTextureOffset.Text :=
        FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString;
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;

procedure TFormOSWMaterialLibrary.EditFrmOSWMaterialLibraryMaterialScaleChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;

procedure TFormOSWMaterialLibrary.SpeedButtonFrmOSWMaterialLibraryTextureScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLibrary <> nil then
  begin
    X := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.X;
    Y := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Y;
    Z := FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      if X = 0 then FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.X := 1
      else FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.X := X;
      if Y = 0 then FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Y := 1
      else FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Y := Y;
      if Z = 0 then FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Z := 1
      else FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.Z := Z;
      EditFrmOSWMaterialLibraryMaterialScale.Text :=
        FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).TextureScale.AsString;
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    if ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture.ItemIndex > 0 then
      with ComboBoxFrmOSWMaterialLibraryMaterialSecondaryTexture do
        FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Texture2Name := Items[ItemIndex]
    else FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Texture2Name := '';
    FChanged := True;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibraryFileSaveClick(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    Save;
    FChanged := False;
  end;
end;

procedure TFormOSWMaterialLibrary.FrmOSWMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if FLibrary <> nil then
  begin
    S := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', S) then
      for I := 0 to FLibrary.Materials.Count - 1 do
        if FLibrary.Materials.GetItems(I).Name = S then
          ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex := I;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FLibrary <> nil then
  begin
    S := 'Enter Material Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FLibrary.Materials.Add.Name := S;
      RefreshMaterialList;
      FChanged := True;
      FrmOSWMaterialLibraryFileSaveAs.Enabled := True;
      FrmOSWMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryRemoveClick(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FLibrary.Materials.Delete(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex);
    RefreshMaterialList;
    MaterialDisable;
    FChanged := True;
    if FLibrary.Materials.Count = 0 then
    begin
      FrmOSWMaterialLibraryFileSaveAs.Enabled := False;
      FrmOSWMaterialLibraryFileSave.Enabled := False;
    end;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonFrmOSWMaterialLibraryEditClick(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    MaterialEditorForm.Execute(FLibrary.Materials.GetItems(ListBoxFrmOSWMaterialLibraryMaterials.ItemIndex).Material);
    FChanged := True;
  end;
end;

procedure TFormOSWMaterialLibrary.ButtonReloadClick(Sender: TObject);
var
  I: Integer;
begin
  if FLibrary <> nil then
    for I := 0 to ListBoxFrmOSWMaterialLibraryMaterials.Count - 1 do
      if ListBoxFrmOSWMaterialLibraryMaterials.Selected[I] and (FLibrary.Materials.GetItems(I) <> nil) and
        (FLibrary.Materials.GetItems(I).Material.Texture <> nil) and FLibrary.Materials.GetItems(I).Material.Texture.IsHandleAllocated then
        FLibrary.Materials.GetItems(I).Material.Texture.DestroyHandles;
end;

procedure TFormOSWMaterialLibrary.ButtonReloadLibClick(Sender: TObject);
begin
  if FLibrary <> nil then FLibrary.ReloadTextures;
end;

procedure TFormOSWMaterialLibrary.ButtonAssignClick(Sender: TObject);
var
  I: Integer;
begin
  if (FLibrary <> nil) and (ComboBoxAssign.ItemIndex >= 0) and
    (ComboBoxAssign.ItemIndex < FLibrary.Materials.Count) then
    for I := 0 to ListBoxFrmOSWMaterialLibraryMaterials.Count - 1 do
      if ListBoxFrmOSWMaterialLibraryMaterials.Selected[I] and (FLibrary.Materials.GetItems(I) <> nil) then
      begin
        FLibrary.Materials.GetItems(I).Material.FrontProperties.Assign(
          FLibrary.Materials.GetItems(ComboBoxAssign.ItemIndex).Material.FrontProperties);
        FLibrary.Materials.GetItems(I).Material.BackProperties.Assign(
          FLibrary.Materials.GetItems(ComboBoxAssign.ItemIndex).Material.BackProperties);
      end;
end;

initialization
finalization
  ReleaseFormOSWMaterialLibrary;
end.
