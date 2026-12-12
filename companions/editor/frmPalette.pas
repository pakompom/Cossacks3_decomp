unit frmPalette;

interface

uses Classes, Forms, Controls, Buttons, CheckLst, Menus, Dialogs, ExtCtrls,
  StdCtrls, Spin, ComCtrls, XObjectCollection, XPlayer, FRColorEditor;

type
  TPaletteForm = class(TForm) // @size $4CC
  published
    CameraPopupMenu: TPopupMenu; // @offset $2F8
    EditCameraProperties: TMenuItem; // @offset $2FC
    ViewCamera: TMenuItem; // @offset $300
    N1: TMenuItem; // @offset $304
    RenameCamera: TMenuItem; // @offset $308
    DuplicateCamera: TMenuItem; // @offset $30C
    DeleteCamera: TMenuItem; // @offset $310
    N2: TMenuItem; // @offset $314
    SortbyName: TMenuItem; // @offset $318
    CameraPanelDock: TPanel; // @offset $31C
    TerrainPanelDock: TPanel; // @offset $320
    GameObjectPanelDock: TPanel; // @offset $324
    CollisionPanelDock: TPanel; // @offset $328
    DecalPanelDock: TPanel; // @offset $32C
    ConstructorPanelDock: TPanel; // @offset $330
    SelectionPanelDock: TPanel; // @offset $334
    PanelTopControls: TPanel; // @offset $338
    SelectionBrushButton: TSpeedButton; // @offset $33C
    PaletteComboBox: TComboBox; // @offset $340
    PanelSelection: TPanel; // @offset $344
    PanelDecal: TPanel; // @offset $348
    TreeViewDecals: TTreeView; // @offset $34C
    PanelCollision: TPanel; // @offset $350
    TreeViewCollision: TTreeView; // @offset $354
    LabelCollisionRadius: TLabel; // @offset $358
    TrackBarCollisionRadius: TTrackBar; // @offset $35C
    LabelCollisionTag: TLabel; // @offset $360
    EditCollisionTag: TEdit; // @offset $364
    UpDownCollisionTag: TUpDown; // @offset $368
    CheckBoxCollisionRound: TCheckBox; // @offset $36C
    PanelGameObject: TPanel; // @offset $370
    PlayersBox: TComboBox; // @offset $374
    BrushSizeLabel: TLabel; // @offset $378
    TreeViewGameObject: TTreeView; // @offset $37C
    PanelCamera: TPanel; // @offset $380
    CameraListBox: TListBox; // @offset $384
    CameraLabel: TLabel; // @offset $388
    LabelSmoothingTime: TLabel; // @offset $38C
    EditSmoothingTime: TEdit; // @offset $390
    CheckBoxSmoothingChange: TCheckBox; // @offset $394
    SetCameraToCurViewButton: TButton; // @offset $398
    ViewSelectedCameraButton: TButton; // @offset $39C
    CreateCameraButton: TButton; // @offset $3A0
    PanelTerrain: TPanel; // @offset $3A4
    GroupBoxHeight: TGroupBox; // @offset $3A8
    LabelRaisingLoweringfactor: TLabel; // @offset $3AC
    LabelBrushSize: TLabel; // @offset $3B0
    TrackBarTerrainRaisingFactor: TTrackBar; // @offset $3B4
    TrackBarBrushSize: TTrackBar; // @offset $3B8
    CheckBoxRounding: TCheckBox; // @offset $3BC
    LabelTerrainsGallery: TLabel; // @offset $3C0
    TreeViewTerrain: TTreeView; // @offset $3C4
    PanelConstructor: TPanel; // @offset $3C8
    LabelPlayerName: TLabel; // @offset $3CC
    ComboBoxPlayerName: TComboBox; // @offset $3D0
    LabelRaceName: TLabel; // @offset $3D4
    ComboBoxRaceName: TComboBox; // @offset $3D8
    ButtonNewCastle: TButton; // @offset $3DC
    ButtonEditObjects: TButton; // @offset $3E0
    ButtonDeleteObject: TButton; // @offset $3E4
    ButtonAddWall: TButton; // @offset $3E8
    ComboBoxCastleType: TComboBox; // @offset $3EC
    ComboBoxDefaultTowerType: TComboBox; // @offset $3F0
    ComboBoxDefaultWallType: TComboBox; // @offset $3F4
    ComboBoxDefaultGatesType: TComboBox; // @offset $3F8
    LabelDefaultGatesType: TLabel; // @offset $3FC
    LabelDefaultWallType: TLabel; // @offset $400
    LabelDefaultTowerType: TLabel; // @offset $404
    LabelCastleType: TLabel; // @offset $408
    RadioGroupConstructorMode: TRadioGroup; // @offset $40C
    CheckBoxAddWalls: TCheckBox; // @offset $410
    CheckBoxModifyPosition: TCheckBox; // @offset $414
    LabelWallAngle: TLabel; // @offset $418
    EditRelativeWallAngle: TEdit; // @offset $41C
    EditRelativeObjectAngle: TEdit; // @offset $420
    LabelObjectAngle: TLabel; // @offset $424
    CheckListBoxSelectedGameObjects: TCheckListBox; // @offset $428
    SpeedButtonSelectAll: TSpeedButton; // @offset $42C
    SpeedButtonDeselectAll: TSpeedButton; // @offset $430
    SpeedButtonInverSelection: TSpeedButton; // @offset $434
    SpeedButtonSelectRefresh: TSpeedButton; // @offset $438
    CheckBoxSelectDecals: TCheckBox; // @offset $43C
    LabelSelectPlayers: TLabel; // @offset $440
    CheckListBoxSelectPlayers: TCheckListBox; // @offset $444
    CheckBoxSelectionAutoRefresh: TCheckBox; // @offset $448
    LabelCreateAreaSize: TLabel; // @offset $44C
    ButtonExport: TButton; // @offset $450
    ButtonImport: TButton; // @offset $454
    OpenDialog: TOpenDialog; // @offset $458
    SaveDialog: TSaveDialog; // @offset $45C
    BrushSizeGameObject: TSpinEdit; // @offset $460
    AreaGameObjectSize: TSpinEdit; // @offset $464
    N3: TMenuItem; // @offset $468
    PopUpMenuItemExportCameras: TMenuItem; // @offset $46C
    PopUpMenuItemImportCameras: TMenuItem; // @offset $470
    PopUpMenuItemAddImportCameras: TMenuItem; // @offset $474
    PanelPatternsDock: TPanel; // @offset $478
    TreeViewPatterns: TTreeView; // @offset $47C
    ButtonCreatePattern: TButton; // @offset $480
    ButtonDeletePattern: TButton; // @offset $484
    ButtonSavePatterns: TButton; // @offset $488
    TrackBarPatternMaskRadius: TTrackBar; // @offset $48C
    LabelMaskSize: TLabel; // @offset $490
    CheckBoxPatternMaskRound: TCheckBox; // @offset $494
    ButtonDestroyStructures: TButton; // @offset $498
    CheckBoxPatternGroup: TCheckBox; // @offset $49C
    CheckBoxColorSmooth: TCheckBox; // @offset $4A0
    RadioButtonColorNone: TRadioButton; // @offset $4A4
    RadioButtonColorReplace: TRadioButton; // @offset $4A8
    RadioButtonColorAdd: TRadioButton; // @offset $4AC
    RadioButtonColorMul: TRadioButton; // @offset $4B0
    RadioButtonColorMix: TRadioButton; // @offset $4B4
    RadioButtonColorClear: TRadioButton; // @offset $4B8
    BrushesComboBox: TComboBox; // @offset $4BC
    BrushesAddSpeedButton: TSpeedButton; // @offset $4C0
    BrushesDelSpeedButton: TSpeedButton; // @offset $4C4
    procedure FormResize(Sender: TObject); // @addr $707FF8
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $707FFC
    procedure CreateCameraButtonClick(Sender: TObject); // @addr $70801C
    procedure CameraListBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $708114
    procedure DeleteCameraClick(Sender: TObject); // @addr $708238
    procedure DuplicateCameraClick(Sender: TObject); // @addr $708350
    procedure ViewCameraClick(Sender: TObject); // @addr $708504
    procedure SortbyNameClick(Sender: TObject); // @addr $7085E8
    procedure ViewSelectedCameraButtonClick(Sender: TObject); // @addr $708618
    procedure EditCameraPropertiesClick(Sender: TObject); // @addr $708620
    procedure RenameCameraClick(Sender: TObject); // @addr $70868C
    procedure SetCameraToCurViewButtonClick(Sender: TObject); // @addr $708694
    procedure PaletteComboBoxClick(Sender: TObject); // @addr $70892C
    procedure TreeViewTerrainChange(Sender: TObject; Node: TTreeNode); // @addr $708CCC
    procedure TrackBarTerrainRaisingFactorChange(Sender: TObject); // @addr $709920
    procedure TrackBarBrushSizeChange(Sender: TObject); // @addr $709950
    procedure CheckBoxRoundingClick(Sender: TObject); // @addr $70998C
    procedure FormCreate(Sender: TObject); // @addr $70A164
    procedure CameraListBoxDblClick(Sender: TObject); // @addr $7081CC
    procedure PlayersBoxChange(Sender: TObject); // @addr $70A240
    procedure TreeViewGameObjectChange(Sender: TObject; Node: TTreeNode); // @addr $70A418
    procedure SelectionBrushButtonClick(Sender: TObject); // @addr $70A720
    procedure TreeViewCollisionChange(Sender: TObject; Node: TTreeNode); // @addr $70A814
    procedure EditCollisionTagChange(Sender: TObject); // @addr $70A970
    procedure TrackBarCollisionRadiusChange(Sender: TObject); // @addr $70A9D0
    procedure CheckBoxCollisionRoundClick(Sender: TObject); // @addr $70AA30
    procedure TreeViewCollisionClick(Sender: TObject); // @addr $70AA90
    procedure TreeViewDecalsChange(Sender: TObject; Node: TTreeNode); // @addr $70BC24
    procedure CheckBoxSmoothingChangeClick(Sender: TObject); // @addr $70884C
    procedure EditSmoothingTimeChange(Sender: TObject); // @addr $708898
    procedure ButtonEditObjectsClick(Sender: TObject); // @addr $70AAA4
    procedure ButtonNewCastleClick(Sender: TObject); // @addr $70AB80
    procedure ButtonAddWallClick(Sender: TObject); // @addr $70AEE0
    procedure ComboBoxCastleTypeChange(Sender: TObject); // @addr $70AF14
    procedure ComboBoxDefaultTowerTypeChange(Sender: TObject); // @addr $70B1A4
    procedure ComboBoxDefaultWallTypeChange(Sender: TObject); // @addr $70B208
    procedure ComboBoxDefaultGatesTypeChange(Sender: TObject); // @addr $70B26C
    procedure RadioGroupConstructorModeClick(Sender: TObject); // @addr $70B2D0
    procedure CheckBoxAddWallsClick(Sender: TObject); // @addr $70B30C
    procedure EditRelativeObjectAngleChange(Sender: TObject); // @addr $70B330
    procedure EditRelativeWallAngleChange(Sender: TObject); // @addr $70B3C4
    procedure ButtonDeleteObjectClick(Sender: TObject); // @addr $70B458
    procedure CheckBoxModifyPositionClick(Sender: TObject); // @addr $70B598
    procedure ComboBoxPlayerNameChange(Sender: TObject); // @addr $70B5BC
    procedure ComboBoxRaceNameChange(Sender: TObject); // @addr $70B7F8
    procedure CheckListBoxSelectPlayersClickCheck(Sender: TObject); // @addr $70BEBC
    procedure CheckListBoxSelectedGameObjectsClickCheck(Sender: TObject); // @addr $70BF60
    procedure CheckListBoxSelectedGameObjectsDblClick(Sender: TObject); // @addr $70C074
    procedure SpeedButtonSelectRefreshClick(Sender: TObject); // @addr $70C188
    procedure PanelStartDock(Sender: TObject; var DragObject: TDragDockObject); // @addr $70C480
    procedure FormDockDrop(Sender: TObject; Source: TDragDockObject; X, Y: Integer); // @addr $70C49C
    procedure SpeedButtonSelectAllClick(Sender: TObject); // @addr $70C4CC
    procedure SpeedButtonDeselectAllClick(Sender: TObject); // @addr $70C564
    procedure SpeedButtonInverSelectionClick(Sender: TObject); // @addr $70C5FC
    procedure ButtonExportClick(Sender: TObject); // @addr $70C6A4
    procedure ButtonImportClick(Sender: TObject); // @addr $70C770
    procedure BrushSizeGameObjectChange(Sender: TObject); // @addr $70C83C
    procedure AreaGameObjectSizeChange(Sender: TObject); // @addr $70C86C
    procedure CheckListBoxSelectedGameObjectsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $70C8A4
    procedure PopUpMenuItemExportCamerasClick(Sender: TObject); // @addr $70CA50
    procedure PopUpMenuItemImportCamerasClick(Sender: TObject); // @addr $70CAFC
    procedure PopUpMenuItemAddImportCamerasClick(Sender: TObject); // @addr $70CBB4
    procedure ButtonCreatePatternClick(Sender: TObject); // @addr $70CC6C
    procedure ButtonDeletePatternClick(Sender: TObject); // @addr $70CDAC
    procedure ButtonSavePatternsClick(Sender: TObject); // @addr $70CEB0
    procedure TreeViewPatternsDblClick(Sender: TObject); // @addr $70CED4
    procedure TrackBarPatternMaskRadiusChange(Sender: TObject); // @addr $70CF18
    procedure CheckBoxPatternMaskRoundClick(Sender: TObject); // @addr $70CF7C
    procedure TreeViewPatternsClick(Sender: TObject); // @addr $70CFE0
    procedure ButtonDestroyStructuresClick(Sender: TObject); // @addr $70D278
    procedure CheckBoxPatternGroupClick(Sender: TObject); // @addr $70D29C
    procedure CheckBoxColorSmoothClick(Sender: TObject); // @addr $70D300
    procedure RadioButtonColorClick(Sender: TObject); // @addr $70D328
    procedure ColorEditorValueChange(Sender: TObject); // @addr $70D438
    procedure SyncEditManager; // @addr $70D4D4
    procedure BrushesComboBoxUpdate; // @addr $70DD64
    procedure BrushesComboBoxIndex(Index: Integer); // @addr $70DE1C
    procedure BrushesAddSpeedButtonClick(Sender: TObject); // @addr $70DE54
    procedure BrushesDelSpeedButtonClick(Sender: TObject); // @addr $70E05C
    procedure BrushesComboBoxClick(Sender: TObject); // @addr $70E0DC
  public
    ColorEditor: TRColorEditor; // @offset $4C8
    procedure CamerasNumberCheck; // @addr $707D00
    procedure LoadCastleTypes; // @addr $707D50
    procedure RefreshConstructorPanel; // @addr $707E7C
    procedure PanelsCheck(Index: Integer); // @addr $707EF8
    procedure PrepareList; // @addr $708704
    procedure BuildGameObjectPalette(Sender: TObject); // @addr $708948
    procedure BuildDecalsPalette(Sender: TObject); // @addr $7089C0
    procedure ResetDefaults; // @addr $708A74
    procedure CorrectMainFormMenu(Sender: TObject); // @addr $70988C
    procedure BuildTerrainsGallery(Sender: TObject); // @addr $7099D8
    procedure BuildConstructorPalette(Sender: TObject); // @addr $709EC0
    function GetGameObjectItem: TXObjectItem; // @addr $70A5F4
    function GetGameObjectBaseName: AnsiString; // @addr $70A658
    function GetGameObjectPlayerName: AnsiString; // @addr $70A6A0
    function GetGameObjectPlayer: TXPlayer; // @addr $70A6B8
    procedure BuildSelectionPalette(Sender: TObject); // @addr $70BC9C
    procedure BuildPatternPalette(Sender: TObject); // @addr $70BD58
  end;

