unit frmGroupsEditor;

interface

uses Classes, Controls, Forms, StdCtrls, ComCtrls, Buttons, XPlayer, XGroup;

type
  TFormGroups = class(TForm) // @size $44C
  published
    LabelPlayer: TLabel; // @offset $2F8
    ComboBoxPlayers: TComboBox; // @offset $2FC
    LabelGroups: TLabel; // @offset $300
    ListBoxGroups: TListBox; // @offset $304
    ButtonAddGroup: TButton; // @offset $308
    ButtonRemoveGroup: TButton; // @offset $30C
    LabelGameObjectOfGroup: TLabel; // @offset $310
    ListBoxGameObjectsOfGroup: TListBox; // @offset $314
    ButtonSelectObjectsOfGroup: TButton; // @offset $318
    ButtonShowObjectsOfGroup: TButton; // @offset $31C
    LabelGameObjectsOfPlayer: TLabel; // @offset $320
    ListBoxGameObjectsOfPlayer: TListBox; // @offset $324
    ButtonExclude: TButton; // @offset $328
    ButtonInclude: TButton; // @offset $32C
    LabelName: TLabel; // @offset $330
    EditName: TEdit; // @offset $334
    ButtonStateMachine: TButton; // @offset $338
    LabelPriority: TLabel; // @offset $33C
    EditPriority: TEdit; // @offset $340
    DeltaTime: TLabel; // @offset $344
    EditDeltaTime: TEdit; // @offset $348
    CheckBoxEnabled: TCheckBox; // @offset $34C
    EditStateTargetObject: TEdit; // @offset $350
    LabelStateTargetObject: TLabel; // @offset $354
    SpeedButtonStateTargetObject: TSpeedButton; // @offset $358
    LabelStateTargetPosition: TLabel; // @offset $35C
    EditStateTargetPosition: TEdit; // @offset $360
    SpeedButtonStateTargetPosition: TSpeedButton; // @offset $364
    CheckBoxStateTemporary: TCheckBox; // @offset $368
    SelectObjectsOfPlayer: TButton; // @offset $36C
    ButtonShowObjectsOfPlayer: TButton; // @offset $370
    ComboBoxCurrentState: TComboBox; // @offset $374
    LabelInterval: TLabel; // @offset $378
    EditInterval: TEdit; // @offset $37C
    EditOffsetX: TEdit; // @offset $380
    EditOffsetY: TEdit; // @offset $384
    EditAngle: TEdit; // @offset $388
    LabelMinX: TLabel; // @offset $38C
    LabelMinY: TLabel; // @offset $390
    LabelOffsetX: TLabel; // @offset $394
    LabelOffsetY: TLabel; // @offset $398
    LabelAngle: TLabel; // @offset $39C
    EditMinX: TEdit; // @offset $3A0
    EditMinY: TEdit; // @offset $3A4
    ButtonApply: TButton; // @offset $3A8
    CheckBoxDesignTime: TCheckBox; // @offset $3AC
    LabelObjectsDirection: TLabel; // @offset $3B0
    EditObjectsDirection: TEdit; // @offset $3B4
    ButtonObjectsDirection: TButton; // @offset $3B8
    LabelPosition: TLabel; // @offset $3BC
    EditPosition: TEdit; // @offset $3C0
    ButtonPosition: TButton; // @offset $3C4
    LabelDirection: TLabel; // @offset $3C8
    EditDirection: TEdit; // @offset $3CC
    ButtonDirection: TButton; // @offset $3D0
    CheckBoxRandomOffset: TCheckBox; // @offset $3D4
    ComboBoxMovementMode: TComboBox; // @offset $3D8
    GameObjectsGrid: TButton; // @offset $3DC
    CheckBoxNearestPoint: TCheckBox; // @offset $3E0
    CheckBoxPermitWidthReflection: TCheckBox; // @offset $3E4
    CheckBoxPermitHeightReflection: TCheckBox; // @offset $3E8
    CheckBoxNeedDefragmentation: TCheckBox; // @offset $3EC
    EditCollisionPriority: TEdit; // @offset $3F0
    UpDownCollisionPriority: TUpDown; // @offset $3F4
    Label1: TLabel; // @offset $3F8
    CheckBoxUseArrowAngle: TCheckBox; // @offset $3FC
    CheckBoxMakeCollectingPoints: TCheckBox; // @offset $400
    CheckBoxSmoothPointsStart: TCheckBox; // @offset $404
    CheckBoxSmoothPointsEnd: TCheckBox; // @offset $408
    EditStretchFactor: TEdit; // @offset $40C
    LabelStretchFactor: TLabel; // @offset $410
    LabelGroupTag: TLabel; // @offset $414
    EditGroupTag: TEdit; // @offset $418
    CheckBoxCircular: TCheckBox; // @offset $41C
    LabelGroupStringTag: TLabel; // @offset $420
    EditGroupStringTag: TEdit; // @offset $424
    ButtonStateRun: TButton; // @offset $428
    CheckBoxGroupShowTrackPoint: TCheckBox; // @offset $42C
    LabelTagControl: TLabel; // @offset $430
    EditTagControl: TEdit; // @offset $434
    ButtonCollisionMask: TButton; // @offset $438
    procedure ButtonExcludeClick(Sender: TObject); // @addr $6D508C
    procedure ComboBoxPlayersChange(Sender: TObject); // @addr $6D51B4
    procedure ListBoxGroupsClick(Sender: TObject); // @addr $6D5E18
    procedure ButtonAddGroupClick(Sender: TObject); // @addr $6D6394
    procedure ButtonRemoveGroupClick(Sender: TObject); // @addr $6D6480
    procedure ButtonSelectObjectsOfGroupClick(Sender: TObject); // @addr $6D64E4
    procedure ButtonShowObjectsOfGroupClick(Sender: TObject); // @addr $6D6558
    procedure ButtonIncludeClick(Sender: TObject); // @addr $6D65B4
    procedure SelectObjectsOfPlayerClick(Sender: TObject); // @addr $6D65EC
    procedure ButtonShowObjectsOfPlayerClick(Sender: TObject); // @addr $6D6660
    procedure EditNameChange(Sender: TObject); // @addr $6D66BC
    procedure ButtonStateMachineClick(Sender: TObject); // @addr $6D675C
    procedure CheckBoxEnabledClick(Sender: TObject); // @addr $6D67B0
    procedure EditPriorityChange(Sender: TObject); // @addr $6D67DC
    procedure EditDeltaTimeChange(Sender: TObject); // @addr $6D68AC
    procedure SpeedButtonStateTargetObjectClick(Sender: TObject); // @addr $6D6920
    procedure SpeedButtonStateTargetPositionClick(Sender: TObject); // @addr $6D69D4
    procedure FormCreate(Sender: TObject); // @addr $6D6ACC
    procedure FormDestroy(Sender: TObject); // @addr $6D6B24
    procedure ComboBoxCurrentStateChange(Sender: TObject); // @addr $6D6B4C
    procedure EditIntervalChange(Sender: TObject); // @addr $6D6844
    procedure EditAngleChange(Sender: TObject); // @addr $6D6BB0
    procedure EditMinXChange(Sender: TObject); // @addr $6D6C24
    procedure EditMinYChange(Sender: TObject); // @addr $6D6C9C
    procedure EditOffsetXChange(Sender: TObject); // @addr $6D6D14
    procedure EditOffsetYChange(Sender: TObject); // @addr $6D6D8C
    procedure ButtonApplyClick(Sender: TObject); // @addr $6D6E6C
    procedure CheckBoxDesignTimeClick(Sender: TObject); // @addr $6D6E88
    procedure ButtonObjectsDirectionClick(Sender: TObject); // @addr $6D6EB4
    procedure ButtonPositionClick(Sender: TObject); // @addr $6D6F4C
    procedure ButtonDirectionClick(Sender: TObject); // @addr $6D6FF0
    procedure CheckBoxRandomOffsetClick(Sender: TObject); // @addr $6D709C
    procedure ComboBoxMovementModeChange(Sender: TObject); // @addr $6D70C8
    procedure GameObjectsGridClick(Sender: TObject); // @addr $6D70F4
    procedure CheckBoxNearestPointClick(Sender: TObject); // @addr $6D7124
    procedure CheckBoxPermitWidthReflectionClick(Sender: TObject); // @addr $6D7150
    procedure CheckBoxPermitHeightReflectionClick(Sender: TObject); // @addr $6D7180
    procedure CheckBoxNeedDefragmentationClick(Sender: TObject); // @addr $6D71B0
    procedure EditCollisionPriorityChange(Sender: TObject); // @addr $6D71E0
    procedure CheckBoxSmoothPointsStartClick(Sender: TObject); // @addr $6D7210
    procedure CheckBoxUseArrowAngleClick(Sender: TObject); // @addr $6D7240
    procedure CheckBoxMakeCollectingPointsClick(Sender: TObject); // @addr $6D7270
    procedure CheckBoxSmoothPointsEndClick(Sender: TObject); // @addr $6D72A0
    procedure EditStretchFactorChange(Sender: TObject); // @addr $6D72D0
    procedure EditGroupTagChange(Sender: TObject); // @addr $6D7348
    procedure CheckBoxCircularClick(Sender: TObject); // @addr $6D73B4
    procedure EditGroupStringTagChange(Sender: TObject); // @addr $6D73E4
    procedure ButtonStateRunClick(Sender: TObject); // @addr $6D744C
    procedure ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $6D74F4
    procedure CheckBoxGroupShowTrackPointClick(Sender: TObject); // @addr $6D75CC
    procedure EditTagControlChange(Sender: TObject); // @addr $6D6E04
    procedure ButtonCollisionMaskClick(Sender: TObject); // @addr $6D76A0

  private
    FPlayers: TXPlayers; // @offset $43C
    FGroupSelection: TList; // @offset $440
    FPlayerSelection: TList; // @offset $444
    FPlayerObjects: TList; // @offset $448
    function GetPlayer: TXPlayer; // @addr $6D4EC0
    function GetGroup: TXGroup; // @addr $6D4EE0
    function GetSelectedGroupObjects: TList; // @addr $6D4FA4
    function GetSelectedPlayerObjects: TList; // @addr $6D5014
    procedure Reset; // @addr $6D5430
    procedure ShowGroupData; // @addr $6D58D8
  public
    constructor Create(AOwner: TComponent); override; // @addr $6D7624
    procedure SetPlayers(Value: TXPlayers); // @addr $6D4C54
    procedure SetGroup(Value: TXGroup); // @addr $6D4F50
  published
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedPlayer: TXPlayer read GetPlayer;
    property SelectedGroup: TXGroup read GetGroup write SetGroup;
    property SelectedObjectsOfGroup: TList read GetSelectedGroupObjects;
    property SelectedObjectsOfPlayer: TList read GetSelectedPlayerObjects;
  end;

