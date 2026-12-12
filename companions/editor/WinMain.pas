unit WinMain;

interface

uses Windows, Messages, Classes, Controls, Dialogs, ExtCtrls, ExtDlgs, Forms,
  StdCtrls, Buttons, Menus, ImgList, ActnList, AppEvnts, ComCtrls, Types,
  frmConfig, XProject, XManager, XTerrainData, XBrush, XGameObject, frmCapture;

type
  TMainForm = class(TForm) // @size $7C0
  published
    CenterPanel: TPanel; // @offset $2F8
    ViewMainPanel: TPanel; // @offset $2FC
    BottomPanelView: TPanel; // @offset $300
    MainBottomPanel: TPanel; // @offset $304
    StatusBar: TStatusBar; // @offset $308
    ScrollBarX: TScrollBar; // @offset $30C
    ScrollBarZ: TScrollBar; // @offset $310
    OpenDialog: TOpenDialog; // @offset $314
    SaveDialog: TSaveDialog; // @offset $318
    ActionList: TActionList; // @offset $31C
    HelpAbout: TAction; // @offset $320
    ImageList: TImageList; // @offset $324
    MainMenu: TMainMenu; // @offset $328
    FileMenuItem: TMenuItem; // @offset $32C
    FileNewItem: TMenuItem; // @offset $330
    FileOpenItem: TMenuItem; // @offset $334
    FileSaveItem: TMenuItem; // @offset $338
    FileSaveAsItem: TMenuItem; // @offset $33C
    FileExitItem: TMenuItem; // @offset $340
    EditMenuItem: TMenuItem; // @offset $344
    HelpMenuItem: TMenuItem; // @offset $348
    HelpAboutItem: TMenuItem; // @offset $34C
    SpeedButtonCenter: TSpeedButton; // @offset $350
    LayerMenuItem: TMenuItem; // @offset $354
    LayerTerrainItem: TMenuItem; // @offset $358
    LayerPlayersItem: TMenuItem; // @offset $35C
    LayerCamerasItem: TMenuItem; // @offset $360
    LayerConstructorItem: TMenuItem; // @offset $364
    AdvancedMenuItem: TMenuItem; // @offset $368
    AdvancedTilesetMenuItem: TMenuItem; // @offset $36C
    ViewMenuItem: TMenuItem; // @offset $370
    N2: TMenuItem; // @offset $374
    EditClearItem: TMenuItem; // @offset $378
    EditSelectAllItem: TMenuItem; // @offset $37C
    EditSelectAllSpecialItem: TMenuItem; // @offset $380
    N5: TMenuItem; // @offset $384
    EditNudgeSelectionItem: TMenuItem; // @offset $388
    EditMoveLeftItem: TMenuItem; // @offset $38C
    EditMoveRightItem: TMenuItem; // @offset $390
    EditMoveUpItem: TMenuItem; // @offset $394
    EditMoveDownItem: TMenuItem; // @offset $398
    N6: TMenuItem; // @offset $39C
    EditMoveLeftUpItem: TMenuItem; // @offset $3A0
    EditMoveLeftDownItem: TMenuItem; // @offset $3A4
    EditMoveRightUpItem: TMenuItem; // @offset $3A8
    EditMoveRightDownItem: TMenuItem; // @offset $3AC
    N7: TMenuItem; // @offset $3B0
    EditRotateLeftItem: TMenuItem; // @offset $3B4
    EditRotateRightItem: TMenuItem; // @offset $3B8
    N8: TMenuItem; // @offset $3BC
    EditScaleUpItem: TMenuItem; // @offset $3C0
    EditScaleDownItem: TMenuItem; // @offset $3C4
    EditScaleUpXYItem: TMenuItem; // @offset $3C8
    EditScaleDownXYItem: TMenuItem; // @offset $3CC
    EditScaleUpZItem: TMenuItem; // @offset $3D0
    EditScaleDownZItem: TMenuItem; // @offset $3D4
    EditViewSelectionItem: TMenuItem; // @offset $3D8
    EditCycleMainViewNextItem: TMenuItem; // @offset $3DC
    EditCycleMainViewPreviousItem: TMenuItem; // @offset $3E0
    N9: TMenuItem; // @offset $3E4
    EditViewInObjectManagerItem: TMenuItem; // @offset $3E8
    EditViewInPropertyEditorItem: TMenuItem; // @offset $3EC
    EditSelectInToolPaletteItem: TMenuItem; // @offset $3F0
    ViewTerrainItem: TMenuItem; // @offset $3F4
    ViewTerrainTexturedItem: TMenuItem; // @offset $3F8
    ViewTerrainWireframeItem: TMenuItem; // @offset $3FC
    ViewTerrainHiddenItem: TMenuItem; // @offset $400
    ViewUnitsItem: TMenuItem; // @offset $404
    ViewWaterItem: TMenuItem; // @offset $408
    ViewShadowsItem: TMenuItem; // @offset $40C
    ViewLightingItem: TMenuItem; // @offset $410
    ViewSkyItem: TMenuItem; // @offset $414
    ViewCloudItem: TMenuItem; // @offset $418
    ViewSunItem: TMenuItem; // @offset $41C
    ViewSedimentItem: TMenuItem; // @offset $420
    ViewFogEffectsItem: TMenuItem; // @offset $424
    N10: TMenuItem; // @offset $428
    ViewGridItem: TMenuItem; // @offset $42C
    ViewGridNoneItem: TMenuItem; // @offset $430
    ViewGridLargeItem: TMenuItem; // @offset $434
    ViewGridMediumItem: TMenuItem; // @offset $438
    ToolsMenuItem: TMenuItem; // @offset $43C
    ToolsSelectionBrushSpaceItem: TMenuItem; // @offset $440
    N12: TMenuItem; // @offset $444
    ToolsRandomlyRotateItem: TMenuItem; // @offset $448
    ToolsRandomlyScaleItem: TMenuItem; // @offset $44C
    ToolsRandomlyDispersitionItem: TMenuItem; // @offset $450
    AdvancedResetHeightFieldItem: TMenuItem; // @offset $454
    AdvancedAdjustCliffLevelsItem: TMenuItem; // @offset $458
    AdvancedReplaceTilesItem: TMenuItem; // @offset $45C
    AdvancedReplaceCliffTypeItem: TMenuItem; // @offset $460
    AdvancedReplaceUnitsItem: TMenuItem; // @offset $464
    ModuleMenuItem: TMenuItem; // @offset $468
    AdvancedTriggerEditorItem: TMenuItem; // @offset $46C
    ModuleRacesEditorItem: TMenuItem; // @offset $470
    AdvancedObjectManagerItem: TMenuItem; // @offset $474
    FileTestMapItem: TMenuItem; // @offset $478
    WindowMenuItem: TMenuItem; // @offset $47C
    N16: TMenuItem; // @offset $480
    HelpEditorHelpItem: TMenuItem; // @offset $484
    ToolsRandomlyMaterialItem: TMenuItem; // @offset $488
    ViewTimeItem: TMenuItem; // @offset $48C
    EnvironmentItem: TMenuItem; // @offset $490
    LayerDecalsItem: TMenuItem; // @offset $494
    ViewGLSLShaderItem: TMenuItem; // @offset $498
    AdvancedPlayerEditorItem: TMenuItem; // @offset $49C
    ModuleProjectEditorItem: TMenuItem; // @offset $4A0
    ToolsRandomlyActorItem: TMenuItem; // @offset $4A4
    EditViewInActorEditorItem: TMenuItem; // @offset $4A8
    EditViewInMaterialEditorItem: TMenuItem; // @offset $4AC
    EditViewInChildrenEditorItem: TMenuItem; // @offset $4B0
    N17: TMenuItem; // @offset $4B4
    ViewScreenShotItem: TMenuItem; // @offset $4B8
    AdvancedGroupsEditorItem: TMenuItem; // @offset $4BC
    AdvancedCameraTrackEditorItem: TMenuItem; // @offset $4C0
    EditViewInGameObjectEditorItem: TMenuItem; // @offset $4C4
    ModuleSoundVolumes: TMenuItem; // @offset $4C8
    ModuleAmbientSound: TMenuItem; // @offset $4CC
    ModuleSoundCollection: TMenuItem; // @offset $4D0
    ModuleSoundManager: TMenuItem; // @offset $4D4
    ModuleDecalCollection: TMenuItem; // @offset $4D8
    ModuleButtonCollection: TMenuItem; // @offset $4DC
    AdvancedAIRegion: TMenuItem; // @offset $4E0
    CollisionViewItem: TMenuItem; // @offset $4E4
    TopologyViewItem: TMenuItem; // @offset $4E8
    AdvancedInitMachineEditorItem: TMenuItem; // @offset $4EC
    ModulePFXEditor: TMenuItem; // @offset $4F0
    N18: TMenuItem; // @offset $4F4
    ModuleResourceEditorItem: TMenuItem; // @offset $4F8
    ModuleMaterialCollectionItem: TMenuItem; // @offset $4FC
    ModuleLODActorLibraryItem: TMenuItem; // @offset $500
    N1: TMenuItem; // @offset $504
    TilesetEditorItem: TMenuItem; // @offset $508
    ViewMiniMapItem: TMenuItem; // @offset $50C
    ViewInTrackPointsItem: TMenuItem; // @offset $510
    LayerCollisionItem: TMenuItem; // @offset $514
    Timer: TTimer; // @offset $518
    AdvancedGUIEditor: TMenuItem; // @offset $51C
    N19: TMenuItem; // @offset $520
    EditAddToNewGroupItem: TMenuItem; // @offset $524
    ModuleFontCollection: TMenuItem; // @offset $528
    ModuleCursorCollection: TMenuItem; // @offset $52C
    WindowDebugWindow: TMenuItem; // @offset $530
    ModuleArrowBrushEditor: TMenuItem; // @offset $534
    ModuleStretchBrushEditor: TMenuItem; // @offset $538
    ModuleSelectionBrushEditor: TMenuItem; // @offset $53C
    AdvancedCameraEditor: TMenuItem; // @offset $540
    ViewGridSectorItem: TMenuItem; // @offset $544
    ViewGridNormalsItem: TMenuItem; // @offset $548
    ViewGridSeparatorItem: TMenuItem; // @offset $54C
    ViewGridSmallItem: TMenuItem; // @offset $550
    AdvancedCollisionEditorItem: TMenuItem; // @offset $554
    ModuleTileCollisionTags: TMenuItem; // @offset $558
    ModuleAngleCollisionTags: TMenuItem; // @offset $55C
    TwoSideLightingItem: TMenuItem; // @offset $560
    AIRegionViewItem: TMenuItem; // @offset $564
    AdvancedScenariosEditor: TMenuItem; // @offset $568
    PopupMenuSelectedObjects: TPopupMenu; // @offset $56C
    EditViewInFrame: TMenuItem; // @offset $570
    ModuleWatersEditor: TMenuItem; // @offset $574
    PopupMenuGameObjectEdit: TPopupMenu; // @offset $578
    PopupMenuGOEditViewInPropertyEditor: TMenuItem; // @offset $57C
    PopupMenuGOEditViewInActorEditor: TMenuItem; // @offset $580
    PopupMenuGOEditViewInMaterialEditor: TMenuItem; // @offset $584
    PopupMenuGOEditViewInChildrenEditor: TMenuItem; // @offset $588
    PopupMenuGOEditViewInGameObjectEditor: TMenuItem; // @offset $58C
    PopupMenuGOEditViewInTrackPointsEditor: TMenuItem; // @offset $590
    PopupMenuGOEditExecuteGameObjectState: TMenuItem; // @offset $594
    N20: TMenuItem; // @offset $598
    PopupMenuGOEditMainMenu: TMenuItem; // @offset $59C
    FileReloadmap: TMenuItem; // @offset $5A0
    WindowFullScreenMenu: TMenuItem; // @offset $5A4
    ActionWindowFullScreenWithoutMainMenu: TAction; // @offset $5A8
    WindowFullScreenWithoutMainMenu: TMenuItem; // @offset $5AC
    WindowFullScreenWithMenu: TMenuItem; // @offset $5B0
    ActionFileTestMap: TAction; // @offset $5B4
    ActionFileReloadMap: TAction; // @offset $5B8
    N13: TMenuItem; // @offset $5BC
    ViewPerformances: TMenuItem; // @offset $5C0
    AdvancedCadencerSetup: TMenuItem; // @offset $5C4
    PopupMenuGOShowStack: TMenuItem; // @offset $5C8
    N11: TMenuItem; // @offset $5CC
    PopupMenuSelectGroup: TMenuItem; // @offset $5D0
    LayerSelectionItem: TMenuItem; // @offset $5D4
    AdvancedMemInfo: TMenuItem; // @offset $5D8
    LayerPalette: TMenuItem; // @offset $5DC
    N14: TMenuItem; // @offset $5E0
    ArmiesViewItem: TMenuItem; // @offset $5E4
    ViewHorizon: TMenuItem; // @offset $5E8
    LightShaderEditor: TMenuItem; // @offset $5EC
    ViewBloomItem: TMenuItem; // @offset $5F0
    ModuleBloomCollection: TMenuItem; // @offset $5F4
    ModuleStateMachinesCollectionItem: TMenuItem; // @offset $5F8
    ViewCoverItem: TMenuItem; // @offset $5FC
    ModuleCoverEditor: TMenuItem; // @offset $600
    ViewCoverPPLItem: TMenuItem; // @offset $604
    ModuleBrushMaterialCollection: TMenuItem; // @offset $608
    ShowSecondViewer: TMenuItem; // @offset $60C
    ModuleLocaleTable: TMenuItem; // @offset $610
    MenuItemReloadResources: TMenuItem; // @offset $614
    MenuItemReloadGUIMaterials: TMenuItem; // @offset $618
    MenuItemReloadSounds: TMenuItem; // @offset $61C
    MenuItemFonts: TMenuItem; // @offset $620
    ModuleAnimationlibrary: TMenuItem; // @offset $624
    MenuItemRestartProperties: TMenuItem; // @offset $628
    MenuItemSaveReplay: TMenuItem; // @offset $62C
    MenuItemMapEdit: TMenuItem; // @offset $630
    MenuItemMapEditCleanReplay: TMenuItem; // @offset $634
    AttachDetachMainMenu1: TMenuItem; // @offset $638
    PopupMenuGOCatchObject: TMenuItem; // @offset $63C
    EditViewInCatchObjectItem: TMenuItem; // @offset $640
    N3: TMenuItem; // @offset $644
    MainMenuItemExportSnapShotBitmap: TMenuItem; // @offset $648
    MainMenuItemImportSnapShotBitmap: TMenuItem; // @offset $64C
    OpenPictureDialog: TOpenPictureDialog; // @offset $650
    SavePictureDialog: TSavePictureDialog; // @offset $654
    AdvancedMapInfo: TMenuItem; // @offset $658
    ActionCloseApp: TAction; // @offset $65C
    N4: TMenuItem; // @offset $660
    MainMenuItemCapture: TMenuItem; // @offset $664
    ViewNoHDRItem: TMenuItem; // @offset $668
    ViewPseudoHDRItem: TMenuItem; // @offset $66C
    PopupMenuSelectGroupsUnits: TMenuItem; // @offset $670
    ApplicationEvents: TApplicationEvents; // @offset $674
    SelectGroup1: TMenuItem; // @offset $678
    Selectallunitswithgroup1: TMenuItem; // @offset $67C
    AdvancedTerrainBorder: TMenuItem; // @offset $680
    ModuleTrackPointLibrary: TMenuItem; // @offset $684
    MenuItemViewinAnimationViewer: TMenuItem; // @offset $688
    MenuItemShowCameraTarget: TMenuItem; // @offset $68C
    MenuItemManipuliator: TMenuItem; // @offset $690
    MenuItemManipuliatorGroupMode: TMenuItem; // @offset $694
    MenuItemManipuliatorWorldTransform: TMenuItem; // @offset $698
    N22: TMenuItem; // @offset $69C
    MenuItemManipuliatorScale: TMenuItem; // @offset $6A0
    MenuItemManipuliatorMove: TMenuItem; // @offset $6A4
    MenuItemManipuliatorRotate: TMenuItem; // @offset $6A8
    MenuItemManipuliatorBoundingBox: TMenuItem; // @offset $6AC
    MenuItemManipuliatorDisabled: TMenuItem; // @offset $6B0
    FileOpenPauseItem: TMenuItem; // @offset $6B4
    CreatePattern: TMenuItem; // @offset $6B8
    PatternMaskViewItem: TMenuItem; // @offset $6BC
    LayerPatternsItem: TMenuItem; // @offset $6C0
    AdvancedModifyTilesetSeason1: TMenuItem; // @offset $6C4
    ViewDOFItem: TMenuItem; // @offset $6C8
    ViewSelfShadowingTerrainItem: TMenuItem; // @offset $6CC
    ViewAntiAliasingItem: TMenuItem; // @offset $6D0
    ViewAADefaultSubItem: TMenuItem; // @offset $6D4
    ViewAANoneSubItem: TMenuItem; // @offset $6D8
    ViewAA2xSubItem: TMenuItem; // @offset $6DC
    ViewAA2xHQSubItem: TMenuItem; // @offset $6E0
    ViewAA4xSubItem: TMenuItem; // @offset $6E4
    ViewAA4xHQSubItem: TMenuItem; // @offset $6E8
    ViewTextureFilteringQualityItem: TMenuItem; // @offset $6EC
    ViewTFNoneSubItem: TMenuItem; // @offset $6F0
    ViewTFIsotropicSubItem: TMenuItem; // @offset $6F4
    ViewTFAnisotropicSubItem: TMenuItem; // @offset $6F8
    ViewTFAnisotropic4xSubItem: TMenuItem; // @offset $6FC
    ViewTFAnisotropic8xSubItem: TMenuItem; // @offset $700
    ViewTFAnisotropic16xSubItem: TMenuItem; // @offset $704
    ViewWaterLowSubItem: TMenuItem; // @offset $708
    ViewWaterMediumSubItem: TMenuItem; // @offset $70C
    ViewWaterHighSubItem: TMenuItem; // @offset $710
    ViewWaterUltraSubItem: TMenuItem; // @offset $714
    AdvancedDecalRefresh: TMenuItem; // @offset $718
    ModuleWaterFields: TMenuItem; // @offset $71C
    MenuItemManipuliatorCustAABBinSP: TMenuItem; // @offset $720
    AdvancedMapGeneratorItem: TMenuItem; // @offset $724
    ModuleLightPatternsLibrary: TMenuItem; // @offset $728
    AdvancedQueryStateMachineItem: TMenuItem; // @offset $72C
    ViewVSyncModeItem: TMenuItem; // @offset $730
    AdvancedBehavioursItem: TMenuItem; // @offset $734
    ViewBehavioursItem: TMenuItem; // @offset $738
    ViewPFXSrcEditorItem: TMenuItem; // @offset $73C
    PopupMenuBehaviours: TMenuItem; // @offset $740
    PopupMenuPFXSrcEditor: TMenuItem; // @offset $744
    AdvancedCameraBehavioursItem: TMenuItem; // @offset $748
    AdvancedCameraTargetBehavioursItem: TMenuItem; // @offset $74C
    ViewSSAOItem: TMenuItem; // @offset $750
    ViewFXAAItem: TMenuItem; // @offset $754
    MenuItemManipuliatorTrackPoints: TMenuItem; // @offset $758
    PopupMenuGOShowArgs: TMenuItem; // @offset $75C
    procedure MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $78E434
    procedure MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $78E470
    procedure MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean); // @addr $78E4A8
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $790004
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $790170
    procedure MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $79049C
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $790730
    procedure KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState); // @addr $790750
    procedure KeyPress(Sender: TObject; var Key: Char); // @addr $790770
    procedure Resize(Sender: TObject); // @addr $78FF64
    procedure FileNewExecute(Sender: TObject); // @addr $78D5EC
    procedure FileOpenExecute(Sender: TObject); // @addr $78D96C
    procedure FileSaveExecute(Sender: TObject); // @addr $78DC60
    procedure FileSaveAsExecute(Sender: TObject); // @addr $78DCF0
    procedure HelpAboutExecute(Sender: TObject); // @addr $78DE84
    procedure FormCreate(Sender: TObject); // @addr $78E104
    procedure ScrollBarXChange(Sender: TObject); // @addr $78E10C
    procedure ScrollBarZChange(Sender: TObject); // @addr $78E134
    procedure CenterPanelClick(Sender: TObject); // @addr $78E15C
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $78E1C0
    procedure AdvancedTilesetMenuItemClick(Sender: TObject); // @addr $78E29C
    procedure FormDestroy(Sender: TObject); // @addr $78E4E0
    procedure ViewGridNoneItemClick(Sender: TObject); // @addr $78E53C
    procedure ViewGridLargeItemClick(Sender: TObject); // @addr $78E5A4
    procedure ViewGridMediumItemClick(Sender: TObject); // @addr $78E6D0
    procedure ViewGridSectorItemClick(Sender: TObject); // @addr $78E7FC
    procedure ViewGridNormalsItemClick(Sender: TObject); // @addr $78E928
    procedure ViewTerrainTexturedItemClick(Sender: TObject); // @addr $78EB80
    procedure ViewTerrainWireframeItemClick(Sender: TObject); // @addr $78EBDC
    procedure ViewTerrainHiddenItemClick(Sender: TObject); // @addr $78EC38
    procedure ToolsSelectionBrushSpaceItemClick(Sender: TObject); // @addr $78ECB0
    procedure EditClearItemClick(Sender: TObject); // @addr $78ED0C
    procedure EditSelectAllItemClick(Sender: TObject); // @addr $78ED28
    procedure EditSelectAllSpecialItemClick(Sender: TObject); // @addr $78ED74
    procedure EditMoveLeftItemClick(Sender: TObject); // @addr $78EDC0
    procedure EditMoveRightItemClick(Sender: TObject); // @addr $78EEB0
    procedure EditMoveUpItemClick(Sender: TObject); // @addr $78EFA0
    procedure EditMoveDownItemClick(Sender: TObject); // @addr $78F024
    procedure EditMoveLeftUpItemClick(Sender: TObject); // @addr $78F0A8
    procedure EditMoveLeftDownItemClick(Sender: TObject); // @addr $78F150
    procedure EditMoveRightUpItemClick(Sender: TObject); // @addr $78F1F8
    procedure EditMoveRightDownItemClick(Sender: TObject); // @addr $78F2A0
    procedure EditRotateLeftItemClick(Sender: TObject); // @addr $78F348
    procedure EditRotateRightItemClick(Sender: TObject); // @addr $78F448
    procedure EditScaleUpItemClick(Sender: TObject); // @addr $78F548
    procedure EditScaleDownItemClick(Sender: TObject); // @addr $78F5BC
    procedure EditScaleUpXYItemClick(Sender: TObject); // @addr $78F630
    procedure EditScaleDownXYItemClick(Sender: TObject); // @addr $78F6A4
    procedure EditScaleUpZItemClick(Sender: TObject); // @addr $78F718
    procedure EditScaleDownZItemClick(Sender: TObject); // @addr $78F78C
    procedure EditCycleMainViewNextItemClick(Sender: TObject); // @addr $78F800
    procedure EditCycleMainViewPreviousItemClick(Sender: TObject); // @addr $78F8B8
    procedure EditViewInPropertyEditorItemClick(Sender: TObject); // @addr $78F95C
    procedure EditSelectInToolPaletteItemClick(Sender: TObject); // @addr $78FC50
    procedure ViewFogEffectsItemClick(Sender: TObject); // @addr $78FC54
    procedure ViewUnitsItemClick(Sender: TObject); // @addr $78FC90
    procedure ViewWaterItemClick(Sender: TObject); // @addr $78FCC8
    procedure ViewShadowsItemClick(Sender: TObject); // @addr $78FCCC
    procedure ViewLightingItemClick(Sender: TObject); // @addr $78FD1C
    procedure ViewSkyItemClick(Sender: TObject); // @addr $78FD58
    procedure ViewCloudItemClick(Sender: TObject); // @addr $78FDA0
    procedure ViewSunItemClick(Sender: TObject); // @addr $78FDE4
    procedure ViewSedimentItemClick(Sender: TObject); // @addr $78FEE8
    procedure ViewTimeItemClick(Sender: TObject); // @addr $78FF2C
    procedure EnvironmentItemClick(Sender: TObject); // @addr $78FFCC
    procedure ViewGLSLShaderItemClick(Sender: TObject); // @addr $790784
    procedure ModuleRacesEditorItemClick(Sender: TObject); // @addr $7907F0
    procedure ModuleActorEditorItemClick(Sender: TObject); // @addr $790830
    procedure ModulePropertyEditorItemClick(Sender: TObject); // @addr $790834
    procedure ModuleMaterialEditorItemClick(Sender: TObject); // @addr $790838
    procedure AdvancedPlayerEditorItemClick(Sender: TObject); // @addr $79083C
    procedure ProjectRestartItemClick(Sender: TObject); // @addr $790868
    procedure EditViewInActorEditorItemClick(Sender: TObject); // @addr $790A4C
    procedure EditViewInMaterialEditorItemClick(Sender: TObject); // @addr $790B48
    procedure EditViewInChildrenEditorItemClick(Sender: TObject); // @addr $790C84
    procedure ViewScreenShotItemClick(Sender: TObject); // @addr $790CE0
    procedure AdvancedObjectManagerItemClick(Sender: TObject); // @addr $791654
    procedure AdvancedGroupsEditorItemClick(Sender: TObject); // @addr $791694
    procedure AdvancedTriggerEditorItemClick(Sender: TObject); // @addr $7916C0
    procedure AdvancedCameraTrackEditorItemClick(Sender: TObject); // @addr $7916E8
    procedure EditViewInGameObjectEditorItemClick(Sender: TObject); // @addr $791718
    procedure ModuleSoundVolumesClick(Sender: TObject); // @addr $791764
    procedure ModuleAmbientSoundClick(Sender: TObject); // @addr $79179C
    procedure ModuleSoundCollectionClick(Sender: TObject); // @addr $7917C4
    procedure ModuleSoundManagerClick(Sender: TObject); // @addr $7917EC
    procedure ModuleDecalCollectionClick(Sender: TObject); // @addr $791814
    procedure ModuleButtonCollectionClick(Sender: TObject); // @addr $79183C
    procedure AdvancedAIRegionClick(Sender: TObject); // @addr $791864
    procedure CollisionViewItemClick(Sender: TObject); // @addr $79188C
    procedure TopologyViewItemClick(Sender: TObject); // @addr $791900
    procedure AdvancedInitMachineEditorItemClick(Sender: TObject); // @addr $7919D0
    procedure ModulePFXEditorClick(Sender: TObject); // @addr $791C18
    procedure ResourceItemClick(Sender: TObject); // @addr $791C4C
    procedure ModuleProjectEditorItemClick(Sender: TObject); // @addr $791C78
    procedure ModuleMaterialCollectionItemClick(Sender: TObject); // @addr $791CA4
    procedure ModuleLODActorLibraryItemClick(Sender: TObject); // @addr $791CD0
    procedure TilesetEditorItemClick(Sender: TObject); // @addr $791CFC
    procedure ViewMiniMapItemClick(Sender: TObject); // @addr $791D3C
    procedure ViewInTrackPointsItemClick(Sender: TObject); // @addr $791D94
    procedure AdvancedGUIEditorClick(Sender: TObject); // @addr $7920E4
    procedure EditAddToNewGroupItemClick(Sender: TObject); // @addr $792120
    procedure ModuleFontCollectionClick(Sender: TObject); // @addr $792934
    procedure ModuleCursorCollectionClick(Sender: TObject); // @addr $79295C
    procedure WindowDebugWindowClick(Sender: TObject); // @addr $792984
    procedure ModuleArrowBrushEditorClick(Sender: TObject); // @addr $7929AC
    procedure ModuleStretchBrushEditorClick(Sender: TObject); // @addr $7929D8
    procedure ModuleSelectionBrushEditorClick(Sender: TObject); // @addr $792A04
    procedure AdvancedCameraEditorClick(Sender: TObject); // @addr $792A34
    procedure ViewGridSmallItemClick(Sender: TObject); // @addr $78EA54
    procedure AdvancedCollisionEditorItemClick(Sender: TObject); // @addr $792A5C
    procedure ModuleTileCollisionTagsClick(Sender: TObject); // @addr $792A88
    procedure ModuleAngleCollisionTagsClick(Sender: TObject); // @addr $792AD0
    procedure TimerTimer(Sender: TObject); // @addr $7922B8
    procedure TwoSideLightingItemClick(Sender: TObject); // @addr $792828
    procedure AIRegionViewItemClick(Sender: TObject); // @addr $7928C4
    procedure AdvancedScenariosEditorClick(Sender: TObject); // @addr $792904
    procedure PopupMenuSelectedObjectsItemClick(Sender: TObject); // @addr $792AFC
    procedure EditViewInFrameClick(Sender: TObject); // @addr $78FB48
    procedure ModuleWatersEditorClick(Sender: TObject); // @addr $793284
    procedure PopupMenuGOEditExecuteGameObjectStateClick(Sender: TObject); // @addr $7932B4
    procedure ActionWindowFullScreenWithoutMainMenuExecute(Sender: TObject); // @addr $7932EC
    procedure WindowFullScreenWithMenuClick(Sender: TObject); // @addr $7933FC
    procedure ActionFileTestMapExecute(Sender: TObject); // @addr $7919F8
    procedure ActionFileReloadMapExecute(Sender: TObject); // @addr $793504
    procedure ViewPerformancesClick(Sender: TObject); // @addr $79362C
    procedure AdvancedCadencerSetupClick(Sender: TObject); // @addr $793660
    procedure PopupMenuGOShowStackClick(Sender: TObject); // @addr $791DD4
    procedure PopupMenuSelectGroupClick(Sender: TObject); // @addr $79202C
    procedure ModulePFXSrcEditorClick(Sender: TObject); // @addr $793680
    procedure LayerItemClick(Sender: TObject); // @addr $793784
    procedure AdvancedMemInfoClick(Sender: TObject); // @addr $793798
    procedure LayerPaletteClick(Sender: TObject); // @addr $7937A0
    procedure ArmiesViewItemClick(Sender: TObject); // @addr $791974
    procedure ViewHorizonClick(Sender: TObject); // @addr $7937E0
    procedure ModuleStateMachinesCollectionItemClick(Sender: TObject); // @addr $7937AC
    procedure LightShaderEditorClick(Sender: TObject); // @addr $793878
    procedure ViewBloomItemClick(Sender: TObject); // @addr $7938AC
    procedure ModuleBloomCollectionClick(Sender: TObject); // @addr $7938B0
    procedure ViewCoverItemClick(Sender: TObject); // @addr $7938E0
    procedure ModuleCoverEditorClick(Sender: TObject); // @addr $793954
    procedure ViewCoverPPLItemClick(Sender: TObject); // @addr $79397C
    procedure ModuleBrushMaterialCollectionClick(Sender: TObject); // @addr $7939F0
    procedure ShowSecondViewerClick(Sender: TObject); // @addr $793A1C
    procedure ScriptMenuExecuteClick(Sender: TObject); // @addr $793A34
    procedure ModuleLocaleTableClick(Sender: TObject); // @addr $793A48
    procedure MenuItemReloadGUIMaterialsClick(Sender: TObject); // @addr $793A80
    procedure MenuItemReloadSoundsClick(Sender: TObject); // @addr $793A98
    procedure MenuItemFontsClick(Sender: TObject); // @addr $793ADC
    procedure ModuleAnimationlibraryClick(Sender: TObject); // @addr $793AF4
    procedure MenuItemRestartPropertiesClick(Sender: TObject); // @addr $793B48
    procedure MenuItemSaveReplayClick(Sender: TObject); // @addr $793B6C
    procedure MenuItemMapEditCleanReplayClick(Sender: TObject); // @addr $793C28
    procedure AttachDetachMainMenu1Click(Sender: TObject); // @addr $793CD8
    procedure PopupMenuGOCatchObjectClick(Sender: TObject); // @addr $793DDC
    procedure MainMenuItemExportSnapShotBitmapClick(Sender: TObject); // @addr $793E04
    procedure MainMenuItemImportSnapShotBitmapClick(Sender: TObject); // @addr $793EB8
    procedure AdvancedMapInfoClick(Sender: TObject); // @addr $793F74
    procedure ActionCloseAppExecute(Sender: TObject); // @addr $793F8C
    procedure MainMenuItemCaptureClick(Sender: TObject); // @addr $793F94
    procedure AdvancedResetHeightFieldItemClick(Sender: TObject); // @addr $793FC8
    procedure ModuleHDRClick(Sender: TObject); // @addr $793FE8
    procedure ViewNoHDRItemClick(Sender: TObject); // @addr $793FEC
    procedure ViewPseudoHDRItemClick(Sender: TObject); // @addr $794028
    procedure ViewHDRItemClick(Sender: TObject); // @addr $794064
    procedure PopupMenuSelectGroupsUnitsClick(Sender: TObject); // @addr $79408C
    procedure ApplicationEventsActivate(Sender: TObject); // @addr $794178
    procedure ApplicationEventsDeactivate(Sender: TObject); // @addr $7941AC
    procedure AdvancedTerrainBorderClick(Sender: TObject); // @addr $7941DC
    procedure ModuleTrackPointLibraryClick(Sender: TObject); // @addr $793B20
    procedure HelpEditorHelpItemClick(Sender: TObject); // @addr $794214
    procedure MenuItemViewinAnimationViewerClick(Sender: TObject); // @addr $794268
    procedure MenuItemShowCameraTargetClick(Sender: TObject); // @addr $7942A4
    procedure MenuItemManipuliatorClick(Sender: TObject); // @addr $7942D8
    procedure MenuItemManipuliatorGroupModeClick(Sender: TObject); // @addr $794404
    procedure MenuItemManipuliatorWorldTransformClick(Sender: TObject); // @addr $79442C
    procedure MenuItemManipuliatorBoundingBoxClick(Sender: TObject); // @addr $794454
    procedure MenuItemManipuliatorScaleClick(Sender: TObject); // @addr $79447C
    procedure MenuItemManipuliatorMoveClick(Sender: TObject); // @addr $794498
    procedure MenuItemManipuliatorRotateClick(Sender: TObject); // @addr $7944B4
    procedure MenuItemManipuliatorDisabledClick(Sender: TObject); // @addr $7944D0
    procedure FileOpenPauseItemClick(Sender: TObject); // @addr $7944EC
    procedure AdvancedMapGeneratorItemClick(Sender: TObject); // @addr $7945D8
    procedure CreatePatternClick(Sender: TObject); // @addr $794600
    procedure PatternMaskViewItemClick(Sender: TObject); // @addr $794604
    procedure LayerPatternsItemClick(Sender: TObject); // @addr $794644
    procedure AdvancedModifyTilesetSeason1Click(Sender: TObject); // @addr $794CA4
    procedure ModuleLightPatternsLibraryClick(Sender: TObject); // @addr $794FE8
    procedure AdvancedMapMakerItemClick(Sender: TObject); // @addr $795008
    procedure ViewDOFItemClick(Sender: TObject); // @addr $79503C
    procedure ViewSelfShadowingTerrainItemClick(Sender: TObject); // @addr $79512C
    procedure ViewAADefaultSubItemClick(Sender: TObject); // @addr $7951A0
    procedure ViewAANoneSubItemClick(Sender: TObject); // @addr $7951C0
    procedure ViewAA2xSubItemClick(Sender: TObject); // @addr $7951E0
    procedure ViewAA2xHQSubItemClick(Sender: TObject); // @addr $795200
    procedure ViewAA4xSubItemClick(Sender: TObject); // @addr $795220
    procedure ViewAA4xHQSubItemClick(Sender: TObject); // @addr $795240
    procedure ViewTFNoneSubItemClick(Sender: TObject); // @addr $795260
    procedure ViewTFIsotropicSubItemClick(Sender: TObject); // @addr $795290
    procedure ViewTFAnisotropicSubItemClick(Sender: TObject); // @addr $7952C0
    procedure ViewTFAnisotropic4xSubItemClick(Sender: TObject); // @addr $7952F0
    procedure ViewTFAnisotropic8xSubItemClick(Sender: TObject); // @addr $795320
    procedure ViewTFAnisotropic16xSubItemClick(Sender: TObject); // @addr $795350
    procedure ViewMenuItemClick(Sender: TObject); // @addr $795380
    procedure ViewWaterLowSubItemClick(Sender: TObject); // @addr $795390
    procedure ViewWaterMediumSubItemClick(Sender: TObject); // @addr $7953E0
    procedure ViewWaterHighSubItemClick(Sender: TObject); // @addr $795430
    procedure ViewWaterUltraSubItemClick(Sender: TObject); // @addr $795480
    procedure AdvancedDecalConnectionItemClick(Sender: TObject); // @addr $795C70
    procedure AdvancedDecalRefreshClick(Sender: TObject); // @addr $795C90
    procedure ModuleWaterFieldsClick(Sender: TObject); // @addr $795D78
    procedure MenuItemManipuliatorCustAABBinSPClick(Sender: TObject); // @addr $795DA0
    procedure MenuItemManipuliatorTrackPointsClick(Sender: TObject); // @addr $795DC8
    procedure AdvancedQueryStateMachineItemClick(Sender: TObject); // @addr $795DF0
    procedure AdvancedReplaceUnitsItemClick(Sender: TObject); // @addr $795E2C
    procedure ReloadCoverLibraryClick(Sender: TObject); // @addr $795E6C
    procedure AdvancedReplaceTilesItemClick(Sender: TObject); // @addr $795E4C
    procedure ViewVSyncModeItemClick(Sender: TObject); // @addr $795EC8
    procedure AdvancedBehavioursItemClick(Sender: TObject); // @addr $7936E0
    procedure AdvancedCameraBehavioursItemClick(Sender: TObject); // @addr $793714
    procedure AdvancedCameraTargetBehavioursItemClick(Sender: TObject); // @addr $793748
    procedure ViewSSAOItemClick(Sender: TObject); // @addr $79508C
    procedure ViewFXAAItemClick(Sender: TObject); // @addr $7950DC
    procedure LayerTerrainBrushSizeIncItemClick(Sender: TObject); // @addr $795F18
    procedure LayerTerrainBrushSizeDecItemClick(Sender: TObject); // @addr $795F40
    procedure PopupMenuGOShowArgsClick(Sender: TObject); // @addr $791F00
  protected
    procedure WMSysCommand(var Message: TWMSysCommand); message WM_SYSCOMMAND; // @addr $792FA0
    procedure WMHotKey(var Message: TWMHotKey); message WM_HOTKEY; // @addr $792FC0
    procedure CNKeyDown(var Message: TWMKeyDown); message CN_KEYDOWN; // @addr $793030
    procedure CNKeyUp(var Message: TWMKeyUp); message CN_KEYUP; // @addr $793078
    procedure CNChar(var Message: TWMChar); message CN_CHAR; // @addr $793010
    procedure CNSysKeyDown(var Message: TWMSysKeyDown); message CN_SYSKEYDOWN; // @addr $7930D4
    procedure CNSysKeyUp(var Message: TWMSysKeyUp); message CN_BASE + WM_SYSKEYUP; // @addr $79311C
    procedure CNSysChar(var Message: TWMSysChar); message CN_SYSCHAR; // @addr $7930B4
  public
    FileName: AnsiString; // @offset $760
    MouseDownX: Integer; // @offset $764
    MouseDownY: Integer; // @offset $768
    ExternalMenu: TForm; // @offset $76C
    Project: TXProject; // @offset $770
    CaptureForm: TFormCapture; // @offset $774
    TerrainBrush: TXTerrainBrush; // @offset $778
    ObjectBrush: TXBrushGameObject; // @offset $78C
    constructor Create(AOwner: TComponent); override; // @addr $78C3F8
    destructor Destroy; override; // @addr $78C444
    procedure InitEditor; // @addr $78C470
    procedure LoadFromFileGameMap(const Name: AnsiString); // @addr $78DA48
    procedure SaveToFileGameMap(const Name: AnsiString); // @addr $78DB8C
    procedure FormUpdateMap; // @addr $78DE9C
    procedure SetScrollBarZPosition(Value: Integer); // @addr $78E054
    procedure SetScrollBarXPosition(Value: Integer); // @addr $78E0AC
    procedure SelectionChanged(Sender: TObject; State: TXBrushStateType); // @addr $792B98
    function IsShortCut(var Message: TWMKey): Boolean; override; // @addr $793164
    procedure ShowExternMenu; // @addr $793C38
    procedure RegisterHotKeys; // @addr $793D74
    procedure UnregisterHotKeys; // @addr $793DB8
    procedure RefreshAntiAliasingGUI; // @addr $7954D0
    procedure RefreshTextureFilteringQualityGUI; // @addr $7955BC
    procedure RefreshWaterGUI; // @addr $7956AC
    procedure RefreshViewMenuItems; // @addr $79574C
    function LastGameObject: TXGameObject; // @addr $790C08
    procedure DoMoveLeft(Obj: TXGameObject); // @addr $795F68
    procedure DoMoveRight(Obj: TXGameObject); // @addr $795F90
    procedure DoMoveUp(Obj: TXGameObject); // @addr $795FB8
    procedure DoMoveDown(Obj: TXGameObject); // @addr $795FE4
    procedure DoRotateLeft(Obj: TXGameObject); // @addr $796010
    procedure DoRotateRight(Obj: TXGameObject); // @addr $796034
    procedure DoScaleUp(Obj: TXGameObject); // @addr $796058
    procedure DoScaleDown(Obj: TXGameObject); // @addr $796088
    procedure DoScaleUpXY(Obj: TXGameObject); // @addr $7960B8
    procedure DoScaleUpZ(Obj: TXGameObject); // @addr $7960E4
    procedure DoScaleDownXY(Obj: TXGameObject); // @addr $79610C
    procedure DoScaleDownZ(Obj: TXGameObject); // @addr $796138
  end;

