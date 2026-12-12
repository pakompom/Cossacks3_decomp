unit frmObjectManagerEdit;

interface

uses Classes, Controls, Forms, StdCtrls, XPlayer, XGameObject;

type
  TfrmObjectManager = class(TForm) // @size $330
  published
    ComboBoxPlayers: TComboBox; // @offset $2F8
    LabelPlayers: TLabel; // @offset $2FC
    ListBoxGameObjects: TListBox; // @offset $300
    ButtonRemove: TButton; // @offset $304
    ButtonProperty: TButton; // @offset $308
    ButtonSelect: TButton; // @offset $30C
    ButtonClear: TButton; // @offset $310
    ButtonActor: TButton; // @offset $314
    ButtonMaterial: TButton; // @offset $318
    ButtonChildren: TButton; // @offset $31C
    ButtonShow: TButton; // @offset $320
    ButtonMoveToPlayer: TButton; // @offset $324
    ComboBoxToPlayer: TComboBox; // @offset $328
    procedure ComboBoxPlayersChange(Sender: TObject); // @addr $6D2BD8
    procedure ButtonSelectClick(Sender: TObject); // @addr $6D2C80
    procedure ButtonPropertyClick(Sender: TObject); // @addr $6D2D18
    procedure ButtonClearClick(Sender: TObject); // @addr $6D2DB0
    procedure ButtonActorClick(Sender: TObject); // @addr $6D2DE8
    procedure ButtonMaterialClick(Sender: TObject); // @addr $6D2EE0
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6D2F4C
    procedure ButtonChildrenClick(Sender: TObject); // @addr $6D2FC0
    procedure ButtonShowClick(Sender: TObject); // @addr $6D3020
    procedure ListBoxGameObjectsClick(Sender: TObject); // @addr $6D3084
    procedure ListBoxGameObjectsDblClick(Sender: TObject); // @addr $6D3170
    procedure ButtonMoveToPlayerClick(Sender: TObject); // @addr $6D3178

  private
    FPlayers: TXPlayers; // @offset $32C
    procedure SetPlayers(Value: TXPlayers); // @addr $6D29A4
    function GetSelectedPlayer: TXPlayer; // @addr $6D2AB4
    function GetSelectedToPlayer: TXPlayer; // @addr $6D2AD4
    function GetSelectedFirstGameObject: TXGameObject; // @addr $6D2AF4
    procedure GetSelectedGameObjects(Objects: TList); // @addr $6D2B60
  published
    property Players: TXPlayers read FPlayers write SetPlayers;
    property SelectedPlayer: TXPlayer read GetSelectedPlayer;
    property SelectedToPlayer: TXPlayer read GetSelectedToPlayer;
    property SelectedFirstGameObject: TXGameObject read GetSelectedFirstGameObject;
  end;

procedure ReleaseObjectManagerForm; // @addr $6D2964
function ObjectManagerForm: TfrmObjectManager; // @addr $6D2980

var
  ManagerForm: TfrmObjectManager; // @addr $A39FE0

implementation

uses XProject, XManager, XRenderer, XCamera, XViewer, OSWScene, frmMaterialLibrary, frmProperties, frmChildEditor, formActorEdit;

{$R *.dfm}

procedure ReleaseObjectManagerForm;
begin
  if Assigned(ManagerForm) then
  begin
    ManagerForm.Free;
    ManagerForm := nil;
  end;
end;

function ObjectManagerForm: TfrmObjectManager;
begin
  if not Assigned(ManagerForm) then ManagerForm := TfrmObjectManager.Create(nil);
  Result := ManagerForm;
end;

procedure TfrmObjectManager.SetPlayers(Value: TXPlayers);
begin
  FPlayers := Value;
  ComboBoxPlayers.Clear;
  ComboBoxPlayers.Enabled := False;
  ComboBoxToPlayer.Clear;
  ComboBoxToPlayer.Enabled := False;
  ListBoxGameObjects.Clear;
  ListBoxGameObjects.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonProperty.Enabled := False;
  ButtonSelect.Enabled := False;
  ButtonClear.Enabled := False;
  ButtonActor.Enabled := False;
  ButtonMaterial.Enabled := False;
  ButtonChildren.Enabled := False;
  ButtonShow.Enabled := False;
  if Assigned(FPlayers) then
  begin
    FPlayers.SetPlayersToStrings(ComboBoxPlayers.Items);
    FPlayers.SetPlayersToStrings(ComboBoxToPlayer.Items);
    ComboBoxPlayers.Enabled := True;
    ComboBoxToPlayer.Enabled := True;
  end;
end;

function TfrmObjectManager.GetSelectedPlayer: TXPlayer;
begin
  Result := FPlayers.GetPlayer(ComboBoxPlayers.ItemIndex);
end;

function TfrmObjectManager.GetSelectedToPlayer: TXPlayer;
begin
  Result := FPlayers.GetPlayer(ComboBoxToPlayer.ItemIndex);
end;

function TfrmObjectManager.GetSelectedFirstGameObject: TXGameObject;
var
  I: Integer;
begin
  Result := nil;
  if (SelectedPlayer <> nil) and (ListBoxGameObjects.SelCount > 0) then
    for I := 0 to ListBoxGameObjects.Count - 1 do
      if ListBoxGameObjects.Selected[I] then
      begin
        Result := SelectedPlayer.GetGameObject(I);
        Break;
      end;
end;

procedure TfrmObjectManager.GetSelectedGameObjects(Objects: TList);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if Assigned(Objects) and (SelectedPlayer <> nil) and (ListBoxGameObjects.SelCount > 0) then
    for I := 0 to ListBoxGameObjects.Count - 1 do
      if ListBoxGameObjects.Selected[I] then
      begin
        Obj := SelectedPlayer.GetGameObject(I);
        if Assigned(Obj) then Objects.Add(Obj);
      end;