procedure ReleaseFormGroups; // @addr $6D4C14
function FormGroups: TFormGroups; // @addr $6D4C30

var
  GroupsForm: TFormGroups; // @addr $A39FF0

implementation

uses SysUtils, Dialogs, frmGameObjectsGrid, frmCollisionMask, frmObjectManagerEdit, XProject, XGameObject, XTypes, XViewer, XMisc, XCamera,
  OSWGeometry, OSWScene, OSWMisc, frmTools, FVectorEditor, frmAIXEditor, frmAIXVarsEditor;

{$R *.dfm}

procedure ReleaseFormGroups;
begin
  if Assigned(GroupsForm) then
  begin
    GroupsForm.Free;
    GroupsForm := nil;
  end;
end;

function FormGroups: TFormGroups;
begin
  if not Assigned(GroupsForm) then GroupsForm := TFormGroups.Create(nil);
  Result := GroupsForm;
end;

procedure TFormGroups.SetPlayers(Value: TXPlayers);
begin
  Reset;
  FPlayers := Value;
  FGroupSelection.Clear;
  FPlayerSelection.Clear;
  FPlayerObjects.Clear;
  ComboBoxPlayers.Clear;
  ComboBoxPlayers.Enabled := False;
  ListBoxGroups.Clear;
  ListBoxGroups.Enabled := False;
  ButtonAddGroup.Enabled := False;
  ButtonRemoveGroup.Enabled := False;
  ListBoxGameObjectsOfGroup.Clear;
  ListBoxGameObjectsOfGroup.Enabled := False;
  ButtonSelectObjectsOfGroup.Enabled := False;
  ButtonShowObjectsOfGroup.Enabled := False;
  ButtonInclude.Enabled := False;
  ButtonExclude.Enabled := False;
  ListBoxGameObjectsOfPlayer.Clear;
  ListBoxGameObjectsOfPlayer.Enabled := False;
  SelectObjectsOfPlayer.Enabled := False;
  ButtonShowObjectsOfPlayer.Enabled := False;
  EditName.Enabled := False;
  ButtonStateMachine.Enabled := False;
  ButtonStateRun.Enabled := False;
  ComboBoxCurrentState.Clear;
  ComboBoxCurrentState.Enabled := False;
  CheckBoxEnabled.Enabled := False;
  EditPriority.Enabled := False;
  EditInterval.Enabled := False;
  EditDeltaTime.Enabled := False;
  EditStateTargetObject.Enabled := False;
  SpeedButtonStateTargetObject.Enabled := False;
  EditStateTargetPosition.Enabled := False;
  SpeedButtonStateTargetPosition.Enabled := False;
  CheckBoxStateTemporary.Enabled := False;
  EditGroupTag.Enabled := False;
  EditGroupStringTag.Enabled := False;
  EditCollisionPriority.Enabled := False;
  UpDownCollisionPriority.Enabled := False;
  CheckBoxMakeCollectingPoints.Enabled := False;
  CheckBoxSmoothPointsEnd.Enabled := False;
  CheckBoxSmoothPointsStart.Enabled := False;
  CheckBoxUseArrowAngle.Enabled := False;
  EditStretchFactor.Enabled := False;
  CheckBoxCircular.Enabled := False;
  if Assigned(FPlayers) then
  begin
    FPlayers.SetPlayersToStrings(ComboBoxPlayers.Items);
    ComboBoxPlayers.Enabled := True;
  end;