var
  MainForm: TMainForm;

implementation

uses frmGroupsEditor, frmObjectManagerEdit, XMisc, XBaseActor, XTerrainBorders, XSpacePartition, OSWState, OSWVectorFileObjects,
  SysUtils, Graphics, OSWApplicationFileIO, OSWSerializer, OSWCrossPlatform,
  OSWUtils, OSWGeometry, OSWScene, OSWTexture, OSWContext, OSWMisc, XMonitorApi,
  XViewer, XLan, XTypes, XConst, XRenderer, XResource, XMap, XCamera, XEditorBrushes,
  XSeason, XSeasonType, XWater, XHeightField, XRecordManager, XLocaleTable,
  XWideTable, XDMScript, debug, frmStateMachines,
  frmMapGenerator, frmClimaticZones, frmDateTime,
  frmGlobalMap, frmNewMap, frmResetHeightField, frmPalette, frmMapGen, OSWPersistentClasses,
  XPlayer, XGroup, XDecal, XTile, frmSecondViewer, frmCameraEdit, frmReplaceTiles, frmReplaceUnits,
  frmMaterialLibrary, frmDecalCollection, frmDecalConnection, frmAboutBox, frmRestartProperties, frmMapInfo,
  frmEnvironment, frmLightPattern, frmArrowBrush, frmStretchBrush, frmSelectionBrushEdit,
  frmMaterialLibraryInterfaceCollection,
  frmCameraTrackListEdit,
  frmTrackPointEdit,
  frmTrackPointLibrary, frmProperties, frmGameObjectEdit,
  frmCollision, frmTileCollisionTagCollection, frmAngleCollisionTagCollection,
  frmCursorCollection, frmBehaviours, frmChildEditor,
  frmPFXSourceEditor, frmWaters, frmWaterFields, frmInitMachine, frmTerrainBorders, frmButtonCollection,
  frmProject,
  frmTriggerEditor,
  frmLightShader, formActorEdit, frmLODActorLibrary,
  frmAnimationsLibrary, frmFontCollection,
  frmResource, frmScenarios,
  frmPFXManager,
  frmRaceList,
  frmPlayers,
  frmAIRegion, frmCadencerSetup, frmLocaleTableList, frmPHDR, frmSceneObjectInfo,
  FastMMUsageTracker, frmAIXVarsEditor, frmAIXArgsEditor, frmAIXEditor, frmOSWMaterialLibrary,
  frmCover,
  frmAnimationPreview, frmAmbientSound, frmGUIEditor,
  XTileSeason,
  frmSoundCollection, frmSoundManager, frmSoundVolumes, frmHelloScreen;