procedure ReleasePaletteForm; // @addr $707CB4
function FormPaletteForm: TPaletteForm; // @addr $707CD0

var
  PaletteForm: TPaletteForm; // @addr $A3A12C
  CameraX: Integer; // @addr $A3A130
  CameraY: Integer; // @addr $A3A134

implementation

uses SysUtils, Graphics, OSWApplicationFileIO, OSWGeometry, XProject, XManager,
  XCamera, XDecal, XBrush, XTerrainData, XTypes, XWallConstructor, XCastleCollection,
  XGameObject, XPattern, XMisc, frmPattern, frmCameraInfoEdit, frmEditObject, frmTools, WinMain;

{$R *.dfm}

resourcestring
  SDeleteCamera = 'Failed to delete camera';
  SDuplicateCamera = 'Duplicate camera indentifier';

var
  CurrentNode: TTreeNode; // @addr $A3A13C

{ @routine $707CB4 ReleasePaletteForm }
procedure ReleasePaletteForm;
begin
  if PaletteForm <> nil then
  begin
    PaletteForm.Free;
    PaletteForm := nil;
  end;
end;
{ @end $707CB4 }

{ @routine $707CD0 FormPaletteForm }
function FormPaletteForm: TPaletteForm;
begin
  if PaletteForm = nil then
  begin
    PaletteForm := TPaletteForm.Create(nil);
    PaletteForm.FormStyle := fsStayOnTop;
  end;
  Result := PaletteForm;
end;
{ @end $707CD0 }

{ @routine $707D00 TPaletteForm_CamerasNumberCheck }
procedure TPaletteForm.CamerasNumberCheck;
begin
  if CameraListBox.Items.Count > 0 then
  begin
    ViewSelectedCameraButton.Enabled := True;
    SetCameraToCurViewButton.Enabled := True;
  end
  else
  begin
    ViewSelectedCameraButton.Enabled := False;
    SetCameraToCurViewButton.Enabled := False;
  end;
end;
{ @end $707D00 }

{ @routine $707D50 TPaletteForm_LoadCastleTypes }
procedure TPaletteForm.LoadCastleTypes;
var
  I: Integer;
begin
  if (ComboBoxCastleType.Items.Count > 0) and (ComboBoxDefaultTowerType.Items.Count > 0) then Exit;
  if ComboBoxCastleType.Items.Count = 0 then
    with gProject.WallConstructor.CastleTypes do
      for I := 0 to Count - 1 do
        if GetCastle(I).RaceName = ComboBoxRaceName.Items[ComboBoxRaceName.ItemIndex] then
          ComboBoxCastleType.Items.Add(GetCastle(I).Name);
  ComboBoxCastleType.ItemIndex := 0;
  ComboBoxCastleTypeChange(nil);
end;
{ @end $707D50 }

{ @routine $707E7C TPaletteForm_RefreshConstructorPanel }
procedure TPaletteForm.RefreshConstructorPanel;
begin
  if gProject.WallConstructor = nil then
  begin
    gProject.WallConstructor := TXWallConstructor.Create;
    gProject.WallConstructor.Project := gProject;
    gProject.WallConstructor.Players := gProject.Players;
  end;
  gProject.EditManager.SetEditBrushType(mbtConstructor);
  SelectionBrushButton.Down := False;
  LoadCastleTypes;
end;
{ @end $707E7C }

{ @routine $707EF8 TPaletteForm_PanelsCheck }
procedure TPaletteForm.PanelsCheck(Index: Integer);
var
  Panel: TPanel;
begin
  Panel := nil;
  case Index of
    0: Panel := TerrainPanelDock;
    1:
      begin
        Panel := GameObjectPanelDock;
        BuildGameObjectPalette(Self);
      end;
    2:
      begin
        Panel := CameraPanelDock;
        CameraInfoEditForm.ButtonCancelClick(Self);
        PrepareList;
      end;
    3: Panel := CollisionPanelDock;
    4:
      begin
        Panel := DecalPanelDock;
        BuildDecalsPalette(Self);
      end;
    5:
      begin
        Panel := ConstructorPanelDock;
        RefreshConstructorPanel;
        ResetDefaults;
      end;
    6:
      begin
        Panel := SelectionPanelDock;
        BuildSelectionPalette(Self);
      end;
    7:
      begin
        Panel := PanelPatternsDock;
        BuildPatternPalette(Self);
      end;
  end;
  if Panel <> nil then
  begin
    if Panel.HostDockSite = Self then Show;
    TXFrmTools.SetValue(PaletteComboBox, Index);
    Panel.Visible := True;
    Panel.BringToFront;
    FormStyle := fsStayOnTop;
  end;
end;
{ @end $707EF8 }

{ @routine $707FF8 TPaletteForm_FormResize }
procedure TPaletteForm.FormResize(Sender: TObject);
begin

end;
{ @end $707FF8 }

{ @routine $707FFC TPaletteForm_FormClose }
procedure TPaletteForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Application.MainForm <> nil then Application.MainForm.SetFocus;
end;
{ @end $707FFC }

{ @routine $70801C TPaletteForm_CreateCameraButtonClick }
procedure TPaletteForm.CreateCameraButtonClick(Sender: TObject);
var
  CameraName: AnsiString;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    CameraName := 'Camera' + IntToStr(gProject.RenderTree.CameraList.Count);
    gProject.RenderTree.CameraList.AddCamera(CameraName);
    CameraListBox.AddItem(CameraName, nil);
    CamerasNumberCheck;
  end;
end;
{ @end $70801C }

{ @routine $708114 TPaletteForm_CameraListBoxMouseDown }
procedure TPaletteForm.CameraListBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  CameraX := X;
  CameraY := Y;
  if (Shift = [ssRight]) and (Y < CameraListBox.Items.Count * CameraListBox.ItemHeight) then
  begin
    CameraListBox.ItemIndex := Y div CameraListBox.ItemHeight;
    CameraListBox.PopupMenu.Popup(FormPaletteForm.Left + CameraListBox.Left + X + 20,
      FormPaletteForm.Top + CameraListBox.Top + Y + 20);
  end;
end;
{ @end $708114 }

{ @routine $7081CC TPaletteForm_CameraListBoxDblClick }
procedure TPaletteForm.CameraListBoxDblClick(Sender: TObject);
begin
  if CameraListBox.Items.Count * CameraListBox.ItemHeight > CameraY then
  begin
    with CameraListBox do ItemIndex := CameraY div ItemHeight;
    ViewCameraClick(Self);
    EditCameraPropertiesClick(Sender);
  end;
end;
{ @end $7081CC }

{ @routine $708238 TPaletteForm_DeleteCameraClick }
procedure TPaletteForm.DeleteCameraClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    if gProject.RenderTree.CameraList.RemoveCamera(CameraListBox.Items[CameraListBox.ItemIndex]) then
      CameraListBox.Items.Delete(CameraListBox.ItemIndex)
    else ShowMessage(SDeleteCamera);
    CamerasNumberCheck;
  end;
end;
{ @end $708238 }

{ @routine $708350 TPaletteForm_DuplicateCameraClick }
procedure TPaletteForm.DuplicateCameraClick(Sender: TObject);
var
  CameraName: TCamString;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    with CameraListBox do CameraName := Items[ItemIndex] + ' copy';
    with gProject.RenderTree.CameraList do
      if AddCamera(CameraName) > -1 then
      begin
        FormPaletteForm.CameraListBox.AddItem(CameraName, nil);
        WriteToCamera(CameraName, GetCamera(CameraListBox.Items[CameraListBox.ItemIndex]));
      end
      else ShowMessage(SDuplicateCamera);
  end;
end;
{ @end $708350 }

