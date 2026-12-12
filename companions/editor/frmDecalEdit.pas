unit frmDecalEdit;

interface

uses Classes, Forms, Controls, StdCtrls, XDecal;

type
  TFormDecalEdit = class(TForm) // @size $398
  published
    EditDecalWidth: TEdit; // @offset $2F8
    EditDecalHeight: TEdit; // @offset $2FC
    EditDecalHFPositionX: TEdit; // @offset $300
    EditDecalHFPositionY: TEdit; // @offset $304
    EditDecalTexOffsetX: TEdit; // @offset $308
    EditDecalTexOffsetY: TEdit; // @offset $30C
    EditDecalScaleFactorX: TEdit; // @offset $310
    EditTexScaleX: TEdit; // @offset $314
    EditTexScaleY: TEdit; // @offset $318
    EditDecalTexRollAngle: TEdit; // @offset $31C
    EditDecalEpsilon: TEdit; // @offset $320
    LabelDecalWidth: TLabel; // @offset $324
    LabelDecalHeight: TLabel; // @offset $328
    LabelDecalHFPositionX: TLabel; // @offset $32C
    LabelDecalHFPositionY: TLabel; // @offset $330
    LabelDecalTexOffsetX: TLabel; // @offset $334
    LabelDecalTexOffsetY: TLabel; // @offset $338
    LabelDecalScaleFactorX: TLabel; // @offset $33C
    LabelDecalScaleFactorY: TLabel; // @offset $340
    LabelDecalTexScaleX: TLabel; // @offset $344
    LabelDecalTexScaleY: TLabel; // @offset $348
    Label1DecalTexRollAngle: TLabel; // @offset $34C
    LabelDecalEpsilon: TLabel; // @offset $350
    CheckBoxDecalSelected: TCheckBox; // @offset $354
    CheckBoxTexRotateEnable: TCheckBox; // @offset $358
    CheckBoxTexScaleEnable: TCheckBox; // @offset $35C
    CheckBoxTexOffsetEnable: TCheckBox; // @offset $360
    CheckBoxTexOffsetByRotate: TCheckBox; // @offset $364
    EditDecalMaterialLibMaterialName: TEdit; // @offset $368
    LabelDecalMaterialLibMaterialName: TLabel; // @offset $36C
    EditDecalScaleFactorY: TEdit; // @offset $370
    LabelSelectionColorR: TLabel; // @offset $374
    LabelSelectionColorG: TLabel; // @offset $378
    EditSelectionColorR: TEdit; // @offset $37C
    EditSelectionColorG: TEdit; // @offset $380
    LabelSelectionColorB: TLabel; // @offset $384
    EditSelectionColorB: TEdit; // @offset $388
    LabelSelectionColorA: TLabel; // @offset $38C
    EditSelectionColorA: TEdit; // @offset $390
    procedure EditDecalWidthChange(Sender: TObject); // @addr $62C120
    procedure EditDecalHeightChange(Sender: TObject); // @addr $62C1BC
    procedure EditDecalHFPositionXChange(Sender: TObject); // @addr $62C258
    procedure EditDecalHFPositionYChange(Sender: TObject); // @addr $62C2E0
    procedure EditDecalTexOffsetXChange(Sender: TObject); // @addr $62C368
    procedure EditDecalTexOffsetYChange(Sender: TObject); // @addr $62C40C
    procedure EditDecalScaleFactorXChange(Sender: TObject); // @addr $62C4B0
    procedure EditDecalScaleFactorYChange(Sender: TObject); // @addr $62C548
    procedure EditTexScaleXChange(Sender: TObject); // @addr $62C5E0
    procedure EditTexScaleYChange(Sender: TObject); // @addr $62C68C
    procedure EditDecalTexRollAngleChange(Sender: TObject); // @addr $62C738
    procedure EditDecalEpsilonChange(Sender: TObject); // @addr $62C7A8
    procedure EditDecalMaterialLibMaterialNameChange(Sender: TObject); // @addr $62C818
    procedure CheckBoxDecalSelectedClick(Sender: TObject); // @addr $62C898
    procedure CheckBoxTexRotateEnableClick(Sender: TObject); // @addr $62C8C0
    procedure CheckBoxTexScaleEnableClick(Sender: TObject); // @addr $62C8E8
    procedure CheckBoxTexOffsetEnableClick(Sender: TObject); // @addr $62C910
    procedure CheckBoxTexOffsetByRotateClick(Sender: TObject); // @addr $62C938
    procedure EditSelectionColorRChange(Sender: TObject); // @addr $62C960
    procedure EditSelectionColorGChange(Sender: TObject); // @addr $62C9F4
    procedure EditSelectionColorBChange(Sender: TObject); // @addr $62CA88
    procedure EditSelectionColorAChange(Sender: TObject); // @addr $62CB1C
  private
    FDecal: TXDecal; // @offset $394
    procedure SetDecal(Value: TXDecal); // @addr $62BDA0
  published
    property Decal: TXDecal read FDecal write SetDecal;
  end;

