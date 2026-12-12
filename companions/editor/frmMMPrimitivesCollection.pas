unit frmMMPrimitivesCollection;

interface

uses Classes, Forms, Controls, StdCtrls, Types, ExtDlgs, ExtCtrls, Spin, Buttons, XMMPrimitives;

type
  TFrmMMPrimitivesCollection = class(TForm) // @size $38C
  published
    PanelImage: TPanel; // @offset $2F8
    ImageMaterial: TImage; // @offset $2FC
    OpenPictureDialog: TOpenPictureDialog; // @offset $300
    PanelSetup: TPanel; // @offset $304
    LabelPrimitiveName: TLabel; // @offset $308
    LabelPrimitiveUV_LT: TLabel; // @offset $30C
    LabelPrimitiveUV_BR: TLabel; // @offset $310
    LabelCriticalScale: TLabel; // @offset $314
    LabelCriticalColor: TLabel; // @offset $318
    EditPrimitiveName: TEdit; // @offset $31C
    EditCriticalScale: TEdit; // @offset $320
    PanelSetupBottom: TPanel; // @offset $324
    BevelPanelSetupTop: TBevel; // @offset $328
    ButtonLoadImage: TSpeedButton; // @offset $32C
    ButtonEditMaterial: TButton; // @offset $330
    ButtonRemovePrimitive: TButton; // @offset $334
    ButtonAddPrimitive: TButton; // @offset $338
    PanelSetupTop: TPanel; // @offset $33C
    BevelPanelSetupBottom: TBevel; // @offset $340
    LabelPrimitivesList: TLabel; // @offset $344
    PanelSetupLeft: TPanel; // @offset $348
    ListBoxPrimitives: TListBox; // @offset $34C
    StaticTextCriticalColor: TStaticText; // @offset $350
    StaticTextCriticalColorInd: TStaticText; // @offset $354
    EditPrimitiveUV_LTX: TSpinEdit; // @offset $358
    EditPrimitiveUV_LTY: TSpinEdit; // @offset $35C
    EditPrimitiveUV_RBX: TSpinEdit; // @offset $360
    EditPrimitiveUV_RBY: TSpinEdit; // @offset $364
    LabelSize: TLabel; // @offset $368
    StaticTextSize: TStaticText; // @offset $36C
    Label1: TLabel; // @offset $370
    Label2: TLabel; // @offset $374
    procedure ListBoxPrimitivesClick(Sender: TObject); // @addr $7132BC
    procedure EditPrimitiveNameChange(Sender: TObject); // @addr $7132C4
    procedure EditPrimitiveUVChange(Sender: TObject); // @addr $713368
    procedure EditCriticalScaleChange(Sender: TObject); // @addr $7135CC
    procedure ButtonAddPrimitiveClick(Sender: TObject); // @addr $71363C
    procedure ButtonRemovePrimitiveClick(Sender: TObject); // @addr $713664
    procedure ButtonEditMaterialClick(Sender: TObject); // @addr $713690
    procedure ButtonLoadImageClick(Sender: TObject); // @addr $7136B4
    procedure StaticTextCriticalColorDblClick(Sender: TObject); // @addr $713764
    procedure ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $7138A0
    procedure ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $713938
  private
    FPrimitives: TXMMPrimitiveCollection; // @offset $378
    FSelection: TRect; // @offset $37C
  public
    procedure RefreshPrimitive; // @addr $712B9C
    procedure RefreshList; // @addr $7130D8
    procedure SetPrimitives(Value: TXMMPrimitiveCollection); // @addr $713230
    function SelectedPrimitive: TXMMPrimitiveItem; // @addr $71324C
    procedure SelectPrimitive(Item: TXMMPrimitiveItem); // @addr $713288
    function HasImage: Boolean; // @addr $713894
    procedure DrawSelection(Item: TXMMPrimitiveItem); // @addr $7139D4
  end;

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection; // @addr $712B78

implementation

