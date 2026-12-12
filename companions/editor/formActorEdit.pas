unit formActorEdit;

interface

uses Classes, Controls, Forms, StdCtrls, Menus, Dialogs, Buttons, XLODActor;

type
  TFormEditActor = class(TForm) // @size $490
  published
    CheckBoxAutoCenteringMacCenterX: TCheckBox; // @offset $2F8
    CheckBoxAutoCenteringMacCenterY: TCheckBox; // @offset $2FC
    CheckBoxAutoCenteringMacCenterZ: TCheckBox; // @offset $300
    CheckBoxAutoCenteringMacUseBarycenter: TCheckBox; // @offset $304
    EditDirection: TEdit; // @offset $308
    EditUp: TEdit; // @offset $30C
    EditPosition: TEdit; // @offset $310
    EditScale: TEdit; // @offset $314
    EditRollAngle: TEdit; // @offset $318
    EditPitchAngle: TEdit; // @offset $31C
    EditTurnAngle: TEdit; // @offset $320
    LabelDirectionXYZ: TLabel; // @offset $324
    LabelUp: TLabel; // @offset $328
    LabelPosition: TLabel; // @offset $32C
    LabelScale: TLabel; // @offset $330
    LabelRollAngle: TLabel; // @offset $334
    LabelPitchAngle: TLabel; // @offset $338
    LabelTurnAngle: TLabel; // @offset $33C
    CheckBoxShowAxes: TCheckBox; // @offset $340
    EditTag: TEdit; // @offset $344
    EditTagFloat: TEdit; // @offset $348
    LabelTag: TLabel; // @offset $34C
    Label2: TLabel; // @offset $350
    ComboBoxVisibilityCulling: TComboBox; // @offset $354
    LabelVisibilityCulling: TLabel; // @offset $358
    CheckBoxVisible: TCheckBox; // @offset $35C
    ComboBoxNormalsOrientation: TComboBox; // @offset $360
    LabelNormalsOrientation: TLabel; // @offset $364
    ComboBoxObjectsSorting: TComboBox; // @offset $368
    LabelObjectsSorting: TLabel; // @offset $36C
    CheckBoxOptionsAoRenderOptimize: TCheckBox; // @offset $370
    CheckBoxOptionsAoNone: TCheckBox; // @offset $374
    CheckBoxObjectStyleOsDirectDraw: TCheckBox; // @offset $378
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding: TCheckBox; // @offset $37C
    CheckBoxObjectStyleOsIgnoreDepthBuffer: TCheckBox; // @offset $380
    CheckBoxObjectStyleOsNoVisibilityCulling: TCheckBox; // @offset $384
    ComboBoxAnimationMode: TComboBox; // @offset $388
    Label1: TLabel; // @offset $38C
    SpeedButtonDirectionEdit: TSpeedButton; // @offset $390
    SpeedButtonUpEdit: TSpeedButton; // @offset $394
    SpeedButtonPositoinEdit: TSpeedButton; // @offset $398
    SpeedButtonScaleEdit: TSpeedButton; // @offset $39C
    ButtonAnimationsLoadFromFileEdit: TButton; // @offset $3A0
    Label3: TLabel; // @offset $3A4
    LabelCurrentFrame: TLabel; // @offset $3A8
    EditCurrentFrame: TEdit; // @offset $3AC
    LabelCurrentFrameDelta: TLabel; // @offset $3B0
    EditCurrentFrameDelta: TEdit; // @offset $3B4
    LabelStartFrame: TLabel; // @offset $3B8
    EditStartFrame: TEdit; // @offset $3BC
    LabelEndFrame: TLabel; // @offset $3C0
    EditEndFrame: TEdit; // @offset $3C4
    LabelFrameInterpolation: TLabel; // @offset $3C8
    ComboBoxFrameInterpolation: TComboBox; // @offset $3CC
    LabelInterval: TLabel; // @offset $3D0
    EditInterval: TEdit; // @offset $3D4
    ComboBoxReference: TComboBox; // @offset $3D8
    LabelReference: TLabel; // @offset $3DC
    LabelMaterialName: TLabel; // @offset $3E0
    EditMaterialName: TEdit; // @offset $3E4
    LabelMaterialIndex: TLabel; // @offset $3E8
    EditMaterialIndex: TEdit; // @offset $3EC
    CheckBoxUseMeshMaterials: TCheckBox; // @offset $3F0
    CheckBoxIgnoreMissingTextures: TCheckBox; // @offset $3F4
    LabelLODIndex: TLabel; // @offset $3F8
    EditLODIndex: TEdit; // @offset $3FC
    LabelActorIndex: TLabel; // @offset $400
    EditActorIndex: TEdit; // @offset $404
    ListBoxActorList: TListBox; // @offset $408
    ButtonActorListAdd: TButton; // @offset $40C
    ButtonActorListRemove: TButton; // @offset $410
    LabelActorList: TLabel; // @offset $414
    ListBoxLODList: TListBox; // @offset $418
    LabelLODList: TLabel; // @offset $41C
    ButtonLODListAdd: TButton; // @offset $420
    ButtonLODListRemove: TButton; // @offset $424
    ButtonEditActorName: TButton; // @offset $428
    EditAnimationsLoadFromFile: TEdit; // @offset $42C
    EditDistanceMin: TEdit; // @offset $430
    EditDistanceMax: TEdit; // @offset $434
    ComboBoxLODFrameInterpolation: TComboBox; // @offset $438
    LabelDistanceMin: TLabel; // @offset $43C
    LabelDistanceMax: TLabel; // @offset $440
    LabelLODFrameInterpolation: TLabel; // @offset $444
    MainMenuFrmEditActor: TMainMenu; // @offset $448
    MainMenuFrmEditActorFile: TMenuItem; // @offset $44C
    MainMenuFrmEditActorOpen: TMenuItem; // @offset $450
    MainMenuFrmEditActorSaveAs: TMenuItem; // @offset $454
    OpenDialogFrmEditActor: TOpenDialog; // @offset $458
    SaveDialogFrmEditActor: TSaveDialog; // @offset $45C
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest: TCheckBox; // @offset $460
    LabelMaxDistance: TLabel; // @offset $464
    EditMaxDistance: TEdit; // @offset $468
    LabelTransformationFrameList: TLabel; // @offset $46C
    EditTransformationFrameList: TEdit; // @offset $470
    ButtonTransformationFrameList: TButton; // @offset $474
    OpenDialogTransformationFrameList: TOpenDialog; // @offset $478
    LabelScaleFrames: TLabel; // @offset $47C
    EditScaleFrames: TEdit; // @offset $480
    procedure SpeedButtonDirectionEditClick(Sender: TObject); // @addr $68B634
    procedure SpeedButtonUpEditClick(Sender: TObject); // @addr $68B7AC
    procedure SpeedButtonPositoinEditClick(Sender: TObject); // @addr $68B924
    procedure SpeedButtonScaleEditClick(Sender: TObject); // @addr $68BA9C
    procedure EditRollAngleChange(Sender: TObject); // @addr $68BC14
    procedure EditPitchAngleChange(Sender: TObject); // @addr $68BC88
    procedure EditTurnAngleChange(Sender: TObject); // @addr $68BCFC
    procedure EditTagChange(Sender: TObject); // @addr $68BD70
    procedure EditTagFloatChange(Sender: TObject); // @addr $68BDD8
    procedure EditCurrentFrameChange(Sender: TObject); // @addr $68BE48
    procedure EditCurrentFrameDeltaChange(Sender: TObject); // @addr $68BEB4
    procedure EditStartFrameChange(Sender: TObject); // @addr $68BF24
    procedure EditEndFrameChange(Sender: TObject); // @addr $68BF90
    procedure EditIntervalChange(Sender: TObject); // @addr $68BFFC
    procedure ButtonAnimationsLoadFromFileEditClick(Sender: TObject); // @addr $68C068
    procedure ComboBoxFrameInterpolationChange(Sender: TObject); // @addr $68C098
    procedure ComboBoxReferenceChange(Sender: TObject); // @addr $68C104
    procedure ComboBoxVisibilityCullingChange(Sender: TObject); // @addr $68C160
    procedure ComboBoxNormalsOrientationChange(Sender: TObject); // @addr $68C1CC
    procedure ComboBoxObjectsSortingChange(Sender: TObject); // @addr $68C214
    procedure ComboBoxAnimationModeChange(Sender: TObject); // @addr $68C2A0
    procedure EditMaterialNameChange(Sender: TObject); // @addr $68C344
    procedure EditMaterialIndexChange(Sender: TObject); // @addr $68C3A8
    procedure EditLODIndexChange(Sender: TObject); // @addr $68C43C
    procedure EditActorIndexChange(Sender: TObject); // @addr $68C4A8
    procedure CheckBoxAutoCenteringMacCenterXClick(Sender: TObject); // @addr $68C514
    procedure CheckBoxShowAxesClick(Sender: TObject); // @addr $68C634
    procedure CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick(Sender: TObject); // @addr $68C664
    procedure CheckBoxAutoCenteringMacCenterYClick(Sender: TObject); // @addr $68C574
    procedure CheckBoxAutoCenteringMacCenterZClick(Sender: TObject); // @addr $68C5D4
    procedure CheckBoxAutoCenteringMacUseBarycenterClick(Sender: TObject); // @addr $68C6B8
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $68C718
    procedure CheckBoxOptionsAoRenderOptimizeClick(Sender: TObject); // @addr $68C748
    procedure CheckBoxOptionsAoNoneClick(Sender: TObject); // @addr $68C7AC
    procedure CheckBoxUseMeshMaterialsClick(Sender: TObject); // @addr $68C810
    procedure CheckBoxIgnoreMissingTexturesClick(Sender: TObject); // @addr $68C840
    procedure CheckBoxObjectStyleOsDirectDrawClick(Sender: TObject); // @addr $68C870
    procedure CheckBoxObjectStyleOsIgnoreDepthBufferClick(Sender: TObject); // @addr $68C8C4
    procedure CheckBoxObjectStyleOsNoVisibilityCullingClick(Sender: TObject); // @addr $68C918
    procedure ButtonActorListAddClick(Sender: TObject); // @addr $68C96C
    procedure ListBoxActorListClick(Sender: TObject); // @addr $68CA58
    procedure ButtonEditActorNameClick(Sender: TObject); // @addr $68CD18
    procedure ButtonActorListRemoveClick(Sender: TObject); // @addr $68CE08
    procedure ButtonLODListAddClick(Sender: TObject); // @addr $68CEE8
    procedure ListBoxLODListClick(Sender: TObject); // @addr $68CF8C
    procedure ButtonLODListRemoveClick(Sender: TObject); // @addr $68D23C
    procedure ComboBoxLODFrameInterpolationChange(Sender: TObject); // @addr $68D2A8
    procedure EditDistanceMinChange(Sender: TObject); // @addr $68D3FC
    procedure EditDistanceMaxChange(Sender: TObject); // @addr $68D4C8
    procedure MainMenuFrmEditActorOpenClick(Sender: TObject); // @addr $68D594
    procedure MainMenuFrmEditActorSaveAsClick(Sender: TObject); // @addr $68D6A8
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $68D7AC
    procedure EditAnimationsLoadFromFileChange(Sender: TObject); // @addr $68D81C
    procedure CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick(Sender: TObject); // @addr $68D888
    procedure EditMaxDistanceChange(Sender: TObject); // @addr $68D8EC
    procedure EditTransformationFrameListChange(Sender: TObject); // @addr $68D968
    procedure ButtonTransformationFrameListClick(Sender: TObject); // @addr $68D96C
    procedure EditScaleFramesChange(Sender: TObject); // @addr $68DA64
  private
    FFileName: AnsiString; // @offset $484
    FActor: TXLODActor; // @offset $488
    FChanged: Boolean; // @offset $48C
    procedure SaveAs; // @addr $68A338
    procedure Save; // @addr $68A43C
    procedure UpdateLODList; // @addr $68A458
    procedure DisableLOD; // @addr $68A504
    procedure EnableLOD; // @addr $68A5AC
    procedure DisableActor; // @addr $68A650
    procedure SetClassLODActor(Value: TXLODActor); // @addr $68A670
  published
    property FileName: AnsiString read FFileName write FFileName;
    property ClassLODActor: TXLODActor read FActor write SetClassLODActor;
  end;