end;

function TFormGroups.GetPlayer: TXPlayer;
begin
  Result := FPlayers.GetPlayer(ComboBoxPlayers.ItemIndex);
end;

function TFormGroups.GetGroup: TXGroup;
begin
  Result := nil;
  if (GetPlayer <> nil) and (ListBoxGroups.ItemIndex >= 0) and
     (ListBoxGroups.ItemIndex < GetPlayer.FGroups.Count) then
    Result := GetPlayer.FGroups.GetItems(ListBoxGroups.ItemIndex);
end;

procedure TFormGroups.SetGroup(Value: TXGroup);
begin
  if Assigned(Value) then
  begin
    ComboBoxPlayers.ItemIndex := TXPlayer(Value.GetPlayer).GetPlayerIndex;
    ComboBoxPlayersChange(Self);
    ListBoxGroups.ItemIndex := Value.Index;
    ListBoxGroupsClick(Self);
  end;
end;

function TFormGroups.GetSelectedGroupObjects: TList;
var
  I: Integer;
begin
  FGroupSelection.Clear;
  if (GetGroup <> nil) then
    for I := 0 to ListBoxGameObjectsOfGroup.Count - 1 do
      if ListBoxGameObjectsOfGroup.Selected[I] then
        FGroupSelection.Add(GetGroup.GetGameObject(I));
  Result := FGroupSelection;
end;

function TFormGroups.GetSelectedPlayerObjects: TList;
var
  I: Integer;
begin
  FPlayerSelection.Clear;
  if (GetPlayer <> nil) and (GetGroup <> nil) then
    for I := 0 to ListBoxGameObjectsOfPlayer.Count - 1 do
      if ListBoxGameObjectsOfPlayer.Selected[I] then
        FPlayerSelection.Add(FPlayerObjects[I]);
  Result := FGroupSelection; // Callers use FPlayerSelection directly.
end;

procedure TFormGroups.ButtonExcludeClick(Sender: TObject);
var
  I: Integer;
begin
  if (GetGroup <> nil) then
  begin
    GetSelectedGroupObjects;
    for I := 0 to FGroupSelection.Count - 1 do
      GetGroup.RemoveGameObject(TXGameObject(FGroupSelection[I]));
    FGroupSelection.Clear;
    ListBoxGameObjectsOfGroup.DeleteSelected;
    ListBoxGameObjectsOfPlayer.Clear;
    for I := 0 to GetPlayer.CountOfGameObject - 1 do
      if TXGroup(GetPlayer.GetGameObject(I).FGroup) <> GetGroup then
      begin
        ListBoxGameObjectsOfPlayer.Items.Add(GetPlayer.GetGameObject(I).GetCustomName);
        FPlayerObjects.Add(GetPlayer.GetGameObject(I));
      end;
  end;