uses Graphics, Math, SysUtils, OSWApplicationFileIO, OSWGraphicsFormats, OSWGeometry,
  OSWVectorTypes, OSWTexture, XMisc, FMaterialEditorForm, frmColorEditor;

{$R *.dfm}

var
  vFormMMPrimitivesCollection: TFrmMMPrimitivesCollection; // @addr $A3A154

function FormMMPrimitivesCollection: TFrmMMPrimitivesCollection;
begin
  if vFormMMPrimitivesCollection = nil then vFormMMPrimitivesCollection := TFrmMMPrimitivesCollection.Create(nil);
  Result := vFormMMPrimitivesCollection;
end;

procedure TFrmMMPrimitivesCollection.RefreshPrimitive;
begin
  EditPrimitiveName.OnChange := nil;
  EditCriticalScale.OnChange := nil;
  EditPrimitiveUV_LTX.OnChange := nil;
  EditPrimitiveUV_LTY.OnChange := nil;
  EditPrimitiveUV_RBX.OnChange := nil;
  EditPrimitiveUV_RBY.OnChange := nil;
  if SelectedPrimitive = nil then
  begin
    EditPrimitiveName.Enabled := False;
    EditPrimitiveName.Text := '';
    EditCriticalScale.Enabled := False;
    EditCriticalScale.Text := '';
    EditPrimitiveUV_LTX.Enabled := False;
    EditPrimitiveUV_LTX.Text := '';
    EditPrimitiveUV_LTY.Enabled := False;
    EditPrimitiveUV_LTY.Text := '';
    EditPrimitiveUV_RBX.Enabled := False;
    EditPrimitiveUV_RBX.Text := '';
    EditPrimitiveUV_RBY.Enabled := False;
    EditPrimitiveUV_RBY.Text := '';
    StaticTextCriticalColor.Caption := '-';
    StaticTextSize.Caption := '-';
    DrawSelection(nil);
  end
  else
  begin
    EditPrimitiveName.Enabled := True;
    EditPrimitiveName.Text := SelectedPrimitive.Name;
    EditCriticalScale.Enabled := True;
    EditCriticalScale.Text := Format('%.3f', [SelectedPrimitive.CriticalScale]);
    if HasImage then
    begin
      EditPrimitiveUV_LTX.Enabled := True;
      EditPrimitiveUV_LTX.Value := OSWGeometry.Round(ImageMaterial.Picture.Width * SelectedPrimitive.Left);
      EditPrimitiveUV_LTY.Enabled := True;
      EditPrimitiveUV_LTY.Value := OSWGeometry.Round(ImageMaterial.Picture.Height * SelectedPrimitive.Top);
      EditPrimitiveUV_RBX.Enabled := True;
      EditPrimitiveUV_RBX.Value := OSWGeometry.Round(ImageMaterial.Picture.Width * SelectedPrimitive.Right);
      EditPrimitiveUV_RBY.Enabled := True;
      EditPrimitiveUV_RBY.Value := OSWGeometry.Round(ImageMaterial.Picture.Height * SelectedPrimitive.Bottom);
      StaticTextSize.Caption := Format('(%.3f  x  %.3f)', [SelectedPrimitive.Width, SelectedPrimitive.Height]);
    end;
    StaticTextCriticalColor.Caption := Format('(%.3f; %.3f; %.3f; %.3f)',
      [SelectedPrimitive.CriticalColor[0], SelectedPrimitive.CriticalColor[1],
       SelectedPrimitive.CriticalColor[2], SelectedPrimitive.CriticalColor[3]]);
    StaticTextCriticalColorInd.Color := ConvertColorVector(SelectedPrimitive.CriticalColor);
    EditPrimitiveName.OnChange := EditPrimitiveNameChange;
    EditCriticalScale.OnChange := EditCriticalScaleChange;
    EditPrimitiveUV_LTX.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_LTY.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_RBX.OnChange := EditPrimitiveUVChange;
    EditPrimitiveUV_RBY.OnChange := EditPrimitiveUVChange;
    DrawSelection(SelectedPrimitive);
  end;