{$R *.dfm}

const
  PrintScreenHotKey = 101;
  AltPrintScreenHotKey = 102;

resourcestring
  SUntitled = 'Untitled';
  SOverwrite = 'OK to overwrite %s';
  SCaption = 'Cossacks III Editor';
  SDefaultSaveLocation = 'data\maps';
  SDefaultOpenLocation = 'data\maps';
  SWarningText = 'Save changes to %s ?';

function DefaultSaveLocation: AnsiString; // @addr $78C308
begin
  Result := ExtractFilePath(Application.ExeName) + SDefaultSaveLocation;
end;

function DefaultOpenLocation: AnsiString; // @addr $78C380
begin
  Result := ExtractFilePath(Application.ExeName) + SDefaultOpenLocation;
end;

constructor TMainForm.Create(AOwner: TComponent);
begin
  IsPerMonitorDpiAware(True);
  IsSystemDpiAware(True);
  inherited Create(AOwner);
end;

destructor TMainForm.Destroy;
begin
  UnregisterHotKeys;
  inherited Destroy;
end;

procedure TMainForm.InitEditor;
const
  SEditorIni = 'editor.ini';
  StartScript = 'startscript';
  StartThread = 'startthread';
var
  HideHelloScreen: Boolean;
  MapName, IniName: AnsiString;
  ShowConfig, SelectProfile: Boolean;
  Parser: TOSWParserEx;
begin
  ShowConfig := GetAppParamCom('showconfig', 1) > 0;
  SelectProfile := (GetAppParamCom('res', 1) > 0) or
    (GetAppParamCom('eng', 1) > 0) or (GetAppParamCom('var', 1) > 0);
  if ShowConfig or SelectProfile then
  begin
    CreateFormConfig;
    if not SelectProfile then FormConfig.ShowModal
    else
    begin
      FormConfig.InitConfigPage;
      FormConfig.SaveChanges;
    end;
    ReleaseFormConfig;
  end;
  if GetCurrentColorDepth <> 32 then
    ShowMessage('The users display settings must be set to 32-bit color depth.');
  Parser := TOSWParserEx.Create;
  if SysUtils.FileExists(OSWGetAppSaveDirectoryPath + SEditorIni) then
    IniName := OSWGetAppSaveDirectoryPath + SEditorIni
  else
    IniName := SEditorIni;
  if GetAppParamExist then IniName := GetAppParamDef('editorfileini', IniName);
  if Parser.LoadFromFile(IniName) and (Parser.GetCount > 0) then
  begin
    if Parser.GetSection(0).ReadAsBoolean('FullScreen', False) then
    begin
      Width := Screen.Width;
      Height := Screen.Height;
      Left := 0;
      Top := 0;
      WindowState := wsMaximized;
      Menu := nil;
      MainBottomPanel.Hide;
      ScrollBarZ.Hide;
      BorderStyle := bsNone;
      ActionWindowFullScreenWithoutMainMenu.Checked := True;
      if not Parser.GetSection(0).ReadAsBoolean('NoGUI', False) then AttachDetachMainMenu1.Click;
    end
    else
    begin
      if Parser.GetSection(0).ReadAsBoolean('NoGUI', False) then
      begin
        Menu := nil;
        MainBottomPanel.Hide;
        ScrollBarZ.Hide;
        ActionWindowFullScreenWithoutMainMenu.Checked := True;
      end;
      if Parser.GetSection(0).ReadAsBoolean('FixSize', False) then
      begin
        ClientWidth := Parser.GetSection(0).ReadAsInteger('FixSize.Width', ClientWidth);
        ClientHeight := Parser.GetSection(0).ReadAsInteger('FixSize.Height', ClientHeight);
        Left := Parser.GetSection(0).ReadAsInteger('FixSize.Left', 0);
        Top := Parser.GetSection(0).ReadAsInteger('FixSize.Top', 0);
        WindowState := wsNormal;
      end
      else
      begin
        if Parser.GetSection(0).ReadAsBoolean('FixPos', False) then
        begin
          ClientWidth := Parser.GetSection(0).ReadAsInteger('FixSize.Width', ClientWidth);
          ClientHeight := Parser.GetSection(0).ReadAsInteger('FixSize.Height', ClientHeight);
          Left := Parser.GetSection(0).ReadAsInteger('FixSize.Left', 0);
          Top := Parser.GetSection(0).ReadAsInteger('FixSize.Top', 0);
        end
        else
        begin
          Width := Screen.WorkAreaWidth;
          Height := Screen.WorkAreaHeight;
          Left := Screen.WorkAreaLeft;
          Top := Screen.WorkAreaTop;
        end;
        WindowState := wsMaximized;
      end;
    end;
    vConstLODFactor := Parser.GetSection(0).ReadAsSingle('ConstLODFactor', vConstLODFactor);
    HideHelloScreen := Parser.GetSection(0).ReadAsBoolean('HideHelloScreen', False);
    gLogFileEnabled := Parser.GetSection(0).ReadAsBoolean('LogFileEnabled', gLogFileEnabled);
    gLogFileRoot := Parser.GetSection(0).ReadAsBoolean('LogFileRoot', gLogFileRoot);
    gLogFileName := Parser.GetSection(0).ReadAsString('LogFileName', gLogFileName);
    if GetAppParamExist then
    begin
      HideHelloScreen := GetAppParamDef('hidehello', HideHelloScreen);
      gLogFileEnabled := GetAppParamDef('logfileenabled', gLogFileEnabled);
      gLogFileRoot := GetAppParamDef('logfileroot', gLogFileRoot);
      gLogFileName := GetAppParamDef('logfilename', gLogFileName);
    end;
    if Parser.GetSection(0).IsExists('FormStateMachines') and
       (Parser.GetSection(0).GetChild('FormStateMachines').GetCount > 0) then
    begin
      SetFrmSMDefDefModal(Parser.GetSection(0).ReadAsBoolean('FormStateMachines.DefModal', GetFrmSMDefModal));
      SetFrmSMDefDefSepar(Parser.GetSection(0).ReadAsBoolean('FormStateMachines.DefSepar', GetFrmSMDefSepar));
    end;
    if Parser.GetSection(0).ReadAsBoolean('DisableDebug', False) then DisabledLogGlobal(True);
    if Parser.GetSection(0).IsExists('FormDebug') and (Parser.GetSection(0).GetChild('FormDebug').GetCount > 0) then
    begin
      FormDebug.Top := Parser.GetSection(0).ReadAsInteger('FormDebug.Top', FormDebug.Top);
      FormDebug.Left := Parser.GetSection(0).ReadAsInteger('FormDebug.Left', FormDebug.Left);
      FormDebug.ClientWidth := Parser.GetSection(0).ReadAsInteger('FormDebug.Width', FormDebug.ClientWidth);
      FormDebug.ClientHeight := Parser.GetSection(0).ReadAsInteger('FormDebug.Height', FormDebug.ClientHeight);
    end;
  end
  else
  begin
    Width := Screen.WorkAreaWidth;
    Height := Screen.WorkAreaHeight;
    Left := Screen.WorkAreaLeft;
    Top := Screen.WorkAreaTop;
    WindowState := wsMaximized;
  end;
  if not HideHelloScreen then FormHelloScreen.Show;
  Application.ProcessMessages;
  Randomize;
  SetNullBrush(TerrainBrush);
  SaveDialog.InitialDir := DefaultSaveLocation;
  OpenDialog.InitialDir := DefaultOpenLocation;
  Project := TXProject.CreateInitialized(ViewMainPanel, '.\data\projects\project.main.prj',
    vmWindow, ViewMainPanel.Handle, Self);
  if DMScript.HasErrors and Assigned(vApplicationFileIO) and (vApplicationFileIO.FMods.FFileCount > 0) then
    ShowMessage('Warning. Error compiling scripts. Try to disable some mods via Mod Manager or verify steam cache.')
  else if DMScript.HasErrors then
    ShowMessage('Warning. Error compiling scripts. Try to verify steam cache.');
  Application.Title := Project.Resources.FLocaleTable.GetValueByKey('CORE.APP.TITLE');
  if Application.Title = '' then
  begin
    Application.Title := Application.ExeName;
    if Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE') <> '' then
      SetWindowTextW(Application.Handle, PWideChar(Project.Resources.FWideTable.GetValueByKey('CORE.APP.TITLE')));
  end;
  if SysUtils.FileExists('update.bin') then
    MoveFileEx('update.bin', 'update.exe', MOVEFILE_REPLACE_EXISTING or MOVEFILE_COPY_ALLOWED);
  Project.Viewer.SetLeft(0);
  Project.Viewer.SetTop(0);
  Project.Viewer.SetSize(ClientWidth, ClientHeight);
  if (Project.Viewer.GetBuffer <> nil) then
  begin
    Project.Viewer.GetBuffer.FogEnvironment.SetFogStart(25);
    Project.Viewer.GetBuffer.FogEnvironment.SetFogEnd(50);
    Project.Viewer.GetBuffer.FogEnvironment.SetFogDistance(fdEyeRadial);
    Project.Viewer.GetBuffer.SetBackgroundColor(0);
    Project.Viewer.GetBuffer.AmbientColor.SetColorVector(clrWhite);
    Project.Viewer.GetBuffer.SetFogEnable(True);
    Project.Viewer.GetBuffer.SetShadeModel(smSmooth);
    if not (roTwoSideLighting in Project.Viewer.GetBuffer.ContextOptions) then
      Project.Viewer.GetBuffer.SetContextOptions(Project.Viewer.GetBuffer.ContextOptions + [roTwoSideLighting]);
  end;
  Project.Viewer.SetAlign(alClient);
  Project.Viewer.SetOnMouseUp(MouseUp);
  Project.Viewer.SetOnMouseDown(MouseDown);
  Project.Viewer.SetOnMouseMove(MouseMove);
  Project.Viewer.SetOnMouseWheel(MouseWheel);
  ViewMainPanel.OnResize := Resize;
  ReleaseFormHelloScreen;
  Project.NewGameMap(128, 128, 0, 0);
  Project.Mode := pmEdit;
  Project.EditManager.FOnEditChange := SelectionChanged;
  FormUpdateMap;
  Caption := SCaption + ' - ' + '[' + SUntitled + ']';
  FileName := SUntitled;
  if (Project.Viewer.GetBuffer <> nil) then RefreshViewMenuItems;
  FormPaletteForm;
  if Parser.GetCount > 0 then MapName := Parser.GetSection(0).ReadAsString('EditorMap', '');
  if GetAppParamExist then MapName := GetAppParamDef('startmapfile', MapName);
  if MapName <> '' then LoadFromFileGameMap(MapName);
  if (Parser.GetCount > 0) and (FormDebug <> nil) then
    FormDebug.ExecuteState(Parser.GetSection(0).ReadAsString('AutoRunState', ''));
  Parser.Free;
  RegisterHotKeys;
  if (Menu = nil) or (WindowState = wsNormal) then Resize(Self);
  if GetAppParamExist then
  begin
    if GetAppParamCom(StartScript, 1) > 0 then Project.EvaluateScript(GetAppParamDef(StartScript, ''));
    if GetAppParamCom(StartThread, 1) > 0 then Project.EvaluateThread(GetAppParamDef(StartThread, ''));
  end;
end;

procedure TMainForm.FileNewExecute(Sender: TObject);
var
  SetIndex, TerrainIndex: Integer;
  SeasonIndex: TXSeasonType;