{ @routine $708504 TPaletteForm_ViewCameraClick }
procedure TPaletteForm.ViewCameraClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) and
     (CameraListBox.ItemIndex > -1) then
  begin
    gProject.RenderTree.CameraList.SetCurrentCamera(CameraListBox.Items[CameraListBox.ItemIndex]);
    gProject.Viewer.Invalidate;
  end;
end;
{ @end $708504 }

{ @routine $7085E8 TPaletteForm_SortbyNameClick }
procedure TPaletteForm.SortbyNameClick(Sender: TObject);
begin
  CameraListBox.Sorted := True;
  CameraListBox.Update;
  CameraListBox.Sorted := False;
end;
{ @end $7085E8 }

{ @routine $708618 TPaletteForm_ViewSelectedCameraButtonClick }
procedure TPaletteForm.ViewSelectedCameraButtonClick(Sender: TObject);
begin
  ViewCameraClick(Self);
end;
{ @end $708618 }

{ @routine $708620 TPaletteForm_EditCameraPropertiesClick }
procedure TPaletteForm.EditCameraPropertiesClick(Sender: TObject);
begin
  if (CameraListBox.ItemIndex >= 0) and (gProject.RenderTree.CameraList <> nil) then
  begin
    CameraInfoEditForm.SetPCameraInfo(gProject.RenderTree.CameraList.Items[CameraListBox.ItemIndex]);
    CameraInfoEditForm.Show;
  end;
end;
{ @end $708620 }

{ @routine $70868C TPaletteForm_RenameCameraClick }
procedure TPaletteForm.RenameCameraClick(Sender: TObject);
begin
  EditCameraPropertiesClick(Self);
end;
{ @end $70868C }

{ @routine $708694 TPaletteForm_SetCameraToCurViewButtonClick }
procedure TPaletteForm.SetCameraToCurViewButtonClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    with gProject.RenderTree.CameraList do
      if CameraListBox.ItemIndex > -1 then
        FCamera.SetPropertiesToInfo(Items[CameraListBox.ItemIndex]);
end;
{ @end $708694 }

{ @routine $708704 TPaletteForm_PrepareList }
procedure TPaletteForm.PrepareList;
var
  I: Integer;
  Info: PXCameraInfo;
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
  begin
    CameraListBox.Clear;
    for I := 0 to gProject.RenderTree.CameraList.Count - 1 do
    begin
      Info := gProject.RenderTree.CameraList.Items[I];
      CameraListBox.AddItem(Info^.Name, nil);
    end;
    CamerasNumberCheck;
    CheckBoxSmoothingChange.Checked := gProject.RenderTree.CameraList.SmoothingChange;
    EditSmoothingTime.Text := FloatToStr(gProject.RenderTree.CameraList.SmoothingTime);
  end;
  BuildConstructorPalette(Self);
end;
{ @end $708704 }

