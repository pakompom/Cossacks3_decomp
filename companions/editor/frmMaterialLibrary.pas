unit frmMaterialLibrary;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, Menus, Buttons, XMaterialLibraryInterface;

type
  TFormMaterialLibrary = class(TForm) // @size $3C0
  published
    MainMenuFrmMaterialLibrary: TMainMenu; // @offset $2F8
    OpenDialogFrmMaterialLibrary: TOpenDialog; // @offset $2FC
    SaveDialogFrmMaterialLibrary: TSaveDialog; // @offset $300
    ButtonFrmMaterialLibraryAdd: TButton; // @offset $304
    ButtonFrmMaterialLibraryRemove: TButton; // @offset $308
    ButtonFrmMaterialLibraryEdit: TButton; // @offset $30C
    ListBoxFrmMaterialLibraryMaterials: TListBox; // @offset $310
    FrmMaterialLibraryFile: TMenuItem; // @offset $314
    FrmMaterialLibrarySearch: TMenuItem; // @offset $318
    FrmMaterialLibrarySearchByMaterialName: TMenuItem; // @offset $31C
    FrmMaterialLibraryFileOpen: TMenuItem; // @offset $320
    FrmMaterialLibraryFileSaveAs: TMenuItem; // @offset $324
    LabelFrmMaterialLibraryMaterialName: TLabel; // @offset $328
    EditFrmMaterialLibraryMaterialName: TEdit; // @offset $32C
    LabelFrmMaterialLibraryMaterialShader: TLabel; // @offset $330
    LabelFrmMaterialLibraryMaterialTextureOffset: TLabel; // @offset $334
    LabelFrmMaterialLibraryMaterialTextureScale: TLabel; // @offset $338
    LabelFrmMaterialLibrarySecondaryTexture: TLabel; // @offset $33C
    EditFrmMaterialLibraryMaterialShader: TEdit; // @offset $340
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture: TComboBox; // @offset $344
    EditFrmMaterialLibraryMaterialTextureOffset: TEdit; // @offset $348
    EditFrmMaterialLibraryMaterialScale: TEdit; // @offset $34C
    SpeedButtonFrmMaterialLibraryTextureScale: TSpeedButton; // @offset $350
    SpeedButtonFrmMaterialLibraryTextureOffset: TSpeedButton; // @offset $354
    FrmMaterialLibraryFileSave: TMenuItem; // @offset $358
    ButtonReload: TButton; // @offset $35C
    ComboBoxAssign: TComboBox; // @offset $360
    ButtonAssign: TButton; // @offset $364
    ButtonTextureLibrary: TButton; // @offset $368
    LabelTextureCalcWidth: TLabel; // @offset $36C
    LabelTextureCalcHeight: TLabel; // @offset $370
    LabelTextureCalcX: TLabel; // @offset $374
    LabelTextureCalcY: TLabel; // @offset $378
    LabelTextureCalcW: TLabel; // @offset $37C
    LabelTextureCalcH: TLabel; // @offset $380
    EditTextureCalcWidth: TEdit; // @offset $384
    EditTextureCalcHeight: TEdit; // @offset $388
    EditTextureCalcX: TEdit; // @offset $38C
    EditTextureCalcY: TEdit; // @offset $390
    EditTextureCalcW: TEdit; // @offset $394
    EditTextureCalcH: TEdit; // @offset $398
    LabelMaterialTextureLibName: TLabel; // @offset $39C
    EditMaterialLibTexture: TEdit; // @offset $3A0
    ButtonTextureCalc: TButton; // @offset $3A4
    ButtonFindOnMapIncChildren: TButton; // @offset $3A8
    ButtonFindOnMap: TButton; // @offset $3AC
    procedure FrmMaterialLibraryFileOpenClick(Sender: TObject); // @addr $61EF10
    procedure ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject); // @addr $61F044
    procedure FrmMaterialLibraryFileSaveAsClick(Sender: TObject); // @addr $61F0C0
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $61F0D0
    procedure EditFrmMaterialLibraryMaterialNameChange(Sender: TObject); // @addr $61F140
    procedure EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject); // @addr $61F274
    procedure SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject); // @addr $61F27C
    procedure EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject); // @addr $61F3C4
    procedure EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject); // @addr $61F3CC
    procedure SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject); // @addr $61F3D4
    procedure ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject); // @addr $61F5D4
    procedure FrmMaterialLibraryFileSaveClick(Sender: TObject); // @addr $61F69C
    procedure FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject); // @addr $61F6CC
    procedure ButtonFrmMaterialLibraryAddClick(Sender: TObject); // @addr $61F86C
    procedure ButtonFrmMaterialLibraryRemoveClick(Sender: TObject); // @addr $61F978
    procedure ButtonFrmMaterialLibraryEditClick(Sender: TObject); // @addr $61FA00
    procedure ButtonReloadClick(Sender: TObject); // @addr $61FB30
    procedure ButtonAssignClick(Sender: TObject); // @addr $61FB44
    procedure ButtonTextureLibraryClick(Sender: TObject); // @addr $61FCCC
    procedure EditTextureCalcWidthChange(Sender: TObject); // @addr $61FCF0
    procedure EditTextureCalcXChange(Sender: TObject); // @addr $61FED0
    procedure EditTextureCalcYChange(Sender: TObject); // @addr $61FFE8
    procedure EditTextureCalcWChange(Sender: TObject); // @addr $620100
    procedure EditTextureCalcHChange(Sender: TObject); // @addr $620218
    procedure EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char); // @addr $620330
    procedure EditMaterialLibTextureChange(Sender: TObject); // @addr $61F1F8
    procedure ButtonTextureCalcClick(Sender: TObject); // @addr $62034C
    procedure ButtonFindOnMapIncChildrenClick(Sender: TObject); // @addr $620754
    procedure ButtonFindOnMapClick(Sender: TObject); // @addr $620928
  private
    FLibrary: TXMaterialLibraryInterface; // @offset $3B0
    FFilename: AnsiString; // @offset $3B4
    FChanged: Boolean; // @offset $3B8
    FSearchIndex: Integer; // @offset $3BC
    procedure RefreshMaterialList; // @addr $61E4A0
    procedure MaterialDisable; // @addr $61E4FC
    procedure MaterialEnable; // @addr $61E7B8
    procedure SecondaryTextureItems; // @addr $61EC28
    procedure SaveAs; // @addr $61ED8C
    procedure Save; // @addr $61EE00
    procedure SetClassMaterialLibrary(Value: TXMaterialLibraryInterface); // @addr $61EE14
  public
    procedure SelectByName(Name: AnsiString); // @addr $61FA78
  published
    property ClassMaterialLibrary: TXMaterialLibraryInterface read FLibrary write SetClassMaterialLibrary;
    property Filename: AnsiString read FFilename write FFilename;
  end;