end;

procedure TfrmObjectManager.ComboBoxPlayersChange(Sender: TObject);
var
  I: Integer;
begin
  if SelectedPlayer <> nil then
  begin
    ListBoxGameObjects.Clear;
    ListBoxGameObjects.Enabled := True;
    for I := 0 to SelectedPlayer.CountOfGameObject - 1 do
      ListBoxGameObjects.Items.Add(SelectedPlayer.GetGameObject(I).GetCustomName);
  end;
end;

procedure TfrmObjectManager.ButtonSelectClick(Sender: TObject);
var
  I: Integer;
  Objects: TList;
begin
  if SelectedPlayer <> nil then
  begin
    Objects := TList.Create;
    GetSelectedGameObjects(Objects);
    gProject.EditManager.FPickedObjects.ClearPickedObjects;
    for I := 0 to Objects.Count - 1 do
      gProject.EditManager.FPickedObjects.PickObject(TObject(Objects[I]));
    gProject.EditManager.UpdatePicked;
    gProject.Viewer.Invalidate;
    Objects.Free;
  end;
end;

procedure TfrmObjectManager.ButtonPropertyClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := SelectedFirstGameObject;
  if (Obj <> nil) and (Obj.FObjectData <> nil) then
  begin
    FormProperties.ClassProperties := Obj.FObjectData;
    FormProperties.DisableControls;
    FormProperties.ShowModal;
    FormProperties.EnableControls;
    FormProperties.ClassProperties := nil;
    Obj.SetRunProperties(Obj.FObjectData, Obj.FPosition.GetAsAffineVector,
      nil, nil, nil, nil, nil, nil, nil);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonClearClick(Sender: TObject);
begin
  if SelectedPlayer <> nil then
  begin
    SelectedPlayer.DestroyGameObjects;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonActorClick(Sender: TObject);
var
  Obj: TXGameObject;
  I: Integer;
begin
  Obj := SelectedFirstGameObject;
  if (Obj <> nil) and (Obj.GetLODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := Obj.GetLODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
    for I := gProject.SpacePartition.GetCount - 1 to 0 do
      if gProject.SpacePartition.Get(I) is TXGameObject then
        if TXGameObject(gProject.SpacePartition.Get(I)).GetLODActor = Obj.GetLODActor then
          Obj.SetRunProperties(Obj.FObjectData, Obj.FPosition.GetAsAffineVector,
            nil, nil, nil, nil, nil, nil, nil);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonMaterialClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := SelectedFirstGameObject;
  if Obj <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary :=
      gProject.Resources.LODActorLibrary.LibItemsByName[Obj.GetLODActor.LibActorName].MaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
    FormMaterialLibrary.ClassMaterialLibrary := nil;
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonRemoveClick(Sender: TObject);
var
  Objects: TList;
  I: Integer;
begin
  if SelectedPlayer <> nil then
  begin
    Objects := TList.Create;
    GetSelectedGameObjects(Objects);
    for I := Objects.Count - 1 downto 0 do
      SelectedPlayer.DestroyGameObject(TXGameObject(Objects[I]));
    Objects.Free;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonChildrenClick(Sender: TObject);
var
  Obj: TXGameObject;
  Editor: TfrmChildrenEditor;
begin
  Obj := SelectedFirstGameObject;
  // The editor constructs a second instance when a selection exists.
  Editor := TfrmChildrenEditor.Create(nil);
  if (Editor <> nil) and (Obj <> nil) then
  begin
    Editor := TfrmChildrenEditor.Create(nil);
    Editor.SetGameObject(Obj);
    Editor.ShowModal;
    Editor.Destroy;
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ButtonShowClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := SelectedFirstGameObject;
  if Assigned(Obj) then
  begin
    gProject.RenderTree.FCameras.FCamera.SetTargetX(Obj.FPosition.FCoords[0]);
    gProject.RenderTree.FCameras.FCamera.SetTargetY(Obj.FPosition.FCoords[2]);
    gProject.Viewer.Invalidate;
  end;
end;

procedure TfrmObjectManager.ListBoxGameObjectsClick(Sender: TObject);
begin
  if ListBoxGameObjects.SelCount > 0 then
  begin
    ButtonRemove.Enabled := True;
    ButtonProperty.Enabled := True;
    ButtonSelect.Enabled := True;
    ButtonClear.Enabled := True;
    ButtonActor.Enabled := True;
    ButtonMaterial.Enabled := True;
    ButtonChildren.Enabled := True;
    ButtonShow.Enabled := True;
  end
  else
  begin
    ButtonRemove.Enabled := False;
    ButtonProperty.Enabled := False;
    ButtonSelect.Enabled := False;
    ButtonClear.Enabled := False;
    ButtonActor.Enabled := False;
    ButtonMaterial.Enabled := False;
    ButtonChildren.Enabled := False;
    ButtonShow.Enabled := False;
  end;
end;

procedure TfrmObjectManager.ListBoxGameObjectsDblClick(Sender: TObject);
begin
  ButtonShowClick(Sender);
end;

procedure TfrmObjectManager.ButtonMoveToPlayerClick(Sender: TObject);
var
  Objects: TList;
  I: Integer;
begin
  if (SelectedPlayer <> nil) and (SelectedToPlayer <> nil) then
  begin
    Objects := TList.Create;
    GetSelectedGameObjects(Objects);
    for I := Objects.Count - 1 downto 0 do
      SelectedPlayer.MoveGameObject(TXGameObject(Objects[I]), SelectedToPlayer);
    Objects.Free;
    ComboBoxPlayersChange(Sender);
    gProject.Viewer.Invalidate;
  end;
end;

initialization
finalization
  ReleaseObjectManagerForm;
end.