end;

procedure TFrmMMPrimitivesCollection.RefreshList;
var
  Top, Index, I: Integer;
  Item: TXMMPrimitiveItem;
begin
  ListBoxPrimitives.Items.BeginUpdate;
  Top := ListBoxPrimitives.TopIndex;
  Index := ListBoxPrimitives.ItemIndex;
  ListBoxPrimitives.Clear;
  ImageMaterial.Visible := False;
  FSelection := Classes.Rect(-1, -1, -1, -1);
  if FPrimitives <> nil then
  begin
    for I := 0 to FPrimitives.Count - 1 do
    begin
      Item := FPrimitives.GetItem(I);
      ListBoxPrimitives.AddItem(Item.Name, Item);
    end;
    if FileStreamExists(FPrimitives.ImagePath) then
    begin
      TOSWGraphicFormats.LoadPictureFromFileStream(FPrimitives.ImagePath, ImageMaterial.Picture, nil);
      ImageMaterial.Visible := True;
    end;
  end;
  ListBoxPrimitives.Items.EndUpdate;
  ListBoxPrimitives.ItemIndex := Math.Min(Index, ListBoxPrimitives.Count - 1);
  ListBoxPrimitives.TopIndex := Top;
end;

procedure TFrmMMPrimitivesCollection.SetPrimitives(Value: TXMMPrimitiveCollection);
begin
  FPrimitives := Value;
  RefreshList;
  RefreshPrimitive;
end;

function TFrmMMPrimitivesCollection.SelectedPrimitive: TXMMPrimitiveItem;
begin
  Result := nil;
  if ListBoxPrimitives.ItemIndex >= 0 then
    Result := TXMMPrimitiveItem(ListBoxPrimitives.Items.Objects[ListBoxPrimitives.ItemIndex]);
end;

procedure TFrmMMPrimitivesCollection.SelectPrimitive(Item: TXMMPrimitiveItem);
begin
  ListBoxPrimitives.ItemIndex := ListBoxPrimitives.Items.IndexOfObject(Item);
  RefreshPrimitive;
end;

procedure TFrmMMPrimitivesCollection.ListBoxPrimitivesClick(Sender: TObject);
begin
  RefreshPrimitive;
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveNameChange(Sender: TObject);
begin
  if SelectedPrimitive <> nil then
  begin
    SelectedPrimitive.Name := Trim(EditPrimitiveName.Text);
    ListBoxPrimitives.Items[ListBoxPrimitives.ItemIndex] := SelectedPrimitive.Name;
  end;
end;

procedure TFrmMMPrimitivesCollection.EditPrimitiveUVChange(Sender: TObject);
var
  UV: TVector2f;
begin
  if (SelectedPrimitive <> nil) and HasImage then
  begin
    UV[0] := StrToIntDef(EditPrimitiveUV_LTX.Text, 0) / ImageMaterial.Picture.Width;
    UV[1] := StrToIntDef(EditPrimitiveUV_LTY.Text, 0) / ImageMaterial.Picture.Height;
    with SelectedPrimitive do
    begin
      Left := UV[0];
      Top := UV[1];
    end;
    UV[0] := MaxFloat(UV[0], StrToIntDef(EditPrimitiveUV_RBX.Text, 0) / ImageMaterial.Picture.Width);
    UV[1] := MaxFloat(UV[1], StrToIntDef(EditPrimitiveUV_RBY.Text, 0) / ImageMaterial.Picture.Height);
    with SelectedPrimitive do
    begin
      Right := UV[0];
      Bottom := UV[1];
    end;
    SelectedPrimitive.Width := ImageMaterial.Picture.Width * (SelectedPrimitive.Right - SelectedPrimitive.Left);
    SelectedPrimitive.Height := ImageMaterial.Picture.Height * (SelectedPrimitive.Bottom - SelectedPrimitive.Top);
    RefreshPrimitive;
  end;