function FormMaterialLibrary: TFormMaterialLibrary; // @addr $61E460
procedure ReleaseFormMaterialLibrary; // @addr $61E484

var
  vFormMaterialLibrary: TFormMaterialLibrary; // @addr $A39438

implementation

uses Windows, SysUtils, OSWTexture, XProject, XGameObject, XPicked, frmTools, FVectorEditor, Graphics,
  OSWGraphics, OSWOpenGL, frmImageSize, frmTexturesLibrary, FMaterialEditorForm;

{$R *.dfm}

{ @routine $61E460 FormMaterialLibrary }
function FormMaterialLibrary: TFormMaterialLibrary;
begin
  if vFormMaterialLibrary = nil then vFormMaterialLibrary := TFormMaterialLibrary.Create(nil);
  Result := vFormMaterialLibrary;
end;
{ @end $61E460 }

{ @routine $61E484 ReleaseFormMaterialLibrary }
procedure ReleaseFormMaterialLibrary;
begin
  if vFormMaterialLibrary <> nil then
  begin
    vFormMaterialLibrary.Free;
    vFormMaterialLibrary := nil;
  end;
end;
{ @end $61E484 }

{ @routine $61E4A0 TFormMaterialLibrary_RefreshMaterialList }
procedure TFormMaterialLibrary.RefreshMaterialList;
var
  I: Integer;
begin
  if FLibrary <> nil then ListBoxFrmMaterialLibraryMaterials.Clear;
  for I := 0 to FLibrary.CountMaterials - 1 do
    ListBoxFrmMaterialLibraryMaterials.Items.Add(FLibrary.GetMaterialLib(I).Name);
end;
{ @end $61E4A0 }