end;

procedure TFormGroups.ComboBoxPlayersChange(Sender: TObject);
var
  I: Integer;
begin
  if (GetPlayer <> nil) then
  begin
    FGroupSelection.Clear;
    FPlayerSelection.Clear;
    FPlayerObjects.Clear;
    ComboBoxPlayers.Enabled := True;
    ListBoxGroups.Clear;
    ListBoxGroups.Enabled := True;
    ButtonAddGroup.Enabled := True;
    ButtonRemoveGroup.Enabled := True;
    ListBoxGameObjectsOfGroup.Clear;
    ListBoxGameObjectsOfGroup.Enabled := False;
    ButtonSelectObjectsOfGroup.Enabled := False;
    ButtonShowObjectsOfGroup.Enabled := False;
    ButtonInclude.Enabled := False;
    ButtonExclude.Enabled := False;
    ListBoxGameObjectsOfPlayer.Clear;
    ListBoxGameObjectsOfPlayer.Enabled := False;
    SelectObjectsOfPlayer.Enabled := False;
    ButtonShowObjectsOfPlayer.Enabled := False;
    EditName.Enabled := False;
    ButtonStateMachine.Enabled := False;
    ButtonStateRun.Enabled := False;
    ComboBoxCurrentState.Clear;
    ComboBoxCurrentState.Enabled := False;
    CheckBoxEnabled.Enabled := False;
    EditPriority.Enabled := False;
    EditInterval.Enabled := False;
    EditDeltaTime.Enabled := False;
    EditStateTargetObject.Enabled := False;
    SpeedButtonStateTargetObject.Enabled := False;
    EditStateTargetPosition.Enabled := False;
    SpeedButtonStateTargetPosition.Enabled := False;
    CheckBoxStateTemporary.Enabled := False;
    EditGroupTag.Enabled := False;
    EditGroupStringTag.Enabled := False;
    EditCollisionPriority.Enabled := False;
    UpDownCollisionPriority.Enabled := False;
    CheckBoxMakeCollectingPoints.Enabled := False;
    CheckBoxSmoothPointsEnd.Enabled := False;
    CheckBoxSmoothPointsStart.Enabled := False;
    CheckBoxUseArrowAngle.Enabled := False;
    EditStretchFactor.Enabled := False;
    CheckBoxCircular.Enabled := False;
    for I := 0 to GetPlayer.FGroups.Count - 1 do
      ListBoxGroups.Items.Add(GetPlayer.FGroups.GetItems(I).GroupName);
  end;
end;

procedure TFormGroups.Reset;
begin
  LabelAngle.Enabled := False;
  EditAngle.OnChange := nil;
  EditAngle.Text := '';
  EditAngle.OnChange := EditAngleChange;
  EditAngle.Enabled := False;
  LabelMinX.Enabled := False;
  EditMinX.OnChange := nil;
  EditMinX.Text := '';
  EditMinX.OnChange := EditMinXChange;
  EditMinX.Enabled := False;
  LabelMinY.Enabled := False;
  EditMinY.OnChange := nil;
  EditMinY.Text := '';
  EditMinY.OnChange := EditMinYChange;
  EditMinY.Enabled := False;
  LabelOffsetX.Enabled := False;
  EditOffsetX.OnChange := nil;
  EditOffsetX.Text := '';
  EditOffsetX.OnChange := EditOffsetXChange;
  EditOffsetX.Enabled := False;
  LabelOffsetY.Enabled := False;
  EditOffsetY.OnChange := nil;
  EditOffsetY.Text := '';
  EditOffsetY.OnChange := EditOffsetYChange;
  EditOffsetY.Enabled := False;
  LabelTagControl.Enabled := False;
  EditTagControl.OnChange := nil;
  EditTagControl.Text := '';
  EditTagControl.OnChange := EditTagControlChange;
  EditTagControl.Enabled := False;
  CheckBoxDesignTime.OnClick := nil;
  CheckBoxDesignTime.Enabled := False;
  CheckBoxDesignTime.OnClick := CheckBoxDesignTimeClick;
  CheckBoxRandomOffset.OnClick := nil;
  CheckBoxRandomOffset.Enabled := False;
  CheckBoxRandomOffset.OnClick := CheckBoxRandomOffsetClick;
  CheckBoxNearestPoint.OnClick := nil;
  CheckBoxNearestPoint.Enabled := False;
  CheckBoxNearestPoint.OnClick := CheckBoxNearestPointClick;
  CheckBoxPermitWidthReflection.OnClick := nil;
  CheckBoxPermitWidthReflection.Enabled := False;
  CheckBoxPermitWidthReflection.OnClick := CheckBoxPermitWidthReflectionClick;
  CheckBoxPermitHeightReflection.OnClick := nil;
  CheckBoxPermitHeightReflection.Enabled := False;
  CheckBoxPermitHeightReflection.OnClick := CheckBoxPermitHeightReflectionClick;
  CheckBoxNeedDefragmentation.OnClick := nil;
  CheckBoxNeedDefragmentation.Enabled := False;
  CheckBoxNeedDefragmentation.OnClick := CheckBoxNeedDefragmentationClick;
  CheckBoxGroupShowTrackPoint.OnClick := nil;
  CheckBoxGroupShowTrackPoint.Enabled := False;
  CheckBoxGroupShowTrackPoint.OnClick := CheckBoxGroupShowTrackPointClick;
  EditCollisionPriority.OnChange := nil;
  EditCollisionPriority.Enabled := False;
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
  EditGroupTag.Enabled := False;
  EditGroupStringTag.Enabled := False;
  UpDownCollisionPriority.Enabled := False;
  CheckBoxMakeCollectingPoints.Enabled := False;
  CheckBoxSmoothPointsEnd.Enabled := False;
  CheckBoxSmoothPointsStart.Enabled := False;
  CheckBoxUseArrowAngle.Enabled := False;
  EditStretchFactor.Enabled := False;
  CheckBoxCircular.Enabled := False;
  ButtonApply.Enabled := False;
  ComboBoxMovementMode.OnChange := nil;
  ComboBoxMovementMode.ItemIndex := -1;
  ComboBoxMovementMode.Enabled := False;
  ComboBoxMovementMode.OnChange := ComboBoxMovementModeChange;
  EditPosition.Text := '';
  EditPosition.Enabled := False;
  EditDirection.Text := '';
  EditDirection.Enabled := False;
  EditObjectsDirection.Text := '';
  EditObjectsDirection.Enabled := False;
  EditCollisionPriority.Enabled := False;
  EditCollisionPriority.OnChange := nil;
  EditCollisionPriority.Text := '0';
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
end;