end;

procedure TFrmMMPrimitivesCollection.EditCriticalScaleChange(Sender: TObject);
begin
  if SelectedPrimitive <> nil then
    SelectedPrimitive.CriticalScale := StrToFloatDef(EditCriticalScale.Text, 0);
end;

procedure TFrmMMPrimitivesCollection.ButtonAddPrimitiveClick(Sender: TObject);
var
  Item: TXMMPrimitiveItem;
begin
  if FPrimitives <> nil then
  begin
    Item := FPrimitives.Add;
    RefreshList;
    SelectPrimitive(Item);
  end;
end;

procedure TFrmMMPrimitivesCollection.ButtonRemovePrimitiveClick(Sender: TObject);
begin
  if SelectedPrimitive <> nil then
  begin
    SelectedPrimitive.Free;
    RefreshList;
    RefreshPrimitive;
  end;
end;

procedure TFrmMMPrimitivesCollection.ButtonEditMaterialClick(Sender: TObject);
begin
  if FPrimitives <> nil then MaterialEditorForm.Execute(FPrimitives.Material);
end;

procedure TFrmMMPrimitivesCollection.ButtonLoadImageClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if (FPrimitives <> nil) and OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    FPrimitives.SetImageFile(FileName);
    RefreshList;
    RefreshPrimitive;
  end;
end;

procedure TFrmMMPrimitivesCollection.StaticTextCriticalColorDblClick(Sender: TObject);
var
  Color: TVector;
begin
  if SelectedPrimitive <> nil then
  begin
    Color := SelectedPrimitive.CriticalColor;
    if ColorEditorForm.Execute(Color) then
    begin
      SelectedPrimitive.CriticalColor := Color;
      StaticTextCriticalColor.Caption := Format('(%.3f; %.3f; %.3f; %.3f)',
        [Color[0], Color[1], Color[2], Color[3]]);
      StaticTextCriticalColorInd.Color := ConvertColorVector(SelectedPrimitive.CriticalColor);
    end;
  end;
end;

function TFrmMMPrimitivesCollection.HasImage: Boolean;
begin
  Result := ImageMaterial.Visible;
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if HasImage and (SelectedPrimitive <> nil) and (ssCtrl in Shift) and (Button = mbLeft) then
  begin
    EditPrimitiveUV_LTX.Text := IntToStr(X);
    EditPrimitiveUV_LTY.Text := IntToStr(Y);
  end;
end;

procedure TFrmMMPrimitivesCollection.ImageMaterialMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if HasImage and (SelectedPrimitive <> nil) and (ssCtrl in Shift) and (ssLeft in Shift) then
  begin
    EditPrimitiveUV_RBX.Text := IntToStr(X);
    EditPrimitiveUV_RBY.Text := IntToStr(Y);
  end;
end;

procedure TFrmMMPrimitivesCollection.DrawSelection(Item: TXMMPrimitiveItem);
var
  R: TRect;
begin
  if HasImage then
  begin
    ImageMaterial.Canvas.Pen.Mode := pmNot;
    ImageMaterial.Canvas.DrawFocusRect(FSelection);
    if Item <> nil then
    begin
      R.Left := OSWGeometry.Round(ImageMaterial.Picture.Width * SelectedPrimitive.Left);
      R.Top := OSWGeometry.Round(ImageMaterial.Picture.Height * SelectedPrimitive.Top);
      R.Right := OSWGeometry.Round(ImageMaterial.Picture.Width * SelectedPrimitive.Right);
      R.Bottom := OSWGeometry.Round(ImageMaterial.Picture.Height * SelectedPrimitive.Bottom);
      ImageMaterial.Canvas.DrawFocusRect(R);
    end
    else R := Classes.Rect(-1, -1, -1, -1);
    FSelection := R;
  end;
end;

end.