{ @routine $61E4FC TFormMaterialLibrary_MaterialDisable }
procedure TFormMaterialLibrary.MaterialDisable;
begin
  ButtonFrmMaterialLibraryRemove.Enabled := False;
  ButtonFrmMaterialLibraryEdit.Enabled := False;
  LabelFrmMaterialLibraryMaterialName.Enabled := False;
  LabelFrmMaterialLibraryMaterialShader.Enabled := False;
  LabelFrmMaterialLibraryMaterialTextureOffset.Enabled := False;
  LabelFrmMaterialLibraryMaterialTextureScale.Enabled := False;
  LabelFrmMaterialLibrarySecondaryTexture.Enabled := False;
  EditMaterialLibTexture.Enabled := False;
  EditFrmMaterialLibraryMaterialName.Enabled := False;
  EditFrmMaterialLibraryMaterialShader.Enabled := False;
  EditFrmMaterialLibraryMaterialTextureOffset.Enabled := False;
  EditFrmMaterialLibraryMaterialScale.Enabled := False;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Enabled := False;
  SpeedButtonFrmMaterialLibraryTextureOffset.Enabled := False;
  SpeedButtonFrmMaterialLibraryTextureScale.Enabled := False;
  ButtonFindOnMapIncChildren.Enabled := False;
  ButtonFindOnMap.Enabled := False;
  EditTextureCalcWidth.Enabled := False;
  EditTextureCalcHeight.Enabled := False;
  EditTextureCalcX.Enabled := False;
  EditTextureCalcY.Enabled := False;
  EditTextureCalcW.Enabled := False;
  EditTextureCalcH.Enabled := False;
  LabelTextureCalcWidth.Enabled := False;
  LabelTextureCalcHeight.Enabled := False;
  LabelTextureCalcX.Enabled := False;
  LabelTextureCalcY.Enabled := False;
  LabelTextureCalcW.Enabled := False;
  LabelTextureCalcH.Enabled := False;
  TXFrmTools.SetValue(EditTextureCalcWidth, '256');
  TXFrmTools.SetValue(EditTextureCalcHeight, '256');
  TXFrmTools.SetValue(EditTextureCalcX, '0');
  TXFrmTools.SetValue(EditTextureCalcY, '0');
  TXFrmTools.SetValue(EditTextureCalcW, '256');
  TXFrmTools.SetValue(EditTextureCalcH, '256');
  EditFrmMaterialLibraryMaterialName.OnChange := nil;
  EditFrmMaterialLibraryMaterialName.Text := '';
  EditFrmMaterialLibraryMaterialName.OnChange := EditFrmMaterialLibraryMaterialNameChange;
  TXFrmTools.SetValue(EditMaterialLibTexture, '');
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmMaterialLibraryMaterialTextureOffset.Text := '';
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := EditFrmMaterialLibraryMaterialTextureOffsetChange;
  EditFrmMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmMaterialLibraryMaterialScale.Text := '';
  EditFrmMaterialLibraryMaterialScale.OnChange := EditFrmMaterialLibraryMaterialScaleChange;
end;
{ @end $61E4FC }

