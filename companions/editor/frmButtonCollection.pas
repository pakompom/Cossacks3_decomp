unit frmButtonCollection;

interface

uses Classes, Forms, Controls, Dialogs, ExtCtrls, ComCtrls, StdCtrls, Menus, Buttons, Spin, XButton;

type
  TFormButtonCollection = class(TForm) // @size $404
  published
    OpenDialogButtonCollection: TOpenDialog; // @offset $2F8
    SaveDialogButtonCollection: TSaveDialog; // @offset $2FC
    MainMenuButtonCollection: TMainMenu; // @offset $300
    MainMenuFile: TMenuItem; // @offset $304
    MainMenuFileOpen: TMenuItem; // @offset $308
    MainMenuSaveAs: TMenuItem; // @offset $30C
    CheckBoxButtonEnable: TCheckBox; // @offset $310
    CheckBoxNoZWrite: TCheckBox; // @offset $314
    LabelButtonTop: TLabel; // @offset $318
    LabelButtonLeft: TLabel; // @offset $31C
    LabelButtonWidth: TLabel; // @offset $320
    LabelButtonLogicHeight: TLabel; // @offset $324
    EditButtonTop: TEdit; // @offset $328
    EditButtonLeft: TEdit; // @offset $32C
    EditButtonWidth: TEdit; // @offset $330
    EditButtonLogicHeight: TEdit; // @offset $334
    ListBoxButtonList: TListBox; // @offset $338
    ButtonAddButton: TButton; // @offset $33C
    ButtonRemoveButton: TButton; // @offset $340
    EditButtonName: TEdit; // @offset $344
    LabelButtonName: TLabel; // @offset $348
    LabelButtonHeight: TLabel; // @offset $34C
    EditButtonHeight: TEdit; // @offset $350
    LabelVAlign: TLabel; // @offset $354
    ComboBoxVAlign: TComboBox; // @offset $358
    LabelHAlign: TLabel; // @offset $35C
    ComboBoxHAlign: TComboBox; // @offset $360
    MainMenuSave: TMenuItem; // @offset $364
    Label1: TLabel; // @offset $368
    MemoButtonHint: TMemo; // @offset $36C
    CheckBoxButtonHoverEnabled: TCheckBox; // @offset $370
    Searchbutton1: TMenuItem; // @offset $374
    LabelButtonTileScaleHeight: TLabel; // @offset $378
    LabelButtonTileScaleWidth: TLabel; // @offset $37C
    EditButtonTileScaleHeight: TEdit; // @offset $380
    EditButtonTileScaleWidth: TEdit; // @offset $384
    TabControlProperty: TTabControl; // @offset $388
    LabelPropertyMaterialName: TLabel; // @offset $38C
    EditPropertyMaterialName: TEdit; // @offset $390
    LabelPropertyXOffset: TLabel; // @offset $394
    EditPropertyXOffset: TEdit; // @offset $398
    LabelPropertyYOffset: TLabel; // @offset $39C
    EditPropertyYOffset: TEdit; // @offset $3A0
    StaticTextPropertyTextColor: TStaticText; // @offset $3A4
    LabelPropertyTextColor: TLabel; // @offset $3A8
    SpinEPropertyCursorIndex: TSpinEdit; // @offset $3AC
    LabelPropertyCursorIndex: TLabel; // @offset $3B0
    ButtonPropertyMaterialEdit: TButton; // @offset $3B4
    CheckBoxEventMouse: TCheckBox; // @offset $3B8
    CheckBoxEventKeyboard: TCheckBox; // @offset $3BC
    Bevel1: TBevel; // @offset $3C0
    LabelButtonStyle: TLabel; // @offset $3C4
    ComboBoxButtonStyle: TComboBox; // @offset $3C8
    EditPropertyTextXOffset: TEdit; // @offset $3CC
    EditPropertyTextYOffset: TEdit; // @offset $3D0
    LabelPropertyTextXOffset: TLabel; // @offset $3D4
    LabelPropertyTextYOffset: TLabel; // @offset $3D8
    LabelButtonLogicWidth: TLabel; // @offset $3DC
    EditButtonLogicWidth: TEdit; // @offset $3E0
    LabelHitMask: TLabel; // @offset $3E4
    EditHitMask: TEdit; // @offset $3E8
    Button1: TButton; // @offset $3EC
    SpeedButtonUp: TSpeedButton; // @offset $3F0
    SpeedButtonDown: TSpeedButton; // @offset $3F4
    procedure MainMenuFileOpenClick(Sender: TObject); // @addr $62FDF0
    procedure MainMenuSaveAsClick(Sender: TObject); // @addr $62FF18
    procedure ListBoxButtonListClick(Sender: TObject); // @addr $62FF20
    procedure CheckBoxButtonEnableClick(Sender: TObject); // @addr $62FF6C
    procedure CheckBoxNoZWriteClick(Sender: TObject); // @addr $62FFF8
    procedure EditButtonNameChange(Sender: TObject); // @addr $630080
    procedure EditButtonHeightChange(Sender: TObject); // @addr $63015C
    procedure EditButtonWidthChange(Sender: TObject); // @addr $630230
    procedure EditButtonLogicWidthChange(Sender: TObject); // @addr $630304
    procedure EditButtonLogicHeightChange(Sender: TObject); // @addr $6304B8
    procedure EditButtonTopChange(Sender: TObject); // @addr $630590
    procedure EditButtonLeftChange(Sender: TObject); // @addr $630664
    procedure EditPropertyMaterialNameChange(Sender: TObject); // @addr $6308F0
    procedure EditPropertyXOffsetChange(Sender: TObject); // @addr $6309C4
    procedure EditPropertyYOffsetChange(Sender: TObject); // @addr $630A9C
    procedure ButtonAddButtonClick(Sender: TObject); // @addr $630DF4
    procedure ButtonRemoveButtonClick(Sender: TObject); // @addr $630F18
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $630F94
    procedure ButtonPropertyMaterialEditClick(Sender: TObject); // @addr $631004
    procedure SpinEPropertyCursorIndexChange(Sender: TObject); // @addr $631068
    procedure CheckBoxEventMouseClick(Sender: TObject); // @addr $631140
    procedure CheckBoxEventKeyboardClick(Sender: TObject); // @addr $6311F4
    procedure ComboBoxHAlignChange(Sender: TObject); // @addr $6312A8
    procedure ComboBoxVAlignChange(Sender: TObject); // @addr $631330
    procedure MainMenuSaveClick(Sender: TObject); // @addr $6313B8
    procedure MemoButtonHintChange(Sender: TObject); // @addr $6313F0
    procedure CheckBoxButtonHoverEnabledClick(Sender: TObject); // @addr $6314BC
    procedure Searchbutton1Click(Sender: TObject); // @addr $631544
    procedure StaticTextPropertyTextColorDblClick(Sender: TObject); // @addr $630D24
    procedure EditButtonTileScaleWidthChange(Sender: TObject); // @addr $630738
    procedure EditButtonTileScaleHeightChange(Sender: TObject); // @addr $630814
    procedure TabControlPropertyChange(Sender: TObject); // @addr $6316C4
    procedure ComboBoxButtonStyleChange(Sender: TObject); // @addr $63163C
    procedure EditPropertyTextXOffsetChange(Sender: TObject); // @addr $630B74
    procedure EditPropertyTextYOffsetChange(Sender: TObject); // @addr $630C4C
    procedure EditHitMaskChange(Sender: TObject); // @addr $6303DC
    procedure Button1Click(Sender: TObject); // @addr $63172C
    procedure SpeedButtonUpClick(Sender: TObject); // @addr $6317B4
    procedure SpeedButtonDownClick(Sender: TObject); // @addr $631830
  private
    FFilename: AnsiString; // @offset $3F8
    FChanged: Boolean; // @offset $3FC
    FButtons: TXButtonCollection; // @offset $400
    procedure SetClassButtonCollection(Value: TXButtonCollection); // @addr $62EAAC
    procedure EnableControls; // @addr $62EBFC
    procedure DisableControls; // @addr $62F6CC
    procedure SaveAs; // @addr $62FC6C
    procedure RefreshList; // @addr $62FD7C
    procedure Save; // @addr $62FDD8
    function CurrentProperty(Button: TXButton): TXButtonVisibleProperties; // @addr $6316D0
  published
    property ClassButtonCollection: TXButtonCollection read FButtons write SetClassButtonCollection;
    property Filename: AnsiString read FFilename write FFilename;
  end;

