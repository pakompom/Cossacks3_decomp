unit frmMiniMapEditor;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XMiniMap;

type
  TMiniMapEditor = class(TForm) // @size $378
  published
    LabelImageWidth: TLabel; // @offset $2F8
    EditImageWidth: TEdit; // @offset $2FC
    LabelImageHeight: TLabel; // @offset $300
    EditImageHeight: TEdit; // @offset $304
    CheckBoxFrustumVisible: TCheckBox; // @offset $308
    LabelWidth: TLabel; // @offset $30C
    EditWidth: TEdit; // @offset $310
    LabelHeight: TLabel; // @offset $314
    EditHeight: TEdit; // @offset $318
    LabelVAlign: TLabel; // @offset $31C
    ComboBoxVAlign: TComboBox; // @offset $320
    LabelHAlign: TLabel; // @offset $324
    ComboBoxHAlign: TComboBox; // @offset $328
    LabelPosition: TLabel; // @offset $32C
    EditPosition: TEdit; // @offset $330
    ButtonPosition: TButton; // @offset $334
    CheckBoxVisible: TCheckBox; // @offset $338
    CheckBoxFrustumAntiAliased: TCheckBox; // @offset $33C
    LabelFrustumLineColor: TLabel; // @offset $340
    EditFrustumLineColor: TEdit; // @offset $344
    ButtonFrustumLineColor: TButton; // @offset $348
    LabelLinePattern: TLabel; // @offset $34C
    EditFrustumLinePattern: TEdit; // @offset $350
    LabelFrustumLineWidth: TLabel; // @offset $354
    EditFrustumLineWidth: TEdit; // @offset $358
    CheckBoxLineVisible: TCheckBox; // @offset $35C
    ButtonSave: TButton; // @offset $360
    ButtonOpen: TButton; // @offset $364
    OpenDialog: TOpenDialog; // @offset $368
    SaveDialog: TSaveDialog; // @offset $36C
    ButtonEditPrimitives: TButton; // @offset $370
    procedure ComboBoxVAlignChange(Sender: TObject); // @addr $7147A8
    procedure EditImageWidthChange(Sender: TObject); // @addr $7147D0
    procedure EditImageHeightChange(Sender: TObject); // @addr $714838
    procedure CheckBoxFrustumVisibleClick(Sender: TObject); // @addr $7148A0
    procedure EditWidthChange(Sender: TObject); // @addr $7148C8
    procedure EditHeightChange(Sender: TObject); // @addr $71493C
    procedure ComboBoxHAlignChange(Sender: TObject); // @addr $7149B0
    procedure ButtonPositionClick(Sender: TObject); // @addr $7149D8
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $714AC4
    procedure CheckBoxFrustumAntiAliasedClick(Sender: TObject); // @addr $714AEC
    procedure ButtonFrustumLineColorClick(Sender: TObject); // @addr $714B18
    procedure EditFrustumLinePatternChange(Sender: TObject); // @addr $714BD0
    procedure EditFrustumLineWidthChange(Sender: TObject); // @addr $714C3C
    procedure CheckBoxLineVisibleClick(Sender: TObject); // @addr $714CB4
    procedure ButtonOpenClick(Sender: TObject); // @addr $714CE0
    procedure ButtonSaveClick(Sender: TObject); // @addr $714D58
    procedure ButtonEditPrimitivesClick(Sender: TObject); // @addr $714DC4
  private
    FMiniMap: TXMiniMap; // @offset $374
  public
    procedure SetMiniMap(Value: TXMiniMap); // @addr $714230
  published
    property MiniMap: TXMiniMap read FMiniMap write SetMiniMap;
  end;

procedure ReleaseMiniMapEditor; // @addr $714214
function MiniMapEditor: TMiniMapEditor; // @addr $7141F0

var
  vMiniMapEditor: TMiniMapEditor; // @addr $A3A158

implementation

uses SysUtils, OSWGui, OSWGeometry, OSWUtils, FVectorEditor, frmColorEditor, frmMMPrimitivesCollection;

{$R *.dfm}

function MiniMapEditor: TMiniMapEditor;
begin
  if vMiniMapEditor = nil then vMiniMapEditor := TMiniMapEditor.Create(nil);
  Result := vMiniMapEditor;