begin
  FormNewMapDlg.SeasonSetLibrary := Project.Resources.FSeasonSetLibrary;
  FormNewMapDlg.Terrain := Project.Terrain;
  FormNewMapDlg.Map := nil;
  SetIndex := Project.Resources.FSeasonSetLibrary.DefaultIndex;
  SeasonIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultIndex;
  TerrainIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.EditAllowed := False;
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if Project.EditManager.FTerrainChanged then
      case MessageDlg(Format(SWarningText, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    with FormNewMapDlg do
    begin
      Project.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
      TerrainBrush.SurfaceIndex := Project.Map.SeasonSet.DefaultSeason.DefaultIndex;
      Project.NewGameMap(cMapSizeN[MapWidthIndex], cMapSizeN[MapHeightIndex],
        TerrainBrush.SurfaceIndex, Ord(Project.Map.SeasonSet.DefaultIndex));
    end;
    Project.Mode := pmEdit;
    FormPaletteForm.PrepareList;
    if FormNewMapDlg.RandomHeightField then Project.Terrain.ResetRandomHeight;
    FormPaletteForm.BuildSelectionPalette(Sender);
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
    FileName := SUntitled;
    Caption := SCaption + ' - ' + '[' + FileName + ']';
    Project.Terrain.Update;
    Project.EditManager.FTerrainChanged := False;
    CameraEditForm.RefreshCamera;
  end
  else
  begin
    if SetIndex <> FormNewMapDlg.SeasonSetLibrary.DefaultIndex then
    begin
      Project.Map.SeasonSet.FTerrainSetLibrary.TileLibrary.Unload;
      Project.Map.SeasonSet.FTerrainSetLibrary.CliffLibrary.Unload;
      FormNewMapDlg.SeasonSetLibrary.DefaultIndex := SetIndex;
    end;
    FormNewMapDlg.SeasonSetLibrary.DefaultIndex := SetIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultIndex := SeasonIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex := TerrainIndex;
    Project.Terrain.Update;
  end;
end;

procedure TMainForm.FileOpenExecute(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    if Project.EditManager.FTerrainChanged then
      case MessageDlg(Format(SWarningText, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    LoadFromFileGameMap(OpenDialog.FileName);
  end;
end;

procedure TMainForm.LoadFromFileGameMap(const Name: AnsiString);
begin
  SetNullBrush(TerrainBrush);
  FileName := Name;
  Project.LoadFromFileGameMap(FileName, '', False);
  Project.Mode := pmEdit;
  FormNewMapDlg.SeasonSet := Project.Map.SeasonSet;
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildSelectionPalette(Self);
  FormPaletteForm.BuildTerrainsGallery(Self);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Self);
  Caption := SCaption + ' - ' + '[' + FileName + ']';
  Project.EditManager.FTerrainChanged := False;
  CameraEditForm.RefreshCamera;
end;

procedure TMainForm.SaveToFileGameMap(const Name: AnsiString);
begin
  FileName := Name;
  Project.SaveToFileGameMap(FileName);
  Caption := SCaption + ' - ' + '[' + FileName + ']';
  Project.EditManager.FTerrainChanged := False;
end;

procedure TMainForm.FileSaveExecute(Sender: TObject);
begin
  if (FileName = SUntitled) or (FileName = '') then
    FileSaveAsExecute(Sender)
  else
  begin
    Project.SaveToFileGameMap(FileName);
    Project.EditManager.FTerrainChanged := False;
  end;
end;

procedure TMainForm.FileSaveAsExecute(Sender: TObject);
begin
  with SaveDialog do
  begin
    FileName := Self.FileName;
    if Execute then
    begin
      if FileStreamExists(FileName) and
         (MessageDlg(Format(SOverwrite, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) <> mrYes) then Exit;
      Self.FileName := FileName;
      Project.SaveToFileGameMap(Self.FileName);
      Caption := SCaption + ' - ' + '[' + Self.FileName + ']';
      Project.EditManager.FTerrainChanged := False;
    end;
  end;
end;

procedure TMainForm.HelpAboutExecute(Sender: TObject);
begin
  AboutBox(Project).ShowModal;
end;

procedure TMainForm.FormUpdateMap;
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarZ.OnChange := nil;
    ScrollBarX.OnChange := nil;
    ScrollBarX.Max := Project.Terrain.FWidth div 2;
    ScrollBarX.Min := -Project.Terrain.FWidth div 2;
    ScrollBarX.Position := OSWGeometry.Round(Project.RenderTree.FCameras.FCamera.GetTargetX / Project.Terrain.FHeightField.StepX);
    ScrollBarZ.Max := Project.Terrain.FHeight div 2;
    ScrollBarZ.Min := -Project.Terrain.FHeight div 2;
    ScrollBarZ.Position := OSWGeometry.Round(Project.RenderTree.FCameras.FCamera.GetTargetY / Project.Terrain.FHeightField.StepY);
    ScrollBarZ.OnChange := ScrollBarZChange;
    ScrollBarX.OnChange := ScrollBarXChange;
  end;
end;

procedure TMainForm.SetScrollBarZPosition(Value: Integer);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarZ.OnChange := nil;
    ScrollBarZ.Position := Value;
    ScrollBarZ.OnChange := ScrollBarZChange;
  end;
end;

procedure TMainForm.SetScrollBarXPosition(Value: Integer);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarX.OnChange := nil;
    ScrollBarX.Position := Value;
    ScrollBarX.OnChange := ScrollBarXChange;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
begin
  InitEditor;
end;

procedure TMainForm.ScrollBarXChange(Sender: TObject);
begin
  Project.GetCamera.SetTargetX(ScrollBarX.Position);
end;

procedure TMainForm.ScrollBarZChange(Sender: TObject);
begin
  Project.GetCamera.SetTargetY(ScrollBarZ.Position);
end;

procedure TMainForm.CenterPanelClick(Sender: TObject);
begin
  if ScrollBarX.Enabled and ScrollBarZ.Enabled then
  begin
    ScrollBarX.Position := 0;
    ScrollBarZ.Position := 0;
  end;
  Project.GetCamera.SetTargetX(0);
  Project.GetCamera.SetTargetY(0);
end;

procedure TMainForm.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if Project.EditManager.FTerrainChanged then
    case MessageDlg(Format(SWarningText, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FileSaveExecute(Self);
      mrCancel: CanClose := False;
    end;
  if CanClose then
  begin
    Timer.Enabled := False;
    Timer.OnTimer := nil;
  end;
end;

procedure TMainForm.AdvancedTilesetMenuItemClick(Sender: TObject);
var
  SetIndex, TerrainIndex: Integer;
  SeasonIndex: TXSeasonType;
begin
  FormNewMapDlg.SeasonSetLibrary := Project.Resources.FSeasonSetLibrary;
  FormNewMapDlg.Terrain := Project.Terrain;
  FormNewMapDlg.Map := Project.Map;
  SetIndex := Project.Resources.FSeasonSetLibrary.DefaultIndex;
  SeasonIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultIndex;
  TerrainIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.EditAllowed := True;
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if FormNewMapDlg.RandomHeightField then Project.Terrain.ResetRandomHeight;
    Project.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
    if FormNewMapDlg.ChooseTerrainBlock then
      Project.Terrain.Reset(FormNewMapDlg.ComboBoxInitialTerrainBlock.ItemIndex);
    Project.Terrain.Update;
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
  end
  else
  begin
    FormNewMapDlg.SeasonSetLibrary.DefaultIndex := SetIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultIndex := SeasonIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex := TerrainIndex;
    Project.Terrain.Update;
  end;
end;

procedure TMainForm.MouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) then
    Project.MouseWheel(Sender, Shift, WheelDelta, MousePos, Handled);
end;

procedure TMainForm.MouseWheelUp(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) then
    Project.MouseWheelUp(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.MouseWheelDown(Sender: TObject; Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  if Assigned(Project) then
    Project.MouseWheelDown(Sender, Shift, MousePos, Handled);
end;

procedure TMainForm.FormDestroy(Sender: TObject);
begin
  ReleasePaletteForm;
  if SecondViewerExists then ReleaseSecondViewer;
  if Assigned(CaptureForm) then FreeAndNil(CaptureForm);
  Timer.Enabled := False;
  Timer.OnTimer := nil;
  if Assigned(Project) then FreeAndNil(Project);
end;

procedure TMainForm.ViewGridNoneItemClick(Sender: TObject);
begin
  ViewGridNoneItem.Checked := True;
  ViewGridLargeItem.Checked := False;
  ViewGridMediumItem.Checked := False;
  ViewGridSectorItem.Checked := False;
  ViewGridNormalsItem.Checked := False;
  Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewGridLargeItemClick(Sender: TObject);
begin
  ViewGridLargeItem.Checked := not ViewGridLargeItem.Checked;
  Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNone];
  if ViewGridLargeItem.Checked then
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags + [tgeLarge]
  else
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeLarge];
  ViewGridNoneItem.Checked := Project.Terrain.FHeightField.DebugFlags = [];
  if ViewGridNoneItem.Checked then Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewGridMediumItemClick(Sender: TObject);
begin
  ViewGridMediumItem.Checked := not ViewGridMediumItem.Checked;
  Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNone];
  if ViewGridMediumItem.Checked then
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags + [tgeMedium]
  else
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeMedium];
  ViewGridNoneItem.Checked := Project.Terrain.FHeightField.DebugFlags = [];
  if ViewGridNoneItem.Checked then Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewGridSectorItemClick(Sender: TObject);
begin
  ViewGridSectorItem.Checked := not ViewGridSectorItem.Checked;
  Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNone];
  if ViewGridSectorItem.Checked then
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags + [tgeSector]
  else
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeSector];
  ViewGridNoneItem.Checked := Project.Terrain.FHeightField.DebugFlags = [];
  if ViewGridNoneItem.Checked then Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewGridNormalsItemClick(Sender: TObject);
begin
  ViewGridNormalsItem.Checked := not ViewGridNormalsItem.Checked;
  Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNone];
  if ViewGridNormalsItem.Checked then
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags + [tgeNormals]
  else
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNormals];
  ViewGridNoneItem.Checked := Project.Terrain.FHeightField.DebugFlags = [];
  if ViewGridNoneItem.Checked then Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewGridSmallItemClick(Sender: TObject);
begin
  ViewGridSmallItem.Checked := not ViewGridSmallItem.Checked;
  Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeNone];
  if ViewGridSmallItem.Checked then
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags + [tgeSmall]
  else
    Project.Terrain.FHeightField.DebugFlags := Project.Terrain.FHeightField.DebugFlags - [tgeSmall];
  ViewGridNoneItem.Checked := Project.Terrain.FHeightField.DebugFlags = [];
  if ViewGridNoneItem.Checked then Project.Terrain.FHeightField.DebugFlags := [tgeNone];
end;

procedure TMainForm.ViewTerrainTexturedItemClick(Sender: TObject);
begin
  Project.Terrain.FHeightField.TerrainMode := tdmTextured;
  Project.Terrain.FHeightField.Visible := True;
  ViewTerrainTexturedItem.Checked := True;
  ViewTerrainWireframeItem.Checked := False;
  ViewTerrainHiddenItem.Checked := False;
end;

procedure TMainForm.ViewTerrainWireframeItemClick(Sender: TObject);
begin
  Project.Terrain.FHeightField.TerrainMode := tdmWireframe;
  Project.Terrain.FHeightField.Visible := True;
  ViewTerrainTexturedItem.Checked := False;
  ViewTerrainWireframeItem.Checked := True;
  ViewTerrainHiddenItem.Checked := False;
end;

procedure TMainForm.ViewTerrainHiddenItemClick(Sender: TObject);
begin
  Project.Terrain.FHeightField.TriangleCount := 0;
  Project.Terrain.FHeightField.TerrainMode := tdmHidden;
  Project.Terrain.FHeightField.Visible := False;
  ViewTerrainTexturedItem.Checked := False;
  ViewTerrainWireframeItem.Checked := False;
  ViewTerrainHiddenItem.Checked := True;
end;

procedure TMainForm.ToolsSelectionBrushSpaceItemClick(Sender: TObject);
begin
  if Project.Mode = pmEdit then
  begin
    ToolsSelectionBrushSpaceItem.Checked := True;
    Project.EditManager.SetEditBrushType(mbtNone);
    FormPaletteForm.SelectionBrushButton.Down := ToolsSelectionBrushSpaceItem.Checked;
    FormPaletteForm.RadioButtonColorNone.Checked := True;
  end;
end;

procedure TMainForm.EditClearItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Mode = pmEdit) then
    Project.EditManager.DestroyPickedGameObjects;
end;

procedure TMainForm.EditSelectAllItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Mode = pmEdit) then
  begin
    Project.EditManager.FPickedObjects.PickAllGameObjects;
    SelectionChanged(Sender, bstProcess);
    SelectionChanged(Sender, bstEnd);
    Project.EditManager.UpdatePicked;
  end;
end;

procedure TMainForm.EditSelectAllSpecialItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Mode = pmEdit) then
  begin
    Project.EditManager.FPickedObjects.PickSpecialGameObjectsByLast;
    SelectionChanged(Sender, bstProcess);
    SelectionChanged(Sender, bstEnd);
    Project.EditManager.UpdatePicked;
  end;
end;