function FormButtonCollection: TFormButtonCollection; // @addr $62EA6C
procedure ReleaseFormButtonCollection; // @addr $62EA90

var
  vFormButtonCollection: TFormButtonCollection; // @addr $A39490

implementation

uses Windows, SysUtils, Graphics, OSWGui, OSWTexture, OSWGeometry,
  frmTools, frmColorEditor, frmMaterialLibrary;

{$R *.dfm}

function FormButtonCollection: TFormButtonCollection;
begin
  if vFormButtonCollection = nil then vFormButtonCollection := TFormButtonCollection.Create(nil);
  Result := vFormButtonCollection;
end;

procedure ReleaseFormButtonCollection;
begin
  if vFormButtonCollection <> nil then
  begin
    vFormButtonCollection.Free;
    vFormButtonCollection := nil;
  end;
end;

procedure TFormButtonCollection.SetClassButtonCollection(Value: TXButtonCollection);
var
  V: TOSWVAlign;
  H: TOSWHAlign;
  Style: TXButtonStyle;
begin
  ComboBoxVAlign.Items.BeginUpdate;
  ComboBoxVAlign.Clear;
  for V := Low(V) to High(V) do ComboBoxVAlign.AddItem(cTOSWVAlign[V], nil);
  ComboBoxVAlign.Items.EndUpdate;
  ComboBoxHAlign.Items.BeginUpdate;
  ComboBoxHAlign.Clear;
  for H := Low(H) to High(H) do ComboBoxHAlign.AddItem(cTOSWHAlign[H], nil);
  ComboBoxHAlign.Items.EndUpdate;
  ComboBoxButtonStyle.Items.BeginUpdate;
  ComboBoxButtonStyle.Clear;
  for Style := Low(Style) to High(Style) do ComboBoxButtonStyle.AddItem(cTXButtonStyle[Style], nil);
  ComboBoxButtonStyle.Items.EndUpdate;
  FButtons := Value;
  if FButtons <> nil then
  begin
    Filename := FButtons.FileName;
    MainMenuSaveAs.Enabled := False;
    MainMenuSave.Enabled := False;
    RefreshList;
    DisableControls;
  end;
  FChanged := False;