end;

procedure ReleaseMiniMapEditor;
begin
  if vMiniMapEditor <> nil then
  begin
    vMiniMapEditor.Free;
    vMiniMapEditor := nil;
  end;
end;

procedure TMiniMapEditor.SetMiniMap(Value: TXMiniMap);
var
  V: TOSWVAlign;
  H: TOSWHAlign;
begin
  ComboBoxVAlign.Items.BeginUpdate;
  ComboBoxVAlign.Clear;
  for V := Low(V) to High(V) do ComboBoxVAlign.AddItem(cTOSWVAlign[V], nil);
  ComboBoxVAlign.Items.EndUpdate;
  ComboBoxHAlign.Items.BeginUpdate;
  ComboBoxHAlign.Clear;
  for H := Low(H) to High(H) do ComboBoxHAlign.AddItem(cTOSWHAlign[H], nil);
  ComboBoxHAlign.Items.EndUpdate;
  FMiniMap := nil;
  ButtonEditPrimitives.Enabled := False;
  EditImageWidth.Enabled := False;
  EditImageWidth.Text := '';
  EditImageHeight.Enabled := False;
  EditImageHeight.Text := '';
  CheckBoxFrustumVisible.Enabled := False;
  CheckBoxFrustumVisible.Checked := False;
  EditWidth.Enabled := False;
  EditWidth.Text := '';
  EditHeight.Enabled := False;
  EditHeight.Text := '';
  ComboBoxVAlign.Enabled := False;
  ComboBoxVAlign.ItemIndex := 0;
  ComboBoxHAlign.Enabled := False;
  ComboBoxHAlign.ItemIndex := 0;
  EditPosition.Enabled := False;
  EditPosition.Text := '';
  ButtonPosition.Enabled := False;
  CheckBoxVisible.Enabled := False;
  CheckBoxVisible.Checked := False;
  CheckBoxFrustumAntiAliased.Enabled := False;
  CheckBoxFrustumAntiAliased.Checked := False;
  EditFrustumLineColor.Enabled := False;
  EditFrustumLineColor.Text := '';
  ButtonFrustumLineColor.Enabled := False;
  EditFrustumLinePattern.Enabled := False;
  EditFrustumLinePattern.Text := '';
  EditFrustumLineWidth.Enabled := False;
  EditFrustumLineWidth.Text := '';
  CheckBoxLineVisible.Enabled := False;
  CheckBoxLineVisible.Checked := False;
  ButtonSave.Enabled := False;
  ButtonOpen.Enabled := False;
  if Value <> nil then
  begin
    ButtonEditPrimitives.Enabled := True;
    EditImageWidth.Enabled := True;
    EditImageWidth.Text := IntToStr(Value.TextureWidth);
    EditImageHeight.Enabled := True;
    EditImageHeight.Text := IntToStr(Value.TextureHeight);
    CheckBoxFrustumVisible.Enabled := True;
    CheckBoxFrustumVisible.Checked := Value.FrustumVisible;
    EditWidth.Enabled := True;
    EditWidth.Text := FloatToStrDot(Value.Width);
    EditHeight.Enabled := True;
    EditHeight.Text := FloatToStrDot(Value.Height);
    ComboBoxVAlign.Enabled := True;
    ComboBoxVAlign.ItemIndex := Ord(Value.VAlign);
    ComboBoxHAlign.Enabled := True;
    ComboBoxHAlign.ItemIndex := Ord(Value.HAlign);
    EditPosition.Enabled := True;
    EditPosition.Text := Value.Position.AsString;
    ButtonPosition.Enabled := True;
    CheckBoxVisible.Enabled := True;
    CheckBoxVisible.Checked := Value.Visible;
    CheckBoxFrustumAntiAliased.Enabled := True;
    CheckBoxFrustumAntiAliased.Checked := Value.FrustumLineStyle.AntiAliased;
    EditFrustumLineColor.Enabled := True;
    EditFrustumLineColor.Text := Value.FrustumLineStyle.LineColor.AsString;
    ButtonFrustumLineColor.Enabled := True;
    EditFrustumLinePattern.Enabled := True;
    EditFrustumLinePattern.Text := IntToStr(Value.FrustumLineStyle.LinePattern);
    EditFrustumLineWidth.Enabled := True;
    EditFrustumLineWidth.Text := FloatToStrDot(Value.FrustumLineStyle.LineWidth);
    CheckBoxLineVisible.Enabled := True;
    CheckBoxLineVisible.Checked := Value.FrustumLineStyle.Visible;
    ButtonSave.Enabled := True;
    ButtonOpen.Enabled := True;
  end;
  FMiniMap := Value;