{ @routine $61E7B8 TFormMaterialLibrary_MaterialEnable }
procedure TFormMaterialLibrary.MaterialEnable;
begin
  ButtonFrmMaterialLibraryRemove.Enabled := True;
  ButtonFrmMaterialLibraryEdit.Enabled := True;
  LabelFrmMaterialLibraryMaterialName.Enabled := True;
  LabelFrmMaterialLibraryMaterialTextureOffset.Enabled := True;
  LabelFrmMaterialLibraryMaterialTextureScale.Enabled := True;
  LabelFrmMaterialLibrarySecondaryTexture.Enabled := True;
  EditFrmMaterialLibraryMaterialName.Enabled := True;
  EditMaterialLibTexture.Enabled := True;
  EditFrmMaterialLibraryMaterialTextureOffset.Enabled := True;
  EditFrmMaterialLibraryMaterialScale.Enabled := True;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Enabled := True;
  SpeedButtonFrmMaterialLibraryTextureOffset.Enabled := True;
  SpeedButtonFrmMaterialLibraryTextureScale.Enabled := True;
  ButtonFindOnMapIncChildren.Enabled := True;
  ButtonFindOnMap.Enabled := True;
  EditTextureCalcWidth.Enabled := True;
  EditTextureCalcHeight.Enabled := True;
  EditTextureCalcX.Enabled := True;
  EditTextureCalcY.Enabled := True;
  EditTextureCalcW.Enabled := True;
  EditTextureCalcH.Enabled := True;
  LabelTextureCalcWidth.Enabled := True;
  LabelTextureCalcHeight.Enabled := True;
  LabelTextureCalcX.Enabled := True;
  LabelTextureCalcY.Enabled := True;
  LabelTextureCalcW.Enabled := True;
  LabelTextureCalcH.Enabled := True;
  TXFrmTools.SetValue(EditTextureCalcX, Integer(Round(StrToIntDef(EditTextureCalcWidth.Text, 0) *
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X)));
  TXFrmTools.SetValue(EditTextureCalcY, Integer(Round(StrToIntDef(EditTextureCalcHeight.Text, 0) *
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y)));
  TXFrmTools.SetValue(EditTextureCalcW, Integer(Round(StrToIntDef(EditTextureCalcWidth.Text, 0) *
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X)));
  TXFrmTools.SetValue(EditTextureCalcH, Integer(Round(StrToIntDef(EditTextureCalcHeight.Text, 0) *
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y)));
  TXFrmTools.SetValue(EditMaterialLibTexture,
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.LibTextureName);
  EditFrmMaterialLibraryMaterialName.OnChange := nil;
  EditFrmMaterialLibraryMaterialName.Text := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name;
  EditFrmMaterialLibraryMaterialName.OnChange := EditFrmMaterialLibraryMaterialNameChange;
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := nil;
  EditFrmMaterialLibraryMaterialTextureOffset.Text := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString;
  EditFrmMaterialLibraryMaterialTextureOffset.OnChange := EditFrmMaterialLibraryMaterialTextureOffsetChange;
  EditFrmMaterialLibraryMaterialScale.OnChange := nil;
  EditFrmMaterialLibraryMaterialScale.Text := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString;
  EditFrmMaterialLibraryMaterialScale.OnChange := EditFrmMaterialLibraryMaterialScaleChange;
end;
{ @end $61E7B8 }

{ @routine $61EC28 TFormMaterialLibrary_SecondaryTextureItems }
procedure TFormMaterialLibrary.SecondaryTextureItems;
var
  I: Integer;
begin
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Clear;
  ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.Add(' ');
  for I := 0 to FLibrary.CountMaterials - 1 do
    if LowerCase(FLibrary.GetMaterialLib(I).Name) <>
       LowerCase(ListBoxFrmMaterialLibraryMaterials.Items[ListBoxFrmMaterialLibraryMaterials.ItemIndex]) then
      ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.Add(FLibrary.GetMaterialLib(I).Name);
  I := ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.Items.IndexOf(
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name);
  if I >= 0 then ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex := I
  else ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex := 0;
end;
{ @end $61EC28 }

{ @routine $61ED8C TFormMaterialLibrary_SaveAs }
procedure TFormMaterialLibrary.SaveAs;
begin
  if SaveDialogFrmMaterialLibrary.Execute then
  begin
    Filename := SaveDialogFrmMaterialLibrary.FileName;
    FLibrary.SaveToFile(Filename);
  end;
end;
{ @end $61ED8C }

{ @routine $61EE00 TFormMaterialLibrary_Save }
procedure TFormMaterialLibrary.Save;
begin
  FLibrary.SaveToFile(Filename);
end;
{ @end $61EE00 }

{ @routine $61EE14 TFormMaterialLibrary_SetClassMaterialLibrary }
procedure TFormMaterialLibrary.SetClassMaterialLibrary(Value: TXMaterialLibraryInterface);
var
  I: Integer;
begin
  FLibrary := Value;
  if FLibrary <> nil then
  begin
    Filename := FLibrary.FileNameMaterialLibrary;
    FChanged := False;
    RefreshMaterialList;
    MaterialDisable;
    if FLibrary.CountMaterials = 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := False;
      FrmMaterialLibraryFileSave.Enabled := False;
    end;
    ComboBoxAssign.Clear;
    for I := 0 to FLibrary.CountMaterials - 1 do
      ComboBoxAssign.Items.Add(FLibrary.GetMaterialLib(I).Name);
    ComboBoxAssign.ItemIndex := 0;
  end;
end;
{ @end $61EE14 }

{ @routine $61EF10 TFormMaterialLibrary_FrmMaterialLibraryFileOpenClick }
procedure TFormMaterialLibrary.FrmMaterialLibraryFileOpenClick(Sender: TObject);
var
  BaseDir: AnsiString;