end;

procedure TFormButtonCollection.EnableControls;
begin
  TabControlProperty.Enabled := True;
  CheckBoxButtonEnable.Enabled := True;
  CheckBoxButtonEnable.OnClick := nil;
  CheckBoxButtonEnable.Checked := FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FEnabled;
  CheckBoxButtonEnable.OnClick := CheckBoxButtonEnableClick;
  CheckBoxButtonHoverEnabled.Enabled := True;
  TXFrmTools.SetValue(CheckBoxButtonHoverEnabled, FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FHoverEnabled);
  CheckBoxNoZWrite.Enabled := True;
  CheckBoxNoZWrite.OnClick := nil;
  CheckBoxNoZWrite.Checked := FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FNoZWrite;
  CheckBoxNoZWrite.OnClick := CheckBoxNoZWriteClick;
  TXFrmTools.SetValue(ComboBoxVAlign, Ord(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FVerticalAlignment));
  TXFrmTools.SetValue(ComboBoxHAlign, Ord(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FHorizontalAlignment));
  ComboBoxVAlign.Enabled := True;
  ComboBoxHAlign.Enabled := True;
  TXFrmTools.SetValue(EditHitMask, FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.GetHitMaskName);
  EditHitMask.Enabled := True;
  TXFrmTools.SetValue(ComboBoxButtonStyle, Ord(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FButtonStyle));
  ComboBoxButtonStyle.Enabled := True;
  MemoButtonHint.Enabled := True;
  TXFrmTools.SetValue(MemoButtonHint, FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FHint);
  LabelButtonName.Enabled := True;
  EditButtonName.Enabled := True;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Name;
  EditButtonName.OnChange := EditButtonNameChange;
  ButtonRemoveButton.Enabled := True;
  LabelButtonHeight.Enabled := True;
  EditButtonHeight.Enabled := True;
  EditButtonHeight.OnChange := nil;
  EditButtonHeight.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FHeight);
  EditButtonHeight.OnChange := EditButtonHeightChange;
  LabelButtonWidth.Enabled := True;
  EditButtonWidth.Enabled := True;
  EditButtonWidth.OnChange := nil;
  EditButtonWidth.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FWidth);
  EditButtonWidth.OnChange := EditButtonWidthChange;
  LabelButtonLogicWidth.Enabled := True;
  EditButtonLogicWidth.Enabled := True;
  EditButtonLogicWidth.OnChange := nil;
  EditButtonLogicWidth.Text := IntToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FLogicWidth);
  EditButtonLogicWidth.OnChange := EditButtonLogicWidthChange;
  LabelButtonLogicHeight.Enabled := True;
  EditButtonLogicHeight.Enabled := True;
  EditButtonLogicHeight.OnChange := nil;
  EditButtonLogicHeight.Text := IntToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FLogicHeight);
  EditButtonLogicHeight.OnChange := EditButtonLogicHeightChange;
  LabelButtonTop.Enabled := True;
  EditButtonTop.Enabled := True;
  EditButtonTop.OnChange := nil;
  EditButtonTop.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FPositionY);
  EditButtonTop.OnChange := EditButtonTopChange;
  LabelButtonLeft.Enabled := True;
  EditButtonLeft.Enabled := True;
  EditButtonLeft.OnChange := nil;
  EditButtonLeft.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FPositionX);
  EditButtonLeft.OnChange := EditButtonLeftChange;
  LabelButtonTileScaleWidth.Enabled := True;
  EditButtonTileScaleWidth.Enabled := True;
  EditButtonTileScaleWidth.OnChange := nil;
  EditButtonTileScaleWidth.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FTileScaleX);
  EditButtonTileScaleWidth.OnChange := EditButtonTileScaleWidthChange;
  LabelButtonTileScaleHeight.Enabled := True;
  EditButtonTileScaleHeight.Enabled := True;
  EditButtonTileScaleHeight.OnChange := nil;
  EditButtonTileScaleHeight.Text := FloatToStr(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button.FTileScaleY);
  EditButtonTileScaleHeight.OnChange := EditButtonTileScaleHeightChange;
  CheckBoxEventMouse.Enabled := True;
  CheckBoxEventKeyboard.Enabled := True;
  with FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button do
  begin
    TXFrmTools.SetValue(CheckBoxEventMouse, ceMouse in FInputOptions);
    TXFrmTools.SetValue(CheckBoxEventKeyboard, ceKeyboard in FInputOptions);
  end;
  LabelPropertyCursorIndex.Enabled := True;
  SpinEPropertyCursorIndex.Enabled := True;
  SpinEPropertyCursorIndex.OnChange := nil;
  SpinEPropertyCursorIndex.Value := CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FCursorIndex;
  SpinEPropertyCursorIndex.OnChange := SpinEPropertyCursorIndexChange;
  LabelPropertyMaterialName.Enabled := True;
  EditPropertyMaterialName.Enabled := True;
  EditPropertyMaterialName.OnChange := nil;
  EditPropertyMaterialName.Text := CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextureName;
  EditPropertyMaterialName.OnChange := EditPropertyMaterialNameChange;
  ButtonPropertyMaterialEdit.Enabled := True;
  LabelPropertyXOffset.Enabled := True;
  EditPropertyXOffset.Enabled := True;
  EditPropertyXOffset.OnChange := nil;
  EditPropertyXOffset.Text := IntToStr(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FXOffset);
  EditPropertyXOffset.OnChange := EditPropertyXOffsetChange;
  LabelPropertyYOffset.Enabled := True;
  EditPropertyYOffset.Enabled := True;
  EditPropertyYOffset.OnChange := nil;
  EditPropertyYOffset.Text := IntToStr(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FYOffset);
  EditPropertyYOffset.OnChange := EditPropertyYOffsetChange;
  LabelPropertyTextXOffset.Enabled := True;
  EditPropertyTextXOffset.Enabled := True;
  EditPropertyTextXOffset.OnChange := nil;
  EditPropertyTextXOffset.Text := IntToStr(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextXOffset);
  EditPropertyTextXOffset.OnChange := EditPropertyTextXOffsetChange;
  LabelPropertyTextYOffset.Enabled := True;
  EditPropertyTextYOffset.Enabled := True;
  EditPropertyTextYOffset.OnChange := nil;
  EditPropertyTextYOffset.Text := IntToStr(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextYOffset);
  EditPropertyTextYOffset.OnChange := EditPropertyTextYOffsetChange;
  LabelPropertyTextColor.Enabled := True;
  StaticTextPropertyTextColor.Enabled := True;
  StaticTextPropertyTextColor.Color := ConvertColorVector(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextColor);