procedure TFormGroups.ShowGroupData;
var
  I: Integer;
begin
  LabelAngle.Enabled := True;
  EditAngle.Enabled := True;
  TXFrmTools.SetValue(EditAngle, GetGroup.FAngle, '%0.4f');
  LabelMinX.Enabled := True;
  EditMinX.Enabled := True;
  TXFrmTools.SetValue(EditMinX, GetGroup.MinX, '%0.4f');
  LabelMinY.Enabled := True;
  EditMinY.Enabled := True;
  TXFrmTools.SetValue(EditMinY, GetGroup.MinY, '%0.4f');
  LabelOffsetX.Enabled := True;
  EditOffsetX.Enabled := True;
  TXFrmTools.SetValue(EditOffsetX, GetGroup.FOffsetX, '%0.4f');
  LabelOffsetY.Enabled := True;
  EditOffsetY.Enabled := True;
  TXFrmTools.SetValue(EditOffsetY, GetGroup.FOffsetY, '%0.4f');
  LabelTagControl.Enabled := True;
  EditTagControl.Enabled := True;
  TXFrmTools.SetValue(EditTagControl, GetGroup.TagControl);
  CheckBoxDesignTime.Enabled := True;
  TXFrmTools.SetValue(CheckBoxDesignTime, GetGroup.FDesignTime);
  CheckBoxRandomOffset.Enabled := True;
  TXFrmTools.SetValue(CheckBoxRandomOffset, GetGroup.FRandomOffset);
  CheckBoxNearestPoint.Enabled := True;
  TXFrmTools.SetValue(CheckBoxNearestPoint, GetGroup.FNearestPoint);
  CheckBoxPermitWidthReflection.Enabled := True;
  TXFrmTools.SetValue(CheckBoxPermitWidthReflection, GetGroup.FPermitWidthReflection);
  CheckBoxPermitHeightReflection.Enabled := True;
  TXFrmTools.SetValue(CheckBoxPermitHeightReflection, GetGroup.FPermitHeightReflection);
  CheckBoxNeedDefragmentation.Enabled := True;
  TXFrmTools.SetValue(CheckBoxNeedDefragmentation, GetGroup.GameObjectsGrid.FNeedsDefragmentation);
  CheckBoxGroupShowTrackPoint.Enabled := True;
  CheckBoxGroupShowTrackPoint.OnClick := nil;
  CheckBoxGroupShowTrackPoint.Checked := False;
  for I := GetGroup.GetCountGameObjects - 1 downto 0 do
    if GetGroup.GetGameObject(I).FMoveData.FMoveFlag then
    begin
      CheckBoxGroupShowTrackPoint.Checked := True;
      Break;
    end;
  CheckBoxGroupShowTrackPoint.OnClick := CheckBoxGroupShowTrackPointClick;
  CheckBoxMakeCollectingPoints.Enabled := True;
  ComboBoxMovementMode.Enabled := True;
  ComboBoxMovementMode.ItemIndex := Ord(GetGroup.FMovementMode);
  EditPosition.Enabled := True;
  TXFrmTools.SetValue(EditPosition, VectorAsString(GetGroup.TargetPosition));
  EditDirection.Enabled := True;
  TXFrmTools.SetValue(EditDirection, VectorAsString(GetGroup.TargetDirection));
  EditObjectsDirection.Enabled := True;
  TXFrmTools.SetValue(EditObjectsDirection, VectorAsString(GetGroup.GetObjectsDirection));
  EditCollisionPriority.Enabled := True;
  EditCollisionPriority.OnChange := nil;
  UpDownCollisionPriority.Position := GetGroup.FCollisionInterface.FPriority;
  EditCollisionPriority.OnChange := EditCollisionPriorityChange;
  EditGroupTag.Enabled := True;
  TXFrmTools.SetValue(EditGroupTag, GetGroup.FTag);
  EditGroupStringTag.Enabled := True;
  TXFrmTools.SetValue(EditGroupStringTag, GetGroup.FStringTag);
  UpDownCollisionPriority.Enabled := True;
  CheckBoxMakeCollectingPoints.Enabled := True;
  CheckBoxSmoothPointsEnd.Enabled := True;
  CheckBoxSmoothPointsStart.Enabled := True;
  CheckBoxUseArrowAngle.Enabled := True;
  EditStretchFactor.Enabled := True;
  CheckBoxCircular.Enabled := True;
  ButtonApply.Enabled := True;
end;