procedure TMainForm.EditMoveLeftItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveLeft(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)))
      else if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).FPosition.Translate(VectorScale(ZVector, 0.5));
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveRightItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveRight(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)))
      else if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).FPosition.Translate(VectorScale(ZVector, -0.5));
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveUp(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoMoveDown(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveLeftUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveLeft(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
        DoMoveUp(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
      end;
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveLeftDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveLeft(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
        DoMoveDown(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
      end;
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveRightUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveRight(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
        DoMoveUp(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
      end;
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditMoveRightDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        DoMoveRight(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
        DoMoveDown(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
      end;
    Project.EditManager.FTransformEvent := eteMove;
  end;
end;

procedure TMainForm.EditRotateLeftItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoRotateLeft(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)))
      else if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).TexRollAngle :=
          TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).TexRollAngle + 1;
    Project.EditManager.FTransformEvent := eteRotate;
  end;
end;

procedure TMainForm.EditRotateRightItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoRotateRight(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)))
      else if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXDecal then
        TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).TexRollAngle :=
          TXDecal(Project.EditManager.FPickedObjects.GetPickedObject(I)).TexRollAngle - 1;
    Project.EditManager.FTransformEvent := eteRotate;
  end;
end;

procedure TMainForm.EditScaleUpItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUp(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditScaleDownItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDown(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditScaleUpXYItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUpXY(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditScaleDownXYItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDownXY(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditScaleUpZItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleUpZ(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditScaleDownZItemClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
        DoScaleDownZ(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
  end;
end;

procedure TMainForm.EditCycleMainViewNextItemClick(Sender: TObject);
var
  Obj: TXGameObject;
  I: Integer;
begin
  Obj := LastGameObject;
  if Obj = nil then Exit;
  for I := Obj.GetIndex + 1 to Project.SpacePartition.GetCount - 1 do
    if Project.SpacePartition.Get(I) is TXGameObject then
    begin
      Project.EditManager.FPickedObjects.ClearPickedObjects;
      Project.EditManager.FPickedObjects.PickObject(Project.SpacePartition.Get(I));
      Project.EditManager.UpdatePicked;
      EditViewInFrame.Click;
      Break;
    end;
end;

procedure TMainForm.EditCycleMainViewPreviousItemClick(Sender: TObject);
var
  Obj: TXGameObject;
  I: Integer;
begin
  Obj := LastGameObject;
  if Obj = nil then Exit;
  for I := Obj.GetIndex - 1 downto 0 do
    if Project.SpacePartition.Get(I) is TXGameObject then
    begin
      Project.EditManager.FPickedObjects.ClearPickedObjects;
      Project.EditManager.FPickedObjects.PickObject(Project.SpacePartition.Get(I));
      Project.EditManager.UpdatePicked;
      EditViewInFrame.Click;
      Break;
    end;
end;

procedure TMainForm.EditViewInPropertyEditorItemClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if Project.Mode <> pmEdit then Exit;
  Obj := LastGameObject;
  if (Obj <> nil) and (Obj.FObjectData <> nil) then
  begin
    FormProperties.ClassProperties := Obj.FObjectData;
    FormProperties.AnimationsLibrary := Project.Resources.FAnimationsLibrary;
    FormProperties.DisableControls;
    FormProperties.ShowModal;
    FormProperties.EnableControls;
    FormProperties.ClassProperties := nil;
    Obj.SetRunProperties(Obj.FObjectData, Obj.FPosition.GetAsAffineVector,
      nil, nil, nil, nil, nil, nil, nil);
    for I := Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 downto 0 do
      if (Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject) and
         (Obj <> Project.EditManager.FPickedObjects.GetPickedObject(I)) and
         (TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).FObjectData <> nil) and
         (TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).FObjectData.FPrototype =
          Obj.FObjectData.FPrototype) then
        TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).SetRunProperties(
          TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).FObjectData,
          TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).FPosition.GetAsAffineVector,
          nil, nil, nil, nil, nil, nil, nil);
  end;
end;

procedure TMainForm.EditViewInFrameClick(Sender: TObject);
var
  Count, I: Integer;
  Center: TVector;
  Obj: TXGameObject;
begin
  if Project.Mode = pmEdit then
  begin
    Count := 0;
    Center := NullHmgVector;
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        Obj := TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I));
        Inc(Count);
        Center := VectorAdd(Center, Obj.GetAbsolutePosition);
      end;
    if Count > 0 then
      Project.Camera.TargetObject.FPosition.SetAsVector(VectorScale(Center, 1 / Count));
  end;
end;

procedure TMainForm.EditSelectInToolPaletteItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewFogEffectsItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewFogEffectsItem.Checked := not ViewFogEffectsItem.Checked;
    Project.Viewer.GetBuffer.FogEnable := ViewFogEffectsItem.Checked;
  end;
end;

procedure TMainForm.ViewUnitsItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewUnitsItem.Checked := not ViewUnitsItem.Checked;
    Project.SpacePartition.Visible := ViewUnitsItem.Checked;
  end;
end;

procedure TMainForm.ViewWaterItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewShadowsItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.ShadowEnable := not Project.RenderTree.ShadowEnable;
    ViewShadowsItem.Checked := Project.RenderTree.ShadowEnable;
  end;
end;

procedure TMainForm.ViewLightingItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewLightingItem.Checked := not ViewLightingItem.Checked;
    Project.Viewer.GetBuffer.Lighting := ViewLightingItem.Checked;
  end;
end;

procedure TMainForm.ViewSkyItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewSkyItem.Checked := not ViewSkyItem.Checked;
    Project.RenderTree.Environment.Sky.SkyVisible := ViewSkyItem.Checked;
  end;
end;

procedure TMainForm.ViewCloudItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewCloudItem.Checked := not ViewCloudItem.Checked;
    Project.RenderTree.Environment.FCloudsBlock.Visible := ViewCloudItem.Checked;
  end;
end;

procedure TMainForm.ViewSunItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewSunItem.Checked := not ViewSunItem.Checked;
    if not ViewSunItem.Checked then
    begin
      Project.RenderTree.Environment.FLensFlare.Visible := False;
      Project.RenderTree.Environment.TexturedFlare.Visible := False;
    end
    else if Project.RenderTree.Environment.LensFlareTextured then
    begin
      Project.RenderTree.Environment.FLensFlare.Visible := False;
      Project.RenderTree.Environment.TexturedFlare.Visible := True;
    end
    else
    begin
      Project.RenderTree.Environment.FLensFlare.Visible := True;
      Project.RenderTree.Environment.TexturedFlare.Visible := False;
    end;
  end;
end;

procedure TMainForm.ViewSedimentItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewSedimentItem.Checked := not ViewSedimentItem.Checked;
    Project.RenderTree.Environment.FParticleCubeManager.FVisible := ViewSedimentItem.Checked;
  end;
end;

procedure TMainForm.ViewTimeItemClick(Sender: TObject);
begin
  ViewTimeItem.Checked := not ViewTimeItem.Checked;
  if Assigned(Project) then Project.DateTimeManager.FEnabled := ViewTimeItem.Checked;
end;

procedure TMainForm.Resize(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.BeginUpdate;
    Project.Viewer.SetSize(ViewMainPanel.ClientWidth, ViewMainPanel.ClientHeight);
    Project.Viewer.EndUpdate;
    Project.Resize(Sender);
    RegisterHotKeys;
  end;
end;

procedure TMainForm.EnvironmentItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    EnvironmentForm.Environment := Project.RenderTree.Environment;
    EnvironmentForm.Show;
  end;
end;

procedure TMainForm.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(Project) then
    Project.MouseDown(Sender, Button, Shift, X, Y);
  MouseDownX := X;
  MouseDownY := Y;
end;

procedure TMainForm.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

  procedure CopyItem(Dest, Source: TMenuItem);
  var
    I: Integer;
    Item: TMenuItem;
  begin
    Dest.Caption := Source.Caption;
    Dest.OnClick := Source.OnClick;
    Dest.ShortCut := Source.ShortCut;
    Dest.Default := Source.Default;
    Dest.Visible := Source.Visible;
    Dest.Checked := Source.Checked;
    Dest.RadioItem := Source.RadioItem;
    Dest.Enabled := Source.Enabled;
    Dest.GroupIndex := Source.GroupIndex;
    Dest.Tag := Source.Tag;
    Dest.AutoCheck := Source.AutoCheck;
    Dest.Action := Source.Action;
    Dest.AutoHotkeys := Source.AutoHotkeys;
    Dest.AutoLineReduction := Source.AutoLineReduction;
    Dest.Break := Source.Break;
    Dest.ImageIndex := Source.ImageIndex;
    Dest.Hint := Source.Hint;
    for I := 0 to Source.Count - 1 do
    begin
      Item := TMenuItem.Create(nil);
      Dest.Add(Item);
      CopyItem(Item, Source[I]);
    end;
  end;

var
  I: Integer;
  Obj: TXGameObject;
  Item: TMenuItem;
begin
  if Assigned(Project) then
  begin
    Project.MouseUp(Sender, Button, Shift, X, Y);
    if ([] = Shift) and (Button = mbRight) and (X = MouseDownX) and (Y = MouseDownY) and (Project.Mode = pmEdit) then
    begin
      Obj := LastGameObject;
      PopupMenuGOEditExecuteGameObjectState.Clear;
      if Assigned(Obj) then
      begin
        PopupMenuGOEditExecuteGameObjectState.Caption := Obj.GetBaseName + '  [' + Obj.GetCustomName + ']';
        PopupMenuGOEditExecuteGameObjectState.Enabled := True;
        PopupMenuGOEditViewInPropertyEditor.Enabled := True;
        PopupMenuGOEditViewInActorEditor.Enabled := True;
        PopupMenuGOEditViewInMaterialEditor.Enabled := True;
        PopupMenuGOEditViewInChildrenEditor.Enabled := True;
        PopupMenuGOEditViewInGameObjectEditor.Enabled := True;
        PopupMenuGOEditViewInTrackPointsEditor.Enabled := True;
        if Obj.GetStateMachineEnabled then
          for I := 0 to Obj.GetStateMachine.StateCount - 1 do
          begin
            Item := TMenuItem.Create(nil);
            Item.Caption := Obj.GetStateMachine.GetStates(I).FName;
            Item.Tag := Integer(Obj);
            Item.OnClick := PopupMenuGOEditExecuteGameObjectStateClick;
            PopupMenuGOEditExecuteGameObjectState.Add(Item);
          end;
      end
      else
      begin
        PopupMenuGOEditExecuteGameObjectState.Caption := '<none>';
        PopupMenuGOEditExecuteGameObjectState.Enabled := False;
        PopupMenuGOEditViewInPropertyEditor.Enabled := False;
        PopupMenuGOEditViewInActorEditor.Enabled := False;
        PopupMenuGOEditViewInMaterialEditor.Enabled := False;
        PopupMenuGOEditViewInChildrenEditor.Enabled := False;
        PopupMenuGOEditViewInGameObjectEditor.Enabled := False;
        PopupMenuGOEditViewInTrackPointsEditor.Enabled := False;
      end;
      PopupMenuGOEditMainMenu.Clear;
      for I := 0 to MainMenu.Items.Count - 1 do
      begin
        Item := TMenuItem.Create(nil);
        PopupMenuGOEditMainMenu.Add(Item);
        CopyItem(Item, MainMenu.Items[I]);
      end;
      PopupMenuGameObjectEdit.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
    end;
  end;
end;

procedure TMainForm.MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  Tile: TXTileBlock;
begin
  if Assigned(Project) and (X >= 0) and (Y >= 0) and
     (X < Project.Viewer.Width) and (Y < Project.Viewer.Height) then
  begin
    Project.MouseMove(Sender, Shift, X, Y);
    if OSWGeometry.Round(Project.Camera.GetTargetX) <> ScrollBarX.Position then
      SetScrollBarXPosition(OSWGeometry.Round(Project.Camera.GetTargetX));
    if OSWGeometry.Round(Project.Camera.GetTargetY) <> ScrollBarZ.Position then
      SetScrollBarZPosition(OSWGeometry.Round(Project.Camera.GetTargetY));
    StatusBar.Panels[0].Text := Format('(x:%0.3f y:%0.3f Z:%0.3f)',
      [Project.FMouseTerrainPosition[0], Project.FMouseTerrainPosition[2], -Project.FMouseTerrainPosition[1]]);
    if Project.Terrain.FHeightField.IsCachedInfo then
    begin
      Tile := Project.Terrain.FHeightField.GetNoCachedTileBlock(Project.FMouseTerrainPosition[0], -Project.FMouseTerrainPosition[1]);
      if Assigned(Tile) then StatusBar.Panels[3].Text := Tile.FTileBlockName
      else StatusBar.Panels[3].Text := '';
    end
    else StatusBar.Panels[3].Text := '';
  end;
end;

procedure TMainForm.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(Project) then
    Project.KeyDown(Sender, Key, Shift);
end;

procedure TMainForm.KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Assigned(Project) then
    Project.KeyUp(Sender, Key, Shift);
end;

procedure TMainForm.KeyPress(Sender: TObject; var Key: Char);
begin
  if Assigned(Project) then
    Project.KeyPress(Sender, Key);
end;

procedure TMainForm.ViewGLSLShaderItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.ShadowMap.LightShader.Enabled := not Project.RenderTree.ShadowMap.LightShader.Enabled;
    ViewGLSLShaderItem.Checked := Project.RenderTree.ShadowMap.LightShader.Enabled;
  end;
end;

procedure TMainForm.ModuleRacesEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormRaceList.ClassRaces := Project.GetRaces;
    FormRaceList.ShowModal;
    FormRaceList.ClassRaces := nil;
  end;
end;

procedure TMainForm.ModuleActorEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModulePropertyEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModuleMaterialEditorItemClick(Sender: TObject);
begin
end;

procedure TMainForm.AdvancedPlayerEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormPlayers.SetPlayers(Project.Players);
    FormPlayers.Show;
  end;
end;

procedure TMainForm.ProjectRestartItemClick(Sender: TObject);
begin
  FormNewMapDlg.EditAllowed := False;
  if Project.EditManager.FTerrainChanged then
    case MessageDlg(Format(SWarningText, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FileSaveExecute(Self);
      mrCancel: Exit;
    end;
  SetNullBrush(TerrainBrush);
  Project.LoadFromFileProject('.\data\projects\project.main.prj');
  Project.NewGameMap(128, 128, 0, 0);
  Project.Mode := pmEdit;
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildTerrainsGallery(Sender);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Sender);
  FileName := SUntitled;
  Caption := SCaption + ' - ' + '[' + FileName + ']';
  Project.EditManager.FTerrainChanged := False;
end;

procedure TMainForm.EditViewInActorEditorItemClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if Project.Mode <> pmEdit then Exit;
  Obj := LastGameObject;
  if (Obj <> nil) and (Obj.GetLODActor <> nil) then
  begin
    FormEditActor.ClassLODActor := Obj.GetLODActor;
    FormEditActor.ShowModal;
    FormEditActor.ClassLODActor := nil;
    for I := Project.SpacePartition.GetCount - 1 to 0 do
      if Project.SpacePartition.Get(I) is TXGameObject then
        if TXGameObject(Project.SpacePartition.Get(I)).GetLODActor = Obj.GetLODActor then
          Obj.SetRunProperties(Obj.FObjectData, Obj.FPosition.GetAsAffineVector,
            nil, nil, nil, nil, nil, nil, nil);
  end;
end;

procedure TMainForm.EditViewInMaterialEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project.Mode = pmEdit then
  begin
    Obj := LastGameObject;
    if Obj <> nil then
    begin
      FormMaterialLibrary.ClassMaterialLibrary :=
        gProject.Resources.LODActorLibrary.LibItemsByName[Obj.GetLODActor.LibActorName].MaterialLibraryInterface;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.ItemIndex := Obj.GetLibMaterial.Index;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterials.Selected[Obj.GetLibMaterial.Index] := True;
      FormMaterialLibrary.ListBoxFrmMaterialLibraryMaterialsClick(Sender);
      FormMaterialLibrary.ShowModal;
      FormMaterialLibrary.ClassMaterialLibrary := nil;
    end;
  end;
end;

function TMainForm.LastGameObject: TXGameObject;
begin
  Result := nil;
  if Assigned(Project) and (Project.EditManager.FPickedObjects.CountOfPickedObjects > 0) and
    (Project.EditManager.FPickedObjects.GetPickedObject(Project.EditManager.FPickedObjects.CountOfPickedObjects - 1) is TXGameObject) then
      Result := TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(Project.EditManager.FPickedObjects.CountOfPickedObjects - 1));
end;

procedure TMainForm.EditViewInChildrenEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
  Editor: TfrmChildrenEditor;
begin
  if Project.Mode = pmEdit then
  begin
    Obj := LastGameObject;
    Editor := TfrmChildrenEditor.Create(nil);
    if (Editor <> nil) and (Obj <> nil) then
    begin
      Editor := TfrmChildrenEditor.Create(nil);
      Editor.SetGameObject(Obj);
      Editor.ShowModal;
      Editor.Destroy;
    end;
  end;
end;

procedure TMainForm.ViewScreenShotItemClick(Sender: TObject);
var
  ImageName: AnsiString;
  ScaleX, ScaleY: Single;
  Camera: TOSWCamera;
  ViewerWidth, ViewerHeight: Integer;
  FogStart, FogEnd: Single;
  FogMode: TFogMode;
  FogDistance: TFogDistance;
  BackgroundColor: TColor;
  ContextOptions: TContextOptions;
  FaceCulling, FogEnable, Lighting: Boolean;
  ShadeModel: TOSWShadeModel;
  FogColor, AmbientColor: TVector;
  Bitmap: TBitmap;
begin
  if Assigned(Project) then
  begin
    DateTimeToString(ImageName, 'yy.mm.dd.hh.nn.ss', Now);
    ImageName := 'screenshots\' + ImageName + '.bmp';
    ScaleX := Project.Camera.SceneScaleX;
    ScaleY := Project.Camera.SceneScaleY;
    Camera := Project.RenderTree.MiniMap.PBuffer.Camera;
    ViewerWidth := Project.RenderTree.MiniMap.PBuffer.Width;
    ViewerHeight := Project.RenderTree.MiniMap.PBuffer.Height;
    FogColor := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.Channels;
    FogStart := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart;
    FogEnd := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd;
    FogMode := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode;
    FogDistance := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance;
    BackgroundColor := Project.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor;
    AmbientColor := Project.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.Channels;
    ContextOptions := Project.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions;
    FaceCulling := Project.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling;
    FogEnable := Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnable;
    Lighting := Project.RenderTree.MiniMap.PBuffer.Buffer.Lighting;
    ShadeModel := Project.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel;

    Project.Camera.SceneScaleX := (Project.Viewer.Width * 2 / Project.Viewer.Width) * ScaleX;
    Project.Camera.SceneScaleY := (Project.Viewer.Height * 2 / Project.Viewer.Height) * ScaleY;
    Project.RenderTree.MiniMap.PBuffer.Camera := Project.Camera;
    Project.RenderTree.MiniMap.PBuffer.Width := Project.Viewer.Width * 2;
    Project.RenderTree.MiniMap.PBuffer.Height := Project.Viewer.Height * 2;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.SetColorVector(Project.Viewer.GetBuffer.FogEnvironment.FogColor.Channels);
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart := Project.Viewer.GetBuffer.FogEnvironment.FogStart;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd := Project.Viewer.GetBuffer.FogEnvironment.FogEnd;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode := Project.Viewer.GetBuffer.FogEnvironment.FogMode;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance := Project.Viewer.GetBuffer.FogEnvironment.FogDistance;
    Project.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor := Project.Viewer.GetBuffer.BackgroundColor;
    Project.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.SetColorVector(Project.Viewer.GetBuffer.AmbientColor.Channels);
    Project.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions := Project.Viewer.GetBuffer.ContextOptions;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling := Project.Viewer.GetBuffer.FaceCulling;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnable := Project.Viewer.GetBuffer.FogEnable;
    Project.RenderTree.MiniMap.PBuffer.Buffer.Lighting := Project.Viewer.GetBuffer.Lighting;
    Project.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel := Project.Viewer.GetBuffer.ShadeModel;
    Project.RenderTree.MiniMap.PBuffer.Render(nil);
    Bitmap := Project.RenderTree.MiniMap.PBuffer.Buffer.CreateSnapshotBitmap;
    Bitmap.SaveToFile(ImageName);
    Bitmap.Free;

    Project.Camera.SceneScaleX := ScaleX;
    Project.Camera.SceneScaleY := ScaleY;
    Project.RenderTree.MiniMap.PBuffer.Camera := Camera;
    Project.RenderTree.MiniMap.PBuffer.Width := ViewerWidth;
    Project.RenderTree.MiniMap.PBuffer.Height := ViewerHeight;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogColor.SetColorVector(FogColor);
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogStart := FogStart;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogEnd := FogEnd;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogMode := FogMode;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnvironment.FogDistance := FogDistance;
    Project.RenderTree.MiniMap.PBuffer.Buffer.BackgroundColor := BackgroundColor;
    Project.RenderTree.MiniMap.PBuffer.Buffer.AmbientColor.SetColorVector(AmbientColor);
    Project.RenderTree.MiniMap.PBuffer.Buffer.ContextOptions := ContextOptions;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FaceCulling := FaceCulling;
    Project.RenderTree.MiniMap.PBuffer.Buffer.FogEnable := FogEnable;
    Project.RenderTree.MiniMap.PBuffer.Buffer.Lighting := Lighting;
    Project.RenderTree.MiniMap.PBuffer.Buffer.ShadeModel := ShadeModel;
  end;
end;

procedure TMainForm.AdvancedObjectManagerItemClick(Sender: TObject);
begin
  if Project.Mode = pmEdit then
  begin
    ObjectManagerForm.Players := Project.Players;
    ObjectManagerForm.ShowModal;
    ObjectManagerForm.Players := nil;
  end;
end;

procedure TMainForm.AdvancedGroupsEditorItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    FormGroups.SetPlayers(Project.Players);
    FormGroups.Show;
  end;
end;

procedure TMainForm.AdvancedTriggerEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormTriggerEditor.SetProject(Project);
    FormTriggerEditor.Show;
  end;
end;

procedure TMainForm.AdvancedCameraTrackEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    CameraTrackListEditForm.SetTrackList(Project.CameraTrackList);
    CameraTrackListEditForm.Show;
  end;
end;

procedure TMainForm.EditViewInGameObjectEditorItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project.Mode = pmEdit then
  begin
    Obj := LastGameObject;
    if (Project <> nil) and (Obj <> nil) and Obj.GetStateMachineEnabled then
    begin
      GameObjectEditorForm.GameObject := Obj;
      GameObjectEditorForm.Show;
    end;
  end;
end;

procedure TMainForm.ModuleSoundVolumesClick(Sender: TObject);
begin
  FormSoundVolumes.SoundVolumes := Project.SoundVolumes;
  FormSoundVolumes.Project := Project;
  FormSoundVolumes.Show;
end;

procedure TMainForm.ModuleAmbientSoundClick(Sender: TObject);
begin
  FormAmbientSound.SetAmbientSound(Project.AmbientSound);
  FormAmbientSound.Show;
end;

procedure TMainForm.ModuleSoundCollectionClick(Sender: TObject);
begin
  FormSoundCollection.ClassSoundCollection := Project.Resources.SoundLibraryCollection;
  FormSoundCollection.Show;
end;

procedure TMainForm.ModuleSoundManagerClick(Sender: TObject);
begin
  FormSoundManager.SoundManager := Project.SoundManager;
  FormSoundManager.Show;
end;

procedure TMainForm.ModuleDecalCollectionClick(Sender: TObject);
begin
  FormDecalCollection.DecalCollection := Project.Resources.DecalCollection;
  FormDecalCollection.Show;
end;

procedure TMainForm.ModuleButtonCollectionClick(Sender: TObject);
begin
  FormButtonCollection.ClassButtonCollection := Project.Resources.ButtonCollection;
  FormButtonCollection.ShowModal;
end;

procedure TMainForm.AdvancedAIRegionClick(Sender: TObject);
begin
  FormAIRegion.SetManager(Project.AIRegionManager);
  FormAIRegion.Show;
end;

procedure TMainForm.CollisionViewItemClick(Sender: TObject);
begin
  CollisionViewItem.Checked := not CollisionViewItem.Checked;
  if Assigned(Project) then
  begin
    Project.RenderTree.WorldViewer.Visible := CollisionViewItem.Checked or TopologyViewItem.Checked;
    Project.RenderTree.WorldViewer.FWorldViewerCollisionVisible := CollisionViewItem.Checked;
  end;
end;

procedure TMainForm.TopologyViewItemClick(Sender: TObject);
begin
  TopologyViewItem.Checked := not TopologyViewItem.Checked;
  if Assigned(Project) then
  begin
    Project.RenderTree.WorldViewer.Visible := CollisionViewItem.Checked or TopologyViewItem.Checked;
    Project.RenderTree.WorldViewer.FWorldViewerTopologyVisible := TopologyViewItem.Checked;
  end;
end;

procedure TMainForm.ArmiesViewItemClick(Sender: TObject);
begin
  ArmiesViewItem.Checked := not ArmiesViewItem.Checked;
  if Assigned(Project) then
  begin
    Project.RenderTree.ArmiesViewer.Visible := ArmiesViewItem.Checked;
    Project.RenderTree.ArmiesViewer.FPlayers := Project.Players;
  end;
end;

procedure TMainForm.AdvancedInitMachineEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormInitMachine.SetProject(Project);
    FormInitMachine.Show;
  end;
end;

procedure TMainForm.ActionFileTestMapExecute(Sender: TObject);
var
  Paused: Boolean;
  Targets: TPersistentObjectList;
  I: Integer;
  Obj: TOSWBaseSceneObject;
begin
  if Assigned(Project) then
  begin
    if Project.EditManager.EditorBrush.Visible and Project.EditManager.EditorBrush.FShowTrackPoints and
       (Project.EditManager.EditorBrush.GetTargetsCount > 0) then
    begin
      Targets := TPersistentObjectList.Create;
      Targets.ReleaseStorageOnClear := False;
      for I := 0 to Project.EditManager.EditorBrush.GetTargetsCount - 1 do
      begin
        Obj := Project.EditManager.EditorBrush.GetTargetObjectByIndex(I).SceneObject;
        if (Obj is TXGameObject) and TXGameObject(Obj).FMoveData.FMoveFlag then Targets.Add(Obj);
      end;
    end
    else
      Targets := nil;
    FileTestMapItem.Checked := not FileTestMapItem.Checked;
    if FileTestMapItem.Checked then
    begin
      if Project.GameManager.Player = nil then
        Project.GameManager.Player := Project.Players.GetGameManagerPlayer('');
      Project.Mode := pmRun;
      ScrollBarX.Enabled := False;
      ScrollBarZ.Enabled := False;
    end
    else
    begin
      Paused := Project.GetProgressPauseMode;
      Project.Mode := pmEdit;
      Project.SetProgressPauseMode(Paused);
      ScrollBarX.Enabled := True;
      ScrollBarZ.Enabled := True;
    end;
    CameraEditForm.RefreshCamera;
    RegisterHotKeys;
    if Assigned(Targets) then
    begin
      for I := 0 to Targets.Count - 1 do
        Project.EditManager.EditorBrush.AddTargetObject(TOSWBaseSceneObject(Targets[I]));
      if Targets.Count > 0 then
      begin
        Project.EditManager.EditorBrush.Visible := True;
        Project.EditManager.EditorBrush.FShowTrackPoints := True;
      end;
      Targets.Free;
    end;
  end;
end;

procedure TMainForm.ModulePFXEditorClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormPFXManager.PFXCollection := Project.Resources.PFXCollection;
    FormPFXManager.Show;
  end;
end;

procedure TMainForm.ResourceItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormResource.Project := Project;
    FormResource.ShowModal;
  end;
end;

procedure TMainForm.ModuleProjectEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormProject.Project := Project;
    FormProject.ShowModal;
  end;
end;

procedure TMainForm.ModuleMaterialCollectionItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormMaterialLibraryInterfaceCollection.Project := Project;
    FormMaterialLibraryInterfaceCollection.ShowModal;
  end;
end;

procedure TMainForm.ModuleLODActorLibraryItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormLODActorLibrary.Project := Project;
    FormLODActorLibrary.ShowModal;
  end;
end;

procedure TMainForm.TilesetEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := Project.Terrain.HeightField.MaterialLibrary;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TMainForm.ViewMiniMapItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewMiniMapItem.Checked := not ViewMiniMapItem.Checked;
    Project.RenderTree.MiniMap.FUpdate := False;
    Project.RenderTree.MiniMap.Visible := ViewMiniMapItem.Checked;
  end;
end;

procedure TMainForm.ViewInTrackPointsItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project.Mode = pmEdit then
  begin
    Obj := LastGameObject;
    if (Obj <> nil) and (Obj.FMoveData <> nil) then
    begin
      TrackPointEditForm.SetTrack(Obj.FMoveData);
      TrackPointEditForm.Show;
    end;
  end;
end;

procedure TMainForm.PopupMenuGOShowStackClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project.Mode <> pmEdit then Exit;
  Obj := LastGameObject;
  if (Project <> nil) and (Obj <> nil) and Obj.GetStateMachineEnabled then
  begin
    ReleaseAIXVarsEditor;
    AIXVarsEditor.SetVariables(Obj.GetStateMachine.FStack);
    AIXVarsEditor.Caption := AIXVarsEditor.Caption + ' [' + Obj.GetCustomName +
      ' :: ' + Obj.GetBaseName + ']';
    AIXVarsEditor.Show;
  end;
end;

procedure TMainForm.PopupMenuGOShowArgsClick(Sender: TObject);
var
  GameObject: TXGameObject;
begin
  if Project.Mode <> pmEdit then Exit;
  GameObject := LastGameObject;
  if (Project <> nil) and Assigned(GameObject) and GameObject.GetStateMachineEnabled then
  begin
    ReleaseAIXArgsEditor;
    AIXArgsEditor.SetArguments(GameObject.GetStateMachine.FArgs);
    AIXArgsEditor.Caption := AIXArgsEditor.Caption + ' [' + GameObject.GetCustomName +
      ' :: ' + GameObject.GetBaseName + ']';
    AIXArgsEditor.Show;
  end;
end;

procedure TMainForm.PopupMenuSelectGroupClick(Sender: TObject);
var
  I: Integer;
  Obj: TXGameObject;
begin
  if Project.Mode <> pmEdit then Exit;
  for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
  begin
    if not (Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject) then Continue;
    Obj := TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I));
    if Assigned(Obj.FGroup) then
    begin
      FormGroups.SetPlayers(Project.Players);
      FormGroups.SetGroup(TXGroup(Obj.FGroup));
      FormGroups.Show;
      Exit;
    end;
  end;
  AdvancedGroupsEditorItem.Click;
end;

procedure TMainForm.AdvancedGUIEditorClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    Project.EditManager.FTerrainChanged := True;
    GUIEditor.BaseControl := Project.GuiBaseControl;
    GUIEditor.Show;
  end;
end;

procedure TMainForm.EditAddToNewGroupItemClick(Sender: TObject);
var
  I: Integer;
  Group: TXGroup;
  Player: TXPlayer;
  GroupName: AnsiString;
begin
  if Assigned(Project) then
  begin
    Group := nil;
    Player := nil;
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        if Player = nil then Player := TXPlayer(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)).FOwnerPlayer);
        if (Group = nil) and Assigned(Player) then
        begin
          GroupName := 'group' + IntToStr(Player.FGroups.Count);
          Group := Player.AddNewGroup;
          Group.GroupName := GroupName;
        end;
        if Assigned(Group) then
          Group.AddGameObject(TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I)));
      end;
    if Assigned(Group) then
    begin
      Group.CalcCentralPosition;
      FormGroups.SetPlayers(Project.Players);
      FormGroups.SetGroup(Group);
      if FormGroups.Showing then FormGroups.Close;
      FormGroups.Show;
    end;
  end;