end;

procedure TFormButtonCollection.DisableControls;
begin
  TabControlProperty.Enabled := False;
  CheckBoxButtonEnable.OnClick := nil;
  CheckBoxButtonEnable.Checked := False;
  CheckBoxButtonEnable.OnClick := CheckBoxButtonEnableClick;
  CheckBoxButtonEnable.Enabled := False;
  CheckBoxButtonHoverEnabled.Enabled := False;
  TXFrmTools.SetValue(CheckBoxButtonHoverEnabled, False);
  CheckBoxNoZWrite.OnClick := nil;
  CheckBoxNoZWrite.Checked := False;
  CheckBoxNoZWrite.OnClick := CheckBoxNoZWriteClick;
  CheckBoxNoZWrite.Enabled := False;
  ComboBoxVAlign.Enabled := False;
  ComboBoxHAlign.Enabled := False;
  ComboBoxButtonStyle.Enabled := False;
  TXFrmTools.SetValue(EditHitMask, '');
  EditHitMask.Enabled := False;
  MemoButtonHint.Enabled := False;
  TXFrmTools.SetValue(MemoButtonHint, '');
  LabelButtonName.Enabled := False;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := '';
  EditButtonName.OnChange := EditButtonNameChange;
  EditButtonName.Enabled := False;
  ButtonRemoveButton.Enabled := False;
  LabelButtonHeight.Enabled := False;
  EditButtonHeight.OnChange := nil;
  EditButtonHeight.Text := '';
  EditButtonHeight.OnChange := EditButtonHeightChange;
  EditButtonHeight.Enabled := False;
  LabelButtonWidth.Enabled := False;
  EditButtonWidth.OnChange := nil;
  EditButtonWidth.Text := '';
  EditButtonWidth.OnChange := EditButtonWidthChange;
  EditButtonWidth.Enabled := False;
  LabelButtonLogicWidth.Enabled := False;
  EditButtonLogicWidth.OnChange := nil;
  EditButtonLogicWidth.Text := '';
  EditButtonLogicWidth.OnChange := EditButtonLogicWidthChange;
  EditButtonLogicWidth.Enabled := False;
  LabelButtonLogicHeight.Enabled := False;
  EditButtonLogicHeight.OnChange := nil;
  EditButtonLogicHeight.Text := '';
  EditButtonLogicHeight.OnChange := EditButtonLogicHeightChange;
  EditButtonLogicHeight.Enabled := False;
  LabelButtonTop.Enabled := False;
  EditButtonTop.OnChange := nil;
  EditButtonTop.Text := '';
  EditButtonTop.OnChange := EditButtonTopChange;
  EditButtonTop.Enabled := False;
  LabelButtonLeft.Enabled := False;
  EditButtonLeft.OnChange := nil;
  EditButtonLeft.Text := '';
  EditButtonLeft.OnChange := EditButtonLeftChange;
  EditButtonLeft.Enabled := False;
  LabelButtonTileScaleWidth.Enabled := False;
  EditButtonTileScaleWidth.Enabled := False;
  EditButtonTileScaleWidth.OnChange := nil;
  EditButtonTileScaleWidth.Text := '1';
  LabelButtonTileScaleHeight.Enabled := False;
  EditButtonTileScaleHeight.Enabled := False;
  EditButtonTileScaleHeight.OnChange := nil;
  EditButtonTileScaleHeight.Text := '1';
  CheckBoxEventMouse.Enabled := False;
  CheckBoxEventKeyboard.Enabled := False;
  TXFrmTools.SetValue(CheckBoxEventMouse, False);
  TXFrmTools.SetValue(CheckBoxEventKeyboard, False);
  LabelPropertyCursorIndex.Enabled := False;
  SpinEPropertyCursorIndex.Enabled := False;
  SpinEPropertyCursorIndex.OnChange := nil;
  SpinEPropertyCursorIndex.Value := 0;
  LabelPropertyMaterialName.Enabled := False;
  EditPropertyMaterialName.OnChange := nil;
  EditPropertyMaterialName.Text := '';
  EditPropertyMaterialName.OnChange := EditPropertyMaterialNameChange;
  EditPropertyMaterialName.Enabled := False;
  ButtonPropertyMaterialEdit.Enabled := False;
  LabelPropertyXOffset.Enabled := False;
  EditPropertyXOffset.OnChange := nil;
  EditPropertyXOffset.Text := '';
  EditPropertyXOffset.OnChange := EditPropertyXOffsetChange;
  EditPropertyXOffset.Enabled := False;
  LabelPropertyYOffset.Enabled := False;
  EditPropertyYOffset.OnChange := nil;
  EditPropertyYOffset.Text := '';
  EditPropertyYOffset.OnChange := EditPropertyYOffsetChange;
  EditPropertyYOffset.Enabled := False;
  LabelPropertyTextXOffset.Enabled := False;
  EditPropertyTextXOffset.OnChange := nil;
  EditPropertyTextXOffset.Text := '';
  EditPropertyTextXOffset.OnChange := EditPropertyTextXOffsetChange;
  EditPropertyTextXOffset.Enabled := False;
  LabelPropertyTextYOffset.Enabled := False;
  EditPropertyTextYOffset.OnChange := nil;
  EditPropertyTextYOffset.Text := '';
  EditPropertyTextYOffset.OnChange := EditPropertyTextYOffsetChange;
  EditPropertyTextYOffset.Enabled := False;
  LabelPropertyTextColor.Enabled := False;
  StaticTextPropertyTextColor.Enabled := False;
  StaticTextPropertyTextColor.Color := clBtnFace;