procedure TFormGroups.ListBoxGroupsClick(Sender: TObject);
var
  I: Integer;
begin
  if (GetGroup <> nil) then
  begin
    ShowGroupData;
    ComboBoxCurrentState.OnChange := nil;
    ListBoxGameObjectsOfGroup.Clear;
    ListBoxGameObjectsOfGroup.Enabled := True;
    ButtonSelectObjectsOfGroup.Enabled := True;
    ButtonShowObjectsOfGroup.Enabled := True;
    ButtonInclude.Enabled := True;
    ButtonExclude.Enabled := True;
    ListBoxGameObjectsOfPlayer.Clear;
    ListBoxGameObjectsOfPlayer.Enabled := True;
    SelectObjectsOfPlayer.Enabled := True;
    ButtonShowObjectsOfPlayer.Enabled := True;
    EditName.Enabled := True;
    ButtonStateMachine.Enabled := True;
    ButtonStateRun.Enabled := True;
    ComboBoxCurrentState.Clear;
    ComboBoxCurrentState.Enabled := True;
    CheckBoxEnabled.Enabled := True;
    EditPriority.Enabled := True;
    EditInterval.Enabled := True;
    EditDeltaTime.Enabled := True;
    EditStateTargetObject.Enabled := True;
    SpeedButtonStateTargetObject.Enabled := True;
    EditStateTargetPosition.Enabled := True;
    SpeedButtonStateTargetPosition.Enabled := True;
    CheckBoxStateTemporary.Enabled := True;
    EditGroupTag.Enabled := True;
    EditGroupStringTag.Enabled := True;
    TXFrmTools.SetValue(EditGroupTag, GetGroup.FTag);
    TXFrmTools.SetValue(EditGroupStringTag, GetGroup.FStringTag);
    TXFrmTools.SetValue(EditName, GetGroup.GroupName);
    TXFrmTools.SetValue(CheckBoxEnabled, GetGroup.Enabled);
    TXFrmTools.SetValue(EditPriority, GetGroup.FPriority);
    TXFrmTools.SetValue(EditInterval, GetGroup.Interval);
    TXFrmTools.SetValue(EditDeltaTime, GetGroup.DeltaTime, '%0.4f');
    if GetGroup.FStateTargetObject is TXGameObject then
      TXFrmTools.SetValue(EditStateTargetObject, TXGameObject(GetGroup.FStateTargetObject).GetCustomName);
    TXFrmTools.SetValue(EditStateTargetPosition, GetGroup.FStateTargetPosition.AsString);
    TXFrmTools.SetValue(CheckBoxMakeCollectingPoints, GetGroup.FMakeCollectingPoints);
    TXFrmTools.SetValue(CheckBoxSmoothPointsEnd, GetGroup.FSmoothPointsEnd);
    TXFrmTools.SetValue(CheckBoxSmoothPointsStart, GetGroup.FSmoothPointsStart);
    TXFrmTools.SetValue(CheckBoxUseArrowAngle, GetGroup.FUseArrowAngle);
    TXFrmTools.SetValue(EditStretchFactor, GetGroup.FStretchFactor, '%0.4f');
    TXFrmTools.SetValue(CheckBoxCircular, GetGroup.FCircular);
    FGroupSelection.Clear;
    FPlayerSelection.Clear;
    FPlayerObjects.Clear;
    for I := 0 to GetGroup.GetCountGameObjects - 1 do
      ListBoxGameObjectsOfGroup.Items.Add(GetGroup.GetGameObject(I).GetCustomName);
    for I := 0 to GetPlayer.CountOfGameObject - 1 do
      if TXGroup(GetPlayer.GetGameObject(I).FGroup) <> GetGroup then
      begin
        ListBoxGameObjectsOfPlayer.Items.Add(GetPlayer.GetGameObject(I).GetCustomName);
        FPlayerObjects.Add(GetPlayer.GetGameObject(I));
      end;
    ComboBoxCurrentState.Items.Add(' ');
    for I := 0 to GetGroup.FStateMachine.StateCount - 1 do
      ComboBoxCurrentState.Items.Add(GetGroup.FStateMachine.GetStates(I).FName);
    if GetGroup.FStateMachine.FCurrentStateIndex >= 0 then
      ComboBoxCurrentState.ItemIndex := GetGroup.FStateMachine.FCurrentStateIndex + 1;
    ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
    EditCollisionPriority.Enabled := True;
    UpDownCollisionPriority.Enabled := True;
    TXFrmTools.SetValue(EditCollisionPriority, GetGroup.FCollisionInterface.FPriority);
  end;
end;

procedure TFormGroups.ButtonAddGroupClick(Sender: TObject);
var
  GroupName: AnsiString;
  Group: TXGroup;
begin
  if (GetPlayer <> nil) then
  begin
    GroupName := 'group' + IntToStr(GetPlayer.FGroups.Count);
    if InputQuery('Input Box', 'Prompt', GroupName) then
    begin
      Group := GetPlayer.AddNewGroup;
      Group.GroupName := GroupName;
      ListBoxGroups.Items.Add(Group.GroupName);
    end;
  end;
end;

procedure TFormGroups.ButtonRemoveGroupClick(Sender: TObject);
var
  I: Integer;
begin
  if (GetGroup <> nil) then
  begin
    for I := ListBoxGroups.Count - 1 downto 0 do
      if ListBoxGroups.Selected[I] then GetPlayer.FGroups.Delete(I);
    ComboBoxPlayersChange(Sender);
    Reset;
  end;
end;

procedure TFormGroups.ButtonSelectObjectsOfGroupClick(Sender: TObject);
var
  I: Integer;
