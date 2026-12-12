unit frmChildEditor;

interface

uses Classes, Controls, Forms, StdCtrls, Buttons, XProject, XGameObject;

type
  TfrmChildrenEditor = class(TForm) // @size $340
  published
    ListBoxChildren: TListBox; // @offset $2F8
    ButtonEditActor: TButton; // @offset $2FC
    ButtonEditProperty: TButton; // @offset $300
    ButtonRemove: TButton; // @offset $304
    ComboBoxRaceName: TComboBox; // @offset $308
    LabelRaceName: TLabel; // @offset $30C
    LabelBaseName: TLabel; // @offset $310
    ComboBoxBaseName: TComboBox; // @offset $314
    ButtonChildrenEditor: TButton; // @offset $318
    ButtonAddGameObject: TButton; // @offset $31C
    ButtonEditMaterial: TButton; // @offset $320
    SpeedButtonCatchChild: TSpeedButton; // @offset $324
    SpeedButtonStateMachine: TSpeedButton; // @offset $328
    ButtonSelect: TButton; // @offset $32C
    ButtonPFXSource: TButton; // @offset $330
    ButtonBehaviours: TButton; // @offset $334
    procedure FormCreate(Sender: TObject); // @addr $6D1BF4
    procedure ListBoxChildrenClick(Sender: TObject); // @addr $6D1C14
    procedure ComboBoxRaceNameChange(Sender: TObject); // @addr $6D1CA8
    procedure ButtonAddGameObjectClick(Sender: TObject); // @addr $6D1DB0
    procedure ButtonChildrenEditorClick(Sender: TObject); // @addr $6D1EA0
    procedure ButtonEditPropertyClick(Sender: TObject); // @addr $6D1EE8
    procedure ButtonEditActorClick(Sender: TObject); // @addr $6D1FBC
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $6D2010
    procedure FormDestroy(Sender: TObject); // @addr $6D224C
    procedure ButtonEditMaterialClick(Sender: TObject); // @addr $6D225C
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6D231C
    procedure SpeedButtonCatchChildClick(Sender: TObject); // @addr $6D2348
    procedure SpeedButtonStateMachineClick(Sender: TObject); // @addr $6D2378
    procedure ButtonSelectClick(Sender: TObject); // @addr $6D23A8
    procedure ButtonPFXSourceClick(Sender: TObject); // @addr $6D240C
    procedure ButtonBehavioursClick(Sender: TObject); // @addr $6D2460
  private
    FGameObject: TXGameObject; // @offset $338
    FChildren: TList; // @offset $33C
    function GetProject: TXProject; // @addr $6D21D0
    function GetSelectedChild: TXGameObject; // @addr $6D21EC
  public
    procedure SetGameObject(Value: TXGameObject); // @addr $6D2018
    property Project: TXProject read GetProject;
    property SelectedChild: TXGameObject read GetSelectedChild;
  end;

implementation

uses XPlayer, XRace, XObjectCollection, XResource, XManager, XViewer, OSWScene,
  frmProperties, frmGameObjectEdit, frmMaterialLibrary, frmBehaviours, formActorEdit, frmPFXSourceEditor, frmSceneObjectInfo;

{$R *.dfm}

procedure TfrmChildrenEditor.FormCreate(Sender: TObject);
begin
  FChildren := TList.Create;
  SetGameObject(nil);
end;

procedure TfrmChildrenEditor.ListBoxChildrenClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    ButtonEditActor.Enabled := True;
    ButtonEditProperty.Enabled := True;
    ButtonRemove.Enabled := True;
    ButtonChildrenEditor.Enabled := True;
    ButtonEditMaterial.Enabled := True;
  end
  else
  begin
    ButtonEditActor.Enabled := False;
    ButtonEditProperty.Enabled := False;
    ButtonRemove.Enabled := False;
    ButtonChildrenEditor.Enabled := False;
    ButtonEditMaterial.Enabled := False;
  end;
end;

procedure TfrmChildrenEditor.ComboBoxRaceNameChange(Sender: TObject);
var
  I: Integer;
begin
  ComboBoxBaseName.Clear;
  if (Project <> nil) and (FGameObject <> nil) and
    (Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex) <> nil) then
    for I := 0 to Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex).FObjectCollection.Count - 1 do
      ComboBoxBaseName.Items.Add(Project.Races.GetRaceByIndex(ComboBoxRaceName.ItemIndex).FObjectCollection.GetObjectItems(I).GetBaseName);
end;

procedure TfrmChildrenEditor.ButtonAddGameObjectClick(Sender: TObject);
var
  Race: TXRace;
  Item: TXObjectItem;
begin
  if (Project <> nil) and (FGameObject <> nil) then
    Race := Project.Races.GetRaceByName(ComboBoxRaceName.Text);
  if Race <> nil then
  begin
    Item := Race.GetObjectItemByBaseName(ComboBoxBaseName.Text);
    if Item <> nil then
    begin
      FGameObject.AddNewGameObject(Item.GetBaseName, Item.GetRaceName, nil, nil, nil, nil, nil, nil, nil);
      SetGameObject(FGameObject);
    end;
  end;
end;

procedure TfrmChildrenEditor.ButtonChildrenEditorClick(Sender: TObject);
var
  Editor: TfrmChildrenEditor;