function FormEditActor: TFormEditActor; // @addr $68A2F8
procedure ReleaseFormEditActor; // @addr $68A31C

var
  vFormEditActor: TFormEditActor; // @addr $A39AC0

implementation

uses Windows, SysUtils, OSWMisc, OSWScene, OSWVectorFileObjects, XBaseActor, FVectorEditor, frmAnimationEditor;

{$R *.dfm}

function FormEditActor: TFormEditActor;
begin
  if vFormEditActor = nil then vFormEditActor := TFormEditActor.Create(nil);
  Result := vFormEditActor;
end;

procedure ReleaseFormEditActor;
begin
  if vFormEditActor <> nil then
  begin
    vFormEditActor.Free;
    vFormEditActor := nil;
  end;
end;

procedure TFormEditActor.SaveAs;
var
  Path: AnsiString;
begin
  if (FActor <> nil) and SaveDialogFrmEditActor.Execute then
  begin
    FFileName := SaveDialogFrmEditActor.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FActor.SaveToFile(FFileName);
  end;
end;

procedure TFormEditActor.Save;
begin
  if FActor <> nil then FActor.SaveToFile(FFileName);
end;

procedure TFormEditActor.UpdateLODList;
var
  I: Integer;
begin
  if FActor <> nil then
  begin
    ListBoxLODList.Clear;
    for I := 0 to FActor.GetActor(ListBoxActorList.ItemIndex).GetCountLOD - 1 do
      ListBoxLODList.Items.Add(IntToStr(I));
    ButtonLODListAdd.Enabled := True;
  end;