{ @routine $70884C TPaletteForm_CheckBoxSmoothingChangeClick }
procedure TPaletteForm.CheckBoxSmoothingChangeClick(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    gProject.RenderTree.CameraList.SmoothingChange := CheckBoxSmoothingChange.Checked;
end;
{ @end $70884C }

{ @routine $708898 TPaletteForm_EditSmoothingTimeChange }
procedure TPaletteForm.EditSmoothingTimeChange(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.RenderTree.CameraList <> nil) then
    gProject.RenderTree.CameraList.SmoothingTime := StrToFloatDef(EditSmoothingTime.Text, 3);
end;
{ @end $708898 }

{ @routine $70892C TPaletteForm_PaletteComboBoxClick }
procedure TPaletteForm.PaletteComboBoxClick(Sender: TObject);
begin
  PanelsCheck(PaletteComboBox.ItemIndex);
end;
{ @end $70892C }

{ @routine $708948 TPaletteForm_BuildGameObjectPalette }
procedure TPaletteForm.BuildGameObjectPalette(Sender: TObject);
begin
  if (gProject <> nil) and (gProject.Players <> nil) then
  begin
    PlayersBox.Items.BeginUpdate;
    gProject.Players.SetPlayersToStrings(PlayersBox.Items);
    PlayersBox.Items.EndUpdate;
    PlayersBox.ItemIndex := 0;
    PlayersBoxChange(Sender);
  end;
end;
{ @end $708948 }

{ @routine $7089C0 TPaletteForm_BuildDecalsPalette }
procedure TPaletteForm.BuildDecalsPalette(Sender: TObject);
var
  Root: TTreeNode;
  I: Integer;
begin
  if (gProject = nil) or (gProject.Map = nil) then Exit;
  TreeViewDecals.Items.Clear;
  Root := TreeViewDecals.Items.Add(nil, 'Decals');
  for I := 0 to gProject.Map.DecalManager.DecalCollection.Count - 1 do
    TreeViewDecals.Items.AddChild(Root, gProject.Map.DecalManager.DecalCollection.GetDecalItem(I).Name);
end;
{ @end $7089C0 }

{ @routine $708A74 TPaletteForm_ResetDefaults }
procedure TPaletteForm.ResetDefaults;
var
  I: Integer;
  Castle: TXCastleItem;
begin
  ComboBoxDefaultTowerType.Clear;
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  if gProject.WallConstructor.CastleTypes.Count = 0 then Exit;
  Castle := gProject.WallConstructor.CurrentCastleType;
  if Castle = nil then Castle := gProject.WallConstructor.CastleTypes.GetCastle(0);
  for I := 0 to ComboBoxCastleType.Items.Count - 1 do
    if ComboBoxCastleType.Items[I] = Castle.Name then
    begin
      ComboBoxCastleType.ItemIndex := I;
      Break;
    end;
  with Castle.MainWallBlocks do
    for I := 0 to Count - 1 do
    begin
      if (GetMainWallBlock(I).BlockType = btTower) and GetMainWallBlock(I).Independent then
        ComboBoxDefaultTowerType.AddItem(GetMainWallBlock(I).Name, nil);
      if (GetMainWallBlock(I).BlockType = btWall) and GetMainWallBlock(I).Independent then
        ComboBoxDefaultWallType.AddItem(GetMainWallBlock(I).Name, nil);
      if (GetMainWallBlock(I).BlockType = btGates) and GetMainWallBlock(I).Independent then
        ComboBoxDefaultGatesType.AddItem(GetMainWallBlock(I).Name, nil);
    end;
  ComboBoxDefaultTowerType.ItemIndex := 0;
  ComboBoxDefaultWallType.ItemIndex := 0;
  ComboBoxDefaultGatesType.ItemIndex := 0;
  ComboBoxDefaultTowerTypeChange(nil);
  ComboBoxDefaultWallTypeChange(nil);
  ComboBoxDefaultGatesTypeChange(nil);
end;
{ @end $708A74 }

{ @routine $708CCC TPaletteForm_TreeViewTerrainChange }
procedure TPaletteForm.TreeViewTerrainChange(Sender: TObject; Node: TTreeNode);
var
  I: Byte;
  Value: AnsiString;
begin
  if (gProject = nil) or (Node = nil) then
  begin
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    Exit;
  end;
  CurrentNode := Node;
  if Node.Text = 'Raise' then
  begin
    gProject.EditManager.SetEditBrushType(mbtHeight);
    gProject.EditManager.FHeightToolMode := mbhRaise;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end
  else if Node.Text = 'Lower' then
  begin
    gProject.EditManager.SetEditBrushType(mbtHeight);
    gProject.EditManager.FHeightToolMode := mbhLower;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end
  else if Node.Text = 'Smooth' then
  begin
    gProject.EditManager.SetEditBrushType(mbtHeight);
    gProject.EditManager.FHeightToolMode := mbhSmooth;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end
  else if Node.Text = 'Plateau' then
  begin
    gProject.EditManager.SetEditBrushType(mbtHeight);
    gProject.EditManager.FHeightToolMode := mbhPlateau;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end
  else if Node.Text = 'Random' then
  begin
    gProject.EditManager.SetEditBrushType(mbtHeight);
    gProject.EditManager.FHeightToolMode := mbhRandom;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    CorrectMainFormMenu(Sender);
  end
  else if (Node.Parent <> nil) and (Node.Parent.Text = 'Tiles') then
  begin
    for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
      if Node.Text = gProject.Map.SeasonSet.DefaultSeason.GetTileBlock(I).TileBlockName then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.SurfaceIndex := I;
        MainForm.TerrainBrush.Ramp := False;
        MainForm.TerrainBrush.MinimumSlopeX := gProject.Map.SeasonSet.DefaultSeason.GetTileBlock(I).FAngleX;
        MainForm.TerrainBrush.MinimumSlopeY := gProject.Map.SeasonSet.DefaultSeason.GetTileBlock(I).FAngleZ;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        CorrectMainFormMenu(Sender);
        Exit;
      end;
    if Node.Text = '[NONE]' then
    begin
      MainForm.TerrainBrush.SurfaceIndex := -1;
      if RadioButtonColorNone.Checked then gProject.EditManager.SetEditBrushType(mbtNone)
      else gProject.EditManager.SetEditBrushType(mbtColor);
      gProject.EditManager.FHeightToolMode := mbhNone;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
    end;
  end
  else if (Node.Parent <> nil) and (Node.Parent.Parent <> nil) then
  begin
    if Node.Parent.Parent.Text = 'Water' then
    begin
      Value := Node.Text;
      MainForm.TerrainBrush.EdgeIndex := -1;
      MainForm.TerrainBrush.CliffIndex := -1;
      MainForm.TerrainBrush.Ramp := False;
      gProject.EditManager.SetEditBrushType(mbtTexture);
      MainForm.TerrainBrush.Action := caNone;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      if Pos('Decrease 1', Value) <> 0 then
      begin
        MainForm.TerrainBrush.Action := caDecreaseOne;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        Delete(Value, 1, 10);
      end
      else if Pos('Decrease 2', Value) <> 0 then
      begin
        MainForm.TerrainBrush.Action := caDecreaseTwo;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
        Delete(Value, 1, 10);
      end;
      gProject.EditManager.SetEditBrushType(mbtTexture);
      MainForm.TerrainBrush.EdgeIndex := 0;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      with gProject.Map.SeasonSet.DefaultSeason do
        for I := 0 to Count - 1 do
          if GetCliffBlockSet(I).CliffBlockSetName = Node.Parent.Text then
          begin
            MainForm.TerrainBrush.CliffIndex := I;
            gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
          end;
      if Node.Text = '[NONE]' then
      begin
        MainForm.TerrainBrush.EdgeIndex := -1;
        MainForm.TerrainBrush.CliffIndex := -1;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end;
    end;
    if Node.Parent.Parent.Text = 'Cliffs' then
    begin
      MainForm.TerrainBrush.EdgeIndex := -1;
      MainForm.TerrainBrush.CliffIndex := -1;
      MainForm.TerrainBrush.Ramp := False;
      gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      gProject.EditManager.SetEditBrushType(mbtTexture);
      if Node.Text = 'Decrease 2' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Action := caDecreaseTwo;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end
      else if Node.Text = 'Decrease 1' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Action := caDecreaseOne;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end
      else if Node.Text = 'Same level' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Action := caNone;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end
      else if Node.Text = 'Increase 1' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Action := caIncreaseOne;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end
      else if Node.Text = 'Increase 2' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Action := caIncreaseTwo;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end
      else if Node.Text = 'Ramp' then
      begin
        gProject.EditManager.SetEditBrushType(mbtTexture);
        MainForm.TerrainBrush.CliffIndex := gProject.Map.SeasonSet.DefaultSeason.FindCliffBlockSet(Node.Parent.Text);
        MainForm.TerrainBrush.Ramp := True;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end;
      if Node.Text = '[NONE]' then
      begin
        MainForm.TerrainBrush.CliffIndex := -1;
        gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
      end;
    end;
  end
  else if gProject.EditManager.FEditMode <> mbtColor then
  begin
    if RadioButtonColorNone.Checked then gProject.EditManager.SetEditBrushType(mbtNone)
    else gProject.EditManager.SetEditBrushType(mbtColor);
    gProject.EditManager.FHeightToolMode := mbhNone;
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
  end
  else if gProject.EditManager.FEditMode = mbtColor then
    gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
  CorrectMainFormMenu(Sender);
end;
{ @end $708CCC }

{ @routine $70988C TPaletteForm_CorrectMainFormMenu }
procedure TPaletteForm.CorrectMainFormMenu(Sender: TObject);
begin
  if gProject.EditManager.FEditMode = mbtNone then
    MainForm.ToolsSelectionBrushSpaceItemClick(Sender)
  else
  begin
    MainForm.ToolsSelectionBrushSpaceItem.Checked := False;
    SelectionBrushButton.Down := False;
    if (gProject.EditManager.FEditMode <> mbtTexture) and
       (gProject.EditManager.FEditMode <> mbtColor) then RadioButtonColorNone.Checked := True;
  end;
  if Sender <> gProject.EditManager then BrushesComboBox.ItemIndex := 0;
end;
{ @end $70988C }

{ @routine $709920 TPaletteForm_TrackBarTerrainRaisingFactorChange }
procedure TPaletteForm.TrackBarTerrainRaisingFactorChange(Sender: TObject);
begin
  gProject.EditManager.FBrushStrength := TrackBarTerrainRaisingFactor.Position / 100;
  CorrectMainFormMenu(Sender);
end;
{ @end $709920 }

{ @routine $709950 TPaletteForm_TrackBarBrushSizeChange }
procedure TPaletteForm.TrackBarBrushSizeChange(Sender: TObject);
begin
  MainForm.TerrainBrush.Radius := TrackBarBrushSize.Position;
  TreeViewTerrainChange(Self, CurrentNode);
  CorrectMainFormMenu(Sender);
end;
{ @end $709950 }

{ @routine $70998C TPaletteForm_CheckBoxRoundingClick }
procedure TPaletteForm.CheckBoxRoundingClick(Sender: TObject);
begin
  MainForm.TerrainBrush.Circular := CheckBoxRounding.Checked;
  gProject.EditManager.SetTerrainBrush(MainForm.TerrainBrush);
  CorrectMainFormMenu(Sender);
end;
{ @end $70998C }

{ @routine $7099D8 TPaletteForm_BuildTerrainsGallery }
procedure TPaletteForm.BuildTerrainsGallery(Sender: TObject);
var
  Root: TTreeNode;
  I: Integer;
  Tiles, Cliffs, Water, CliffItem, WaterItem: TTreeNode;
begin
  if gProject = nil then Exit;
  if ColorEditor = nil then
  begin
    ColorEditor := TRColorEditor.Create(Self);
    ColorEditor.Parent := GroupBoxHeight;
    ColorEditor.Left := 6;
    ColorEditor.Top := 145;
    ColorEditor.Width := 289;
    ColorEditor.Height := 95;
    ColorEditor.AutoSize := True;
    ColorEditor.TabOrder := 0;
    ColorEditor.OnChange := ColorEditorValueChange;
    ColorEditor.SetColorValueInt(255, 255, 255, 1000);
    ColorEditor.Update;
  end;
  with TreeViewTerrain.Items do
  begin
    Clear;
    Root := Add(nil, 'Height');
    AddChild(Root, 'Raise');
    AddChild(Root, 'Lower');
    AddChild(Root, 'Smooth');
    AddChild(Root, 'Plateau');
    AddChild(Root, 'Random');
    Root := Add(nil, 'Terrain types');
    Tiles := AddChild(Root, 'Tiles');
    Water := AddChild(Root, 'Water');
    Cliffs := AddChild(Root, 'Cliffs');
    if gProject.Map.SeasonSet <> nil then
      for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
        AddChild(Tiles, gProject.Map.SeasonSet.DefaultSeason.GetTileBlock(I).TileBlockName);
    AddChild(Tiles, '[NONE]');
    if gProject.Map.SeasonSet <> nil then
      for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
        if gProject.Map.SeasonSet.DefaultSeason.GetCliffBlockSet(I).CliffBlockSetName <> 'NULL' then
        begin
          CliffItem := AddChild(Cliffs, gProject.Map.SeasonSet.DefaultSeason.GetCliffBlockSet(I).CliffBlockSetName);
          AddChild(CliffItem, 'Decrease 2');
          AddChild(CliffItem, 'Decrease 1');
          AddChild(CliffItem, 'Same level');
          AddChild(CliffItem, 'Increase 1');
          AddChild(CliffItem, 'Increase 2');
          AddChild(CliffItem, 'Ramp');
          AddChild(CliffItem, '[NONE]');
        end;
    if gProject.Map.SeasonSet <> nil then
      for I := 0 to gProject.Map.SeasonSet.DefaultSeason.Count - 1 do
        if gProject.Map.SeasonSet.DefaultSeason.GetCliffBlockSet(I).CliffBlockSetName <> 'NULL' then
        begin
          WaterItem := AddChild(Water, gProject.Map.SeasonSet.DefaultSeason.GetCliffBlockSet(I).CliffBlockSetName);
          AddChild(WaterItem, 'Decrease 2');
          AddChild(WaterItem, 'Decrease 1');
          AddChild(WaterItem, '[NONE]');
        end;
  end;
end;
{ @end $7099D8 }

{ @routine $709EC0 TPaletteForm_BuildConstructorPalette }
procedure TPaletteForm.BuildConstructorPalette(Sender: TObject);
var
  I: Integer;
  RaceName: AnsiString;
  Found: Boolean;
  J: Integer;
begin
  with gProject.WallConstructor do
  begin
    ComboBoxPlayerName.Clear;
    ComboBoxPlayerName.AddItem('', nil);
    for I := Castles.Count - 1 downto 0 do
      if Players.GetPlayerByName(Castles.GetCastle(I).PlayerName) = nil then
        Castles.GetCastle(I).Destroy;
    for I := 0 to Castles.Count - 1 do
      if (Players.GetPlayerByName(Castles.GetCastle(I).PlayerName) <> nil) and
         (ComboBoxPlayerName.Items.IndexOf(Castles.GetCastle(I).PlayerName) = -1) then
        ComboBoxPlayerName.Items.Add(Castles.GetCastle(I).PlayerName);
  end;
  with gProject.WallConstructor.CastleTypes do
    for I := 0 to Count - 1 do
    begin
      RaceName := GetCastle(I).RaceName;
      Found := False;
      for J := 0 to Count - 1 do
        if ComboBoxRaceName.Items[J] = RaceName then Found := True;
      if not Found then ComboBoxRaceName.AddItem(RaceName, nil);
    end;
  if ComboBoxPlayerName.Items.Count > 1 then
  begin
    ComboBoxPlayerName.ItemIndex := 1;
    ComboBoxPlayerNameChange(nil);
    case gProject.WallConstructor.ConstructorMode of
      cmTower: RadioGroupConstructorMode.ItemIndex := 0;
      cmGates: RadioGroupConstructorMode.ItemIndex := 1;
    end;
  end
  else
  begin
    ComboBoxRaceName.ItemIndex := 0;
    gProject.WallConstructor.CurrentCastle := nil;
    ComboBoxRaceName.Enabled := True;
    ComboBoxCastleType.Enabled := True;
  end;
end;
{ @end $709EC0 }

{ @routine $70A164 TPaletteForm_FormCreate }
procedure TPaletteForm.FormCreate(Sender: TObject);
begin
  if gProject = nil then Exit;
  BuildTerrainsGallery(Sender);
  BuildGameObjectPalette(Sender);
  BuildGameObjectPalette(Sender);
  BuildConstructorPalette(Sender);
  SelectionPanelDock.ManualDock(Self);
  GameObjectPanelDock.ManualDock(Self);
  DecalPanelDock.ManualDock(Self);
  CameraPanelDock.ManualDock(Self);
  CollisionPanelDock.ManualDock(Self);
  ConstructorPanelDock.ManualDock(Self);
  TerrainPanelDock.ManualDock(Self);
  CheckListBoxSelectedGameObjects.MultiSelect := True;
  CheckBoxColorSmooth.Checked := True;
  BrushesComboBoxUpdate;
end;
{ @end $70A164 }

{ @routine $70A240 TPaletteForm_PlayersBoxChange }
procedure TPaletteForm.PlayersBoxChange(Sender: TObject);
var
  I, J: Integer;
  Player: TXPlayer;
  Group: TTreeNode;
  Objects: TList;
  Categories: TStringList;
  ObjectItem: TXObjectItem;
begin
  if (gProject = nil) or (gProject.Players = nil) then Exit;
  TreeViewGameObject.Items.Clear;
  Player := gProject.Players.GetPlayerByName(PlayersBox.Text);
  if (Player = nil) or (Player.FRace = nil) then Exit;
  Categories := TStringList.Create;
  Objects := TList.Create;
  Player.FRace.ObjectCollection.GetCategorieStringList(Categories, '');
  for I := 0 to Categories.Count - 1 do
    with TreeViewGameObject.Items do
    begin
      Group := Add(nil, Categories[I]);
      Player.FRace.ObjectCollection.GetObjectItemsList(Objects, Categories[I]);
      for J := 0 to Objects.Count - 1 do
      begin
        ObjectItem := TXObjectItem(Objects[J]);
        if (ObjectItem.Properties.DesignProperty <> nil) and ObjectItem.Properties.DesignProperty.VisibleAtDesignTime then
          AddChild(Group, ObjectItem.BaseName);
      end;
    end;
  Categories.Free;
  Objects.Free;
end;
{ @end $70A240 }

{ @routine $70A418 TPaletteForm_TreeViewGameObjectChange }
procedure TPaletteForm.TreeViewGameObjectChange(Sender: TObject; Node: TTreeNode);
var
  Player: TXPlayer;
  ObjectItem: TXObjectItem;
begin
  Player := GetGameObjectPlayer;
  if Player <> nil then
  begin
    ObjectItem := GetGameObjectItem;
    if ObjectItem <> nil then
    begin
      gProject.EditManager.SetEditBrushType(mbtGameObject);
      MainForm.ObjectBrush.ObjectName := ObjectItem.BaseName;
      MainForm.ObjectBrush.RaceName := ObjectItem.RaceName;
      MainForm.ObjectBrush.Position := gProject.EditManager.GetBrushGameObject.Position;
      MainForm.ObjectBrush.Actor := nil;
      MainForm.ObjectBrush.Material := nil;
      MainForm.ObjectBrush.Scale := nil;
      MainForm.ObjectBrush.DirectionUp := nil;
      MainForm.ObjectBrush.Dispersition := nil;
      MainForm.ObjectBrush.AutoChildren := nil;
      MainForm.ObjectBrush.Decal := nil;
      MainForm.ObjectBrush.Player := Player;
      gProject.EditManager.FPlacementCount := BrushSizeGameObject.Value;
      gProject.EditManager.FPlacementSpread := AreaGameObjectSize.Value;
      gProject.EditManager.SetBrushGameObject(MainForm.ObjectBrush);
    end;
  end;
  CorrectMainFormMenu(Sender);
end;
{ @end $70A418 }

{ @routine $70A5F4 TPaletteForm_GetGameObjectItem }
function TPaletteForm.GetGameObjectItem: TXObjectItem;
var
  Player: TXPlayer;
begin
  Player := GetGameObjectPlayer;
  if Player <> nil then Result := Player.FRace.GetObjectItemByBaseName(GetGameObjectBaseName)
  else Result := nil;
end;
{ @end $70A5F4 }

{ @routine $70A658 TPaletteForm_GetGameObjectBaseName }
function TPaletteForm.GetGameObjectBaseName: AnsiString;
var
  Nodes: TList;
begin
  Nodes := TList.Create;
  TreeViewGameObject.GetSelections(Nodes);
  if Nodes.Count > 0 then Result := TTreeNode(Nodes[0]).Text;
  Nodes.Free;
end;
{ @end $70A658 }

{ @routine $70A6A0 TPaletteForm_GetGameObjectPlayerName }
function TPaletteForm.GetGameObjectPlayerName: AnsiString;
begin
  Result := PlayersBox.Text;
end;
{ @end $70A6A0 }

{ @routine $70A6B8 TPaletteForm_GetGameObjectPlayer }
function TPaletteForm.GetGameObjectPlayer: TXPlayer;
begin
  if gProject <> nil then Result := gProject.Players.GetPlayerByName(GetGameObjectPlayerName)
  else Result := nil;
end;
{ @end $70A6B8 }

{ @routine $70A720 TPaletteForm_SelectionBrushButtonClick }
procedure TPaletteForm.SelectionBrushButtonClick(Sender: TObject);
begin
  if (gProject.EditManager.FEditMode = mbtNone) and
     (PaletteComboBox.ItemIndex = ConstructorPanelDock.Tag) then
  begin
    gProject.EditManager.SetEditBrushType(mbtConstructor);
    SelectionBrushButton.Down := False;
  end
  else if (gProject.EditManager.FEditMode = mbtNone) and not SelectionBrushButton.Down then
    SelectionBrushButton.Down := True;
  if SelectionBrushButton.Down then
  begin
    gProject.EditManager.SetEditBrushType(mbtNone);
    MainForm.ToolsSelectionBrushSpaceItem.Checked := True;
    RadioButtonColorNone.Checked := True;
  end
  else MainForm.ToolsSelectionBrushSpaceItem.Checked := False;
  if SelectionBrushButton.Down then BrushesComboBox.ItemIndex := 0;
end;
{ @end $70A720 }

{ @routine $70A814 TPaletteForm_TreeViewCollisionChange }
procedure TPaletteForm.TreeViewCollisionChange(Sender: TObject; Node: TTreeNode);
begin
  if (gProject = nil) or (Node = nil) then Exit;
  CurrentNode := Node;
  if Node.Text = 'Draw' then
  begin
    gProject.EditManager.FPriorityPaintMode := mbcNone;
    gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position,
      TrackBarCollisionRadius.Position, CheckBoxCollisionRound.Checked);
    gProject.EditManager.SetEditBrushType(mbtCollision);
    gProject.EditManager.FPriorityPaintMode := mbcDraw;
  end
  else if Node.Text = 'Clear' then
  begin
    gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position,
      TrackBarCollisionRadius.Position, CheckBoxCollisionRound.Checked);
    gProject.EditManager.FPriorityPaintMode := mbcNone;
    gProject.EditManager.SetEditBrushType(mbtCollision);
    gProject.EditManager.FPriorityPaintMode := mbcClear;
  end;