end;

procedure TFormButtonCollection.SaveAs;
var
  BaseDir: AnsiString;
begin
  if (FButtons <> nil) and SaveDialogButtonCollection.Execute then
  begin
    Filename := SaveDialogButtonCollection.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FButtons.SaveToFile(Filename);
    ClassButtonCollection := FButtons;
  end;
end;

procedure TFormButtonCollection.RefreshList;
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    ListBoxButtonList.Clear;
    for I := 0 to FButtons.Count - 1 do ListBoxButtonList.Items.Add(FButtons.GetButtonItem(I).Name);
  end;
end;

procedure TFormButtonCollection.Save;
begin
  if FButtons <> nil then FButtons.SaveToFile(Filename);
end;

procedure TFormButtonCollection.MainMenuFileOpenClick(Sender: TObject);
var
  BaseDir: AnsiString;
begin
  if (FButtons <> nil) and OpenDialogButtonCollection.Execute then
  begin
    Filename := OpenDialogButtonCollection.FileName;
    BaseDir := ExtractFilePath(Application.ExeName);
    if Pos(Filename, BaseDir) >= 0 then Delete(FFilename, 1, Length(BaseDir));
    Filename := '.\' + Filename;
    FButtons.LoadFromFile(Filename);
    ClassButtonCollection := FButtons;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.MainMenuSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormButtonCollection.ListBoxButtonListClick(Sender: TObject);