function FormDecalEdit: TFormDecalEdit; // @addr $62BD60
procedure ReleaseFormDecalEdit; // @addr $62BD84

var
  vFormDecalEdit: TFormDecalEdit; // @addr $A39478

implementation

uses SysUtils, OSWGeometry;

{$R *.dfm}

{ @routine $62BD60 FormDecalEdit }
function FormDecalEdit: TFormDecalEdit;
begin
  if vFormDecalEdit = nil then vFormDecalEdit := TFormDecalEdit.Create(nil);
  Result := vFormDecalEdit;
end;
{ @end $62BD60 }

{ @routine $62BD84 ReleaseFormDecalEdit }
procedure ReleaseFormDecalEdit;
begin
  if vFormDecalEdit <> nil then
  begin
    vFormDecalEdit.Free;
    vFormDecalEdit := nil;
  end;
end;
{ @end $62BD84 }

{ @routine $62BDA0 TFormDecalEdit_SetDecal }
procedure TFormDecalEdit.SetDecal(Value: TXDecal);
begin
  FDecal := Value;
  if Decal <> nil then
  begin
    EditDecalWidth.Text := FloatToStr(Decal.Width);
    EditDecalHeight.Text := FloatToStr(Decal.Height);
    EditDecalHFPositionX.Text := FloatToStr(Decal.FPosition.X);
    EditDecalHFPositionY.Text := FloatToStr(Decal.FPosition.Z);
    EditDecalTexOffsetX.Text := FloatToStr(Decal.TexOffset[0]);
    EditDecalTexOffsetY.Text := FloatToStr(Decal.TexOffset[1]);
    EditDecalScaleFactorX.Text := FloatToStr(Decal.ScaleFactor[0]);
    EditDecalScaleFactorY.Text := FloatToStr(Decal.ScaleFactor[1]);
    EditTexScaleX.Text := FloatToStr(Decal.TexScale[0]);
    EditTexScaleY.Text := FloatToStr(Decal.TexScale[1]);
    EditDecalTexRollAngle.Text := FloatToStr(Decal.RollAngle);
    EditDecalEpsilon.Text := FloatToStr(Decal.Epsilon);
    EditDecalMaterialLibMaterialName.Text := Decal.Material.LibMaterialName;
    CheckBoxDecalSelected.Checked := Decal.Selected;
    CheckBoxTexRotateEnable.Checked := Decal.TexRotateEnable;
    CheckBoxTexScaleEnable.Checked := Decal.TexScaleEnable;
    CheckBoxTexOffsetEnable.Checked := Decal.TexOffsetEnable;
    CheckBoxTexOffsetByRotate.Checked := Decal.TexOffsetByRotate;
    EditSelectionColorR.Text := FloatToStr(Decal.SelectionColor[0]);
    EditSelectionColorG.Text := FloatToStr(Decal.SelectionColor[1]);
    EditSelectionColorB.Text := FloatToStr(Decal.SelectionColor[2]);
    EditSelectionColorA.Text := FloatToStr(Decal.SelectionColor[3]);
  end;
end;
{ @end $62BDA0 }