begin
  if (FLibrary <> nil) and OpenDialogFrmMaterialLibrary.Execute then
  begin
    Filename := OpenDialogFrmMaterialLibrary.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FLibrary.LoadFromFile(Filename);
    RefreshMaterialList;
    if FLibrary.CountMaterials > 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := True;
      FrmMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;
{ @end $61EF10 }

{ @routine $61F044 TFormMaterialLibrary_ListBoxFrmMaterialLibraryMaterialsClick }
procedure TFormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.OnChange := nil;
    MaterialEnable;
    SecondaryTextureItems;
    ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.OnChange :=
      ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange;
  end;
end;
{ @end $61F044 }

{ @routine $61F0C0 TFormMaterialLibrary_FrmMaterialLibraryFileSaveAsClick }
procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveAsClick(Sender: TObject);
begin
  if FLibrary <> nil then SaveAs;
end;
{ @end $61F0C0 }

{ @routine $61F0D0 TFormMaterialLibrary_FormCloseQuery }
procedure TFormMaterialLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FLibrary <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if Filename = '' then SaveAs else Save;
end;
{ @end $61F0D0 }

{ @routine $61F140 TFormMaterialLibrary_EditFrmMaterialLibraryMaterialNameChange }
procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialNameChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name := EditFrmMaterialLibraryMaterialName.Text;
    ListBoxFrmMaterialLibraryMaterials.Items[ListBoxFrmMaterialLibraryMaterials.ItemIndex] :=
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Name;
    FChanged := True;
  end;
end;
{ @end $61F140 }

{ @routine $61F1F8 TFormMaterialLibrary_EditMaterialLibTextureChange }
procedure TFormMaterialLibrary.EditMaterialLibTextureChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.LibTextureName := EditMaterialLibTexture.Text;
    FChanged := True;
  end;
end;
{ @end $61F1F8 }

{ @routine $61F274 TFormMaterialLibrary_EditFrmMaterialLibraryMaterialShaderChange }
procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialShaderChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;
{ @end $61F274 }

{ @routine $61F27C TFormMaterialLibrary_SpeedButtonFrmMaterialLibraryTextureOffsetClick }
procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLibrary <> nil then
  begin
    X := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X;
    Y := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y;
    Z := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X := X;
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y := Y;
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Z := Z;
      if VectorEditorForm.Changed = True then FChanged := True;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
    end;
  end;
end;
{ @end $61F27C }

{ @routine $61F3C4 TFormMaterialLibrary_EditFrmMaterialLibraryMaterialTextureOffsetChange }
procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialTextureOffsetChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;
{ @end $61F3C4 }

{ @routine $61F3CC TFormMaterialLibrary_EditFrmMaterialLibraryMaterialScaleChange }
procedure TFormMaterialLibrary.EditFrmMaterialLibraryMaterialScaleChange(Sender: TObject);
begin
  if FLibrary <> nil then Exit;
end;
{ @end $61F3CC }

{ @routine $61F3D4 TFormMaterialLibrary_SpeedButtonFrmMaterialLibraryTextureScaleClick }
procedure TFormMaterialLibrary.SpeedButtonFrmMaterialLibraryTextureScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FLibrary <> nil then
  begin
    X := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X;
    Y := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y;
    Z := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      if X = 0 then FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X := 1
      else FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X := X;
      if Y = 0 then FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y := 1
      else FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y := Y;
      if Z = 0 then FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z := 1
      else FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Z := Z;
      if VectorEditorForm.Changed = True then FChanged := True;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
    end;
  end;
end;
{ @end $61F3D4 }

{ @routine $61F5D4 TFormMaterialLibrary_ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange }
procedure TFormMaterialLibrary.ComboBoxFrmMaterialLibraryMaterialSecondaryTextureChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    if ComboBoxFrmMaterialLibraryMaterialSecondaryTexture.ItemIndex > 0 then
      with ComboBoxFrmMaterialLibraryMaterialSecondaryTexture do
        FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name := Items[ItemIndex]
    else FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Texture2Name := '';
    FChanged := True;
  end;
end;
{ @end $61F5D4 }