begin
  if (FButtons <> nil) and (ListBoxButtonList.ItemIndex >= 0) and
    (ListBoxButtonList.ItemIndex < ListBoxButtonList.Count) then EnableControls;
end;

procedure TFormButtonCollection.CheckBoxButtonEnableClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.SetEnable(CheckBoxButtonEnable.Checked);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxNoZWriteClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FNoZWrite := CheckBoxNoZWrite.Checked;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonNameChange(Sender: TObject);
begin
  if FButtons <> nil then
  begin
    FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Name := EditButtonName.Text;
    ListBoxButtonList.Items[ListBoxButtonList.ItemIndex] := FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Name;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonHeightChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FHeight := StrToIntDef(EditButtonHeight.Text, 0);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonWidthChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FWidth := StrToIntDef(EditButtonWidth.Text, 0);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLogicWidthChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.SetLogicWidth(StrToIntDef(EditButtonLogicWidth.Text, 0));
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditHitMaskChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.SetHitMaskName(Trim(EditHitMask.Text));
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLogicHeightChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.SetLogicHeight(StrToIntDef(EditButtonLogicHeight.Text, 0));
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTopChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FPositionY := StrToIntDef(EditButtonTop.Text, 0);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonLeftChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FPositionX := StrToIntDef(EditButtonLeft.Text, 0);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTileScaleWidthChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FTileScaleX := StrToFloatDef(EditButtonTileScaleWidth.Text, 1);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditButtonTileScaleHeightChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FTileScaleY := StrToFloatDef(EditButtonTileScaleHeight.Text, 1);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyMaterialNameChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).SetTextureName(EditPropertyMaterialName.Text);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyXOffsetChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).FXOffset := StrToIntDef(EditPropertyXOffset.Text, 0);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyYOffsetChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).FYOffset := StrToIntDef(EditPropertyYOffset.Text, 0);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyTextXOffsetChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).FTextXOffset := StrToIntDef(EditPropertyTextXOffset.Text, 0);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.EditPropertyTextYOffsetChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).FTextYOffset := StrToIntDef(EditPropertyTextYOffset.Text, 0);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.StaticTextPropertyTextColorDblClick(Sender: TObject);
var
  Value: TVector;
  I: Integer;