end;

procedure TMainForm.TimerTimer(Sender: TObject);
var
  MapName: AnsiString;
begin
  if Assigned(Project) then
  begin
    StatusBar.Panels[1].Text := Format('%.*f', [1, Project.Viewer.WindowViewer.FramesPerSecond]) +
      ' T:' + IntToStr(vMeshesTriangleCount + vBordersTriangleCount) +
      ' TB:' + IntToStr(vBindTextureCount + vBordersMeshCount) +
      ' MB:' + IntToStr(vMeshesRenderCount + vBordersMeshCount) +
      ' UI:' + IntToStr(vImposterUniqCount) + ' I:' + IntToStr(vImposterRenderCount) +
      ' MPT:' + IntToStr(vMeshPoolTotalCount) + ' MP:' + IntToStr(vMeshPoolCount) +
      ' MPR:' + IntToStr(vMeshPoolRenderCount) +
      ' TPT:' + IntToStr(vMatPoolTotalCount) + ' TP:' + IntToStr(vMatPoolCount) +
      ' TPR:' + IntToStr(vMatPoolRenderCount) +
      ' SM:' + IntToStr(vSkinnedMeshesCount) + '+' + IntToStr(vGPUSkinnedMeshesCount) +
      ' SML:' + IntToStr(vSkinnedMeshesLerpCount) + '+' + IntToStr(vGPUSkinnedMeshesLerpCount) +
      ' BC:' + IntToStr(vBonesCount) + '+' + IntToStr(vGPUBonesCount) +
      ' BS:' + IntToStr(vSkinnedMeshesBlendCount) + '+' + IntToStr(vSkinnedMeshesLerpBlendCount) +
      ' BT:' + IntToStr(vTransformMeshesBlendCount) + '+' + IntToStr(vTransformMeshesLerpBlendCount);
    StatusBar.Panels[2].Text := Format('Send: %0.3f  Receive: %0.3f',
      [Project.RecordManager.BytesSent / 1024, Project.RecordManager.BytesReceived / 1024]);
    Project.CalcPerformanceLAN;
    Project.Viewer.WindowViewer.ResetPerformanceMonitor;
    if Project.FileNameGameMap <> '' then
    begin
      MapName := OptimizeFilePath(Application.ExeName, Project.FileNameGameMap);
      if not SameText(FileName, MapName) then
      begin
        FileName := MapName;
        Caption := SCaption + ' - ' + '[' + FileName + ']';
      end;
    end;
  end;
end;

procedure TMainForm.TwoSideLightingItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    TwoSideLightingItem.Checked := not TwoSideLightingItem.Checked;
    if TwoSideLightingItem.Checked then
      Project.Viewer.GetBuffer.SetContextOptions(Project.Viewer.GetBuffer.ContextOptions + [roTwoSideLighting])
    else
      Project.Viewer.GetBuffer.SetContextOptions(Project.Viewer.GetBuffer.ContextOptions - [roTwoSideLighting]);
  end;
end;

procedure TMainForm.AIRegionViewItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    AIRegionViewItem.Checked := not AIRegionViewItem.Checked;
    Project.RenderTree.AIRegionViewer.Visible := AIRegionViewItem.Checked;
  end;
end;

procedure TMainForm.AdvancedScenariosEditorClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormScenarios.SetScenarios(Project.Players.FScenarios);
    FormScenarios.Show;
  end;
end;

procedure TMainForm.ModuleFontCollectionClick(Sender: TObject);
begin
  FormFontCollection.FontCollection := Project.Resources.FontCollection;
  FormFontCollection.Show;
end;

procedure TMainForm.ModuleCursorCollectionClick(Sender: TObject);
begin
  FormCursorCollection.CursorCollection := Project.Resources.CursorsCollection;
  FormCursorCollection.Show;
end;

procedure TMainForm.WindowDebugWindowClick(Sender: TObject);
begin
  WindowDebugWindow.Checked := not WindowDebugWindow.Checked;
  DisabledLogGlobal(not WindowDebugWindow.Checked);
end;

procedure TMainForm.ModuleArrowBrushEditorClick(Sender: TObject);
begin
  FormArrowBrush.SetBrush(Project.RenderTree.ArrowBrush);
  FormArrowBrush.Show;
end;

procedure TMainForm.ModuleStretchBrushEditorClick(Sender: TObject);
begin
  FormStretchBrush.SetBrush(Project.RenderTree.StretchBrush);
  FormStretchBrush.Show;
end;

procedure TMainForm.ModuleSelectionBrushEditorClick(Sender: TObject);
begin
  SelectionBrushForm.SetBrush(Project.RenderTree.SelectionBrush);
  SelectionBrushForm.ShowModal;
end;

procedure TMainForm.AdvancedCameraEditorClick(Sender: TObject);
begin
  CameraEditForm.SetCamera(Project.GetCamera);
  CameraEditForm.Show;
end;

procedure TMainForm.AdvancedCollisionEditorItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    CollisionForm.Map := Project.Map;
    CollisionForm.Show;
  end;
end;

procedure TMainForm.ModuleTileCollisionTagsClick(Sender: TObject);
begin
  TileCollisionTagCollectionForm.SetTiles(MainForm.Project.Resources.TileBlockLibrary);
  TileCollisionTagCollectionForm.SetTags(MainForm.Project.Resources.TileCollisionTagCollection);
  TileCollisionTagCollectionForm.Show;
end;

procedure TMainForm.ModuleAngleCollisionTagsClick(Sender: TObject);
begin
  AngleCollisionTagCollectionForm.SetTags(MainForm.Project.Resources.AngleCollisionTagCollection);
  AngleCollisionTagCollectionForm.Show;
end;

procedure TMainForm.PopupMenuSelectedObjectsItemClick(Sender: TObject);
begin
  if (Project.Mode = pmEdit) and (Sender is TMenuItem) and (TObject(TMenuItem(Sender).Tag) is TXGameObject) then
  begin
    Project.EditManager.FPickedObjects.ClearPickedObjects;
    Project.EditManager.FPickedObjects.PickObject(TObject(TMenuItem(Sender).Tag));
    Project.EditManager.UpdatePicked;
    if FormPaletteForm.CheckBoxSelectionAutoRefresh.Checked then FormPaletteForm.SpeedButtonSelectRefresh.Click;
  end;
end;

procedure TMainForm.SelectionChanged(Sender: TObject; State: TXBrushStateType);
var
  I, Index: Integer;
  Item: TMenuItem;
begin
  if Project.Mode = pmEdit then
  begin
    if State = bstEnd then
    begin
      if ssShift in Project.EditManager.FMouseShift then
      begin
        PopupMenuSelectedObjects.Items.Clear;
        for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
          if TObject(Project.EditManager.FPickedObjects.FItems.Get(I)) is TXGameObject then
          begin
            Item := TMenuItem.Create(Self);
            Item.Caption := TXGameObject(Project.EditManager.FPickedObjects.FItems.Get(I)).GetBaseName +
              '  [' + TXGameObject(Project.EditManager.FPickedObjects.FItems.Get(I)).GetCustomName + ']';
            Item.Tag := Integer(Project.EditManager.FPickedObjects.FItems.Get(I));
            Item.OnClick := PopupMenuSelectedObjectsItemClick;
            PopupMenuSelectedObjects.Items.Add(Item);
          end;
        if PopupMenuSelectedObjects.Items.Count > 0 then
        begin
          Item := TMenuItem.Create(Self);
          Item.Caption := 'Selected ' + IntToStr(PopupMenuSelectedObjects.Items.Count) + ' Objects';
          Item.Default := True;
          Item.OnClick := nil;
          PopupMenuSelectedObjects.Items.Insert(0, Item);
          PopupMenuSelectedObjects.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
        end;
      end;
      if FormPaletteForm.CheckBoxSelectionAutoRefresh.Checked then FormPaletteForm.SpeedButtonSelectRefresh.Click;
    end
    else if State = bstProcess then
      for I := Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 downto 0 do
        if TObject(Project.EditManager.FPickedObjects.FItems.Get(I)) is TXGameObject then
        begin
          Index := FormPaletteForm.CheckListBoxSelectPlayers.Items.IndexOf(
            TXGameObject(Project.EditManager.FPickedObjects.FItems.Get(I)).GetPlayerName);
          if (Index >= 0) and not FormPaletteForm.CheckListBoxSelectPlayers.Checked[Index] then
            Project.EditManager.FPickedObjects.UnpickObject(TObject(Project.EditManager.FPickedObjects.FItems.Get(I)));
        end
        else if TObject(Project.EditManager.FPickedObjects.FItems.Get(I)) is TXDecal then
          if not FormPaletteForm.CheckBoxSelectDecals.Checked then
            Project.EditManager.FPickedObjects.UnpickObject(TObject(Project.EditManager.FPickedObjects.FItems.Get(I)));
  end;
end;

procedure TMainForm.WMSysCommand(var Message: TWMSysCommand);
begin
  if (Message.CmdType = SC_SCREENSAVE) or (Message.CmdType = SC_MONITORPOWER) then
    Message.Result := 0
  else inherited;
end;

procedure TMainForm.WMHotKey(var Message: TWMHotKey);
var
  Key: Word;
begin
  Message.Result := 0;
  if Assigned(Project) and (Project.Mode = pmRun) then
  begin
    if (Message.HotKey >= PrintScreenHotKey) and (Message.HotKey <= AltPrintScreenHotKey) then
    begin
      Key := VK_SNAPSHOT;
      Project.KeyDown(Self, Key, KeyboardStateToShiftState);
    end;
  end
  else
    DefaultHandler(Message);
end;

procedure TMainForm.CNChar(var Message: TWMChar);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then Message.Result := 1
  else inherited;
end;

procedure TMainForm.CNKeyDown(var Message: TWMKeyDown);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
  begin
    Project.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    ActionList.IsShortCut(Message);
  end
  else inherited;
end;

procedure TMainForm.CNKeyUp(var Message: TWMKeyUp);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
    Project.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData))
  else inherited;
end;

procedure TMainForm.CNSysChar(var Message: TWMSysChar);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then Message.Result := 1
  else inherited;
end;