begin
  GetSelectedGroupObjects;
  TXProject(FPlayers.Project).EditManager.FPickedObjects.ClearPickedObjects;
  for I := 0 to FGroupSelection.Count - 1 do
    TXProject(FPlayers.Project).EditManager.FPickedObjects.PickObject(TObject(FGroupSelection[I]));
  TXProject(FPlayers.Project).Viewer.Invalidate;
end;

procedure TFormGroups.ButtonShowObjectsOfGroupClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  GetSelectedGroupObjects;
  if FGroupSelection.Count > 0 then
  begin
    Obj := TXGameObject(FGroupSelection[0]);
    if Assigned(Obj) then
    begin
      TXProject(FPlayers.Project).Camera.TargetObject.FPosition.AsVector := Obj.FPosition.FCoords;
      TXProject(FPlayers.Project).Viewer.Invalidate;
    end;
  end;
end;

procedure TFormGroups.ButtonIncludeClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
  begin
    GetSelectedPlayerObjects;
    GetGroup.AddGameObjects(FPlayerSelection);
    ListBoxGroupsClick(Sender);
  end;
end;

procedure TFormGroups.SelectObjectsOfPlayerClick(Sender: TObject);
var
  I: Integer;
begin
  GetSelectedPlayerObjects;
  TXProject(FPlayers.Project).EditManager.FPickedObjects.ClearPickedObjects;
  for I := 0 to FPlayerSelection.Count - 1 do
    TXProject(FPlayers.Project).EditManager.FPickedObjects.PickObject(TObject(FPlayerSelection[I]));
  TXProject(FPlayers.Project).Viewer.Invalidate;
end;

procedure TFormGroups.ButtonShowObjectsOfPlayerClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  GetSelectedPlayerObjects;
  if FPlayerSelection.Count > 0 then
  begin
    Obj := TXGameObject(FPlayerSelection[0]);
    if Assigned(Obj) then
    begin
      TXProject(FPlayers.Project).Camera.TargetObject.FPosition.AsVector := Obj.FPosition.FCoords;
      TXProject(FPlayers.Project).Viewer.Invalidate;
    end;
  end;
end;

procedure TFormGroups.EditNameChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
  begin
    ListBoxGroups.Items[ListBoxGroups.ItemIndex] := EditName.Text;
    GetGroup.GroupName := EditName.Text;
  end;
end;

