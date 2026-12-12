unit frmCloudsCollection;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, OSWObjects,
  OSWScene, OSWWin32Viewer, XClouds, XMaterialLibraryInterface;

type
  TCloudsCollectionForm = class(TForm) // @size $3DC
  published
    PanelCloudView: TPanel; // @offset $2F8
    ComboBoxMaterials: TComboBox; // @offset $2FC
    LabelMaterials: TLabel; // @offset $300
    ListBoxClouds: TListBox; // @offset $304
    ButtonAddCloud: TButton; // @offset $308
    ButtonRemoveCloud: TButton; // @offset $30C
    EditName: TEdit; // @offset $310
    LabelName: TLabel; // @offset $314
    LabelAlphaDistance: TLabel; // @offset $318
    EditAlphaDistance: TEdit; // @offset $31C
    UpDownAlphaDistance: TUpDown; // @offset $320
    UpDownPriority: TUpDown; // @offset $324
    EditPriority: TEdit; // @offset $328
    LabelPriority: TLabel; // @offset $32C
    LabelBillBoardFactor: TLabel; // @offset $330
    EditBillBoardFactor: TEdit; // @offset $334
    UpDownBillBoardFactor: TUpDown; // @offset $338
    LabelMaxWeather: TLabel; // @offset $33C
    LabelMinWeather: TLabel; // @offset $340
    LabelMaxUpHeight: TLabel; // @offset $344
    LabelMinUpHeight: TLabel; // @offset $348
    EditMaxWeather: TEdit; // @offset $34C
    EditMinWeather: TEdit; // @offset $350
    EditMaxUpHeight: TEdit; // @offset $354
    EditMinUpHeight: TEdit; // @offset $358
    UpDownMaxWeather: TUpDown; // @offset $35C
    UpDownMinWeather: TUpDown; // @offset $360
    UpDownMaxUpHeight: TUpDown; // @offset $364
    UpDownMinUpHeight: TUpDown; // @offset $368
    GroupBox3: TGroupBox; // @offset $36C
    LabelMaxHeight: TLabel; // @offset $370
    LabelMinHeight: TLabel; // @offset $374
    LabelMaxWidth: TLabel; // @offset $378
    LabelMinWidth: TLabel; // @offset $37C
    EditMaxHeight: TEdit; // @offset $380
    EditMinHeight: TEdit; // @offset $384
    EditMaxWidth: TEdit; // @offset $388
    EditMinWidth: TEdit; // @offset $38C
    UpDownMaxHeight: TUpDown; // @offset $390
    UpDownMinHeight: TUpDown; // @offset $394
    UpDownMaxWidth: TUpDown; // @offset $398
    UpDownMinWidth: TUpDown; // @offset $39C
    ComboBoxSeason: TComboBox; // @offset $3A0
    ButtonOpen: TButton; // @offset $3A4
    ButtonSave: TButton; // @offset $3A8
    ButtonSaveAs: TButton; // @offset $3AC
    SaveDialog1: TSaveDialog; // @offset $3B0
    OpenDialog1: TOpenDialog; // @offset $3B4
    procedure ListBoxCloudsClick(Sender: TObject); // @addr $6E9C18
    procedure ButtonAddCloudClick(Sender: TObject); // @addr $6E9C20
    procedure ButtonRemoveCloudClick(Sender: TObject); // @addr $6E9C4C
    procedure EditNameChange(Sender: TObject); // @addr $6E9C98
    procedure ComboBoxMaterialsChange(Sender: TObject); // @addr $6E9D5C
    procedure ComboBoxSeasonChange(Sender: TObject); // @addr $6E9EC4
    procedure EditAlphaDistanceChange(Sender: TObject); // @addr $6E9F24
    procedure EditPriorityChange(Sender: TObject); // @addr $6E9F80
    procedure EditBillBoardFactorChange(Sender: TObject); // @addr $6E9FDC
    procedure EditMaxWeatherChange(Sender: TObject); // @addr $6EA038
    procedure EditMinWeatherChange(Sender: TObject); // @addr $6EA098
    procedure EditMaxUpHeightChange(Sender: TObject); // @addr $6EA0F8
    procedure EditMinUpHeightChange(Sender: TObject); // @addr $6EA154
    procedure EditMaxHeightChange(Sender: TObject); // @addr $6EA1B0
    procedure EditMinHeightChange(Sender: TObject); // @addr $6EA20C
    procedure EditMaxWidthChange(Sender: TObject); // @addr $6EA268
    procedure EditMinWidthChange(Sender: TObject); // @addr $6EA2C4
    procedure ButtonOpenClick(Sender: TObject); // @addr $6EA320
    procedure ButtonSaveClick(Sender: TObject); // @addr $6EA394
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6EA3AC
    procedure PanelCloudViewResize(Sender: TObject); // @addr $6E9890
    procedure FormCreate(Sender: TObject); // @addr $6EA418
  private
    FViewer: TOSWSceneViewer; // @offset $3B8
    FScene: TOSWScene; // @offset $3BC
    FCamera: TOSWCamera; // @offset $3C0
    FPlane: TOSWPlane; // @offset $3C4
    FLastX: Integer; // @offset $3C8
    FLastY: Integer; // @offset $3CC
    FCloudsCollection: TXCloudsCollection; // @offset $3D0
    FMaterialLibraryInterface: TXMaterialLibraryInterface; // @offset $3D4
    FCloudsBlock: TXCloudsBlock; // @offset $3D8
    procedure InitViewer; // @addr $6E964C
    procedure ViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $6E9824
    procedure SetCloudsCollection(Value: TXCloudsCollection); // @addr $6E9900
    procedure SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface); // @addr $6E990C
    procedure SetCloudsBlock(Value: TXCloudsBlock); // @addr $6E9934
    procedure UpdateData; // @addr $6E993C
    procedure UpdateItem; // @addr $6E99F4
  public
    property CloudsCollection: TXCloudsCollection read FCloudsCollection write SetCloudsCollection;
    property MaterialLibraryInterface: TXMaterialLibraryInterface read FMaterialLibraryInterface write SetMaterialLibraryInterface;
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