procedure TMainForm.CNSysKeyDown(var Message: TWMSysKeyDown);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
  begin
    Message.Result := 1;
    Project.KeyDown(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    Exit;
  end;
  inherited;
end;

procedure TMainForm.CNSysKeyUp(var Message: TWMSysKeyUp);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
  begin
    Message.Result := 1;
    Project.KeyUp(Self, Message.CharCode, KeyDataToShiftState(Message.KeyData));
    Exit;
  end;
  DefaultHandler(Message);
end;

function TMainForm.IsShortCut(var Message: TWMKey): Boolean;
const
  AltMask = $20000000;
var
  Key: TShortCut;
  Item: TMenuItem;
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
    Result := ActionList.IsShortCut(Message)
  else
  begin
    if Active then Result := inherited IsShortCut(Message)
    else Result := ActionList.IsShortCut(Message);
    if not Result and (Menu = nil) then
    begin
      Key := Byte(Message.CharCode);
      if Key <> 0 then
      begin
        if GetKeyState(VK_SHIFT) < 0 then Inc(Key, scShift);
        if GetKeyState(VK_CONTROL) < 0 then Inc(Key, scCtrl);
        if Message.KeyData and AltMask <> 0 then Inc(Key, scAlt);
        Item := MainMenu.FindItem(Key, fkShortCut);
        if Assigned(Item) then
        begin
          Item.Click;
          Result := True;
        end;
      end;
      if not Result and (Message.KeyData and AltMask <> 0) and
         (Message.CharCode <> VK_F4) and (Message.CharCode <> 0) and (Message.CharCode <> VK_MENU) then
        if not Assigned(ExternalMenu) then ShowExternMenu
        else
        begin
          Menu := nil;
          ExternalMenu.Menu := MainMenu;
          ExternalMenu.BringToFront;
          ExternalMenu.Show;
        end;
    end;
  end;
end;

procedure TMainForm.ModuleWatersEditorClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    FormWaters.WaterManager := Project.Map.WaterManager;
    FormWaters.Show;
  end;
end;

procedure TMainForm.PopupMenuGOEditExecuteGameObjectStateClick(Sender: TObject);
begin
  if (Sender is TMenuItem) and (TObject(TMenuItem(Sender).Tag) is TXGameObject) then
    TXGameObject(TMenuItem(Sender).Tag).ExecuteState(TMenuItem(Sender).Caption);
end;

procedure TMainForm.ActionWindowFullScreenWithoutMainMenuExecute(Sender: TObject);
begin
  if WindowFullScreenWithMenu.Checked then
    ActionWindowFullScreenWithoutMainMenu.Checked := False
  else
    ActionWindowFullScreenWithoutMainMenu.Checked := not ActionWindowFullScreenWithoutMainMenu.Checked;
  WindowFullScreenWithMenu.Checked := False;
  ViewMainPanel.OnResize := nil;
  Project.Viewer.Handle := 0;
  if ActionWindowFullScreenWithoutMainMenu.Checked then
  begin
    Menu := nil;
    MainBottomPanel.Hide;
    ScrollBarZ.Hide;
    BorderStyle := bsNone;
  end
  else
  begin
    if Assigned(ExternalMenu) then ExternalMenu.Menu := nil;
    Menu := MainMenu;
    MainBottomPanel.Show;
    ScrollBarZ.Show;
    BorderStyle := bsSizeable;
  end;
  Project.Viewer.Handle := ViewMainPanel.Handle;
  ViewMainPanel.OnResize := Resize;
  Resize(ViewMainPanel);
end;

procedure TMainForm.WindowFullScreenWithMenuClick(Sender: TObject);
begin
  if ActionWindowFullScreenWithoutMainMenu.Checked then
    WindowFullScreenWithMenu.Checked := False
  else
    WindowFullScreenWithMenu.Checked := not WindowFullScreenWithMenu.Checked;
  ActionWindowFullScreenWithoutMainMenu.Checked := False;
  ViewMainPanel.OnResize := nil;
  Project.Viewer.Handle := 0;
  if Assigned(ExternalMenu) then ExternalMenu.Menu := nil;
  Menu := MainMenu;
  if WindowFullScreenWithMenu.Checked then
  begin
    MainBottomPanel.Hide;
    ScrollBarZ.Hide;
    BorderStyle := bsNone;
  end
  else
  begin
    MainBottomPanel.Show;
    ScrollBarZ.Show;
    BorderStyle := bsSizeable;
  end;
  Project.Viewer.Handle := ViewMainPanel.Handle;
  ViewMainPanel.OnResize := Resize;
  Resize(ViewMainPanel);
end;

procedure TMainForm.ActionFileReloadMapExecute(Sender: TObject);
begin
  SetNullBrush(TerrainBrush);
  Project.LoadFromFileGameMap(FileName, '', False);
  FormNewMapDlg.SeasonSet := Project.Map.SeasonSet;
  FormPaletteForm.PrepareList;
  FormPaletteForm.BuildSelectionPalette(Sender);
  FormPaletteForm.BuildTerrainsGallery(Sender);
  FormUpdateMap;
  FormPaletteForm.CorrectMainFormMenu(Sender);
  Caption := SCaption + ' - ' + '[' + FileName + ']';
  Project.EditManager.FTerrainChanged := False;
  CameraEditForm.RefreshCamera;
end;

procedure TMainForm.ViewPerformancesClick(Sender: TObject);
begin
  ViewPerformances.Checked := not ViewPerformances.Checked;
  Project.ShowPerformance(ViewPerformances.Checked, ViewPerformances.Checked,
    ViewPerformances.Checked, ViewPerformances.Checked, ViewPerformances.Checked);
end;

procedure TMainForm.AdvancedCadencerSetupClick(Sender: TObject);
begin
  FormCadencerSetup.SetProject(Project);
  FormCadencerSetup.Show;
end;

procedure TMainForm.ModulePFXSrcEditorClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project <> nil then
  begin
    FormPFXSourceEditor.PFXSourceLibrary := Project.Resources.PFXSourceLibrary;
    Obj := LastGameObject;
    if Obj <> nil then FormPFXSourceEditor.ObjectEffects := Obj.GetEffects
    else FormPFXSourceEditor.ObjectEffects := nil;
    FormPFXSourceEditor.Show;
  end;
end;

procedure TMainForm.AdvancedBehavioursItemClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  if Project <> nil then
  begin
    Obj := LastGameObject;
    if Obj <> nil then
    begin
      FormBehaviours.Behaviours := Obj.GetBehaviours;
      FormBehaviours.Show;
    end;
  end;
end;

procedure TMainForm.AdvancedCameraBehavioursItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormBehaviours.Behaviours := Project.GetCamera.GetBehaviours;
    FormBehaviours.Show;
  end;
end;

procedure TMainForm.AdvancedCameraTargetBehavioursItemClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormBehaviours.Behaviours := Project.GetCamera.TargetObject.GetBehaviours;
    FormBehaviours.Show;
  end;
end;

procedure TMainForm.LayerItemClick(Sender: TObject);
begin
  FormPaletteForm.PanelsCheck(TMenuItem(Sender).Tag);
end;

procedure TMainForm.AdvancedMemInfoClick(Sender: TObject);
begin
  ShowFastMMUsageTracker;
end;

procedure TMainForm.LayerPaletteClick(Sender: TObject);
begin
  FormPaletteForm.Show;
end;

procedure TMainForm.ModuleStateMachinesCollectionItemClick(Sender: TObject);
begin
  FormStateMachines.FProject := Project;
  FormStateMachines.SetStateMachineLibrary(Project.FMachineLibrary);
  FormStateMachines.Show;
end;

procedure TMainForm.ViewHorizonClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.HorizonRender.Enabled := not Project.RenderTree.HorizonRender.Enabled;
    ViewHorizon.Checked := Project.RenderTree.HorizonRender.Enabled;
    if Project.RenderTree.HorizonRender.Enabled then Project.RenderTree.HorizonRender.UpdateHorizonTexture;
  end;
end;

procedure TMainForm.LightShaderEditorClick(Sender: TObject);
begin
  LightShaderForm.LightShader := Project.RenderTree.ShadowMap.LightShader;
  LightShaderForm.Show;
end;

procedure TMainForm.ViewBloomItemClick(Sender: TObject);
begin
end;

procedure TMainForm.ModuleBloomCollectionClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    PHDRForm.PHDRCollection := Project.Map.FPHDRCollection;
    PHDRForm.Show;
  end;
end;

procedure TMainForm.ViewCoverItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.Terrain.FHeightField.FCoverEnabled := not Project.RenderTree.Terrain.FHeightField.FCoverEnabled;
    ViewCoverItem.Checked := Project.RenderTree.Terrain.FHeightField.FCoverEnabled;
  end;
end;

procedure TMainForm.ModuleCoverEditorClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormCover.Project := Project;
    FormCover.Show;
  end;
end;

procedure TMainForm.ViewCoverPPLItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.Terrain.FHeightField.FCoverPPLEnabled := not Project.RenderTree.Terrain.FHeightField.FCoverPPLEnabled;
    ViewCoverPPLItem.Checked := Project.RenderTree.Terrain.FHeightField.FCoverPPLEnabled;
  end;
end;

procedure TMainForm.ModuleBrushMaterialCollectionClick(Sender: TObject);
begin
  FormMaterialLibrary.ClassMaterialLibrary := Project.Resources.BrushMaterialLibrary;
  FormMaterialLibrary.ShowModal;
end;

procedure TMainForm.ShowSecondViewerClick(Sender: TObject);
begin
  FormSecondViewer(Project).Show;
end;

procedure TMainForm.ScriptMenuExecuteClick(Sender: TObject);
begin
  FormDebug.ExecuteState(TMenuItem(Sender).Hint);
end;

procedure TMainForm.ModuleLocaleTableClick(Sender: TObject);
begin
  if Assigned(Project) then
    FormLocaleTableList(Project.Resources.LocaleTable, Project.Resources.LocaleTableList).ShowModal;
end;

procedure TMainForm.MenuItemReloadGUIMaterialsClick(Sender: TObject);
begin
  Project.Resources.FButtonCollection.FMaterialLibraryInterface.FMaterialLibrary.ReloadTextures;
end;

procedure TMainForm.MenuItemReloadSoundsClick(Sender: TObject);
var
  I: Integer;
begin
  for I := Project.Resources.FSoundLibraryCollection.Count - 1 downto 0 do
    Project.Resources.FSoundLibraryCollection.GetItems(I).SoundLibrary.Samples.ReloadSoundSamples;
end;

procedure TMainForm.MenuItemFontsClick(Sender: TObject);
begin
  Project.Resources.FFontCollection.ReloadFonts;
end;

procedure TMainForm.ModuleAnimationlibraryClick(Sender: TObject);
begin
  FormAnimationsLibrary.SetAnimationsLibrary(Project.Resources.FAnimationsLibrary);
  FormAnimationsLibrary.ShowModal;
end;

procedure TMainForm.ModuleTrackPointLibraryClick(Sender: TObject);
begin
  FormTrackPointLibrary.Edit(Project.Resources.TrackPointPresets).ShowModal;
end;

procedure TMainForm.MenuItemRestartPropertiesClick(Sender: TObject);
begin
  FormRestartProperties.Project := Project;
  FormRestartProperties.ShowModal;
end;

procedure TMainForm.MenuItemSaveReplayClick(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    ShowMessage('Select original map file');
    if OpenDialog.Execute then
      Project.ReplaySaveToFile(SaveDialog.FileName, OpenDialog.FileName);
  end;
end;

procedure TMainForm.MenuItemMapEditCleanReplayClick(Sender: TObject);
begin
  Project.RecordManager.Initialize;
end;

procedure TMainForm.ShowExternMenu;
begin
  if not Assigned(ExternalMenu) then
  begin
    ExternalMenu := TForm.Create(Self);
    ExternalMenu.FormStyle := fsStayOnTop;
    ExternalMenu.BorderStyle := bsSizeToolWin;
    ExternalMenu.ClientWidth := 437;
    ExternalMenu.ClientHeight := 18;
    ExternalMenu.AutoScroll := False;
  end;
  Menu := nil;
  ExternalMenu.Menu := MainMenu;
  ExternalMenu.Show;
  ExternalMenu.BringToFront;
  RegisterHotKeys;
end;

procedure TMainForm.AttachDetachMainMenu1Click(Sender: TObject);
begin
  if BorderStyle = bsNone then
  begin
    ViewMainPanel.OnResize := nil;
    Project.Viewer.Handle := 0;
    if Assigned(ExternalMenu) and ExternalMenu.Visible then
    begin
      ExternalMenu.Hide;
      ExternalMenu.Menu := nil;
    end
    else ShowExternMenu;
    Project.Viewer.Handle := ViewMainPanel.Handle;
    ViewMainPanel.OnResize := Resize;
    Resize(ViewMainPanel);
  end;
end;

procedure TMainForm.RegisterHotKeys;
begin
  UnregisterHotKeys;
  if Assigned(Project) and (Project.Mode <> pmEdit) then
  begin
    RegisterHotKey(Handle, PrintScreenHotKey, 0, VK_SNAPSHOT);
    RegisterHotKey(Handle, AltPrintScreenHotKey, MOD_ALT, VK_SNAPSHOT);
  end;
end;

procedure TMainForm.UnregisterHotKeys;
begin
  UnregisterHotKey(Handle, PrintScreenHotKey);
  UnregisterHotKey(Handle, AltPrintScreenHotKey);
end;

procedure TMainForm.PopupMenuGOCatchObjectClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := LastGameObject;
  if Obj <> nil then TFormSceneObjectInfo.CatchObject(Obj, Project.FCadencer);
end;

procedure TMainForm.MainMenuItemExportSnapShotBitmapClick(Sender: TObject);
var
  Picture: TPicture;
begin
  if SavePictureDialog.Execute then
  begin
    Picture := TPicture.Create;
    try
      Picture.Assign(Project.SnapShotBitmap);
      Picture.SaveToFile(SavePictureDialog.FileName);
    finally
      Picture.Free;
    end;
  end;
end;

procedure TMainForm.MainMenuItemImportSnapShotBitmapClick(Sender: TObject);
var
  Picture: TPicture;
begin
  if OpenPictureDialog.Execute then
  begin
    Picture := TPicture.Create;
    try
      Picture.LoadFromFile(OpenPictureDialog.FileName);
      Project.SnapShotBitmap.Assign(Picture.Bitmap);
    finally
      Picture.Free;
    end;
  end;
end;

procedure TMainForm.AdvancedMapInfoClick(Sender: TObject);
begin
  FormMapInfo(Project).Show;
end;

procedure TMainForm.ActionCloseAppExecute(Sender: TObject);
begin
  Close;
end;

procedure TMainForm.MainMenuItemCaptureClick(Sender: TObject);
begin
  if not Assigned(CaptureForm) then CaptureForm := TFormCapture.Create(Self, Project);
  CaptureForm.Show;
end;

procedure TMainForm.AdvancedResetHeightFieldItemClick(Sender: TObject);
begin
  FormResetHeightFieldDlg.Project := Project;
  FormResetHeightFieldDlg.Show;
end;

procedure TMainForm.ModuleHDRClick(Sender: TObject);
begin
end;

procedure TMainForm.ViewNoHDRItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.HDRType := htNone;
    ViewNoHDRItem.Checked := True;
    ViewPseudoHDRItem.Checked := False;
  end;
end;

procedure TMainForm.ViewPseudoHDRItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.HDRType := htPseudoHDR;
    ViewNoHDRItem.Checked := False;
    ViewPseudoHDRItem.Checked := True;
  end;
end;

procedure TMainForm.ViewHDRItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewNoHDRItem.Checked := False;
    ViewPseudoHDRItem.Checked := False;
  end;
end;

procedure TMainForm.PopupMenuSelectGroupsUnitsClick(Sender: TObject);
var
  I, J: Integer;
  Obj: TXGameObject;
begin
  if Project.Mode = pmEdit then
    for I := 0 to Project.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
      if Project.EditManager.FPickedObjects.GetPickedObject(I) is TXGameObject then
      begin
        Obj := TXGameObject(Project.EditManager.FPickedObjects.GetPickedObject(I));
        if Assigned(Obj.FGroup) then
        begin
          Project.EditManager.FPickedObjects.ClearPickedObjects;
          for J := 0 to TXGroup(Obj.FGroup).GetCountGameObjects - 1 do
            Project.EditManager.FPickedObjects.PickObject(TXGroup(Obj.FGroup).GetGameObject(J));
          Project.EditManager.UpdatePicked;
          Exit;
        end;
      end;
end;

procedure TMainForm.ApplicationEventsActivate(Sender: TObject);
begin
  if Assigned(Project) and (Project.Mode = pmRun) then
  begin
    if Project.Cadencer.Enabled then Project.DoClipCursor(Project.FClipCursor);
    Project.DoOnActivate;
  end;
end;

procedure TMainForm.ApplicationEventsDeactivate(Sender: TObject);
begin
  if Assigned(Project) and (Project.Mode = pmRun) and (Project.RecordManager.FMode = lmNone) then
    Project.DoOnDeactivate
  else if Assigned(Project) then
    Project.DoClipCursor(False);
end;

procedure TMainForm.AdvancedTerrainBorderClick(Sender: TObject);
begin
  if Project <> nil then
  begin
    FormTerrainBorders.SetBorders(Project.RenderTree.TerrainBorders);
    FormTerrainBorders.Show;
  end;
end;

procedure TMainForm.HelpEditorHelpItemClick(Sender: TObject);
begin
  if DirectoryExists('help\') then ShowHTMLURL('help\')
  else ShowMessage('Help files not found');
end;

procedure TMainForm.MenuItemViewinAnimationViewerClick(Sender: TObject);
var
  Obj: TXGameObject;
begin
  Obj := LastGameObject;
  if Obj <> nil then
  begin
    FormAnimationPreview.Project := Project;
    FormAnimationPreview.GameObject := Obj;
    FormAnimationPreview.Show;
  end;
end;

procedure TMainForm.MenuItemShowCameraTargetClick(Sender: TObject);
begin
  Project.Camera.TargetObject.ShowAxes := not Project.Camera.TargetObject.ShowAxes;
end;

procedure TMainForm.MenuItemManipuliatorClick(Sender: TObject);
begin
  MenuItemManipuliatorGroupMode.Checked := Project.EditManager.EditorBrush.FShowGroupTransform;
  MenuItemManipuliatorWorldTransform.Checked := Project.EditManager.EditorBrush.FShowWorldTransform;
  MenuItemManipuliatorBoundingBox.Checked := Project.EditManager.EditorBrush.FShowBoundingBox;
  MenuItemManipuliatorScale.Checked := Project.EditManager.EditorBrush.FMode = ebmScale;
  MenuItemManipuliatorMove.Checked := Project.EditManager.EditorBrush.FMode = ebmMove;
  MenuItemManipuliatorRotate.Checked := Project.EditManager.EditorBrush.FMode = ebmRotate;
  MenuItemManipuliatorDisabled.Checked := Project.EditManager.EditorBrush.FMode = ebmNone;
  MenuItemManipuliatorCustAABBinSP.Checked := Project.EditManager.EditorBrush.FShowCustAABBinSP;
  MenuItemManipuliatorTrackPoints.Checked := Project.EditManager.EditorBrush.FShowTrackPoints;
end;

procedure TMainForm.MenuItemManipuliatorGroupModeClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FShowGroupTransform := not MenuItemManipuliatorGroupMode.Checked;
end;

procedure TMainForm.MenuItemManipuliatorWorldTransformClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FShowWorldTransform := not MenuItemManipuliatorWorldTransform.Checked;
end;

procedure TMainForm.MenuItemManipuliatorBoundingBoxClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FShowBoundingBox := not MenuItemManipuliatorBoundingBox.Checked;
end;

procedure TMainForm.MenuItemManipuliatorScaleClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FMode := ebmScale;
end;

procedure TMainForm.MenuItemManipuliatorMoveClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FMode := ebmMove;
end;

procedure TMainForm.MenuItemManipuliatorRotateClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FMode := ebmRotate;
end;

procedure TMainForm.MenuItemManipuliatorDisabledClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FMode := ebmNone;
end;

procedure TMainForm.FileOpenPauseItemClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    if Project.EditManager.FTerrainChanged then
      case MessageDlg(Format(SWarningText, [FileName]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
        mrYes: FileSaveExecute(Self);
        mrCancel: Exit;
      end;
    LoadFromFileGameMap(OpenDialog.FileName);
    Project.SetProgressPauseMode(True);
  end;
end;

procedure TMainForm.AdvancedMapGeneratorItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    FormMapGen.Project := Project;
    FormMapGen.Show;
  end;
end;

procedure TMainForm.CreatePatternClick(Sender: TObject);
begin
end;

procedure TMainForm.PatternMaskViewItemClick(Sender: TObject);
begin
  PatternMaskViewItem.Checked := not PatternMaskViewItem.Checked;
  if Assigned(Project) then
    Project.RenderTree.PatternMask.Visible := PatternMaskViewItem.Checked;
end;

procedure TMainForm.LayerPatternsItemClick(Sender: TObject);
begin
  FormPaletteForm.PanelsCheck(TComponent(Sender).Tag);
  FormPaletteForm.Show;
end;

procedure TMainForm.AdvancedModifyTilesetSeason1Click(Sender: TObject);
var
  SetIndex, TerrainIndex: Integer;
  SeasonIndex: TXSeasonType;
  Y, X: Integer;
  Tile: TXTileInf;

  function ReadTile(Y, X: Integer): TXTileInf;
  var
    HalfHeight, HalfWidth, Border: Integer;
  begin
    HalfHeight := Project.Terrain.TerrainData.Height div 2;
    HalfWidth := Project.Terrain.TerrainData.Width div 2;
    Border := TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width;
    if Y < -HalfHeight then
    begin
      if X < -HalfWidth then
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorthWest].GetTileInf(-Y - HalfHeight - 1, Border + X + HalfWidth)
      else if X < HalfWidth then
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorth].GetTileInf(-Y - HalfHeight - 1, X + HalfWidth)
      else
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorthEast].GetTileInf(-Y - HalfHeight - 1, X - HalfWidth);
    end
    else if Y < HalfHeight then
    begin
      if X < -HalfWidth then
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].GetTileInf(-Y + HalfHeight - 1, Border + X + HalfWidth)
      else if X < HalfWidth then
        Result := Project.Terrain.TerrainData.GetTileInf(X + HalfWidth, Y + HalfHeight)
      else
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdEast].GetTileInf(-Y + HalfHeight - 1, X - HalfWidth);
    end
    else
    begin
      if X < -HalfWidth then
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouthWest].GetTileInf(-Y + Border + HalfHeight - 1, Border + X + HalfWidth)
      else if X < HalfWidth then
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouth].GetTileInf(-Y + Border + HalfHeight - 1, X + HalfWidth)
      else
        Result := TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouthEast].GetTileInf(-Y + Border + HalfHeight - 1, X - HalfWidth);
    end;
  end;

  procedure WriteTile(Y, X: Integer; Value: TXTileInf);
  var
    HalfHeight, HalfWidth, Border: Integer;
  begin
    HalfHeight := Project.Terrain.TerrainData.Height div 2;
    HalfWidth := Project.Terrain.TerrainData.Width div 2;
    Border := TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width;
    if Y < -HalfHeight then
    begin
      if X < -HalfWidth then
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorthWest].SetTileInf(-Y - HalfHeight - 1, Border + X + HalfWidth, Value)
      else if X < HalfWidth then
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorth].SetTileInf(-Y - HalfHeight - 1, X + HalfWidth, Value)
      else
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdNorthEast].SetTileInf(-Y - HalfHeight - 1, X - HalfWidth, Value);
    end
    else if Y < HalfHeight then
    begin
      if X < -HalfWidth then
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].SetTileInf(-Y + HalfHeight - 1, Border + X + HalfWidth, Value)
      else if X < HalfWidth then
        Project.Terrain.TerrainData.SetTileInf(X + HalfWidth, Y + HalfHeight, Value)
      else
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdEast].SetTileInf(-Y + HalfHeight - 1, X - HalfWidth, Value);
    end
    else
    begin
      if X < -HalfWidth then
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouthWest].SetTileInf(-Y + Border + HalfHeight - 1, Border + X + HalfWidth, Value)
      else if X < HalfWidth then
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouth].SetTileInf(-Y + Border + HalfHeight - 1, X + HalfWidth, Value)
      else
        TXTerrainBorders(Project.Terrain.Borders).Grids[bdSouthEast].SetTileInf(-Y + Border + HalfHeight - 1, X - HalfWidth, Value);
    end;
  end;

  function ConvertBlock(Index: Integer; OldSeason: TXSeasonType): Integer;
  var
    Block: TXTileBlock;
    TileSeason: TXTileSeason;
    Name: AnsiString;
    NewIndex: Integer;
  begin
    Result := Index;
    if OldSeason <> Project.Map.SeasonSet.DefaultIndex then
    begin
      Block := Project.Map.SeasonSet.GetSeason(OldSeason).GetTileBlock(Index);
      if Block <> nil then
      begin
        TileSeason := Project.Resources.FTileSeasonLibrary.GetTileSeasonByTexName(Block.FTileBlockName);
        if TileSeason <> nil then
          Name := TileSeason.GetTexNameBySeason(Project.Map.SeasonSet.DefaultIndex);
      end;
      if Name <> '' then
      begin
        NewIndex := Project.Map.SeasonSet.GetSeason(Project.Map.SeasonSet.DefaultIndex).FindTileBlock(Name);
        if NewIndex >= 0 then Result := NewIndex;
      end;
    end;
  end;