end;
{ @end $70A814 }

{ @routine $70A970 TPaletteForm_EditCollisionTagChange }
procedure TPaletteForm.EditCollisionTagChange(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position,
    TrackBarCollisionRadius.Position, CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;
{ @end $70A970 }

{ @routine $70A9D0 TPaletteForm_TrackBarCollisionRadiusChange }
procedure TPaletteForm.TrackBarCollisionRadiusChange(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position,
    TrackBarCollisionRadius.Position, CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;
{ @end $70A9D0 }

{ @routine $70AA30 TPaletteForm_CheckBoxCollisionRoundClick }
procedure TPaletteForm.CheckBoxCollisionRoundClick(Sender: TObject);
begin
  gProject.EditManager.SetCollision(-1000, -1000, UpDownCollisionTag.Position,
    TrackBarCollisionRadius.Position, CheckBoxCollisionRound.Checked);
  gProject.EditManager.ExcludeEditEvent(eetCollisionPaint);
end;
{ @end $70AA30 }

{ @routine $70AA90 TPaletteForm_TreeViewCollisionClick }
procedure TPaletteForm.TreeViewCollisionClick(Sender: TObject);
begin
  gProject.EditManager.SetEditBrushType(mbtCollision);
end;
{ @end $70AA90 }

{ @routine $70AAA4 TPaletteForm_ButtonEditObjectsClick }
procedure TPaletteForm.ButtonEditObjectsClick(Sender: TObject);
var
  Obj: TXGameObject;
  Point: TAffineVector;
  Block: TXMainWallBlockItem;
begin
  with gProject.WallConstructor do
    if (CurrentCastle <> nil) and (CastlePlayer(CurrentCastle.Name) <> nil) and
       (gProject.WallConstructor.SelectedObject <> nil) then
    begin
      Obj := gProject.WallConstructor.SelectedObject;
      SetVector(Point, Obj.GetAbsolutePosition);
      Block := gProject.WallConstructor.Castles.GetMainWallBlockByCustomName(Obj.GetCustomName);
      FormEditObject.MainWallBlock := Block;
      FormEditObject.Show;
    end;
end;
{ @end $70AAA4 }

{ @routine $70AB80 TPaletteForm_ButtonNewCastleClick }
procedure TPaletteForm.ButtonNewCastleClick(Sender: TObject);
var
  Index: Integer;
  SelectedName, PlayerName: AnsiString;
  Point: TAffineVector;
begin
  SetVector(Point, 0, 0, 0);
  SelectedName := ComboBoxPlayerName.Text;
  if SelectedName = '' then
  begin
    with gProject.WallConstructor do
    begin
      Players.Add;
      Index := Players.Count - 1;
      repeat
        with Players do PlayerName := GetPlayer(Count - 1).FCurrentPlayerName;
        if Players.GetPlayerByName(PlayerName) = Players.GetPlayer(Players.Count - 1) then Break;
        Inc(Index);
        Players.GetPlayer(Players.Count - 1).FCurrentPlayerName := 'Player' + IntToStr(Index);
      until False;
      Players.GetPlayer(Players.Count - 1).SetPlayerRace(gProject.Races.GetRaceByName(ComboBoxRaceName.Text));
      AddCastle(ComboBoxCastleType.Text);
      Castles.GetCastle(Castles.Count - 1).PlayerName := Players.GetPlayer(Players.Count - 1).FCurrentPlayerName;
      ComboBoxPlayerName.AddItem(Players.GetPlayer(Players.Count - 1).FCurrentPlayerName, nil);
      with ComboBoxPlayerName do ItemIndex := Items.Count - 1;
      ComboBoxRaceName.Enabled := False;
      CurrentCastle := Castles.GetCastle(Castles.Count - 1);
      DefaultTowerType := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
      DefaultWallType := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
      DefaultGatesType := CastleTypes.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
      CurrentCastle.Name := ComboBoxCastleType.Text;
    end;
  end
  else
    with gProject.WallConstructor do
    begin
      AddCastle(ComboBoxCastleType.Text);
      Castles.GetCastle(Castles.Count - 1).PlayerName := ComboBoxPlayerName.Text;
      case RadioGroupConstructorMode.ItemIndex of
        0: gProject.WallConstructor.ConstructorMode := cmTower;
        1: gProject.WallConstructor.ConstructorMode := cmGates;
      end;
      ResetLastTowerPositions;
    end;
  gProject.EditManager.SetEditBrushType(mbtConstructor);
  ComboBoxCastleType.Enabled := False;
  gProject.WallConstructor.ResetLastTowerPositions;
end;
{ @end $70AB80 }

{ @routine $70AEE0 TPaletteForm_ButtonAddWallClick }
procedure TPaletteForm.ButtonAddWallClick(Sender: TObject);
var
  Saved: Boolean;
begin
  with gProject.WallConstructor do
  begin
    Saved := ModifyPosition;
    ModifyPosition := False;
    if ChangedPositionCount = 2 then
      AddTower(FirstPlacementPoint[0], FirstPlacementPoint[2], True);
    ModifyPosition := Saved;
  end;
end;
{ @end $70AEE0 }

{ @routine $70AF14 TPaletteForm_ComboBoxCastleTypeChange }
procedure TPaletteForm.ComboBoxCastleTypeChange(Sender: TObject);
var
  I: Integer;
  Castle: TXCastleItem;
begin
  with gProject.WallConstructor.CastleTypes do
    Castle := GetCastleByName(ComboBoxCastleType.Items[ComboBoxCastleType.ItemIndex]);
  ComboBoxDefaultTowerType.Clear;
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  if Castle <> nil then
  begin
    for I := 0 to Pred(Castle.MainWallBlocks.Count) do
      if Castle.GetMainWallBlock(I).BlockType = btTower then
        if Castle.GetMainWallBlock(I).Independent = True then
          ComboBoxDefaultTowerType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
    ComboBoxDefaultTowerType.ItemIndex := 0;
    for I := 0 to Pred(Castle.MainWallBlocks.Count) do
      if Castle.GetMainWallBlock(I).BlockType = btWall then
        if Castle.GetMainWallBlock(I).Independent = True then
          ComboBoxDefaultWallType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
    ComboBoxDefaultWallType.ItemIndex := 0;
    for I := 0 to Pred(Castle.MainWallBlocks.Count) do
      if Castle.GetMainWallBlock(I).BlockType = btGates then
        if Castle.GetMainWallBlock(I).Independent = True then
          ComboBoxDefaultGatesType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
    ComboBoxDefaultGatesType.ItemIndex := 0;
    RadioGroupConstructorMode.ItemIndex := 0;
    with gProject.WallConstructor do
      DefaultCastleType := CastleTypes.GetCastleByName(ComboBoxCastleType.Text);
    ComboBoxDefaultTowerTypeChange(nil);
    ComboBoxDefaultWallTypeChange(nil);
    ComboBoxDefaultGatesTypeChange(nil);
    CheckBoxAddWalls.Checked := True;
    CheckBoxModifyPosition.Checked := True;
  end;
end;
{ @end $70AF14 }

{ @routine $70B1A4 TPaletteForm_ComboBoxDefaultTowerTypeChange }
procedure TPaletteForm.ComboBoxDefaultTowerTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultTowerType := DefaultCastleType.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
end;
{ @end $70B1A4 }

{ @routine $70B208 TPaletteForm_ComboBoxDefaultWallTypeChange }
procedure TPaletteForm.ComboBoxDefaultWallTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultWallType := DefaultCastleType.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
end;
{ @end $70B208 }

{ @routine $70B26C TPaletteForm_ComboBoxDefaultGatesTypeChange }
procedure TPaletteForm.ComboBoxDefaultGatesTypeChange(Sender: TObject);
begin
  with gProject.WallConstructor do
    DefaultGatesType := DefaultCastleType.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
end;
{ @end $70B26C }

{ @routine $70B2D0 TPaletteForm_RadioGroupConstructorModeClick }
procedure TPaletteForm.RadioGroupConstructorModeClick(Sender: TObject);
begin
  case RadioGroupConstructorMode.ItemIndex of
    0: gProject.WallConstructor.ConstructorMode := cmTower;
    1: gProject.WallConstructor.ConstructorMode := cmGates;
  end;
end;
{ @end $70B2D0 }

{ @routine $70B30C TPaletteForm_CheckBoxAddWallsClick }
procedure TPaletteForm.CheckBoxAddWallsClick(Sender: TObject);
begin
  gProject.WallConstructor.AddWalls := CheckBoxAddWalls.Checked;
end;
{ @end $70B30C }

{ @routine $70B330 TPaletteForm_EditRelativeObjectAngleChange }
procedure TPaletteForm.EditRelativeObjectAngleChange(Sender: TObject);
var
  Code: Integer;
  Angle: Single;
begin
  Val(EditRelativeObjectAngle.Text, Angle, Code);
  if Code = 0 then
  begin
    gProject.WallConstructor.SetRelativeObjectAngle := True;
    gProject.WallConstructor.RelativeObjectAngle := Angle;
  end
  else gProject.WallConstructor.SetRelativeObjectAngle := True;
end;
{ @end $70B330 }

{ @routine $70B3C4 TPaletteForm_EditRelativeWallAngleChange }
procedure TPaletteForm.EditRelativeWallAngleChange(Sender: TObject);
var
  Code: Integer;
  Angle: Single;
begin
  Val(EditRelativeWallAngle.Text, Angle, Code);
  if Code = 0 then
  begin
    gProject.WallConstructor.SetRelativeWallAngle := True;
    gProject.WallConstructor.RelativeWallAngle := Angle;
  end
  else gProject.WallConstructor.SetRelativeWallAngle := False;
end;
{ @end $70B3C4 }

{ @routine $70B458 TPaletteForm_ButtonDeleteObjectClick }
procedure TPaletteForm.ButtonDeleteObjectClick(Sender: TObject);
var
  Obj: TXGameObject;
  Point: TAffineVector;
  Block, Next: TXMainWallBlockItem;
begin
  if gProject.WallConstructor.CurrentCastle = nil then Exit;
  with gProject.WallConstructor do
    if CastlePlayer(CurrentCastle.Name) = nil then
    begin
      CurrentCastle.Destroy;
      Exit;
    end;
  Obj := gProject.WallConstructor.SelectedObject;
  if Obj = nil then Exit;
  SetVector(Point, Obj.GetAbsolutePosition);
  Block := gProject.WallConstructor.Castles.GetMainWallBlockByCustomName(Obj.GetCustomName);
  if Block <> nil then
  begin
    while (Block.PreviousBlock <> nil) and (Block.PreviousBlock.BlockType = Block.BlockType) do
      Block := Block.PreviousBlock;
    while Block <> nil do
    begin
      Next := Block.NextBlock;
      Obj := gProject.WallConstructor.GetGameObjectByWallBlock(Block);
      if Next <> nil then Next.PreviousBlock := nil;
      if Obj <> nil then Obj.Destroy;
      Block.Destroy;
      Block := Next;
    end;
  end;
  gProject.WallConstructor.ResetLastTowerPositions;
end;
{ @end $70B458 }

{ @routine $70B598 TPaletteForm_CheckBoxModifyPositionClick }
procedure TPaletteForm.CheckBoxModifyPositionClick(Sender: TObject);
begin
  gProject.WallConstructor.ModifyPosition := CheckBoxModifyPosition.Checked;
end;
{ @end $70B598 }

{ @routine $70B5BC TPaletteForm_ComboBoxPlayerNameChange }
procedure TPaletteForm.ComboBoxPlayerNameChange(Sender: TObject);
begin
  if ComboBoxPlayerName.Text = '' then
  begin
    ComboBoxRaceName.ItemIndex := 0;
    ComboBoxRaceName.Enabled := True;
    ComboBoxRaceNameChange(nil);
    ComboBoxCastleTypeChange(nil);
    ComboBoxCastleType.Enabled := True;
  end
  else
  begin
    if gProject.Players.GetPlayerByName(ComboBoxPlayerName.Text) = nil then
    begin
      BuildConstructorPalette(Sender);
      Exit;
    end;
    ComboBoxRaceName.Text := gProject.Players.GetPlayerByName(ComboBoxPlayerName.Text).FRace.Name;
    ComboBoxCastleType.Text := gProject.WallConstructor.Castles.GetCastleByPlayerName(ComboBoxPlayerName.Text).Name;
    ComboBoxRaceNameChange(nil);
    ComboBoxCastleTypeChange(nil);
    ComboBoxRaceName.Enabled := False;
    with gProject.WallConstructor do
    begin
      CurrentCastle := Castles.GetCastleByName(ComboBoxCastleType.Text);
      DefaultTowerType := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultTowerType.Text);
      DefaultGatesType := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultGatesType.Text);
      DefaultWallType := CurrentCastleType.GetMainWallBlockByName(ComboBoxDefaultWallType.Text);
    end;
    ComboBoxCastleType.Enabled := False;
  end;
  gProject.WallConstructor.ResetLastTowerPositions;
  gProject.WallConstructor.CurrentCastle := gProject.WallConstructor.Castles.GetCastleByPlayerName(ComboBoxPlayerName.Text);