{ @routine $61F69C TFormMaterialLibrary_FrmMaterialLibraryFileSaveClick }
procedure TFormMaterialLibrary.FrmMaterialLibraryFileSaveClick(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    if Filename = '' then SaveAs else Save;
    FChanged := False;
  end;
end;
{ @end $61F69C }

{ @routine $61F6CC TFormMaterialLibrary_FrmMaterialLibrarySearchByMaterialNameClick }
procedure TFormMaterialLibrary.FrmMaterialLibrarySearchByMaterialNameClick(Sender: TObject);
var
  S: AnsiString;
  I, J: Integer;
begin
  if FLibrary <> nil then
  begin
    S := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      S := LowerCase(S);
      for I := 0 to FLibrary.CountMaterials - 1 do
        if Pos(S, LowerCase(FLibrary.GetMaterialLib(I).Name)) > 0 then
        begin
          for J := ListBoxFrmMaterialLibraryMaterials.Count - 1 downto 0 do
            ListBoxFrmMaterialLibraryMaterials.Selected[J] := False;
          ListBoxFrmMaterialLibraryMaterials.ItemIndex := I;
          ListBoxFrmMaterialLibraryMaterials.Selected[I] := True;
          ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
          Exit;
        end;
    end;
    ShowMessage('No material with such sub-name');
  end;
end;
{ @end $61F6CC }

{ @routine $61F86C TFormMaterialLibrary_ButtonFrmMaterialLibraryAddClick }
procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FLibrary <> nil then
  begin
    S := 'Enter Material Name';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FLibrary.Add(S);
      RefreshMaterialList;
      with ListBoxFrmMaterialLibraryMaterials do ItemIndex := Count - 1;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
      FChanged := True;
      FrmMaterialLibraryFileSaveAs.Enabled := True;
      FrmMaterialLibraryFileSave.Enabled := True;
    end;
  end;
end;
{ @end $61F86C }

{ @routine $61F978 TFormMaterialLibrary_ButtonFrmMaterialLibraryRemoveClick }
procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if FLibrary <> nil then
  begin
    for I := ListBoxFrmMaterialLibraryMaterials.Count - 1 downto 0 do
      if ListBoxFrmMaterialLibraryMaterials.Selected[I] then FLibrary.Remove(I);
    RefreshMaterialList;
    MaterialDisable;
    FChanged := True;
    if FLibrary.CountMaterials = 0 then
    begin
      FrmMaterialLibraryFileSaveAs.Enabled := False;
      FrmMaterialLibraryFileSave.Enabled := False;
    end;
  end;
end;
{ @end $61F978 }

procedure TFormMaterialLibrary.ButtonFrmMaterialLibraryEditClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    MaterialEditorForm.Execute(FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material);
    FChanged := True;
  end;
end;

{ @routine $61FA78 TFormMaterialLibrary_SelectByName }
procedure TFormMaterialLibrary.SelectByName(Name: AnsiString);
var
  I: Integer;
begin
  for I := 0 to ListBoxFrmMaterialLibraryMaterials.Count - 1 do
    if SameText(ListBoxFrmMaterialLibraryMaterials.Items[I], Name) then
    begin
      ListBoxFrmMaterialLibraryMaterials.ItemIndex := I;
      ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
      Break;
    end;
end;
{ @end $61FA78 }

{ @routine $61FB30 TFormMaterialLibrary_ButtonReloadClick }
procedure TFormMaterialLibrary.ButtonReloadClick(Sender: TObject);
begin
  if FLibrary <> nil then FLibrary.MaterialLibrary.ReloadTextures;
end;
{ @end $61FB30 }

{ @routine $61FB44 TFormMaterialLibrary_ButtonAssignClick }
procedure TFormMaterialLibrary.ButtonAssignClick(Sender: TObject);
var
  I: Integer;
begin
  if (FLibrary <> nil) and (ComboBoxAssign.ItemIndex >= 0) and
    (ComboBoxAssign.ItemIndex < FLibrary.CountMaterials) then
    for I := 0 to ListBoxFrmMaterialLibraryMaterials.Count - 1 do
      if ListBoxFrmMaterialLibraryMaterials.Selected[I] and (FLibrary.GetMaterialLib(I) <> nil) then
      begin
        FLibrary.GetMaterialLib(I).Material.FrontProperties.Assign(
          FLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.FrontProperties);
        FLibrary.GetMaterialLib(I).Material.BackProperties.Assign(
          FLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.BackProperties);
        FLibrary.GetMaterialLib(I).Material.FaceCulling := FLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.FaceCulling;
        FLibrary.GetMaterialLib(I).Material.BlendingMode := FLibrary.GetMaterialLib(ComboBoxAssign.ItemIndex).Material.BlendingMode;
      end;
end;
{ @end $61FB44 }

procedure TFormMaterialLibrary.ButtonTextureLibraryClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (FLibrary.MaterialLibrary.TextureLibrary <> nil) then
    TFormTexturesLibrary.Execute(FLibrary.MaterialLibrary.TextureLibrary);
end;

{ @routine $61FCF0 TFormMaterialLibrary_EditTextureCalcWidthChange }
procedure TFormMaterialLibrary.EditTextureCalcWidthChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    TXFrmTools.SetValue(EditTextureCalcX, Integer(Round(StrToIntDef(EditTextureCalcWidth.Text, 0) *
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X)));
    TXFrmTools.SetValue(EditTextureCalcY, Integer(Round(StrToIntDef(EditTextureCalcHeight.Text, 0) *
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y)));
    TXFrmTools.SetValue(EditTextureCalcW, Integer(Round(StrToIntDef(EditTextureCalcWidth.Text, 0) *
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X)));
    TXFrmTools.SetValue(EditTextureCalcH, Integer(Round(StrToIntDef(EditTextureCalcHeight.Text, 0) *
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y)));
  end;
end;
{ @end $61FCF0 }

{ @routine $61FED0 TFormMaterialLibrary_EditTextureCalcXChange }
procedure TFormMaterialLibrary.EditTextureCalcXChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FChanged := True;
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X :=
      StrToIntDef(EditTextureCalcX.Text, 0) / StrToIntDef(EditTextureCalcWidth.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialTextureOffset,
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString);
  end;
end;
{ @end $61FED0 }

{ @routine $61FFE8 TFormMaterialLibrary_EditTextureCalcYChange }
procedure TFormMaterialLibrary.EditTextureCalcYChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FChanged := True;
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y :=
      StrToIntDef(EditTextureCalcY.Text, 0) / StrToIntDef(EditTextureCalcHeight.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialTextureOffset,
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.AsString);
  end;
end;
{ @end $61FFE8 }

{ @routine $620100 TFormMaterialLibrary_EditTextureCalcWChange }
procedure TFormMaterialLibrary.EditTextureCalcWChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FChanged := True;
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X :=
      StrToIntDef(EditTextureCalcW.Text, 0) / StrToIntDef(EditTextureCalcWidth.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialScale,
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString);
  end;
end;
{ @end $620100 }

{ @routine $620218 TFormMaterialLibrary_EditTextureCalcHChange }
procedure TFormMaterialLibrary.EditTextureCalcHChange(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    FChanged := True;
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y :=
      StrToIntDef(EditTextureCalcH.Text, 0) / StrToIntDef(EditTextureCalcHeight.Text, 256);
    TXFrmTools.SetValue(EditFrmMaterialLibraryMaterialScale,
      FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.AsString);
  end;
end;
{ @end $620218 }

{ @routine $620330 TFormMaterialLibrary_EditTextureCalcWidthKeyPress }
procedure TFormMaterialLibrary.EditTextureCalcWidthKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key in [#8, '0'..'9']) = False then Key := #0;
end;
{ @end $620330 }

{ @routine $62034C TFormMaterialLibrary_ButtonTextureCalcClick }
procedure TFormMaterialLibrary.ButtonTextureCalcClick(Sender: TObject);
var
  Pixels: TOSWBitmap32;
  Bitmap: TBitmap;
  R: TRect;
  T: Integer;
begin
  if (FLibrary <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) then
  begin
    Pixels := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.Texture.Image.GetBitmap32(GL_TEXTURE_2D);
    if Pixels <> nil then
    begin
      Bitmap := nil;
      try
        Bitmap := Pixels.Create32BitsBitmap;
        R.Left := Round(Bitmap.Width * FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X);
        R.Top := Bitmap.Height - Round(Bitmap.Height *
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y);
        R.Right := R.Left + Round(Bitmap.Width *
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X);
        R.Bottom := R.Top + Round(Bitmap.Height *
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y);
        if TFormImageSize.Execute(Bitmap, R) then
        begin
          FChanged := True;
          if R.Left > R.Right then
          begin
            T := R.Right;
            R.Right := R.Left;
            R.Left := T;
          end;
          if R.Top > R.Bottom then
          begin
            T := R.Top;
            R.Top := R.Bottom;
            R.Bottom := T;
          end;
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.X := R.Left / Bitmap.Width;
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureOffset.Y :=
            (Bitmap.Height - R.Top) / Bitmap.Height;
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.X :=
            (R.Right - R.Left) / Bitmap.Width;
          FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).TextureScale.Y :=
            (R.Bottom - R.Top) / Bitmap.Height;
          ListBoxFrmMaterialLibraryMaterialsClick(ListBoxFrmMaterialLibraryMaterials);
        end;
      finally
        Bitmap.Free;
      end;
    end;
    FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex).Material.Texture.Image.ReleaseBitmap32;
  end;
end;
{ @end $62034C }

{ @routine $620754 TFormMaterialLibrary_ButtonFindOnMapIncChildrenClick }
procedure TFormMaterialLibrary.ButtonFindOnMapIncChildrenClick(Sender: TObject);
var
  I: Integer;
  Material: TOSWLibMaterial;
  Obj: TXGameObject;

  function IsLibMaterialInChildren(Parent: TXGameObject; LibMaterial: TOSWLibMaterial): Boolean;
  var
    J: Integer;
  begin
    Result := False;
    for J := 0 to Parent.CountChildGameObject - 1 do
    begin
      if Parent.GetChildGameObject(J).GetLibMaterial = LibMaterial then Result := True
      else Result := IsLibMaterialInChildren(Parent.GetChildGameObject(J), LibMaterial);
      if Result then Break;
    end;
  end;

begin
  if (FLibrary <> nil) and (gProject <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    Material := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex);
    if (FSearchIndex < 0) or (FSearchIndex >= gProject.SpacePartition.GetCount - 1) then FSearchIndex := 0;
    for I := FSearchIndex to gProject.SpacePartition.GetCount - 1 do
    begin
      if gProject.SpacePartition.Get(I) is TXGameObject then
      begin
        Obj := TXGameObject(gProject.SpacePartition.Get(I));
        if (Obj.GetLibMaterial = Material) or IsLibMaterialInChildren(Obj, Material) then
        begin
          FSearchIndex := I + 1;
          gProject.EditManager.FPickedObjects.ClearPickedObjects;
          gProject.EditManager.FPickedObjects.PickObject(Obj);
          gProject.EditManager.UpdatePicked;
          gProject.RenderTree.CameraList.MainCamera.SetTargetX(Obj.FPosition.X);
          gProject.RenderTree.CameraList.MainCamera.SetTargetY(Obj.FPosition.Z);
          gProject.Viewer.Invalidate;
          Break;
        end;
      end;
      FSearchIndex := I;
    end;
  end;
end;
{ @end $620754 }

{ @routine $620928 TFormMaterialLibrary_ButtonFindOnMapClick }
procedure TFormMaterialLibrary.ButtonFindOnMapClick(Sender: TObject);
var
  I: Integer;
  Material: TOSWLibMaterial;
  Obj: TXGameObject;
begin
  if (FLibrary <> nil) and (gProject <> nil) and (ListBoxFrmMaterialLibraryMaterials.ItemIndex >= 0) and
    (ListBoxFrmMaterialLibraryMaterials.ItemIndex < ListBoxFrmMaterialLibraryMaterials.Count) then
  begin
    Material := FLibrary.GetMaterialLib(ListBoxFrmMaterialLibraryMaterials.ItemIndex);
    if (FSearchIndex < 0) or (FSearchIndex >= gProject.SpacePartition.GetCount - 1) then FSearchIndex := 0;
    for I := FSearchIndex to gProject.SpacePartition.GetCount - 1 do
    begin
      if gProject.SpacePartition.Get(I) is TXGameObject then
      begin
        Obj := TXGameObject(gProject.SpacePartition.Get(I));
        if Obj.GetLibMaterial = Material then
        begin
          FSearchIndex := I + 1;
          gProject.EditManager.FPickedObjects.ClearPickedObjects;
          gProject.EditManager.FPickedObjects.PickObject(Obj);
          gProject.EditManager.UpdatePicked;
          gProject.RenderTree.CameraList.MainCamera.SetTargetX(Obj.FPosition.X);
          gProject.RenderTree.CameraList.MainCamera.SetTargetY(Obj.FPosition.Z);
          gProject.Viewer.Invalidate;
          Break;
        end;
      end;
      FSearchIndex := I;
    end;
  end;
end;
{ @end $620928 }

initialization
finalization
  ReleaseFormMaterialLibrary;
end.