procedure TFormGroups.ButtonStateMachineClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
  begin
    AIXEditor.SetStateMachine(GetGroup.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
    AIXEditor.SetStateMachine(nil);
  end;
end;

procedure TFormGroups.CheckBoxEnabledClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.Enabled := CheckBoxEnabled.Checked;
end;

procedure TFormGroups.EditPriorityChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FPriority := StrToIntDef(EditPriority.Text, 0);
end;

procedure TFormGroups.EditIntervalChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.Interval := StrToIntDef(EditInterval.Text, 0);
end;

procedure TFormGroups.EditDeltaTimeChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.DeltaTime := StrToFloatDef(EditDeltaTime.Text, 1);
end;

procedure TFormGroups.SpeedButtonStateTargetObjectClick(Sender: TObject);
begin
  if GetGroup <> nil then
  begin
    ObjectManagerForm.Players := FPlayers;
    ObjectManagerForm.ShowModal;
    if ObjectManagerForm.SelectedFirstGameObject <> nil then
    begin
      EditStateTargetObject.Text := ObjectManagerForm.SelectedFirstGameObject.GetCustomName;
      GetGroup.StateTargetObject := ObjectManagerForm.SelectedFirstGameObject;
    end;
    ObjectManagerForm.Players := nil;
  end;
end;

procedure TFormGroups.SpeedButtonStateTargetPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if (GetGroup <> nil) then
  begin
    X := GetGroup.FStateTargetPosition.FCoords[0];
    Y := GetGroup.FStateTargetPosition.FCoords[1];
    Z := GetGroup.FStateTargetPosition.FCoords[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      GetGroup.FStateTargetPosition.SetCoordinate(0, X);
      GetGroup.FStateTargetPosition.SetCoordinate(1, Y);
      GetGroup.FStateTargetPosition.SetCoordinate(2, Z);
      EditStateTargetPosition.Text := GetGroup.FStateTargetPosition.AsString;
    end;
  end;
end;

procedure TFormGroups.FormCreate(Sender: TObject);
begin
  if not Assigned(FGroupSelection) then FGroupSelection := TList.Create;
  if not Assigned(FPlayerSelection) then FPlayerSelection := TList.Create;
  if not Assigned(FPlayerObjects) then FPlayerObjects := TList.Create;
end;

procedure TFormGroups.FormDestroy(Sender: TObject);
begin
  FGroupSelection.Free;
  FPlayerSelection.Free;
  FPlayerObjects.Free;
end;

procedure TFormGroups.ComboBoxCurrentStateChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SwitchToState(ComboBoxCurrentState.Text);
end;

procedure TFormGroups.EditAngleChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetAngle(StrToFloatDef(EditAngle.Text, 0));
end;

procedure TFormGroups.EditMinXChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetMinX(StrToFloatDef(EditMinX.Text, 1));
end;

procedure TFormGroups.EditMinYChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetMinY(StrToFloatDef(EditMinY.Text, 1));
end;

procedure TFormGroups.EditOffsetXChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetOffsetX(StrToFloatDef(EditOffsetX.Text, 0.5));
end;

procedure TFormGroups.EditOffsetYChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetOffsetY(StrToFloatDef(EditOffsetY.Text, 0.5));
end;

procedure TFormGroups.EditTagControlChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.TagControl := StrToIntDef(EditTagControl.Text, 0);
end;

procedure TFormGroups.ButtonApplyClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.Apply;
end;

procedure TFormGroups.CheckBoxDesignTimeClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetDesignTime(CheckBoxDesignTime.Checked);
end;

procedure TFormGroups.ButtonObjectsDirectionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if (GetGroup <> nil) then
  begin
    V := GetGroup.GetObjectsDirection;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      GetGroup.SetObjectsDirection(V);
      EditObjectsDirection.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.ButtonPositionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if (GetGroup <> nil) then
  begin
    V := GetGroup.TargetPosition;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      GetGroup.SetPosition(V);
      EditPosition.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.ButtonDirectionClick(Sender: TObject);
var
  V: TAffineVector;
begin
  if (GetGroup <> nil) then
  begin
    V := GetGroup.TargetDirection;
    if VectorEditorForm.Execute(V[0], V[1], V[2]) then
    begin
      GetGroup.TargetDirection := V;
      EditDirection.Text := VectorAsString(V);
    end;
  end;
end;

procedure TFormGroups.CheckBoxRandomOffsetClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetRandomOffset(CheckBoxRandomOffset.Checked);
end;

procedure TFormGroups.ComboBoxMovementModeChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.SetMovementMode(TXMovementMode(ComboBoxMovementMode.ItemIndex));
end;

procedure TFormGroups.GameObjectsGridClick(Sender: TObject);
begin
  if GetGroup <> nil then
  begin
    GameObjectsGridForm.SetGrid(GetGroup.GameObjectsGrid);
    GameObjectsGridForm.Show;
  end;
end;

procedure TFormGroups.CheckBoxNearestPointClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FNearestPoint := CheckBoxNearestPoint.Checked;
end;

procedure TFormGroups.CheckBoxPermitWidthReflectionClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FPermitWidthReflection := CheckBoxPermitWidthReflection.Checked;
end;

procedure TFormGroups.CheckBoxPermitHeightReflectionClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FPermitHeightReflection := CheckBoxPermitHeightReflection.Checked;
end;

procedure TFormGroups.CheckBoxNeedDefragmentationClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.GameObjectsGrid.FNeedsDefragmentation := CheckBoxNeedDefragmentation.Checked;
end;

procedure TFormGroups.EditCollisionPriorityChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FCollisionInterface.FPriority := UpDownCollisionPriority.Position;
end;

procedure TFormGroups.CheckBoxSmoothPointsStartClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FSmoothPointsStart := CheckBoxSmoothPointsStart.Checked;
end;

procedure TFormGroups.CheckBoxUseArrowAngleClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FUseArrowAngle := CheckBoxUseArrowAngle.Checked;
end;

procedure TFormGroups.CheckBoxMakeCollectingPointsClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FMakeCollectingPoints := CheckBoxMakeCollectingPoints.Checked;
end;

procedure TFormGroups.CheckBoxSmoothPointsEndClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FSmoothPointsEnd := CheckBoxSmoothPointsEnd.Checked;
end;

procedure TFormGroups.EditStretchFactorChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FStretchFactor := StrToFloatDef(EditStretchFactor.Text, 0.8);
end;

procedure TFormGroups.EditGroupTagChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FTag := StrToIntDef(EditGroupTag.Text, 0);
end;

procedure TFormGroups.CheckBoxCircularClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FCircular := CheckBoxEnabled.Checked; // Native handler reads Enabled ($34C).
end;

procedure TFormGroups.EditGroupStringTagChange(Sender: TObject);
begin
  if (GetGroup <> nil) then
    GetGroup.FStringTag := EditGroupStringTag.Text;
end;

procedure TFormGroups.ButtonStateRunClick(Sender: TObject);
begin
  if (GetGroup <> nil) then
  begin
    GetGroup.ExecuteState(ComboBoxCurrentState.Text);
    ComboBoxCurrentState.OnChange := nil;
    ComboBoxCurrentState.ItemIndex := GetGroup.FStateMachine.FCurrentStateIndex + 1;
    ComboBoxCurrentState.OnChange := ComboBoxCurrentStateChange;
  end;
end;

procedure TFormGroups.ButtonStateMachineMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbRight) and (GetGroup <> nil) then
  begin
    ReleaseAIXVarsEditor;
    AIXVarsEditor.SetVariables(GetGroup.FStateMachine.FStack);
    AIXVarsEditor.Caption := AIXVarsEditor.Caption + ' [' + GetGroup.GroupName + ']';
    AIXVarsEditor.Show;
  end;
end;

procedure TFormGroups.CheckBoxGroupShowTrackPointClick(Sender: TObject);
var
  I: Integer;
begin
  if (GetGroup <> nil) then
  begin
    for I := 0 to GetGroup.GetCountGameObjects - 1 do
      GetGroup.GetGameObject(I).FMoveData.FMoveFlag := CheckBoxGroupShowTrackPoint.Checked;
  end;
end;

constructor TFormGroups.Create(AOwner: TComponent);
var
  Mode: TXMovementMode;
begin
  inherited Create(AOwner);
  ComboBoxMovementMode.Clear;
  for Mode := Low(TXMovementMode) to High(TXMovementMode) do
    ComboBoxMovementMode.AddItem(cMovementMode[Mode], nil);
end;

procedure TFormGroups.ButtonCollisionMaskClick(Sender: TObject);
begin
  if GetGroup <> nil then
  begin
    CollisionMaskForm.SetMask(GetGroup.FCollisionInterface.FMask);
    CollisionMaskForm.ShowModal;
  end;
end;

initialization
finalization
  ReleaseFormGroups;
end.