end;
{ @end $70B5BC }

{ @routine $70B7F8 TPaletteForm_ComboBoxRaceNameChange }
procedure TPaletteForm.ComboBoxRaceNameChange(Sender: TObject);
var
  I: Integer;
  Castle: TXCastleItem;
  CastleName: AnsiString;
begin
  ComboBoxCastleType.Clear;
  if ComboBoxPlayerName.ItemIndex > 0 then
    ComboBoxRaceName.ItemIndex := ComboBoxRaceName.Items.IndexOf(gProject.Players.GetPlayerByName(ComboBoxPlayerName.Text).FRace.Name);
  with gProject.WallConstructor.CastleTypes do
    for I := 0 to Count - 1 do
      if GetCastle(I).RaceName = ComboBoxRaceName.Text then
        ComboBoxCastleType.AddItem(GetCastle(I).Name, nil);
  if ComboBoxCastleType.Items.Count > 0 then
    if ComboBoxPlayerName.Text <> '' then
    begin
      CastleName := gProject.WallConstructor.Castles.GetCastleByPlayerName(ComboBoxPlayerName.Text).Name;
      ComboBoxCastleType.ItemIndex := ComboBoxCastleType.Items.IndexOf(CastleName);
    end
    else ComboBoxCastleType.ItemIndex := 0;
  ComboBoxDefaultTowerType.Clear;
  with gProject.WallConstructor.CastleTypes do
    Castle := GetCastleByName(ComboBoxCastleType.Items[ComboBoxCastleType.ItemIndex]);
  ComboBoxDefaultWallType.Clear;
  ComboBoxDefaultGatesType.Clear;
  for I := 0 to Castle.MainWallBlocks.Count - 1 do
    if (Castle.GetMainWallBlock(I).BlockType = btTower) then
      ComboBoxDefaultTowerType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
  ComboBoxDefaultTowerType.ItemIndex := 0;
  for I := 0 to Castle.MainWallBlocks.Count - 1 do
    if (Castle.GetMainWallBlock(I).BlockType = btWall) then
      ComboBoxDefaultWallType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
  ComboBoxDefaultWallType.ItemIndex := 0;
  for I := 0 to Castle.MainWallBlocks.Count - 1 do
    if (Castle.GetMainWallBlock(I).BlockType = btGates) then
      ComboBoxDefaultGatesType.AddItem(Castle.GetMainWallBlock(I).Name, nil);
  ComboBoxDefaultGatesType.ItemIndex := 0;
  RadioGroupConstructorMode.ItemIndex := 0;
  with gProject.WallConstructor do
    DefaultCastleType := CastleTypes.GetCastleByName(ComboBoxCastleType.Text);
  ComboBoxDefaultTowerTypeChange(nil);
  ComboBoxDefaultWallTypeChange(nil);
  ComboBoxDefaultGatesTypeChange(nil);
  CheckBoxAddWalls.Checked := True;
  CheckBoxModifyPosition.Checked := True;
  EditRelativeObjectAngle.Text := '';
  EditRelativeWallAngle.Text := '';
  with gProject.WallConstructor do
  begin
    SetRelativeObjectAngle := False;
    RelativeObjectAngle := 0;
    SetRelativeWallAngle := False;
    RelativeWallAngle := 0;
  end;
end;
{ @end $70B7F8 }

{ @routine $70BC24 TPaletteForm_TreeViewDecalsChange }
procedure TPaletteForm.TreeViewDecalsChange(Sender: TObject; Node: TTreeNode);
var
  Decal: TXDecal;
  W, H: Single;
begin
  Decal := gProject.Map.DecalManager.DecalCollection.GetDecal(Node.Text);
  if Decal = nil then Exit;
  W := Decal.Width;
  H := Decal.Height;
  with gProject.EditManager.FDecalSettings do
  begin
    Name := Node.Text;
    Rotation := 0;
    Scale := W;
    Height := H;
  end;
  gProject.EditManager.SetEditBrushType(mbtDecal);
end;
{ @end $70BC24 }

{ @routine $70BC9C TPaletteForm_BuildSelectionPalette }
procedure TPaletteForm.BuildSelectionPalette(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectPlayers.Clear;
  CheckListBoxSelectPlayers.Items.BeginUpdate;
  for I := 0 to gProject.Players.Count - 1 do
  begin
    CheckListBoxSelectPlayers.Items.Add(gProject.Players.GetPlayer(I).FCurrentPlayerName);
    CheckListBoxSelectPlayers.Checked[I] := gProject.Players.GetPlayer(I).FScheduleEnabled;
  end;
  CheckListBoxSelectPlayers.Items.EndUpdate;
  if CheckBoxSelectionAutoRefresh.Checked then SpeedButtonSelectRefresh.Click;
end;
{ @end $70BC9C }

{ @routine $70BD58 TPaletteForm_BuildPatternPalette }
procedure TPaletteForm.BuildPatternPalette(Sender: TObject);
var
  Root: TTreeNode;
  I: Integer;
begin
  if (gProject = nil) or (gProject.Resource = nil) then Exit;
  TreeViewPatterns.Items.Clear;
  Root := TreeViewPatterns.Items.Add(nil, 'Pattern Mask');
  TreeViewPatterns.Items.AddChild(Root, 'Draw');
  TreeViewPatterns.Items.AddChild(Root, 'Clear');
  TreeViewPatterns.Items.AddChild(Root, 'Fill');
  Root := TreeViewPatterns.Items.Add(nil, 'Patterns');
  for I := 0 to gProject.Resource.PatternCollection.GetCount - 1 do
    TreeViewPatterns.Items.AddChild(Root, gProject.Resource.PatternCollection.GetPattern(I).FName);
end;
{ @end $70BD58 }

{ @routine $70BEBC TPaletteForm_CheckListBoxSelectPlayersClickCheck }
procedure TPaletteForm.CheckListBoxSelectPlayersClickCheck(Sender: TObject);
var
  Player: TXPlayer;
begin
  if CheckListBoxSelectPlayers.ItemIndex >= 0 then
  begin
    Player := gProject.Players.GetPlayerByName(CheckListBoxSelectPlayers.Items[CheckListBoxSelectPlayers.ItemIndex]);
    if Player <> nil then Player.FScheduleEnabled := CheckListBoxSelectPlayers.Checked[CheckListBoxSelectPlayers.ItemIndex];
  end;
end;
{ @end $70BEBC }

{ @routine $70BF60 TPaletteForm_CheckListBoxSelectedGameObjectsClickCheck }
procedure TPaletteForm.CheckListBoxSelectedGameObjectsClickCheck(Sender: TObject);
begin
  if CheckListBoxSelectedGameObjects.ItemIndex < 0 then Exit;
  if (CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXGameObject) or (CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXDecal) then
  begin
    if CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.ItemIndex] then
      gProject.EditManager.FPickedObjects.PickObject(CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex])
    else
      gProject.EditManager.FPickedObjects.UnpickObject(CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]);
    gProject.EditManager.UpdatePicked;
  end;
end;
{ @end $70BF60 }

{ @routine $70C074 TPaletteForm_CheckListBoxSelectedGameObjectsDblClick }
procedure TPaletteForm.CheckListBoxSelectedGameObjectsDblClick(Sender: TObject);
begin
  if CheckListBoxSelectedGameObjects.ItemIndex < 0 then Exit;
begin
  if CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXGameObject then
  begin
    gProject.Camera.TargetObject.FPosition.AsVector := TXGameObject(CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]).FPosition.AsVector;
    gProject.Viewer.Invalidate;
  end;
  if CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex] is TXDecal then
  begin
    gProject.Camera.TargetObject.FPosition.AsVector := TXDecal(CheckListBoxSelectedGameObjects.Items.Objects[CheckListBoxSelectedGameObjects.ItemIndex]).FPosition.AsVector;
    gProject.Viewer.Invalidate;
  end;