begin
  if FButtons <> nil then
  begin
    Value := CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextColor;
    if ColorEditorForm.Execute(Value) then
    begin
      for I := 0 to ListBoxButtonList.Count - 1 do
        if ListBoxButtonList.Selected[I] then
          with FButtons.GetButtonItem(I) do CurrentProperty(Button).FTextColor := Value;
      FChanged := True;
      MainMenuSave.Enabled := True;
      MainMenuSaveAs.Enabled := True;
    end;
  end;
end;

procedure TFormButtonCollection.ButtonAddButtonClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FButtons <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FButtons.AddButtonItem;
      FButtons.GetButtonItem(FButtons.Count - 1).Name := S;
      RefreshList;
      ListBoxButtonList.ItemIndex := FButtons.Count - 1;
      ListBoxButtonListClick(ListBoxButtonList);
      MainMenuSave.Enabled := True;
      MainMenuSaveAs.Enabled := True;
      FChanged := True;
    end;
  end;
end;

procedure TFormButtonCollection.ButtonRemoveButtonClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    FChanged := True;
    for I := ListBoxButtonList.Count - 1 downto 0 do
      if ListBoxButtonList.Selected[I] then FButtons.DeleteButtonItem(I);
    RefreshList;
    DisableControls;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FButtons <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if Filename = '' then SaveAs else Save;
end;