end;

procedure TFormEditActor.DisableLOD;
begin
  LabelLODFrameInterpolation.Enabled := False;
  LabelDistanceMin.Enabled := False;
  LabelDistanceMax.Enabled := False;
  ComboBoxLODFrameInterpolation.ItemIndex := -1;
  ComboBoxLODFrameInterpolation.Enabled := False;
  EditDistanceMin.Text := '';
  EditDistanceMax.Text := '';
  EditScaleFrames.Text := '';
  EditDistanceMin.Enabled := False;
  EditDistanceMax.Enabled := False;
  EditScaleFrames.Enabled := False;
  ButtonLODListRemove.Enabled := False;
end;

procedure TFormEditActor.EnableLOD;
begin
  ButtonLODListRemove.Enabled := True;
  LabelLODFrameInterpolation.Enabled := True;
  LabelDistanceMin.Enabled := True;
  LabelDistanceMax.Enabled := True;
  ComboBoxLODFrameInterpolation.Enabled := True;
  ButtonLODListRemove.Enabled := True;
  LabelLODFrameInterpolation.Enabled := True;
  LabelDistanceMin.Enabled := True;
  LabelDistanceMax.Enabled := True;
  EditDistanceMin.Enabled := True;
  EditDistanceMax.Enabled := True;
  EditScaleFrames.Enabled := True;
end;

procedure TFormEditActor.DisableActor;
begin
  ButtonEditActorName.Enabled := False;
  ButtonActorListRemove.Enabled := False;
end;

procedure TFormEditActor.SetClassLODActor(Value: TXLODActor);
var
  I: Integer;