end;
end;
{ @end $70C074 }

{ @routine $70C188 TPaletteForm_SpeedButtonSelectRefreshClick }
procedure TPaletteForm.SpeedButtonSelectRefreshClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Clear;
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to gProject.SpacePartition.GetCount - 1 do
    if gProject.SpacePartition.Get(I) is TXGameObject then
    begin
      if TXGameObject(gProject.SpacePartition.Get(I)).FPicked then
      begin
        CheckListBoxSelectedGameObjects.AddItem('G: ' + TXGameObject(gProject.SpacePartition.Get(I)).GetBaseName +
          '  [' + TXGameObject(gProject.SpacePartition.Get(I)).GetCustomName + ']', gProject.SpacePartition.Get(I));
        CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.Count - 1] := TXGameObject(gProject.SpacePartition.Get(I)).FPicked;
      end;
    end
    else if gProject.SpacePartition.Get(I) is TXDecal then
      if TXDecal(gProject.SpacePartition.Get(I)).FSelected then
      begin
        CheckListBoxSelectedGameObjects.AddItem('D: ' + TXDecal(gProject.SpacePartition.Get(I)).Name, gProject.SpacePartition.Get(I));
        CheckListBoxSelectedGameObjects.Checked[CheckListBoxSelectedGameObjects.Count - 1] := TXDecal(gProject.SpacePartition.Get(I)).FSelected;
      end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
  SpeedButtonSelectRefresh.Caption := 'Refresh (' + IntToStr(CheckListBoxSelectedGameObjects.Count) + ')';
end;
{ @end $70C188 }

{ @routine $70C480 TPaletteForm_PanelStartDock }
procedure TPaletteForm.PanelStartDock(Sender: TObject; var DragObject: TDragDockObject);
begin
  DragObject := TDragDockObject.Create(TControl(Sender).Parent);
end;
{ @end $70C480 }

{ @routine $70C49C TPaletteForm_FormDockDrop }
procedure TPaletteForm.FormDockDrop(Sender: TObject; Source: TDragDockObject; X, Y: Integer);
begin
  Source.Control.Align := alClient;
  PaletteComboBox.ItemIndex := Source.Control.Tag;
end;
{ @end $70C49C }

{ @routine $70C4CC TPaletteForm_SpeedButtonSelectAllClick }
procedure TPaletteForm.SpeedButtonSelectAllClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := True;
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;
{ @end $70C4CC }

{ @routine $70C564 TPaletteForm_SpeedButtonDeselectAllClick }
procedure TPaletteForm.SpeedButtonDeselectAllClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := False;
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;
{ @end $70C564 }

{ @routine $70C5FC TPaletteForm_SpeedButtonInverSelectionClick }
procedure TPaletteForm.SpeedButtonInverSelectionClick(Sender: TObject);
var
  I: Integer;
begin
  CheckListBoxSelectedGameObjects.Items.BeginUpdate;
  for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
    if (CheckListBoxSelectedGameObjects.SelCount <= 1) or CheckListBoxSelectedGameObjects.Selected[I] then
    begin
      CheckListBoxSelectedGameObjects.Checked[I] := not CheckListBoxSelectedGameObjects.Checked[I];
      CheckListBoxSelectedGameObjects.ItemIndex := I;
      CheckListBoxSelectedGameObjectsClickCheck(CheckListBoxSelectedGameObjects);
    end;
  CheckListBoxSelectedGameObjects.Items.EndUpdate;
end;
{ @end $70C5FC }

{ @routine $70C6A4 TPaletteForm_ButtonExportClick }
procedure TPaletteForm.ButtonExportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if SaveDialog.Execute and FileCreateValid(SaveDialog.FileName) then
  begin
    Stream := CreateFileStream(SaveDialog.FileName, fmCreate, False);
    try
      gProject.WallConstructor.SaveToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $70C6A4 }

{ @routine $70C770 TPaletteForm_ButtonImportClick }
procedure TPaletteForm.ButtonImportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute and FileStreamExists(OpenDialog.FileName) then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      gProject.WallConstructor.LoadFromBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $70C770 }

{ @routine $70C83C TPaletteForm_BrushSizeGameObjectChange }
procedure TPaletteForm.BrushSizeGameObjectChange(Sender: TObject);
begin
  gProject.EditManager.FPlacementCount := BrushSizeGameObject.Value;
  CorrectMainFormMenu(Sender);
end;
{ @end $70C83C }

{ @routine $70C86C TPaletteForm_AreaGameObjectSizeChange }
procedure TPaletteForm.AreaGameObjectSizeChange(Sender: TObject);
begin
  gProject.EditManager.FPlacementSpread := AreaGameObjectSize.Value;
  CorrectMainFormMenu(Sender);
end;
{ @end $70C86C }

{ @routine $70C8A4 TPaletteForm_CheckListBoxSelectedGameObjectsMouseDown }
procedure TPaletteForm.CheckListBoxSelectedGameObjectsMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Value: AnsiString;
  I: Integer;
begin
  if (Shift = [ssCtrl, ssRight]) or (Shift = [ssAlt, ssCtrl, ssRight]) then
    if InputQuery('Get object', 'Object custom name', Value) then
    begin
      Value := UpperCase(Value);
      if Shift = [ssCtrl, ssRight] then
        for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
          if Pos(Value, UpperCase(CheckListBoxSelectedGameObjects.Items[I])) > 0 then
          begin
            CheckListBoxSelectedGameObjects.ItemIndex := I;
            Exit;
          end;
      if Shift = [ssAlt, ssCtrl, ssRight] then
        for I := 0 to CheckListBoxSelectedGameObjects.Count - 1 do
          CheckListBoxSelectedGameObjects.Checked[I] :=
            Pos(Value, UpperCase(CheckListBoxSelectedGameObjects.Items[I])) > 0;
    end;
end;
{ @end $70C8A4 }

{ @routine $70CA50 TPaletteForm_PopUpMenuItemExportCamerasClick }
procedure TPaletteForm.PopUpMenuItemExportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if SaveDialog.Execute then
  begin
    Stream := CreateFileStream(SaveDialog.FileName, fmCreate, False);
    try
      gProject.CameraList.SaveToStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $70CA50 }

{ @routine $70CAFC TPaletteForm_PopUpMenuItemImportCamerasClick }
procedure TPaletteForm.PopUpMenuItemImportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead, False);
    try
      gProject.CameraList.LoadFromStream(Stream, True);
      PaletteComboBoxClick(PaletteComboBox);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $70CAFC }

{ @routine $70CBB4 TPaletteForm_PopUpMenuItemAddImportCamerasClick }
procedure TPaletteForm.PopUpMenuItemAddImportCamerasClick(Sender: TObject);
var
  Stream: TStream;
begin
  if OpenDialog.Execute then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead, False);
    try
      gProject.CameraList.LoadFromStream(Stream, False);
      PaletteComboBoxClick(PaletteComboBox);
    finally
      Stream.Free;
    end;
  end;
end;
{ @end $70CBB4 }

{ @routine $70CC6C TPaletteForm_ButtonCreatePatternClick }
procedure TPaletteForm.ButtonCreatePatternClick(Sender: TObject);
var
  Value: AnsiString;
  Pattern: TXPattern;
begin
  if (gProject.EditManager.FCameraBrushEvent.State = bstNone) and
     InputQuery('Pattern Name', 'Enter a pattern name', Value) then
  begin
    Pattern := gProject.Resource.PatternCollection.Add;
    Pattern.FName := Value;
    Pattern.LoadFromArea(gProject.RenderTree.PatternMask.StartPoint, gProject.RenderTree.PatternMask.EndPoint);
    if Pattern <> nil then
    begin
      PatternForm.SetPattern(Pattern);
      PatternForm.Show;
    end;
    gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
    BuildPatternPalette(Self);
  end;
end;
{ @end $70CC6C }

{ @routine $70CDAC TPaletteForm_ButtonDeletePatternClick }
procedure TPaletteForm.ButtonDeletePatternClick(Sender: TObject);
var
  I: Integer;
  Root: TTreeNode;
begin
  for I := 0 to TreeViewPatterns.Items.Count - 1 do
    if SameText(TreeViewPatterns.Items[I].Text, 'Patterns') then
    begin
      Root := TreeViewPatterns.Items[I];
      Break;
    end;
  for I := Root.Count - 1 downto 0 do
    if Root[I].Selected then
    begin
      Root[I].Delete;
      gProject.Resource.PatternCollection.GetPattern(I).DeleteDataFile;
      gProject.Resource.PatternCollection.Delete(I);
    end;
  gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
end;
{ @end $70CDAC }

{ @routine $70CEB0 TPaletteForm_ButtonSavePatternsClick }
procedure TPaletteForm.ButtonSavePatternsClick(Sender: TObject);
begin
  gProject.Resource.PatternCollection.SaveToFile(gProject.Resource.PatternCollectionFileName);
end;
{ @end $70CEB0 }

{ @routine $70CED4 TPaletteForm_TreeViewPatternsDblClick }
procedure TPaletteForm.TreeViewPatternsDblClick(Sender: TObject);
var
  Pattern: TXPattern;
begin
  Pattern := gProject.Resource.PatternCollection.GetPatternByName(TreeViewPatterns.Selected.Text);
  if Pattern <> nil then
  begin
    PatternForm.SetPattern(Pattern);
    PatternForm.Show;
  end;
end;
{ @end $70CED4 }