function CloudsCollectionForm: TCloudsCollectionForm; // @addr $6E98C0
procedure ReleaseCloudsCollectionForm; // @addr $6E98E4

var
  VCloudsCollectionForm: TCloudsCollectionForm; // @addr $A3A080

implementation

uses OSWGeometry, OSWTexture;

{$R *.dfm}

procedure TCloudsCollectionForm.InitViewer;
begin
  if FScene = nil then
  begin
    FScene := TOSWScene.Create(Self);
    FCamera := TOSWCamera(FScene.Objects.AddNewChild(TOSWCamera));
    FCamera.DepthOfView := 200;
    FCamera.Position.X := 0;
    FCamera.Position.Y := 4;
    FCamera.Position.Z := 0;
    FViewer := TOSWSceneViewer.Create(PanelCloudView);
    FViewer.ParentWindow := PanelCloudView.Handle;
    FViewer.RecreateWnd;
    FViewer.Camera := FCamera;
    FViewer.Align := alClient;
    FViewer.OnMouseMove := ViewerMouseMove;
    FViewer.Buffer.Lighting := False;
    FPlane := TOSWPlane(FScene.Objects.AddNewChild(TOSWPlane));
    FPlane.Direction.SetVector(0, 1, 0);
    FPlane.Position.AsVector := PointMake(0, 0, 0);
    FPlane.Height := 1.6;
    FPlane.Width := 1.6;
    FPlane.Material.FaceCulling := fcNoCull;
    FPlane.Material.BlendingMode := bmOpaque;
    FPlane.Material.Texture.Disabled := False;
    FCamera.TargetObject := FPlane;
    FCamera.MoveAroundTarget(0, 0);
  end;
end;

procedure TCloudsCollectionForm.ViewerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if Shift = [ssLeft] then FCamera.MoveAroundTarget(FLastY - Y, FLastX - X);
  FLastX := X;
  FLastY := Y;