procedure TFormButtonCollection.ButtonPropertyMaterialEditClick(Sender: TObject);
begin
  if FButtons <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := FButtons.MaterialLibraryInterface;
    FormMaterialLibrary.SelectByName(CurrentProperty(FButtons.GetButtonItem(ListBoxButtonList.ItemIndex).Button).FTextureName);
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormButtonCollection.SpinEPropertyCursorIndexChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          CurrentProperty(Button).FCursorIndex := StrToIntDef(SpinEPropertyCursorIndex.Text, 0);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxEventMouseClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I).Button do
          if CheckBoxEventMouse.Checked then FInputOptions := FInputOptions + [ceMouse]
          else FInputOptions := FInputOptions - [ceMouse];
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxEventKeyboardClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I).Button do
          if CheckBoxEventKeyboard.Checked then FInputOptions := FInputOptions + [ceKeyboard]
          else FInputOptions := FInputOptions - [ceKeyboard];
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.ComboBoxHAlignChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FHorizontalAlignment := TOSWHAlign(ComboBoxHAlign.ItemIndex);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.ComboBoxVAlignChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FVerticalAlignment := TOSWVAlign(ComboBoxVAlign.ItemIndex);
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.MainMenuSaveClick(Sender: TObject);
begin
  if FButtons <> nil then
  begin
    FButtons.SaveToFile(FButtons.FileName);
    FChanged := False;
    MainMenuSaveAs.Enabled := False;
    MainMenuSave.Enabled := False;
  end;
end;

procedure TFormButtonCollection.MemoButtonHintChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FHint := MemoButtonHint.Text;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.CheckBoxButtonHoverEnabledClick(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FHoverEnabled := CheckBoxButtonHoverEnabled.Checked;
    FChanged := True;
    MainMenuSave.Enabled := True;
    MainMenuSaveAs.Enabled := True;
  end;
end;

procedure TFormButtonCollection.Searchbutton1Click(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if (FButtons <> nil) and InputQuery('Search button', 'Button name', S) then
  begin
    S := LowerCase(S);
    for I := FButtons.Count - 1 downto 0 do
      if Pos(S, LowerCase(FButtons.GetButtonItem(I).Name)) > 0 then
      begin
        ListBoxButtonList.ItemIndex := I;
        Break;
      end;
  end;
end;

procedure TFormButtonCollection.ComboBoxButtonStyleChange(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FButtonStyle := TXButtonStyle(ComboBoxButtonStyle.ItemIndex);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.TabControlPropertyChange(Sender: TObject);
begin
  ListBoxButtonListClick(ListBoxButtonList);
end;

function TFormButtonCollection.CurrentProperty(Button: TXButton): TXButtonVisibleProperties;
begin
  Result := nil;
  case TabControlProperty.TabIndex of
    0: Result := Button.FDown;
    1: Result := Button.FCheckOn;
    2: Result := Button.FUp;
    3: Result := Button.FDisabled;
    4: Result := Button.FHover;
  end;
end;

procedure TFormButtonCollection.Button1Click(Sender: TObject);
var
  I: Integer;
begin
  if FButtons <> nil then
  begin
    for I := 0 to ListBoxButtonList.Count - 1 do
      if ListBoxButtonList.Selected[I] then
        with FButtons.GetButtonItem(I) do
          Button.FDisabled.SetTextureName(Button.FUp.FTextureName);
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.SpeedButtonUpClick(Sender: TObject);
var
  I: Integer;
begin
  I := ListBoxButtonList.ItemIndex;
  if (FButtons <> nil) and (I > 0) then
  begin
    FButtons.Exchange(I, I - 1);
    ListBoxButtonList.Items.Exchange(I, I - 1);
    ListBoxButtonList.ItemIndex := I - 1;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

procedure TFormButtonCollection.SpeedButtonDownClick(Sender: TObject);
var
  I: Integer;
begin
  I := ListBoxButtonList.ItemIndex;
  if (FButtons <> nil) and (I >= 0) and (I < FButtons.Count) then
  begin
    FButtons.Exchange(I, I + 1);
    ListBoxButtonList.Items.Exchange(I, I + 1);
    ListBoxButtonList.ItemIndex := I + 1;
    FChanged := True;
    MainMenuSaveAs.Enabled := True;
    MainMenuSave.Enabled := True;
  end;
end;

initialization
finalization
  ReleaseFormButtonCollection;
end.