begin
  FActor := Value;
  if FActor <> nil then
  begin
    FChanged := False;
    EditDirection.Text := FloatToStr(FActor.FDirection.X) + '    ' + FloatToStr(FActor.FDirection.Y) +
      '    ' + FloatToStr(FActor.FDirection.Z);
    EditUp.Text := FloatToStr(FActor.FUp.X) + '    ' + FloatToStr(FActor.FUp.Y) +
      '    ' + FloatToStr(FActor.FUp.Z);
    EditPosition.Text := FloatToStr(FActor.FPosition.X) + '    ' + FloatToStr(FActor.FPosition.Y) +
      '    ' + FloatToStr(FActor.FPosition.Z);
    EditScale.Text := FloatToStr(FActor.FScale.X) + '    ' + FloatToStr(FActor.FScale.Y) +
      '    ' + FloatToStr(FActor.FScale.Z);
    EditMaxDistance.OnChange := nil;
    EditMaxDistance.Text := FloatToStr(FActor.DistanceMax);
    EditMaxDistance.OnChange := EditMaxDistanceChange;
    EditRollAngle.OnChange := nil;
    EditRollAngle.Text := FloatToStr(FActor.RollAngle);
    EditRollAngle.OnChange := EditRollAngleChange;
    EditPitchAngle.OnChange := nil;
    EditPitchAngle.Text := FloatToStr(FActor.PitchAngle);
    EditPitchAngle.OnChange := EditPitchAngleChange;
    EditTurnAngle.OnChange := nil;
    EditTurnAngle.Text := FloatToStr(FActor.TurnAngle);
    EditTurnAngle.OnChange := EditTurnAngleChange;
    EditTag.OnChange := nil;
    EditTag.Text := IntToStr(FActor.Tag);
    EditTag.OnChange := EditTagChange;
    EditTagFloat.OnChange := nil;
    EditTagFloat.Text := FloatToStr(FActor.FTagFloat);
    EditTagFloat.OnChange := EditTagFloatChange;
    EditCurrentFrame.OnChange := nil;
    EditCurrentFrame.Text := IntToStr(FActor.CurrentFrame);
    EditCurrentFrame.OnChange := EditCurrentFrameChange;
    EditCurrentFrameDelta.OnChange := nil;
    EditCurrentFrameDelta.Text := FloatToStr(FActor.CurrentFrameDelta);
    EditCurrentFrameDelta.OnChange := EditCurrentFrameDeltaChange;
    EditStartFrame.OnChange := nil;
    EditStartFrame.Text := IntToStr(FActor.StartFrame);
    EditStartFrame.OnChange := EditStartFrameChange;
    EditEndFrame.OnChange := nil;
    EditEndFrame.Text := IntToStr(FActor.EndFrame);
    EditEndFrame.OnChange := EditEndFrameChange;
    EditInterval.OnChange := nil;
    EditInterval.Text := IntToStr(FActor.Interval);
    EditInterval.OnChange := EditIntervalChange;
    EditAnimationsLoadFromFile.OnChange := nil;
    EditAnimationsLoadFromFile.Text := FActor.FAnimations.FileName;
    EditAnimationsLoadFromFile.OnChange := EditAnimationsLoadFromFileChange;
    ComboBoxFrameInterpolation.OnChange := nil;
    case FActor.FrameInterpolation of
      afpNone: ComboBoxFrameInterpolation.ItemIndex := 0;
      afpLinear: ComboBoxFrameInterpolation.ItemIndex := 1;
      afpSkin: ComboBoxFrameInterpolation.ItemIndex := 2;
      afpLSkin: ComboBoxFrameInterpolation.ItemIndex := 3;
    end;
    ComboBoxFrameInterpolation.OnChange := ComboBoxFrameInterpolationChange;
    ComboBoxReference.OnChange := nil;
    case FActor.Reference of
      aarMorph: ComboBoxReference.ItemIndex := 0;
      aarNone: ComboBoxReference.ItemIndex := 1;
      aarTransform: ComboBoxReference.ItemIndex := 2;
    end;
    ComboBoxReference.OnChange := ComboBoxReferenceChange;
    ComboBoxVisibilityCulling.OnChange := nil;
    case FActor.VisibilityCulling of
      vcInherited: ComboBoxVisibilityCulling.ItemIndex := 0;
      vcNone: ComboBoxVisibilityCulling.ItemIndex := 1;
      vcObjectBased: ComboBoxVisibilityCulling.ItemIndex := 2;
      vcHierarchical: ComboBoxVisibilityCulling.ItemIndex := 3;
    end;
    ComboBoxVisibilityCulling.OnChange := ComboBoxVisibilityCullingChange;
    ComboBoxNormalsOrientation.OnChange := nil;
    case FActor.NormalsOrientation of
      mnoDefault: ComboBoxNormalsOrientation.ItemIndex := 0;
      mnoInvert: ComboBoxNormalsOrientation.ItemIndex := 1;
    end;
    ComboBoxNormalsOrientation.OnChange := ComboBoxNormalsOrientationChange;
    ComboBoxObjectsSorting.OnChange := nil;
    case FActor.ObjectsSorting of
      osInherited: ComboBoxObjectsSorting.ItemIndex := 0;
      osNone: ComboBoxObjectsSorting.ItemIndex := 1;
      osRenderFarthestFirst: ComboBoxObjectsSorting.ItemIndex := 2;
      osRenderBlendedLast: ComboBoxObjectsSorting.ItemIndex := 3;
      osRenderNearestFirst: ComboBoxObjectsSorting.ItemIndex := 4;
    end;
    ComboBoxObjectsSorting.OnChange := ComboBoxObjectsSortingChange;
    ComboBoxAnimationMode.OnChange := nil;
    case FActor.AnimationMode of
      aamLoop: ComboBoxAnimationMode.ItemIndex := 0;
      aamPlayOnce: ComboBoxAnimationMode.ItemIndex := 1;
      aamNone: ComboBoxAnimationMode.ItemIndex := 2;
      aamBounceForward: ComboBoxAnimationMode.ItemIndex := 3;
      aamBounceBackward: ComboBoxAnimationMode.ItemIndex := 4;
      aamLoopBackward: ComboBoxAnimationMode.ItemIndex := 5;
    end;
    ComboBoxAnimationMode.OnChange := ComboBoxAnimationModeChange;
    EditMaterialName.OnChange := nil;
    EditMaterialName.Text := FActor.MaterialName;
    EditMaterialName.OnChange := EditMaterialNameChange;
    EditMaterialIndex.OnChange := nil;
    EditMaterialIndex.Text := IntToStr(FActor.MaterialIndex);
    EditMaterialIndex.OnChange := EditMaterialIndexChange;
    EditLODIndex.OnChange := nil;
    EditLODIndex.Text := IntToStr(FActor.LODIndex);
    EditLODIndex.OnChange := EditLODIndexChange;
    EditActorIndex.OnChange := nil;
    EditActorIndex.Text := IntToStr(FActor.ActorIndex);
    EditActorIndex.OnChange := EditActorIndexChange;
    CheckBoxAutoCenteringMacCenterX.OnClick := nil;
    if macCenterX in FActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterX.Checked := True
    else
      CheckBoxAutoCenteringMacCenterX.Checked := False;
    CheckBoxAutoCenteringMacCenterX.OnClick := CheckBoxAutoCenteringMacCenterXClick;
    CheckBoxAutoCenteringMacCenterY.OnClick := nil;
    if macCenterY in FActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterY.Checked := True
    else
      CheckBoxAutoCenteringMacCenterY.Checked := False;
    CheckBoxAutoCenteringMacCenterY.OnClick := CheckBoxAutoCenteringMacCenterYClick;
    CheckBoxAutoCenteringMacCenterZ.OnClick := nil;
    if macCenterZ in FActor.AutoCentering then
      CheckBoxAutoCenteringMacCenterZ.Checked := True
    else
      CheckBoxAutoCenteringMacCenterZ.Checked := False;
    CheckBoxAutoCenteringMacCenterZ.OnClick := CheckBoxAutoCenteringMacCenterZClick;
    CheckBoxAutoCenteringMacUseBarycenter.OnClick := nil;
    if macUseBarycenter in FActor.AutoCentering then
      CheckBoxAutoCenteringMacUseBarycenter.Checked := True
    else
      CheckBoxAutoCenteringMacUseBarycenter.Checked := False;
    CheckBoxAutoCenteringMacUseBarycenter.OnClick := CheckBoxAutoCenteringMacUseBarycenterClick;
    CheckBoxShowAxes.OnClick := nil;
    CheckBoxShowAxes.Checked := FActor.ShowAxes;
    CheckBoxShowAxes.OnClick := CheckBoxShowAxesClick;
    CheckBoxVisible.OnClick := nil;
    CheckBoxVisible.Checked := FActor.Visible;
    CheckBoxVisible.OnClick := CheckBoxVisibleClick;
    CheckBoxOptionsAoRenderOptimize.OnClick := nil;
    if aoRenderOptimize in FActor.Options then
      CheckBoxOptionsAoRenderOptimize.Checked := True
    else
      CheckBoxOptionsAoRenderOptimize.Checked := False;
    CheckBoxOptionsAoRenderOptimize.OnClick := CheckBoxOptionsAoRenderOptimizeClick;
    CheckBoxOptionsAoNone.OnClick := nil;
    if aoNone in FActor.Options then
      CheckBoxOptionsAoNone.Checked := True
    else
      CheckBoxOptionsAoNone.Checked := False;
    CheckBoxOptionsAoNone.OnClick := CheckBoxOptionsAoNoneClick;
    CheckBoxUseMeshMaterials.OnClick := nil;
    CheckBoxUseMeshMaterials.Checked := FActor.UseMeshMaterials;
    CheckBoxUseMeshMaterials.OnClick := CheckBoxUseMeshMaterialsClick;
    CheckBoxIgnoreMissingTextures.OnClick := nil;
    CheckBoxIgnoreMissingTextures.Checked := FActor.IgnoreMissingTextures;
    CheckBoxIgnoreMissingTextures.OnClick := CheckBoxIgnoreMissingTexturesClick;
    CheckBoxObjectStyleOsDirectDraw.OnClick := nil;
    if osDirectDraw in FActor.ObjectStyle then
      CheckBoxObjectStyleOsDirectDraw.Checked := True
    else
      CheckBoxObjectStyleOsDirectDraw.Checked := False;
    CheckBoxObjectStyleOsDirectDraw.OnClick := CheckBoxObjectStyleOsDirectDrawClick;
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.OnClick := nil;
    if osDoesTemperWithColorsOrFaceWinding in FActor.ObjectStyle then
      CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked := True
    else
      CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked := False;
    CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.OnClick := CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick;
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.OnClick := nil;
    if baroCompileFrameOnRequest in FActor.RenderOptimizeOptions then
      CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked := True
    else
      CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked := False;
    CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.OnClick := CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick;
    CheckBoxObjectStyleOsIgnoreDepthBuffer.OnClick := nil;
    if osIgnoreDepthBuffer in FActor.ObjectStyle then
      CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked := True
    else
      CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked := False;
    CheckBoxObjectStyleOsIgnoreDepthBuffer.OnClick := CheckBoxObjectStyleOsIgnoreDepthBufferClick;
    CheckBoxObjectStyleOsNoVisibilityCulling.OnClick := nil;
    if osNoVisibilityCulling in FActor.ObjectStyle then
      CheckBoxObjectStyleOsNoVisibilityCulling.Checked := True
    else
      CheckBoxObjectStyleOsNoVisibilityCulling.Checked := False;
    CheckBoxObjectStyleOsNoVisibilityCulling.OnClick := CheckBoxObjectStyleOsNoVisibilityCullingClick;
    ListBoxActorList.Clear;
    for I := 0 to FActor.ActorCount - 1 do
      ListBoxActorList.Items.Add(FActor.GetActor(I).ActorName);
    DisableActor;
    LabelLODList.Enabled := False;
    ListBoxLODList.Clear;
    ListBoxLODList.Enabled := False;
    ButtonLODListAdd.Enabled := False;
    DisableLOD;
    EditTransformationFrameList.Text := FActor.FileNameTransformationFrameList;
  end;