end;

procedure TCloudsCollectionForm.PanelCloudViewResize(Sender: TObject);
begin
  FViewer.Width := PanelCloudView.Width;
  FViewer.Height := PanelCloudView.Height;
end;

function CloudsCollectionForm: TCloudsCollectionForm;
begin
  if VCloudsCollectionForm = nil then VCloudsCollectionForm := TCloudsCollectionForm.Create(nil);
  Result := VCloudsCollectionForm;
end;

procedure ReleaseCloudsCollectionForm;
begin
  if VCloudsCollectionForm <> nil then
  begin
    VCloudsCollectionForm.Free;
    VCloudsCollectionForm := nil;
  end;
end;

procedure TCloudsCollectionForm.SetCloudsCollection(Value: TXCloudsCollection);
begin
  FCloudsCollection := Value;
  UpdateData;
end;

procedure TCloudsCollectionForm.SetMaterialLibraryInterface(Value: TXMaterialLibraryInterface);
begin
  FMaterialLibraryInterface := Value;
  FPlane.Material.MaterialLibrary := MaterialLibraryInterface.MaterialLibrary;
  UpdateData;
end;

procedure TCloudsCollectionForm.SetCloudsBlock(Value: TXCloudsBlock);
begin
  FCloudsBlock := Value;
end;

procedure TCloudsCollectionForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(CloudsCollection) then
  begin
    ListBoxClouds.Clear;
    for I := 0 to CloudsCollection.Count - 1 do
      ListBoxClouds.Items.Add(CloudsCollection.GetCloudItem(I).Name);
  end;
  if Assigned(MaterialLibraryInterface) then
  begin
    ComboBoxMaterials.Clear;
    for I := 0 to MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
      ComboBoxMaterials.Items.Add(MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Name);
  end;
end;

procedure TCloudsCollectionForm.UpdateItem;
var
  Item: TXCloudItem;
begin
  Item := nil;
  if Assigned(CloudsCollection) then Item := CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex);
  if Assigned(Item) then
  begin
    EditName.Text := Item.Name;
    with ComboBoxMaterials do ItemIndex := Items.IndexOf(Item.LibMaterialName);
    if Assigned(CloudsBlock) then
    begin
      if ComboBoxMaterials.ItemIndex >= 0 then
      begin
        if Item.LibMaterialName <> '' then
          FPlane.Material := CloudsBlock.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(ComboBoxMaterials.ItemIndex).Material
        else
          FPlane.Material.Texture.Disabled := True;
      end
      else
        FPlane.Material.Texture.Disabled := True;
    end
    else
      FPlane.Material.Texture.Disabled := True;
    ComboBoxSeason.ItemIndex := Item.Season;
    UpDownAlphaDistance.Position := OSWGeometry.Round(Item.AlphaLerpDistance);
    UpDownPriority.Position := OSWGeometry.Round(Item.Priority);
    UpDownBillBoardFactor.Position := OSWGeometry.Round(Item.BillBoardFactor);
    UpDownMaxWeather.Position := OSWGeometry.Round(Item.MaxWeather);
    UpDownMinWeather.Position := OSWGeometry.Round(Item.MinWeather);
    UpDownMaxUpHeight.Position := OSWGeometry.Round(Item.MaxUpHeight);
    UpDownMinUpHeight.Position := OSWGeometry.Round(Item.MinUpHeight);
    UpDownMaxHeight.Position := OSWGeometry.Round(Item.MaxHeight);
    UpDownMinHeight.Position := OSWGeometry.Round(Item.MinHeight);
    UpDownMaxWidth.Position := OSWGeometry.Round(Item.MaxWidth);
    UpDownMinWidth.Position := OSWGeometry.Round(Item.MinWidth);
  end;
end;

procedure TCloudsCollectionForm.ListBoxCloudsClick(Sender: TObject);
begin
  UpdateItem;
end;