begin
  FormNewMapDlg.SeasonSetLibrary := Project.Resources.FSeasonSetLibrary;
  FormNewMapDlg.Terrain := Project.Terrain;
  FormNewMapDlg.Map := Project.Map;
  SetIndex := Project.Resources.FSeasonSetLibrary.DefaultIndex;
  SeasonIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultIndex;
  TerrainIndex := Project.Resources.FSeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex;
  FormNewMapDlg.EditAllowed := True;
  if FormNewMapDlg.ShowModal = mrOk then
  begin
    if FormNewMapDlg.RandomHeightField then Project.Terrain.ResetRandomHeight;
    Project.Map.SetSeasonSet(FormNewMapDlg.SeasonSet);
    if FormNewMapDlg.ChooseTerrainBlock then
      Project.Terrain.Reset(FormNewMapDlg.ComboBoxInitialTerrainBlock.ItemIndex);
    for Y := -(Project.Terrain.TerrainData.Height div 2 + TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width)
      to Project.Terrain.TerrainData.Height div 2 + TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width do
      for X := -(Project.Terrain.TerrainData.Width div 2 + TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width)
        to Project.Terrain.TerrainData.Width div 2 + TXTerrainBorders(Project.Terrain.Borders).Grids[bdWest].Width do
      begin
        Tile := ReadTile(Y, X);
        Tile.Corners[0, 0] := ConvertBlock(Tile.Corners[0, 0], SeasonIndex);
        Tile.Corners[0, 1] := ConvertBlock(Tile.Corners[0, 1], SeasonIndex);
        Tile.Corners[1, 0] := ConvertBlock(Tile.Corners[1, 0], SeasonIndex);
        Tile.Corners[1, 1] := ConvertBlock(Tile.Corners[1, 1], SeasonIndex);
        WriteTile(Y, X, Tile);
      end;
    Project.Terrain.Update;
    FormPaletteForm.BuildTerrainsGallery(Sender);
    FormUpdateMap;
    FormPaletteForm.CorrectMainFormMenu(Sender);
  end
  else
  begin
    FormNewMapDlg.SeasonSetLibrary.DefaultIndex := SetIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultIndex := SeasonIndex;
    FormNewMapDlg.SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex := TerrainIndex;
    Project.Terrain.Update;
  end;
end;

procedure TMainForm.ModuleLightPatternsLibraryClick(Sender: TObject);
begin
  LightPatternForm.Project := Project;
  LightPatternForm.Show;
end;

procedure TMainForm.AdvancedMapMakerItemClick(Sender: TObject);
begin
  if GlobalMapForm.Project <> Project then GlobalMapForm.Project := Project;
  GlobalMapForm.Show;
end;

procedure TMainForm.ViewDOFItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.DOFEnable := not Project.RenderTree.DOFEnable;
    ViewDOFItem.Checked := Project.RenderTree.DOFEnable;
  end;
end;

procedure TMainForm.ViewSSAOItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.SSAOEnable := not Project.RenderTree.SSAOEnable;
    ViewSSAOItem.Checked := Project.RenderTree.SSAOEnable;
  end;
end;

procedure TMainForm.ViewFXAAItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.FXAAEnable := not Project.RenderTree.FXAAEnable;
    ViewFXAAItem.Checked := Project.RenderTree.FXAAEnable;
  end;
end;

procedure TMainForm.ViewSelfShadowingTerrainItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.RenderTree.Terrain.FHeightField.FSelfShadowing := not Project.RenderTree.Terrain.FHeightField.FSelfShadowing;
    ViewSelfShadowingTerrainItem.Checked := Project.RenderTree.Terrain.FHeightField.FSelfShadowing;
  end;
end;

procedure TMainForm.ViewAADefaultSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aaDefault);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAANoneSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aaNone);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA2xSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aa2x);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA2xHQSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aa2xHQ);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA4xSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aa4x);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewAA4xHQSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.SetAntiAliasing(aa4xHQ);
    RefreshAntiAliasingGUI;
  end;
end;

procedure TMainForm.ViewTFNoneSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfNone);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFIsotropicSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfIsotropic);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropicSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfAnisotropic);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic4xSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfAnisotropic4x);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic8xSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfAnisotropic8x);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewTFAnisotropic16xSubItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    Project.Viewer.SetTextureFilteringQuality(tfAnisotropic16x);
    Project.Resources.UnloadTextures(False);
    RefreshTextureFilteringQualityGUI;
  end;
end;

procedure TMainForm.ViewMenuItemClick(Sender: TObject);
begin
  if Assigned(Project) then RefreshViewMenuItems;
end;

procedure TMainForm.ViewWaterLowSubItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Map.WaterManager.Quality <> wrmLow) then
  begin
    Project.Map.WaterManager.SetReflectionMode(wrmLow);
    Project.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterMediumSubItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Map.WaterManager.Quality <> wrmMedium) then
  begin
    Project.Map.WaterManager.SetReflectionMode(wrmMedium);
    Project.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterHighSubItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Map.WaterManager.Quality <> wrmHigh) then
  begin
    Project.Map.WaterManager.SetReflectionMode(wrmHigh);
    Project.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.ViewWaterUltraSubItemClick(Sender: TObject);
begin
  if Assigned(Project) and (Project.Map.WaterManager.Quality <> wrmUltra) then
  begin
    Project.Map.WaterManager.SetReflectionMode(wrmUltra);
    Project.RenderTree.FTerrain.FHeightField.ChangedFlag := True;
    RefreshWaterGUI;
  end;
end;

procedure TMainForm.RefreshAntiAliasingGUI;
begin
  if Assigned(Project) then
  begin
    ViewAADefaultSubItem.Checked := False;
    ViewAANoneSubItem.Checked := False;
    ViewAA2xSubItem.Checked := False;
    ViewAA2xHQSubItem.Checked := False;
    ViewAA4xSubItem.Checked := False;
    ViewAA4xHQSubItem.Checked := False;
    case Project.GetAntiAliasing of
      aaDefault: ViewAADefaultSubItem.Checked := True;
      aaNone: ViewAANoneSubItem.Checked := True;
      aa2x: ViewAA2xSubItem.Checked := True;
      aa2xHQ: ViewAA2xHQSubItem.Checked := True;
      aa4x: ViewAA4xSubItem.Checked := True;
      aa4xHQ: ViewAA4xHQSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshTextureFilteringQualityGUI;
begin
  if Assigned(Project) then
  begin
    ViewTFNoneSubItem.Checked := False;
    ViewTFIsotropicSubItem.Checked := False;
    ViewTFAnisotropicSubItem.Checked := False;
    ViewTFAnisotropic4xSubItem.Checked := False;
    ViewTFAnisotropic8xSubItem.Checked := False;
    ViewTFAnisotropic16xSubItem.Checked := False;
    case Project.Viewer.GetTextureFilteringQuality of
      tfNone: ViewTFNoneSubItem.Checked := True;
      tfIsotropic: ViewTFIsotropicSubItem.Checked := True;
      tfAnisotropic: ViewTFAnisotropicSubItem.Checked := True;
      tfAnisotropic4x: ViewTFAnisotropic4xSubItem.Checked := True;
      tfAnisotropic8x: ViewTFAnisotropic8xSubItem.Checked := True;
      tfAnisotropic16x: ViewTFAnisotropic16xSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshWaterGUI;
begin
  if Assigned(Project) then
  begin
    ViewWaterLowSubItem.Checked := False;
    ViewWaterMediumSubItem.Checked := False;
    ViewWaterHighSubItem.Checked := False;
    ViewWaterUltraSubItem.Checked := False;
    case Project.Map.WaterManager.Quality of
      wrmLow: ViewWaterLowSubItem.Checked := True;
      wrmMedium: ViewWaterMediumSubItem.Checked := True;
      wrmHigh: ViewWaterHighSubItem.Checked := True;
      wrmUltra: ViewWaterUltraSubItem.Checked := True;
    end;
  end;
end;

procedure TMainForm.RefreshViewMenuItems;
begin
  if Assigned(Project) then
  begin
    if not Project.Terrain.FHeightField.Visible or (Project.Terrain.FHeightField.TerrainMode = tdmHidden) then
    begin
      ViewTerrainTexturedItem.Checked := False;
      ViewTerrainWireframeItem.Checked := False;
      ViewTerrainHiddenItem.Checked := True;
    end
    else if Project.Terrain.FHeightField.Visible and (Project.Terrain.FHeightField.TerrainMode = tdmWireframe) then
    begin
      ViewTerrainTexturedItem.Checked := False;
      ViewTerrainWireframeItem.Checked := True;
      ViewTerrainHiddenItem.Checked := False;
    end
    else if Project.Terrain.FHeightField.Visible and (Project.Terrain.FHeightField.TerrainMode = tdmTextured) then
    begin
      ViewTerrainTexturedItem.Checked := True;
      ViewTerrainWireframeItem.Checked := False;
      ViewTerrainHiddenItem.Checked := False;
    end;
    ViewMiniMapItem.Checked := Project.RenderTree.MiniMap.Visible;
    ViewUnitsItem.Checked := Project.SpacePartition.Visible;
    if roTwoSideLighting in Project.Viewer.GetBuffer.ContextOptions then
      TwoSideLightingItem.Checked := True
    else
      TwoSideLightingItem.Checked := False;
    ViewCoverItem.Checked := Project.RenderTree.Terrain.FHeightField.FCoverEnabled;
    ViewCoverPPLItem.Checked := Project.RenderTree.Terrain.FHeightField.FCoverPPLEnabled;
    ViewShadowsItem.Checked := Project.RenderTree.ShadowEnable;
    ViewGLSLShaderItem.Checked := Project.RenderTree.ShadowMap.LightShader.Enabled;
    ViewHorizon.Checked := Project.RenderTree.HorizonRender.Enabled;
    ViewNoHDRItem.Checked := Project.RenderTree.HDRType = htNone;
    ViewPseudoHDRItem.Checked := Project.RenderTree.HDRType = htPseudoHDR;
    ViewDOFItem.Checked := Project.RenderTree.DOFEnable;
    ViewSSAOItem.Checked := Project.RenderTree.SSAOEnable;
    ViewFXAAItem.Checked := Project.RenderTree.FXAAEnable;
    ViewSelfShadowingTerrainItem.Checked := Project.RenderTree.Terrain.FHeightField.FSelfShadowing;
    ViewLightingItem.Checked := Project.Viewer.GetBuffer.Lighting;
    ViewSkyItem.Checked := Project.RenderTree.Environment.Sky.SkyVisible;
    ViewCloudItem.Checked := Project.RenderTree.Environment.FCloudsBlock.Visible;
    ViewSunItem.Checked := Project.RenderTree.Environment.FLensFlare.Visible or
      Project.RenderTree.Environment.TexturedFlare.Visible;
    ViewSedimentItem.Checked := Project.RenderTree.Environment.FParticleCubeManager.FVisible;
    ViewFogEffectsItem.Checked := Project.Viewer.GetBuffer.FogEnable;
    AIRegionViewItem.Checked := Project.RenderTree.AIRegionViewer.Visible;
    PatternMaskViewItem.Checked := Project.RenderTree.PatternMask.Visible;
    CollisionViewItem.Checked := Project.RenderTree.WorldViewer.Visible and
      Project.RenderTree.WorldViewer.FWorldViewerCollisionVisible;
    TopologyViewItem.Checked := Project.RenderTree.WorldViewer.Visible and
      Project.RenderTree.WorldViewer.FWorldViewerTopologyVisible;
    ArmiesViewItem.Checked := Project.RenderTree.ArmiesViewer.Visible;
    ViewTimeItem.Checked := Project.DateTimeManager.FEnabled;
    RefreshAntiAliasingGUI;
    RefreshTextureFilteringQualityGUI;
    RefreshWaterGUI;
    ViewVSyncModeItem.Checked := Project.Viewer.VSyncMode = vsmSync;
  end;
end;

procedure TMainForm.AdvancedDecalConnectionItemClick(Sender: TObject);
begin
  DecalConnectionForm.Project := Project;
  DecalConnectionForm.Show;
end;

procedure TMainForm.AdvancedDecalRefreshClick(Sender: TObject);
begin
  Project.DecalSetManager.DecalSetList.LoadFromFile(Project.Resources.DecalSetListFileName);
  Project.DecalManager.Clear;
  if DecalConnectionForm.SameRoad then Project.GlobalMapGen.RandKey := DecalConnectionForm.RandKey;
  DecalConnectionForm.RandKey := Project.GlobalMapGen.RandKey;
  if DecalConnectionForm.DecalSet <> nil then
    with Project do
    begin
      DecalSetManager.BuildConnections(DecalConnectionForm.DecalSet.Name, DecalConnectionForm.Positions,
        nil, nil, False, False);
      RenderTree.HorizonRender.UpdateHorizonTexture;
    end;
end;

procedure TMainForm.ModuleWaterFieldsClick(Sender: TObject);
begin
  WaterFieldsForm.WaterFields := Project.Map.WaterFields;
  WaterFieldsForm.Show;
end;

procedure TMainForm.MenuItemManipuliatorCustAABBinSPClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FShowCustAABBinSP := not MenuItemManipuliatorCustAABBinSP.Checked;
end;

procedure TMainForm.MenuItemManipuliatorTrackPointsClick(Sender: TObject);
begin
  Project.EditManager.EditorBrush.FShowTrackPoints := not MenuItemManipuliatorTrackPoints.Checked;
end;

procedure TMainForm.AdvancedQueryStateMachineItemClick(Sender: TObject);
begin
  AIXEditor.SetStateMachine(DMScript.GetQueryMachine.FStateMachine);
  AIXEditor.SetOnEnter(nil);
  AIXEditor.SetOnExit(nil);
  AIXEditorShowModal;
end;

procedure TMainForm.AdvancedReplaceUnitsItemClick(Sender: TObject);
begin
  FormReplaceUnitsDlg.Project := Project;
  FormReplaceUnitsDlg.Show;
end;

procedure TMainForm.AdvancedReplaceTilesItemClick(Sender: TObject);
begin
  FormReplaceTilesDlg.SetProject(Project);
  FormReplaceTilesDlg.Show;
end;

procedure TMainForm.ReloadCoverLibraryClick(Sender: TObject);
begin
  with Project do
    Map.CoverManager.LoadFromTextFile(Resources.DirPath + Resources.CoverManagerFileName);
end;

procedure TMainForm.ViewVSyncModeItemClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    ViewVSyncModeItem.Checked := not ViewVSyncModeItem.Checked;
    if ViewVSyncModeItem.Checked then Project.Viewer.VSyncMode := vsmSync
    else Project.Viewer.VSyncMode := vsmNoSync;
  end;
end;

procedure TMainForm.LayerTerrainBrushSizeIncItemClick(Sender: TObject);
begin
  FormPaletteForm.TrackBarBrushSize.Position := FormPaletteForm.TrackBarBrushSize.Position + 1;
end;

procedure TMainForm.LayerTerrainBrushSizeDecItemClick(Sender: TObject);
begin
  FormPaletteForm.TrackBarBrushSize.Position := FormPaletteForm.TrackBarBrushSize.Position - 1;
end;

procedure TMainForm.DoMoveLeft(Obj: TXGameObject);
begin
  Obj.FPosition.SetCoordinate(0, Obj.FPosition.FCoords[0] - 0.1);
end;

procedure TMainForm.DoMoveRight(Obj: TXGameObject);
begin
  Obj.FPosition.SetCoordinate(0, Obj.FPosition.FCoords[0] + 0.1);
end;

procedure TMainForm.DoMoveUp(Obj: TXGameObject);
begin
  Obj.FPosition.SetCoordinate(2, Obj.FPosition.FCoords[2] - 0.1);
end;

procedure TMainForm.DoMoveDown(Obj: TXGameObject);
begin
  Obj.FPosition.SetCoordinate(2, Obj.FPosition.FCoords[2] + 0.1);
end;

procedure TMainForm.DoRotateLeft(Obj: TXGameObject);
begin
  Obj.RollAngle := Obj.RollAngle - 10;
end;

procedure TMainForm.DoRotateRight(Obj: TXGameObject);
begin
  Obj.RollAngle := Obj.RollAngle + 10;
end;

procedure TMainForm.DoScaleUp(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0.001, 0.001, 0.001);
  Obj.FScale.Translate(V);
end;

procedure TMainForm.DoScaleDown(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, -0.001, -0.001, -0.001);
  Obj.FScale.Translate(V);
end;

procedure TMainForm.DoScaleUpXY(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0.001, 0.001, 0);
  Obj.FScale.Translate(V);
end;

procedure TMainForm.DoScaleUpZ(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0, 0, 0.001);
  Obj.FScale.Translate(V);
end;

procedure TMainForm.DoScaleDownXY(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, -0.001, -0.001, 0);
  Obj.FScale.Translate(V);
end;

procedure TMainForm.DoScaleDownZ(Obj: TXGameObject);
var
  V: TAffineVector;
begin
  SetVector(V, 0, 0, -0.001);
  Obj.FScale.Translate(V);
end;

end.