{ @routine $62C120 TFormDecalEdit_EditDecalWidthChange }
procedure TFormDecalEdit.EditDecalWidthChange(Sender: TObject);
begin
  if Decal <> nil then
  begin
    Decal.Width := StrToFloatDef(EditDecalWidth.Text, 2);
    if Decal.Width < 2 then Decal.Width := 2;
  end;
end;
{ @end $62C120 }

{ @routine $62C1BC TFormDecalEdit_EditDecalHeightChange }
procedure TFormDecalEdit.EditDecalHeightChange(Sender: TObject);
begin
  if Decal <> nil then
  begin
    Decal.Height := StrToFloatDef(EditDecalHeight.Text, 2);
    if Decal.Height < 2 then Decal.Height := 2;
  end;
end;
{ @end $62C1BC }

{ @routine $62C258 TFormDecalEdit_EditDecalHFPositionXChange }
procedure TFormDecalEdit.EditDecalHFPositionXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.FPosition.AsAffineVector;
    V[0] := StrToFloatDef(EditDecalHFPositionX.Text, 0);
    Decal.FPosition.AsAffineVector := V;
  end;
end;
{ @end $62C258 }

{ @routine $62C2E0 TFormDecalEdit_EditDecalHFPositionYChange }
procedure TFormDecalEdit.EditDecalHFPositionYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.FPosition.AsAffineVector;
    V[1] := StrToFloatDef(EditDecalHFPositionY.Text, 0);
    Decal.FPosition.AsAffineVector := V;
  end;
end;
{ @end $62C2E0 }

{ @routine $62C368 TFormDecalEdit_EditDecalTexOffsetXChange }
procedure TFormDecalEdit.EditDecalTexOffsetXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.TexOffset;
    V[0] := StrToFloatDef(EditDecalTexOffsetX.Text, 0);
    Decal.TexOffset := V;
  end;
end;
{ @end $62C368 }

{ @routine $62C40C TFormDecalEdit_EditDecalTexOffsetYChange }
procedure TFormDecalEdit.EditDecalTexOffsetYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.TexOffset;
    V[1] := StrToFloatDef(EditDecalTexOffsetY.Text, 0);
    Decal.TexOffset := V;
  end;
end;
{ @end $62C40C }

{ @routine $62C4B0 TFormDecalEdit_EditDecalScaleFactorXChange }
procedure TFormDecalEdit.EditDecalScaleFactorXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.ScaleFactor;
    V[0] := StrToFloatDef(EditDecalScaleFactorX.Text, 1);
    Decal.SetScaleFactor(V);
  end;
end;
{ @end $62C4B0 }

{ @routine $62C548 TFormDecalEdit_EditDecalScaleFactorYChange }
procedure TFormDecalEdit.EditDecalScaleFactorYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.ScaleFactor;
    V[1] := StrToFloatDef(EditDecalScaleFactorY.Text, 1);
    Decal.SetScaleFactor(V);
  end;
end;
{ @end $62C548 }

{ @routine $62C5E0 TFormDecalEdit_EditTexScaleXChange }
procedure TFormDecalEdit.EditTexScaleXChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.ScaleFactor;
    V[0] := StrToFloatDef(EditTexScaleX.Text, 1);
    Decal.TexScale := V;
  end;
end;
{ @end $62C5E0 }

{ @routine $62C68C TFormDecalEdit_EditTexScaleYChange }
procedure TFormDecalEdit.EditTexScaleYChange(Sender: TObject);
var
  V: TAffineVector;
begin
  if Decal <> nil then
  begin
    V := Decal.TexScale;
    V[1] := StrToFloatDef(EditTexScaleY.Text, 1);
    Decal.TexScale := V;
  end;
end;
{ @end $62C68C }

{ @routine $62C738 TFormDecalEdit_EditDecalTexRollAngleChange }
procedure TFormDecalEdit.EditDecalTexRollAngleChange(Sender: TObject);
begin
  if Decal <> nil then Decal.RollAngle := StrToFloatDef(EditDecalTexRollAngle.Text, 0);
end;
{ @end $62C738 }

{ @routine $62C7A8 TFormDecalEdit_EditDecalEpsilonChange }
procedure TFormDecalEdit.EditDecalEpsilonChange(Sender: TObject);
begin
  if Decal <> nil then Decal.Epsilon := StrToFloatDef(EditDecalEpsilon.Text, 0);