procedure TCloudsCollectionForm.ButtonAddCloudClick(Sender: TObject);
begin
  if Assigned(CloudsCollection) then
  begin
    CloudsCollection.AddCloudItem.PrepareData;
    UpdateData;
    UpdateItem;
  end;
end;

procedure TCloudsCollectionForm.ButtonRemoveCloudClick(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.Delete(ListBoxClouds.ItemIndex);
    UpdateData;
    UpdateItem;
  end;
end;

procedure TCloudsCollectionForm.EditNameChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).Name := EditName.Text;
    ListBoxClouds.Items[ListBoxClouds.ItemIndex] := EditName.Text;
  end;
end;

procedure TCloudsCollectionForm.ComboBoxMaterialsChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).LibMaterialName := ComboBoxMaterials.Items[ComboBoxMaterials.ItemIndex];
    if Assigned(CloudsBlock) then
    begin
      if ComboBoxMaterials.ItemIndex >= 0 then
      begin
        if CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).LibMaterialName <> '' then
          FPlane.Material := CloudsBlock.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(ComboBoxMaterials.ItemIndex).Material
        else
          FPlane.Material.Texture.Disabled := True;
      end
      else
        FPlane.Material.Texture.Disabled := True;
    end
    else
      FPlane.Material.Texture.Disabled := True;
  end;
end;

procedure TCloudsCollectionForm.ComboBoxSeasonChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).Season := ComboBoxSeason.ItemIndex;
    if Assigned(CloudsBlock) then CloudsBlock.UpdateCloudIndices;
  end;
end;

procedure TCloudsCollectionForm.EditAlphaDistanceChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).AlphaLerpDistance := UpDownAlphaDistance.Position;
end;

procedure TCloudsCollectionForm.EditPriorityChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).Priority := UpDownPriority.Position;
end;

procedure TCloudsCollectionForm.EditBillBoardFactorChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).BillBoardFactor := UpDownBillBoardFactor.Position;
end;

procedure TCloudsCollectionForm.EditMaxWeatherChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MaxWeather := UpDownMaxWeather.Position;
    if Assigned(CloudsBlock) then CloudsBlock.UpdateCloudIndices;
  end;
end;

procedure TCloudsCollectionForm.EditMinWeatherChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
  begin
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MinWeather := UpDownMinWeather.Position;
    if Assigned(CloudsBlock) then CloudsBlock.UpdateCloudIndices;
  end;
end;

procedure TCloudsCollectionForm.EditMaxUpHeightChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MaxUpHeight := UpDownMaxUpHeight.Position;
end;

procedure TCloudsCollectionForm.EditMinUpHeightChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MinUpHeight := UpDownMinUpHeight.Position;
end;

procedure TCloudsCollectionForm.EditMaxHeightChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MaxHeight := UpDownMaxHeight.Position;
end;

procedure TCloudsCollectionForm.EditMinHeightChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MinHeight := UpDownMinHeight.Position;
end;

procedure TCloudsCollectionForm.EditMaxWidthChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MaxWidth := UpDownMaxWidth.Position;
end;

procedure TCloudsCollectionForm.EditMinWidthChange(Sender: TObject);
begin
  if Assigned(CloudsCollection) and (ListBoxClouds.ItemIndex >= 0) then
    CloudsCollection.GetCloudItem(ListBoxClouds.ItemIndex).MinWidth := UpDownMinWidth.Position;
end;

procedure TCloudsCollectionForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(CloudsCollection) and OpenDialog1.Execute then
  begin
    CloudsCollection.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TCloudsCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(CloudsCollection) then CloudsCollection.SaveToFile(CloudsCollection.FileName);
end;

procedure TCloudsCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(CloudsCollection) and SaveDialog1.Execute then CloudsCollection.SaveToFile(SaveDialog1.FileName);
end;

procedure TCloudsCollectionForm.FormCreate(Sender: TObject);
begin
  InitViewer;
  UpdateData;
end;

initialization
finalization
  ReleaseCloudsCollectionForm;

end.
