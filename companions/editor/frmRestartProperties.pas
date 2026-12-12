unit frmRestartProperties;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, XProject;

type
  TFormRestartProperties = class(TForm) // @size $384
  published
    CheckBoxMainProperty: TCheckBox; // @offset $2F8
    CheckBoxDebugProperty: TCheckBox; // @offset $2FC
    CheckBoxDesignProperty: TCheckBox; // @offset $300
    CheckBoxStringProperty: TCheckBox; // @offset $304
    CheckBoxCollisionMaskProperty: TCheckBox; // @offset $308
    CheckBoxCollisionMeshProperty: TCheckBox; // @offset $30C
    CheckBoxActorProperty: TCheckBox; // @offset $310
    CheckBoxMaterialProperty: TCheckBox; // @offset $314
    CheckBoxStateMachineProperty: TCheckBox; // @offset $318
    CheckBoxMiniMapProperty: TCheckBox; // @offset $31C
    CheckBoxInterfaceIconProperty: TCheckBox; // @offset $320
    CheckBoxMoveProperty: TCheckBox; // @offset $324
    CheckBoxRotateProperty: TCheckBox; // @offset $328
    CheckBoxSoundProperty: TCheckBox; // @offset $32C
    CheckBoxPFXProperty: TCheckBox; // @offset $330
    CheckBoxFrameAnimationProperty: TCheckBox; // @offset $334
    CheckBoxScaleProperty: TCheckBox; // @offset $338
    CheckBoxDirectionUpProperty: TCheckBox; // @offset $33C
    CheckBoxDispersitionProperty: TCheckBox; // @offset $340
    CheckBoxOffsetProperty: TCheckBox; // @offset $344
    CheckBoxAutoChildrenProperty: TCheckBox; // @offset $348
    CheckBoxSelectionProperty: TCheckBox; // @offset $34C
    CheckBoxDecalProperty: TCheckBox; // @offset $350
    CheckBoxCmdsProperty: TCheckBox; // @offset $354
    Bevel1: TBevel; // @offset $358
    Bevel2: TBevel; // @offset $35C
    Bevel3: TBevel; // @offset $360
    Bevel4: TBevel; // @offset $364
    Bevel5: TBevel; // @offset $368
    ButtonRestartSelected: TButton; // @offset $36C
    ButtonSetRunProperties: TButton; // @offset $370
    EditVariation: TEdit; // @offset $374
    ButtonMaterialVariationIndex: TButton; // @offset $378
    ButtonActorVariationIndex: TButton; // @offset $37C
    procedure ButtonRestartSelectedClick(Sender: TObject); // @addr $733B50
    procedure ButtonSetRunPropertiesClick(Sender: TObject); // @addr $733F20
    procedure ButtonMaterialVariationIndexClick(Sender: TObject); // @addr $733FE0
    procedure ButtonActorVariationIndexClick(Sender: TObject); // @addr $7340BC
  public
    Project: TXProject; // @offset $380
    destructor Destroy; override; // @addr $733B1C
  end;

function FormRestartProperties: TFormRestartProperties; // @addr $733AF8

implementation

uses SysUtils, XGameObject, XPlayer, XProperty;

{$R *.dfm}

var
  vFormRestartProperties: TFormRestartProperties; // @addr $A3A6F8

{ @routine $733AF8 FormRestartProperties }
function FormRestartProperties: TFormRestartProperties;
begin
  if vFormRestartProperties = nil then vFormRestartProperties := TFormRestartProperties.Create(nil);
  Result := vFormRestartProperties;
end;
{ @end $733AF8 }

{ @routine $733B1C TFormRestartProperties_Destroy }
destructor TFormRestartProperties.Destroy;
begin
  if Self = vFormRestartProperties then vFormRestartProperties := nil;
  inherited Destroy;
end;
{ @end $733B1C }

{ @routine $733B50 TFormRestartProperties_ButtonRestartSelectedClick }
procedure TFormRestartProperties.ButtonRestartSelectedClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if Project <> nil then
    for I := 0 to Project.Players.Count - 1 do
      for J := 0 to Project.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := Project.Players.GetPlayer(I).GetGameObject(J);
        if Obj.FPicked then
        begin
          if CheckBoxMainProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.MainProperty);
          if CheckBoxDebugProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.DebugProperty);
          if CheckBoxDesignProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.DesignProperty);
          if CheckBoxStringProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.StringProperty);
          if CheckBoxCollisionMaskProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.CollisionMaskProperty);
          if CheckBoxCollisionMeshProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.CollisionMeshProperty);
          if CheckBoxActorProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.ActorProperty);
          if CheckBoxMaterialProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.MaterialProperty);
          if CheckBoxStateMachineProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.StateMachineProperty);
          // The original handler skips the MiniMap and InterfaceIcon checkboxes.
          if CheckBoxMoveProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.MoveProperty);
          if CheckBoxRotateProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.RotateProperty);
          if CheckBoxSoundProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.SoundProperty);
          if CheckBoxPFXProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.PFXProperty);
          if CheckBoxFrameAnimationProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.FrameAnimationProperty);
          if CheckBoxScaleProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.ScaleProperty);
          if CheckBoxDirectionUpProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.DirectionUpProperty);
          if CheckBoxDispersitionProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.DispersitionProperty);
          if CheckBoxOffsetProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.OffsetProperty);
          if CheckBoxAutoChildrenProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.AutoChildrenProperty);
          if CheckBoxSelectionProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.SelectionProperty);
          if CheckBoxDecalProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.DecalProperty);
          if CheckBoxCmdsProperty.Checked then Obj.SetProperty(Obj.FObjectData.FPrototype.CmdsProperty);
        end;
      end;
  Close;
end;
{ @end $733B50 }

{ @routine $733F20 TFormRestartProperties_ButtonSetRunPropertiesClick }
procedure TFormRestartProperties.ButtonSetRunPropertiesClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if Project <> nil then
    for I := 0 to Project.Players.Count - 1 do
      for J := 0 to Project.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := Project.Players.GetPlayer(I).GetGameObject(J);
        if Obj.FPicked then
          Obj.SetRunProperties(Obj.FObjectData, Obj.FPosition.GetAsAffineVector, nil, nil, nil, nil, nil, nil, nil);
      end;
  Close;
end;
{ @end $733F20 }

{ @routine $733FE0 TFormRestartProperties_ButtonMaterialVariationIndexClick }
procedure TFormRestartProperties.ButtonMaterialVariationIndexClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
  Variation: Integer;
begin
  Variation := StrToIntDef(EditVariation.Text, 0);
  if Project <> nil then
    for I := 0 to Project.Players.Count - 1 do
      for J := 0 to Project.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := Project.Players.GetPlayer(I).GetGameObject(J);
        if Obj.FPicked then Obj.SetMaterialVariationIndex(Variation);
      end;
  Close;
end;
{ @end $733FE0 }

{ @routine $7340BC TFormRestartProperties_ButtonActorVariationIndexClick }
procedure TFormRestartProperties.ButtonActorVariationIndexClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
  Variation: Integer;
begin
  Variation := StrToIntDef(EditVariation.Text, 0);
  if Project <> nil then
    for I := 0 to Project.Players.Count - 1 do
      for J := 0 to Project.Players.GetPlayer(I).CountOfGameObject - 1 do
      begin
        Obj := Project.Players.GetPlayer(I).GetGameObject(J);
        if Obj.FPicked then Obj.SetActorIndex(Variation);
      end;
  Close;
end;
{ @end $7340BC }

end.