end;
{ @end $62C7A8 }

{ @routine $62C818 TFormDecalEdit_EditDecalMaterialLibMaterialNameChange }
procedure TFormDecalEdit.EditDecalMaterialLibMaterialNameChange(Sender: TObject);
begin
  if (Decal <> nil) and (EditDecalMaterialLibMaterialName.Text <> '') then
    Decal.Material.LibMaterialName := EditDecalMaterialLibMaterialName.Text;
end;
{ @end $62C818 }

{ @routine $62C898 TFormDecalEdit_CheckBoxDecalSelectedClick }
procedure TFormDecalEdit.CheckBoxDecalSelectedClick(Sender: TObject);
begin
  if Decal <> nil then Decal.Selected := CheckBoxDecalSelected.Checked;
end;
{ @end $62C898 }

{ @routine $62C8C0 TFormDecalEdit_CheckBoxTexRotateEnableClick }
procedure TFormDecalEdit.CheckBoxTexRotateEnableClick(Sender: TObject);
begin
  if Decal <> nil then Decal.TexRotateEnable := CheckBoxTexRotateEnable.Checked;
end;
{ @end $62C8C0 }

{ @routine $62C8E8 TFormDecalEdit_CheckBoxTexScaleEnableClick }
procedure TFormDecalEdit.CheckBoxTexScaleEnableClick(Sender: TObject);
begin
  if Decal <> nil then Decal.TexScaleEnable := CheckBoxTexScaleEnable.Checked;
end;
{ @end $62C8E8 }

{ @routine $62C910 TFormDecalEdit_CheckBoxTexOffsetEnableClick }
procedure TFormDecalEdit.CheckBoxTexOffsetEnableClick(Sender: TObject);
begin
  if Decal <> nil then Decal.TexOffsetEnable := CheckBoxTexOffsetEnable.Checked;
end;
{ @end $62C910 }

{ @routine $62C938 TFormDecalEdit_CheckBoxTexOffsetByRotateClick }
procedure TFormDecalEdit.CheckBoxTexOffsetByRotateClick(Sender: TObject);
begin
  if Decal <> nil then Decal.TexOffsetByRotate := CheckBoxTexOffsetByRotate.Checked;
end;
{ @end $62C938 }

{ @routine $62C960 TFormDecalEdit_EditSelectionColorRChange }
procedure TFormDecalEdit.EditSelectionColorRChange(Sender: TObject);
var
  V: TVector;
begin
  if Decal <> nil then
  begin
    V := Decal.SelectionColor;
    V[0] := StrToFloatDef(EditSelectionColorR.Text, 1);
    Decal.SelectionColor := V;
  end;
end;
{ @end $62C960 }

{ @routine $62C9F4 TFormDecalEdit_EditSelectionColorGChange }
procedure TFormDecalEdit.EditSelectionColorGChange(Sender: TObject);
var
  V: TVector;
begin
  if Decal <> nil then
  begin
    V := Decal.SelectionColor;
    V[1] := StrToFloatDef(EditSelectionColorG.Text, 1);
    Decal.SelectionColor := V;
  end;
end;
{ @end $62C9F4 }

{ @routine $62CA88 TFormDecalEdit_EditSelectionColorBChange }
procedure TFormDecalEdit.EditSelectionColorBChange(Sender: TObject);
var
  V: TVector;
begin
  if Decal <> nil then
  begin
    V := Decal.SelectionColor;
    V[2] := StrToFloatDef(EditSelectionColorB.Text, 1);
    Decal.SelectionColor := V;
  end;
end;
{ @end $62CA88 }

{ @routine $62CB1C TFormDecalEdit_EditSelectionColorAChange }
procedure TFormDecalEdit.EditSelectionColorAChange(Sender: TObject);
var
  V: TVector;
begin
  if Decal <> nil then
  begin
    V := Decal.SelectionColor;
    V[3] := StrToFloatDef(EditSelectionColorA.Text, 1);
    Decal.SelectionColor := V;
  end;
end;
{ @end $62CB1C }

initialization
finalization
  ReleaseFormDecalEdit;
end.