end;

procedure TFormEditActor.SpeedButtonDirectionEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FActor <> nil then
  begin
    X := FActor.FDirection.X;
    Y := FActor.FDirection.Y;
    Z := FActor.FDirection.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FActor.FDirection.X := X;
      FActor.FDirection.Y := Y;
      FActor.FDirection.Z := Z;
      EditDirection.Text := FloatToStr(FActor.FDirection.X) + '    ' + FloatToStr(FActor.FDirection.Y) +
        '    ' + FloatToStr(FActor.FDirection.Z);
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonUpEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FActor <> nil then
  begin
    X := FActor.FUp.X;
    Y := FActor.FUp.Y;
    Z := FActor.FUp.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FActor.FUp.X := X;
      FActor.FUp.Y := Y;
      FActor.FUp.Z := Z;
      EditUp.Text := FloatToStr(FActor.FUp.X) + '    ' + FloatToStr(FActor.FUp.Y) +
        '    ' + FloatToStr(FActor.FUp.Z);
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonPositoinEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FActor <> nil then
  begin
    X := FActor.FPosition.X;
    Y := FActor.FPosition.Y;
    Z := FActor.FPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FActor.FPosition.X := X;
      FActor.FPosition.Y := Y;
      FActor.FPosition.Z := Z;
      EditPosition.Text := FloatToStr(FActor.FPosition.X) + '    ' + FloatToStr(FActor.FPosition.Y) +
        '    ' + FloatToStr(FActor.FPosition.Z);
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.SpeedButtonScaleEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if FActor <> nil then
  begin
    X := FActor.FScale.X;
    Y := FActor.FScale.Y;
    Z := FActor.FScale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      FActor.FScale.X := X;
      FActor.FScale.Y := Y;
      FActor.FScale.Z := Z;
      EditScale.Text := FloatToStr(FActor.FScale.X) + '    ' + FloatToStr(FActor.FScale.Y) +
        '    ' + FloatToStr(FActor.FScale.Z);
      if VectorEditorForm.Changed = True then FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.EditRollAngleChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.RollAngle := StrToFloatDef(EditRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditPitchAngleChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.PitchAngle := StrToFloatDef(EditPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTurnAngleChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.TurnAngle := StrToFloatDef(EditTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTagChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.Tag := StrToIntDef(EditTag.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTagFloatChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.FTagFloat := StrToFloatDef(EditTagFloat.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditCurrentFrameChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.CurrentFrame := StrToIntDef(EditCurrentFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditCurrentFrameDeltaChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.CurrentFrameDelta := StrToFloatDef(EditCurrentFrameDelta.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditStartFrameChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.StartFrame := StrToIntDef(EditStartFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditEndFrameChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.EndFrame := StrToIntDef(EditEndFrame.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditIntervalChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.Interval := StrToIntDef(EditInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.ButtonAnimationsLoadFromFileEditClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    AnimationsForm.Animations := FActor.FAnimations;
    FrmAnimations.Show;
  end;
end;

procedure TFormEditActor.ComboBoxFrameInterpolationChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxFrameInterpolation.ItemIndex of
      0: FActor.FrameInterpolation := afpNone;
      1: FActor.FrameInterpolation := afpLinear;
      2: FActor.FrameInterpolation := afpSkin;
      3: FActor.FrameInterpolation := afpLSkin;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxReferenceChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxReference.ItemIndex of
      0: FActor.Reference := aarMorph;
      1: FActor.Reference := aarNone;
      2: FActor.Reference := aarTransform;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxVisibilityCullingChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxVisibilityCulling.ItemIndex of
      0: FActor.VisibilityCulling := vcInherited;
      1: FActor.VisibilityCulling := vcNone;
      2: FActor.VisibilityCulling := vcObjectBased;
      3: FActor.VisibilityCulling := vcHierarchical;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxNormalsOrientationChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxNormalsOrientation.ItemIndex of
      0: FActor.NormalsOrientation := mnoDefault;
      1: FActor.NormalsOrientation := mnoInvert;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxObjectsSortingChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxObjectsSorting.ItemIndex of
      0: FActor.ObjectsSorting := osInherited;
      1: FActor.ObjectsSorting := osNone;
      2: FActor.ObjectsSorting := osRenderFarthestFirst;
      3: FActor.ObjectsSorting := osRenderBlendedLast;
      4: FActor.ObjectsSorting := osRenderNearestFirst;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxAnimationModeChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    case ComboBoxAnimationMode.ItemIndex of
      0: FActor.AnimationMode := aamLoop;
      1: FActor.AnimationMode := aamPlayOnce;
      2: FActor.AnimationMode := aamNone;
      3: FActor.AnimationMode := aamBounceForward;
      4: FActor.AnimationMode := aamBounceBackward;
      5: FActor.AnimationMode := aamLoopBackward;
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaterialNameChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.MaterialName := EditMaterialName.Text;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaterialIndexChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.MaterialIndex := StrToIntDef(EditMaterialIndex.Text, 0);
    EditMaterialName.Text := FActor.MaterialName;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditLODIndexChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.LODIndex := StrToIntDef(EditLODIndex.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditActorIndexChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.ActorIndex := StrToIntDef(EditActorIndex.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterXClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterX.Checked then
      FActor.AutoCentering := FActor.AutoCentering + [macCenterX]
    else
      FActor.AutoCentering := FActor.AutoCentering - [macCenterX];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterYClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterY.Checked then
      FActor.AutoCentering := FActor.AutoCentering + [macCenterY]
    else
      FActor.AutoCentering := FActor.AutoCentering - [macCenterY];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacCenterZClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxAutoCenteringMacCenterZ.Checked then
      FActor.AutoCentering := FActor.AutoCentering + [macCenterZ]
    else
      FActor.AutoCentering := FActor.AutoCentering - [macCenterZ];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxShowAxesClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.ShowAxes := CheckBoxShowAxes.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWindingClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxObjectStyleOsDoesTemperWithColorsOrFaceWinding.Checked then
      FActor.ObjectStyle := FActor.ObjectStyle + [osDoesTemperWithColorsOrFaceWinding]
    else
      FActor.ObjectStyle := FActor.ObjectStyle - [osDoesTemperWithColorsOrFaceWinding];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxAutoCenteringMacUseBarycenterClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxAutoCenteringMacUseBarycenter.Checked then
      FActor.AutoCentering := FActor.AutoCentering + [macUseBarycenter]
    else
      FActor.AutoCentering := FActor.AutoCentering - [macUseBarycenter];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxVisibleClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.Visible := CheckBoxVisible.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxOptionsAoRenderOptimizeClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxOptionsAoRenderOptimize.Checked then
      FActor.Options := FActor.Options + [aoRenderOptimize]
    else
      FActor.Options := FActor.Options - [aoRenderOptimize];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxOptionsAoNoneClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxOptionsAoNone.Checked then
      FActor.Options := FActor.Options + [aoNone]
    else
      FActor.Options := FActor.Options - [aoNone];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxUseMeshMaterialsClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.UseMeshMaterials := CheckBoxUseMeshMaterials.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxIgnoreMissingTexturesClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.IgnoreMissingTextures := CheckBoxIgnoreMissingTextures.Checked;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsDirectDrawClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxObjectStyleOsDirectDraw.Checked then
      FActor.ObjectStyle := FActor.ObjectStyle + [osDirectDraw]
    else
      FActor.ObjectStyle := FActor.ObjectStyle - [osDirectDraw];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsIgnoreDepthBufferClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxObjectStyleOsIgnoreDepthBuffer.Checked then
      FActor.ObjectStyle := FActor.ObjectStyle + [osIgnoreDepthBuffer]
    else
      FActor.ObjectStyle := FActor.ObjectStyle - [osIgnoreDepthBuffer];
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxObjectStyleOsNoVisibilityCullingClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxObjectStyleOsNoVisibilityCulling.Checked then
      FActor.ObjectStyle := FActor.ObjectStyle + [osNoVisibilityCulling]
    else
      FActor.ObjectStyle := FActor.ObjectStyle - [osNoVisibilityCulling];
    FChanged := True;
  end;
end;

procedure TFormEditActor.ButtonActorListAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FActor <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FActor.AddActor;
      FActor.GetActor(FActor.ActorCount - 1).ActorName := S;
      ListBoxActorList.Items.Add(S);
    end;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ListBoxActorListClick(Sender: TObject);
begin
  if (FActor <> nil) and (ListBoxActorList.ItemIndex >= 0) and (ListBoxActorList.ItemIndex < ListBoxActorList.Count) then
  begin
    ButtonEditActorName.Enabled := True;
    ButtonLODListRemove.Enabled := False;
    ButtonActorListRemove.Enabled := True;
    if FActor.GetActor(ListBoxActorList.ItemIndex).GetCountLOD >= 0 then
    begin
      LabelLODList.Enabled := True;
      ListBoxLODList.Enabled := True;
      UpdateLODList;
    end;
    if (ListBoxLODList.ItemIndex >= 0) and (ListBoxLODList.ItemIndex < ListBoxLODList.Count) then
    begin
      ButtonLODListRemove.Enabled := True;
      LabelLODFrameInterpolation.Enabled := True;
      ComboBoxLODFrameInterpolation.Enabled := True;
      EditDistanceMin.OnChange := nil;
      EditDistanceMin.Text := FloatToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMin);
      EditDistanceMin.OnChange := EditDistanceMinChange;
      EditDistanceMax.OnChange := nil;
      EditDistanceMax.Text := FloatToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMax);
      EditDistanceMax.OnChange := EditDistanceMaxChange;
      EditScaleFrames.OnChange := nil;
      EditScaleFrames.Text := IntToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).ScaleFrames);
      EditScaleFrames.OnChange := EditScaleFramesChange;
    end
    else
      DisableLOD;
  end;
end;

procedure TFormEditActor.ButtonEditActorNameClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FActor <> nil then
  begin
    S := ListBoxActorList.Items[ListBoxActorList.ItemIndex];
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FActor.GetActor(ListBoxActorList.ItemIndex).ActorName := S;
      ListBoxActorList.Items[ListBoxActorList.ItemIndex] := S;
      FChanged := True;
    end;
  end;
end;

procedure TFormEditActor.ButtonActorListRemoveClick(Sender: TObject);
begin
  if (FActor <> nil) and (ListBoxActorList.ItemIndex >= 0) and (ListBoxActorList.ItemIndex < ListBoxActorList.Count) then
  begin
    FActor.RemoveActor(ListBoxActorList.ItemIndex);
    ListBoxActorList.Items.Delete(ListBoxActorList.ItemIndex);
    DisableActor;
    DisableLOD;
    LabelLODList.Enabled := False;
    ListBoxLODList.Clear;
    ListBoxLODList.Enabled := False;
    ButtonLODListAdd.Enabled := False;
    ButtonLODListRemove.Enabled := False;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ButtonLODListAddClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.GetActor(ListBoxActorList.ItemIndex).AddLOD;
    ListBoxLODList.Items.Add(IntToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetCountLOD - 1));
    FChanged := True;
  end;
end;

procedure TFormEditActor.ListBoxLODListClick(Sender: TObject);
begin
  if (FActor <> nil) and (ListBoxLODList.ItemIndex >= 0) and (ListBoxLODList.ItemIndex < ListBoxLODList.Count) then
  begin
    EnableLOD;
    EditDistanceMin.OnChange := nil;
    EditDistanceMin.Text := FloatToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMin);
    EditDistanceMin.OnChange := EditDistanceMinChange;
    EditDistanceMax.OnChange := nil;
    EditDistanceMax.Text := FloatToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).DistanceMax);
    EditDistanceMax.OnChange := EditDistanceMaxChange;
    EditScaleFrames.OnChange := nil;
    EditScaleFrames.Text := IntToStr(FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).ScaleFrames);
    EditScaleFrames.OnChange := EditScaleFramesChange;
    ComboBoxLODFrameInterpolation.OnChange := nil;
    case FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation of
      afpNone: ComboBoxLODFrameInterpolation.ItemIndex := 0;
      afpLinear: ComboBoxLODFrameInterpolation.ItemIndex := 1;
      afpSkin: ComboBoxLODFrameInterpolation.ItemIndex := 2;
      afpLSkin: ComboBoxLODFrameInterpolation.ItemIndex := 3;
    end;
    ComboBoxLODFrameInterpolation.OnChange := ComboBoxLODFrameInterpolationChange;
  end;
end;

procedure TFormEditActor.ButtonLODListRemoveClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.RemoveLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex);
    ListBoxLODList.Items.Delete(ListBoxLODList.ItemIndex);
    UpdateLODList;
    DisableLOD;
    FChanged := True;
  end;
end;

procedure TFormEditActor.ComboBoxLODFrameInterpolationChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    ComboBoxLODFrameInterpolation.OnChange := nil;
    case ComboBoxLODFrameInterpolation.ItemIndex of
      0: FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpNone;
      1: FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpLinear;
      2: FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpSkin;
      3: FActor.GetActor(ListBoxActorList.ItemIndex).GetLOD(ListBoxLODList.ItemIndex).FrameInterpolation := afpLSkin;
    end;
    // The original self-assignment leaves the handler disconnected.
    ComboBoxLODFrameInterpolation.OnChange := ComboBoxLODFrameInterpolation.OnChange;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditDistanceMinChange(Sender: TObject);
begin
  if (FActor <> nil) and FActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
  begin
    FActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).DistanceMin := StrToFloatDef(EditDistanceMin.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditDistanceMaxChange(Sender: TObject);
begin
  if (FActor <> nil) and FActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
  begin
    FActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).DistanceMax := StrToFloatDef(EditDistanceMax.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormEditActor.MainMenuFrmEditActorOpenClick(Sender: TObject);
var
  Path: AnsiString;
begin
  if (FActor <> nil) and OpenDialogFrmEditActor.Execute then
  begin
    FFileName := OpenDialogFrmEditActor.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FActor.LoadFromFile(FFileName);
    SetClassLODActor(FActor);
  end;
end;

procedure TFormEditActor.MainMenuFrmEditActorSaveAsClick(Sender: TObject);
var
  Path: AnsiString;
begin
  if (FActor <> nil) and SaveDialogFrmEditActor.Execute then
  begin
    FFileName := SaveDialogFrmEditActor.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FActor.SaveToFile(FFileName);
  end;
end;

procedure TFormEditActor.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FActor <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

procedure TFormEditActor.EditAnimationsLoadFromFileChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.FAnimations.FileName := EditAnimationsLoadFromFile.Text;
    FChanged := True;
  end;
end;

procedure TFormEditActor.CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequestClick(Sender: TObject);
begin
  if FActor <> nil then
  begin
    if CheckBoxRenderOptimizeOptionsBaroCompileFrameOnRequest.Checked then
      FActor.RenderOptimizeOptions := FActor.RenderOptimizeOptions + [baroCompileFrameOnRequest]
    else
      FActor.RenderOptimizeOptions := FActor.RenderOptimizeOptions - [baroCompileFrameOnRequest];
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditMaxDistanceChange(Sender: TObject);
begin
  if FActor <> nil then
  begin
    FActor.DistanceMax := StrToFloatDef(EditMaxDistance.Text, 50);
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditTransformationFrameListChange(Sender: TObject);
begin
end;

procedure TFormEditActor.ButtonTransformationFrameListClick(Sender: TObject);
var
  Path, FilePath: AnsiString;
begin
  if (FActor <> nil) and OpenDialogTransformationFrameList.Execute then
  begin
    FilePath := OpenDialogTransformationFrameList.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FilePath, Path) >= 0 then Delete(FilePath, 1, Length(Path));
    FilePath := '.\' + FilePath;
    FActor.LoadTransformationFrameListFromFile(FilePath);
    EditTransformationFrameList.Text := FActor.FileNameTransformationFrameList;
    FChanged := True;
  end;
end;

procedure TFormEditActor.EditScaleFramesChange(Sender: TObject);
begin
  if (FActor <> nil) and FActor.GetLODExists(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex) then
  begin
    FActor.GetLOD(ListBoxActorList.ItemIndex, ListBoxLODList.ItemIndex).ScaleFrames := StrToIntDef(EditScaleFrames.Text, 1);
    FChanged := True;
  end;
end;

initialization
finalization
  ReleaseFormEditActor;
end.