{ @routine $70CF18 TPaletteForm_TrackBarPatternMaskRadiusChange }
procedure TPaletteForm.TrackBarPatternMaskRadiusChange(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
    CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;
{ @end $70CF18 }

{ @routine $70CF7C TPaletteForm_CheckBoxPatternMaskRoundClick }
procedure TPaletteForm.CheckBoxPatternMaskRoundClick(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
    CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;
{ @end $70CF7C }

{ @routine $70CFE0 TPaletteForm_TreeViewPatternsClick }
procedure TPaletteForm.TreeViewPatternsClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  Node := TreeViewPatterns.Selected;
  if (Node <> nil) and (Node.Parent <> nil) and SameText(Node.Parent.Text, 'Pattern Mask') then
  begin
    if SameText(Node.Text, 'Draw') then
    begin
      gProject.EditManager.FMaskPaintMode := mbpNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.FMaskPaintMode := mbpDraw;
    end
    else if SameText(Node.Text, 'Clear') then
    begin
      gProject.EditManager.FMaskPaintMode := mbpNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.FMaskPaintMode := mbpClear;
    end
    else if SameText(Node.Text, 'Fill') then
    begin
      gProject.EditManager.FMaskPaintMode := mbpNone;
      gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
        CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
      gProject.EditManager.SetEditBrushType(mbtPatternMask);
      gProject.EditManager.FMaskPaintMode := mbpFill;
    end;
    SelectionBrushButton.Down := False;
  end
  else if Node <> nil then
  begin
    gProject.EditManager.SetEditBrushType(mbtPattern);
    with gProject.EditManager.FPatternSettings do Name := Node.Text;
    SelectionBrushButton.Down := False;
  end;
end;
{ @end $70CFE0 }

{ @routine $70D278 TPaletteForm_ButtonDestroyStructuresClick }
procedure TPaletteForm.ButtonDestroyStructuresClick(Sender: TObject);
begin
  gProject.WallConstructor.Castles.Clear;
  RefreshConstructorPanel;
end;
{ @end $70D278 }

{ @routine $70D29C TPaletteForm_CheckBoxPatternGroupClick }
procedure TPaletteForm.CheckBoxPatternGroupClick(Sender: TObject);
begin
  gProject.EditManager.SetPatternMask(-1000, -1000, TrackBarPatternMaskRadius.Position,
    CheckBoxPatternMaskRound.Checked, CheckBoxPatternGroup.Checked);
  gProject.EditManager.ExcludeEditEvent(eetPatternMaskPaint);
end;
{ @end $70D29C }

{ @routine $70D300 TPaletteForm_CheckBoxColorSmoothClick }
procedure TPaletteForm.CheckBoxColorSmoothClick(Sender: TObject);
begin
  with gProject.EditManager.FColorSettings do
    Blend := CheckBoxColorSmooth.Checked;
end;
{ @end $70D300 }

{ @routine $70D328 TPaletteForm_RadioButtonColorClick }
procedure TPaletteForm.RadioButtonColorClick(Sender: TObject);
begin
  with gProject.EditManager.FColorSettings do
    if RadioButtonColorNone.Checked then Mode := mbcoNone
    else if RadioButtonColorReplace.Checked then Mode := mbcoReplace
    else if RadioButtonColorAdd.Checked then Mode := mbcoAdd
    else if RadioButtonColorMul.Checked then Mode := mbcoMul
    else if RadioButtonColorMix.Checked then Mode := mbcoMix
    else if RadioButtonColorClear.Checked then Mode := mbcoClear;
  if gProject.EditManager.FColorSettings.Mode = mbcoNone then
  begin
    if (gProject.EditManager.FEditMode = mbtTexture) or (gProject.EditManager.FEditMode = mbtColor) then
      gProject.EditManager.SetEditBrushType(mbtNone);
  end
  else
  begin
    TreeViewTerrain.Selected := nil;
    gProject.EditManager.SetEditBrushType(mbtColor);
  end;
  CorrectMainFormMenu(Sender);
end;
{ @end $70D328 }

{ @routine $70D438 TPaletteForm_ColorEditorValueChange }
procedure TPaletteForm.ColorEditorValueChange(Sender: TObject);
begin
  with gProject.EditManager.FColorSettings do
    Color := ColorEditor.GetColor;
end;
{ @end $70D438 }

{ @routine $70D4D4 TPaletteForm_SyncEditManager }
procedure TPaletteForm.SyncEditManager;
const
  DecreaseOne = 'Decrease 1';
  DecreaseTwo = 'Decrease 2';
var
  Value: AnsiString;
  Node: TTreeNode;
  Index: Integer;

  function GetTreeViewNodeByName(const Name: AnsiString; Tree: TTreeView): TTreeNode;
  var
    I: Integer;
  begin
    Result := nil;
    for I := 0 to Tree.Items.Count - 1 do
      if SameText(Name, Tree.Items[I].Text) then
      begin
        Result := Tree.Items[I];
        Break;
      end;
  end;
begin
  case gProject.EditManager.FEditMode of
    mbtTexture, mbtColor:
      begin
        PanelsCheck(0);
        TrackBarTerrainRaisingFactor.Position := OSWGeometry.Round(100 * gProject.EditManager.FBrushStrength);
        TrackBarBrushSize.Position := gProject.EditManager.FSurfaceSettings.Radius;
        CheckBoxRounding.Checked := gProject.EditManager.FSurfaceSettings.Circular;
        CheckBoxColorSmooth.Checked := gProject.EditManager.FColorSettings.Blend;
        RadioButtonColorNone.Checked := False;
        RadioButtonColorReplace.Checked := False;
        RadioButtonColorAdd.Checked := False;
        RadioButtonColorMul.Checked := False;
        RadioButtonColorMix.Checked := False;
        RadioButtonColorClear.Checked := False;
        case gProject.EditManager.FColorSettings.Mode of
          mbcoNone: RadioButtonColorNone.Checked := True;
          mbcoReplace: RadioButtonColorReplace.Checked := True;
          mbcoAdd: RadioButtonColorAdd.Checked := True;
          mbcoMul: RadioButtonColorMul.Checked := True;
          mbcoMix: RadioButtonColorMix.Checked := True;
          mbcoClear: RadioButtonColorClear.Checked := True;
        end;
        ColorEditor.SetColor(gProject.EditManager.FColorSettings.Color);
        if gProject.EditManager.FEditMode <> mbtTexture then Exit;
        if (gProject.EditManager.FSurfaceSettings.SurfaceIndex >= 0) and
           (gProject.EditManager.FSurfaceSettings.SurfaceIndex < gProject.Map.SeasonSet.DefaultSeason.Count) then
          Value := gProject.Map.SeasonSet.DefaultSeason.GetTileBlock(gProject.EditManager.FSurfaceSettings.SurfaceIndex).TileBlockName
        else Value := '';
        Node := GetTreeViewNodeByName(Value, TreeViewTerrain);
        if Node <> nil then TreeViewTerrain.Selected := Node;
        if gProject.EditManager.FSurfaceSettings.EdgeIndex = 0 then
        begin
          Node := GetTreeViewNodeByName('Water', TreeViewTerrain);
          if Node <> nil then TreeViewTerrain.Selected := Node;
          if gProject.EditManager.FSurfaceSettings.Action = caDecreaseOne then
          begin
            Node := GetTreeViewNodeByName(DecreaseOne, TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Action = caDecreaseTwo then
          begin
            Node := GetTreeViewNodeByName(DecreaseTwo, TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end;
        end
        else if (gProject.EditManager.FSurfaceSettings.CliffIndex >= 0) and
                (gProject.EditManager.FSurfaceSettings.CliffIndex < gProject.Map.SeasonSet.DefaultSeason.Count) then
        begin
          if gProject.EditManager.FSurfaceSettings.Action = caDecreaseTwo then
          begin
            Node := GetTreeViewNodeByName(DecreaseTwo, TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Action = caDecreaseOne then
          begin
            Node := GetTreeViewNodeByName(DecreaseOne, TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Action = caNone then
          begin
            Node := GetTreeViewNodeByName('Same level', TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Action = caIncreaseTwo then
          begin
            Node := GetTreeViewNodeByName('Increase 2', TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Action = caIncreaseOne then
          begin
            Node := GetTreeViewNodeByName('Increase 1', TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end
          else if gProject.EditManager.FSurfaceSettings.Ramp then
          begin
            Node := GetTreeViewNodeByName('Ramp', TreeViewTerrain);
            if Node <> nil then TreeViewTerrain.Selected := Node;
          end;
        end;
      end;
    mbtHeight:
      begin
        PanelsCheck(0);
        Node := nil;
        case gProject.EditManager.FHeightToolMode of
          mbhRaise: Node := GetTreeViewNodeByName('Raise', TreeViewTerrain);
          mbhLower: Node := GetTreeViewNodeByName('Lower', TreeViewTerrain);
          mbhSmooth: Node := GetTreeViewNodeByName('Smooth', TreeViewTerrain);
          mbhPlateau: Node := GetTreeViewNodeByName('Plateau', TreeViewTerrain);
          mbhRandom: Node := GetTreeViewNodeByName('Random', TreeViewTerrain);
        end;
        if Node <> nil then TreeViewTerrain.Selected := Node;
        TrackBarTerrainRaisingFactor.Position := OSWGeometry.Round(100 * gProject.EditManager.FBrushStrength);
        TrackBarBrushSize.Position := gProject.EditManager.FSurfaceSettings.Radius;
        CheckBoxRounding.Checked := gProject.EditManager.FSurfaceSettings.Circular;
      end;
    mbtDecal:
      begin
        Index := gProject.Map.DecalManager.DecalCollection.GetDecalIndex(gProject.EditManager.FDecalSettings.Name);
        if (Index >= 0) and (Index < TreeViewDecals.Items.Count - 1) then
        begin
          PanelsCheck(4);
          TreeViewDecals.Selected := TreeViewDecals.Items[Index + 1];
        end;
      end;
    mbtPattern:
      begin
        Index := gProject.Resource.PatternCollection.GetIndexByName(gProject.EditManager.FPatternSettings.Name);
        if (Index >= 0) and (Index < TreeViewPatterns.Items.Count - 5) then
        begin
          PanelsCheck(7);
          TreeViewPatterns.Selected := TreeViewPatterns.Items[Index + 5];
        end;
      end;
    mbtGameObject:
      begin
        PanelsCheck(1);
        PlayersBox.ItemIndex := TXPlayer(gProject.EditManager.FGameObjectEvent.Brush.Player).GetPlayerIndex;
        Node := GetTreeViewNodeByName(gProject.EditManager.FGameObjectEvent.Brush.ObjectName, TreeViewGameObject);
        if Node <> nil then TreeViewGameObject.Selected := Node;
        BrushSizeGameObject.Value := gProject.EditManager.FPlacementCount;
        AreaGameObjectSize.Value := OSWGeometry.Round(gProject.EditManager.FPlacementSpread);
      end;
  end;
end;
{ @end $70D4D4 }

{ @routine $70DD64 TPaletteForm_BrushesComboBoxUpdate }
procedure TPaletteForm.BrushesComboBoxUpdate;
var
  Data: TXBrushData;
  I, Index: Integer;
begin
  Index := BrushesComboBox.ItemIndex;
  BrushesComboBox.OnClick := nil;
  BrushesComboBox.Items.Clear;
  BrushesComboBox.Items.Add('');
  for I := 0 to gProject.EditManager.NumBrushDataList - 1 do
  begin
    Data := gProject.EditManager.GetBrushDataList(I);
    BrushesComboBox.Items.Add(Data.Name);
  end;
  BrushesComboBox.ItemIndex := Index;
  BrushesComboBox.OnClick := BrushesComboBoxClick;
end;
{ @end $70DD64 }

{ @routine $70DE1C TPaletteForm_BrushesComboBoxIndex }
procedure TPaletteForm.BrushesComboBoxIndex(Index: Integer);
begin
  with BrushesComboBox do
  begin
    OnClick := nil;
    ItemIndex := Index;
  end;
  BrushesComboBox.OnClick := BrushesComboBoxClick;
end;
{ @end $70DE1C }

{ @routine $70DE54 TPaletteForm_BrushesAddSpeedButtonClick }
procedure TPaletteForm.BrushesAddSpeedButtonClick(Sender: TObject);
var
  BrushName: AnsiString;
begin
  case gProject.EditManager.FEditMode of
    mbtTexture: BrushName := 'mbtTexture';
    mbtColor: BrushName := 'mbtColor';
    mbtHeight: BrushName := 'mbtHeight';
    mbtDecal: BrushName := 'mbtDecal';
    mbtPattern: BrushName := 'mbtPattern';
    mbtGameObject: BrushName := 'mbtGameObject';
  else
    BrushName := '';
  end;
  if BrushName = '' then Exit;
  BrushName := BrushName + IntToStr(BrushesComboBox.Items.Count - 1);
  if InputQuery('Add brush', 'Brush name', BrushName) then
  begin
    gProject.EditManager.AddBrushDataList(BrushName);
    BrushesComboBoxUpdate;
    BrushesComboBoxIndex(BrushesComboBox.Items.Count - 1);
  end;
end;
{ @end $70DE54 }

{ @routine $70E05C TPaletteForm_BrushesDelSpeedButtonClick }
procedure TPaletteForm.BrushesDelSpeedButtonClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := BrushesComboBox.ItemIndex - 1;
  if (Index >= 0) and (Index < gProject.EditManager.NumBrushDataList) and
     (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    gProject.EditManager.DelBrushDataList(Index);
    BrushesComboBoxUpdate;
  end;
end;
{ @end $70E05C }

{ @routine $70E0DC TPaletteForm_BrushesComboBoxClick }
procedure TPaletteForm.BrushesComboBoxClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := BrushesComboBox.ItemIndex - 1;
  if (Index >= 0) and (Index < gProject.EditManager.NumBrushDataList) and
     gProject.EditManager.RestoreBrushDataList(Index) then SyncEditManager;
end;
{ @end $70E0DC }

initialization
finalization
  ReleasePaletteForm;
end.