end;

procedure TMiniMapEditor.ComboBoxVAlignChange(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.VAlign := TOSWVAlign(ComboBoxVAlign.ItemIndex);
end;

procedure TMiniMapEditor.EditImageWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.TextureWidth := StrToIntDef(EditImageWidth.Text, 256);
end;

procedure TMiniMapEditor.EditImageHeightChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.TextureHeight := StrToIntDef(EditImageHeight.Text, 256);
end;

procedure TMiniMapEditor.CheckBoxFrustumVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.FrustumVisible := CheckBoxFrustumVisible.Checked;
end;

procedure TMiniMapEditor.EditWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.Width := OSWUtils.StrToFloatDef(EditWidth.Text, 256);
end;

procedure TMiniMapEditor.EditHeightChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.Height := OSWUtils.StrToFloatDef(EditHeight.Text, 256);
end;

procedure TMiniMapEditor.ComboBoxHAlignChange(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.HAlign := TOSWHAlign(ComboBoxHAlign.ItemIndex);
end;

procedure TMiniMapEditor.ButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FMiniMap <> nil then
  begin
    X := FMiniMap.Position.X;
    Y := FMiniMap.Position.Y;
    Z := FMiniMap.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FMiniMap.Position.X := X;
      FMiniMap.Position.Y := Y;
      FMiniMap.Position.Z := Z;
      EditPosition.Text := FMiniMap.Position.AsString;
    end;
  end;
end;

procedure TMiniMapEditor.CheckBoxVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.Visible := CheckBoxVisible.Checked;
end;

procedure TMiniMapEditor.CheckBoxFrustumAntiAliasedClick(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.FrustumLineStyle.AntiAliased := CheckBoxFrustumAntiAliased.Checked;
end;

procedure TMiniMapEditor.ButtonFrustumLineColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if FMiniMap <> nil then
  begin
    Color := FMiniMap.FrustumLineStyle.LineColor.Color;
    if ColorEditorForm.Execute(Color) then
    begin
      FMiniMap.FrustumLineStyle.LineColor.Color := Color;
      EditFrustumLineColor.Text := FMiniMap.FrustumLineStyle.LineColor.AsString;
    end;
  end;
end;

procedure TMiniMapEditor.EditFrustumLinePatternChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.LinePattern := StrToIntDef(EditFrustumLinePattern.Text, $FFFF);
end;

procedure TMiniMapEditor.EditFrustumLineWidthChange(Sender: TObject);
begin
  if FMiniMap <> nil then
    FMiniMap.FrustumLineStyle.LineWidth := OSWUtils.StrToFloatDef(EditFrustumLineWidth.Text, 1);
end;

procedure TMiniMapEditor.CheckBoxLineVisibleClick(Sender: TObject);
begin
  if FMiniMap <> nil then FMiniMap.FrustumLineStyle.Visible := CheckBoxLineVisible.Checked;
end;

procedure TMiniMapEditor.ButtonOpenClick(Sender: TObject);
begin
  if (FMiniMap <> nil) and OpenDialog.Execute then
  begin
    FMiniMap.LoadFromFile(OpenDialog.FileName);
    SetMiniMap(FMiniMap);
  end;
end;

procedure TMiniMapEditor.ButtonSaveClick(Sender: TObject);
begin
  if (FMiniMap <> nil) and SaveDialog.Execute then
    FMiniMap.SaveToFile(SaveDialog.FileName);
end;

procedure TMiniMapEditor.ButtonEditPrimitivesClick(Sender: TObject);
begin
  if FMiniMap <> nil then
  begin
    FormMMPrimitivesCollection.SetPrimitives(FMiniMap.MMPrimitives);
    FormMMPrimitivesCollection.Show;
  end;
end;

initialization
finalization
  ReleaseMiniMapEditor;
end.