begin
  if SelectedChild <> nil then
  begin
    Editor := TfrmChildrenEditor.Create(nil);
    Editor.SetGameObject(SelectedChild);
    Editor.ShowModal;
    Editor.Destroy;
  end;
end;

procedure TfrmChildrenEditor.ButtonEditPropertyClick(Sender: TObject);
begin
  if (SelectedChild <> nil) and (SelectedChild.FObjectData <> nil) then
  begin
    FormProperties.ClassProperties := SelectedChild.FObjectData;
    FormProperties.AnimationsLibrary := Project.Resources.FAnimationsLibrary;
    FormProperties.DisableControls;
    FormProperties.ShowModal;
    FormProperties.EnableControls;
    FormProperties.ClassProperties := nil;
    SelectedChild.SetRunProperties(SelectedChild.FObjectData, SelectedChild.FPosition.GetAsAffineVector,
      nil, nil, nil, nil, nil, nil, nil);
  end;
end;

procedure TfrmChildrenEditor.ButtonEditActorClick(Sender: TObject);
begin
  if (SelectedChild <> nil) and (SelectedChild.GetLODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := SelectedChild.GetLODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
  end;
end;

procedure TfrmChildrenEditor.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  SetGameObject(nil);
end;

procedure TfrmChildrenEditor.SetGameObject(Value: TXGameObject);
var
  I: Integer;
begin
  FGameObject := Value;
  FChildren.Clear;
  ListBoxChildren.Clear;
  ButtonEditActor.Enabled := False;
  ButtonEditProperty.Enabled := False;
  ButtonEditMaterial.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonChildrenEditor.Enabled := False;
  ButtonAddGameObject.Enabled := False;
  ComboBoxRaceName.Clear;
  ComboBoxBaseName.Clear;
  if (FGameObject <> nil) and (Project <> nil) then
  begin
    for I := 0 to FGameObject.GetCount - 1 do
      if FGameObject.Get(I) is TXGameObject then
      begin
        ListBoxChildren.Items.Add(FGameObject.Get(I).ToString);
        FChildren.Add(FGameObject.Get(I));
      end;
    for I := 0 to Project.Races.Count - 1 do
      ComboBoxRaceName.Items.Add(Project.Races.GetRaceByIndex(I).FName);
    ButtonAddGameObject.Enabled := True;
  end;
end;

function TfrmChildrenEditor.GetProject: TXProject;
begin
  if FGameObject <> nil then
    Result := TXProject(TXPlayer(FGameObject.FOwnerPlayer).FOwner.Project)
  else
    Result := nil;
end;

function TfrmChildrenEditor.GetSelectedChild: TXGameObject;
begin
  if ListBoxChildren.Enabled and (ListBoxChildren.ItemIndex >= 0) and
    (ListBoxChildren.ItemIndex < FChildren.Count) then
    Result := TXGameObject(FChildren[ListBoxChildren.ItemIndex])
  else
    Result := nil;
end;

procedure TfrmChildrenEditor.FormDestroy(Sender: TObject);
begin
  FChildren.Destroy;
end;

procedure TfrmChildrenEditor.ButtonEditMaterialClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    FormMaterialLibrary.ClassMaterialLibrary :=
      gProject.Resources.LODActorLibrary.LibItemsByName[SelectedChild.GetLODActor.LibActorName].MaterialLibraryInterface;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.ItemIndex := SelectedChild.GetLibMaterial.Index;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.Selected[SelectedChild.GetLibMaterial.Index] := True;
    FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender);
    FormMaterialLibrary.ShowModal;
    FormMaterialLibrary.ClassMaterialLibrary := nil;
  end;
end;

procedure TfrmChildrenEditor.ButtonRemoveClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    SelectedChild.Destroy;
    SetGameObject(FGameObject);
  end;
end;

procedure TfrmChildrenEditor.SpeedButtonCatchChildClick(Sender: TObject);
begin
  if SelectedChild <> nil then TFormSceneObjectInfo.CatchObject(SelectedChild, gProject.Cadencer);
end;

procedure TfrmChildrenEditor.SpeedButtonStateMachineClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    GameObjectEditorForm.GameObject := SelectedChild;
    GameObjectEditorForm.Show;
  end;
end;

procedure TfrmChildrenEditor.ButtonSelectClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    Project.EditManager.FPickedObjects.ClearPickedObjects;
    Project.EditManager.FPickedObjects.PickObject(SelectedChild);
    Project.EditManager.UpdatePicked;
    Project.Viewer.Invalidate;
  end;
end;

procedure TfrmChildrenEditor.ButtonPFXSourceClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    FormPFXSourceEditor.PFXSourceLibrary := Project.Resources.PFXSourceLibrary;
    FormPFXSourceEditor.ObjectEffects := SelectedChild.GetEffects;
    FormPFXSourceEditor.ShowModal;
  end;
end;

procedure TfrmChildrenEditor.ButtonBehavioursClick(Sender: TObject);
begin
  if SelectedChild <> nil then
  begin
    FormBehaviours.Behaviours := SelectedChild.GetBehaviours;
    FormBehaviours.ShowModal;
  end;
end;

end.
