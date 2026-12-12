unit frmProperties;

interface

uses Classes, Controls, Forms, StdCtrls, CheckLst, ComCtrls, Menus, Dialogs, XProperty, XAnimation;

type
  TFormProperties = class(TForm) // @size $AFC
  published
    Properites: TPageControl; // @offset $2F8
    MainProperty: TTabSheet; // @offset $2FC
    DebugProperty: TTabSheet; // @offset $300
    DesignProperty: TTabSheet; // @offset $304
    StringProperty: TTabSheet; // @offset $308
    CollisionMaskProperty: TTabSheet; // @offset $30C
    ActorProperty: TTabSheet; // @offset $310
    MaterialProperty: TTabSheet; // @offset $314
    StateMachineProperty: TTabSheet; // @offset $318
    MiniMapProperty: TTabSheet; // @offset $31C
    InterfaceIconProperty: TTabSheet; // @offset $320
    MoveProperty: TTabSheet; // @offset $324
    RotateProperty: TTabSheet; // @offset $328
    FrameAnimationProperty: TTabSheet; // @offset $32C
    ScaleProperty: TTabSheet; // @offset $330
    DirectionUpProperty: TTabSheet; // @offset $334
    DispersitionProperty: TTabSheet; // @offset $338
    OffsetProperty: TTabSheet; // @offset $33C
    AutoChildrenProperty: TTabSheet; // @offset $340
    SelectionProperty: TTabSheet; // @offset $344
    DecalProperty: TTabSheet; // @offset $348
    CmdsProperty: TTabSheet; // @offset $34C
    CheckBoxMainPropertyEnabled: TCheckBox; // @offset $350
    CheckBoxMainPropertyStatic: TCheckBox; // @offset $354
    LabelMainPropertyCustomName: TLabel; // @offset $358
    EditMainPropertyCustomName: TEdit; // @offset $35C
    LabelMainPropertyRaceName: TLabel; // @offset $360
    EditMainPropertyRaceName: TEdit; // @offset $364
    LabelMainPropertyPlayerID: TLabel; // @offset $368
    EditMainPropertyPlayerID: TEdit; // @offset $36C
    CheckBoxDebugPropertyEnabled: TCheckBox; // @offset $370
    CheckBoxDebugPropertyStatic: TCheckBox; // @offset $374
    CheckBoxDebugPropertyDebugShowAxes: TCheckBox; // @offset $378
    CheckBoxDebugPropertyDebugShowBoundingBox: TCheckBox; // @offset $37C
    CheckBoxDesignPropertyEnabled: TCheckBox; // @offset $380
    CheckBoxDesignPropertyStatic: TCheckBox; // @offset $384
    CheckBoxDesignPropertyVisibleAtDesignTime: TCheckBox; // @offset $388
    EditDesignPropertyDesignPriority: TEdit; // @offset $38C
    LabelDesignPropertyDesignPriority: TLabel; // @offset $390
    CheckBoxStringPropertyEnabled: TCheckBox; // @offset $394
    CheckBoxStringPropertyStatic: TCheckBox; // @offset $398
    MemoStringPropertyDescription: TMemo; // @offset $39C
    LabelStringPropertyDescription: TLabel; // @offset $3A0
    ListBoxStringPropertyClassification: TListBox; // @offset $3A4
    LabelStringPropertyClassification: TLabel; // @offset $3A8
    ButtonStringPropertyClassificationAdd: TButton; // @offset $3AC
    ButtonStringPropertyClassificationRemove: TButton; // @offset $3B0
    CheckBoxCollisionMaskPropertyEnabled: TCheckBox; // @offset $3B4
    CheckBoxCollisionMaskPropertyStatic: TCheckBox; // @offset $3B8
    EditCollisionMaskPriority: TEdit; // @offset $3BC
    LabelCollisionMaskPropertyCollisionPriority: TLabel; // @offset $3C0
    EditCollisionMaskScaleFactor: TEdit; // @offset $3C4
    LabelCollisionMaskScaleFactor: TLabel; // @offset $3C8
    ButtonCollisionMaskMask: TButton; // @offset $3CC
    LabelCollisionMaskMask: TLabel; // @offset $3D0
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale: TCheckBox; // @offset $3D4
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate: TCheckBox; // @offset $3D8
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale: TCheckBox; // @offset $3DC
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate: TCheckBox; // @offset $3E0
    CheckBoxCollisionMaskLayerOptionsCloTerrain: TCheckBox; // @offset $3E4
    CheckBoxCollisionMaskLayerOptionsCloWater: TCheckBox; // @offset $3E8
    CheckBoxCollisionMaskLayerOptionsCloSky: TCheckBox; // @offset $3EC
    CheckBoxCollisionMaskOptionsCoTest: TCheckBox; // @offset $3F0
    CheckBoxCollisionMaskOptionsCoWrite: TCheckBox; // @offset $3F4
    CheckBoxCollisionMaskChildrenOptionsCoTest: TCheckBox; // @offset $3F8
    CheckBoxCollisionMaskChildrenOptionsCoWrite: TCheckBox; // @offset $3FC
    LabelCollisionMaskTestTypeOption: TLabel; // @offset $400
    ComboBoxCollisionMaskTestTypeOption: TComboBox; // @offset $404
    LabelCollisionMaskTestPriorityOption: TLabel; // @offset $408
    ComboBoxCollisionMaskTestPriorityOption: TComboBox; // @offset $40C
    LabelCollisionMaskTestClassificationUnitOption: TLabel; // @offset $410
    ComboBoxCollisionMaskTestClassificationUnitOption: TComboBox; // @offset $414
    ListBoxCollisionMaskTestClassificationUnitList: TListBox; // @offset $418
    LabelCollisionMaskTestClassificationUnitList: TLabel; // @offset $41C
    ButtonCollisionMaskTestClassificationUnitListAdd: TButton; // @offset $420
    ButtonCollisionMaskTestClassificationUnitListRemove: TButton; // @offset $424
    ComboBoxCollisionMaskTestBaseNameUnitOption: TComboBox; // @offset $428
    LabelCollisionMaskTestBaseNameUnitOption: TLabel; // @offset $42C
    ListBoxCollisionMaskTestBaseNameUnitList: TListBox; // @offset $430
    LabelCollisionMaskTestBaseNameUnitList: TLabel; // @offset $434
    ButtonCollisionMaskTestBaseNameUnitListAdd: TButton; // @offset $438
    ButtonCollisionMaskTestBaseNameUnitListRemove: TButton; // @offset $43C
    CheckBoxActorPropertyEnabled: TCheckBox; // @offset $440
    CheckBoxActorPropertyStatic: TCheckBox; // @offset $444
    CheckBoxActorPropertyRandomMeshName: TCheckBox; // @offset $448
    LabelDefaultMeshName: TLabel; // @offset $44C
    EditDefaultMeshName: TEdit; // @offset $450
    LabelUseableMeshes: TLabel; // @offset $454
    CheckBoxMaterialPropertyEnabled: TCheckBox; // @offset $458
    CheckBoxMaterialPropertyStatic: TCheckBox; // @offset $45C
    LabelMeshMaterials: TLabel; // @offset $460
    LabelUseableMaterials: TLabel; // @offset $464
    CheckBoxStateMachinePropertyEnabled: TCheckBox; // @offset $468
    CheckBoxStateMachinePropertyStatic: TCheckBox; // @offset $46C
    LabelStateMachineLoadFromFile: TLabel; // @offset $470
    OpenDialogObjectPropertyStateMachineLoadFromFile: TOpenDialog; // @offset $474
    ButtonStateMachineEdit: TButton; // @offset $478
    LabelInitStateName: TLabel; // @offset $47C
    EditInitStateName: TEdit; // @offset $480
    LabelProgressOption: TLabel; // @offset $484
    ComboBoxProgressOption: TComboBox; // @offset $488
    ComboBoxProgressChildOption: TComboBox; // @offset $48C
    LabelProgressChildOption: TLabel; // @offset $490
    EditStateMachineInterval: TEdit; // @offset $494
    LabelStateMachineInterval: TLabel; // @offset $498
    CheckBoxMiniMapPropertyStatic: TCheckBox; // @offset $49C
    CheckBoxMiniMapPropertyEnabled: TCheckBox; // @offset $4A0
    LabelMiniMapOption: TLabel; // @offset $4A4
    ComboBoxMiniMapOption: TComboBox; // @offset $4A8
    LabelMiniMapColorAlpha: TLabel; // @offset $4AC
    EditMiniMapColorAlpha: TEdit; // @offset $4B0
    LabelMiniMapColorRed: TLabel; // @offset $4B4
    EditMiniMapColorRed: TEdit; // @offset $4B8
    LabelMiniMapColorGreen: TLabel; // @offset $4BC
    EditMiniMapColorGreen: TEdit; // @offset $4C0
    LabelMiniMapColorBlue: TLabel; // @offset $4C4
    EditMiniMapColorBlue: TEdit; // @offset $4C8
    LabelMiniMapSize: TLabel; // @offset $4CC
    EditMiniMapSize: TEdit; // @offset $4D0
    LabelMiniMapWidth: TLabel; // @offset $4D4
    EditMiniMapWidth: TEdit; // @offset $4D8
    LabelMiniMapIconLibraryName: TLabel; // @offset $4DC
    EditMiniMapIconLibraryName: TEdit; // @offset $4E0
    CheckBoxInterfaceIconPropertyEnabled: TCheckBox; // @offset $4E4
    CheckBoxInterfaceIconPropertyStatic: TCheckBox; // @offset $4E8
    LabelInterfaceIconLibraryName: TLabel; // @offset $4EC
    EditInterfaceIconLibraryName: TEdit; // @offset $4F0
    LabelInterfaceIconHint: TLabel; // @offset $4F4
    CheckBoxMovePropertyEnabled: TCheckBox; // @offset $4F8
    CheckBoxMovePropertyStatic: TCheckBox; // @offset $4FC
    LabelMoveStepInterval: TLabel; // @offset $500
    EditMoveStepInterval: TEdit; // @offset $504
    CheckBoxRotatePropertyEnabled: TCheckBox; // @offset $508
    CheckBoxRotatePropertyStatic: TCheckBox; // @offset $50C
    LabelTurnStepInterval: TLabel; // @offset $510
    EditTurnStepInterval: TEdit; // @offset $514
    CheckBoxFrameAnimationPropertyEnabled: TCheckBox; // @offset $518
    CheckBoxFrameAnimationPropertyStatic: TCheckBox; // @offset $51C
    LabelDefaultFrameAnimationName: TLabel; // @offset $520
    EditDefaultFrameAnimationName: TEdit; // @offset $524
    LabelDefaultFrameAnimationMode: TLabel; // @offset $528
    LabelFrameAnimationSynchronizeOption: TLabel; // @offset $52C
    ComboBoxFrameAnimationSynchronizeOption: TComboBox; // @offset $530
    CheckBoxScalePropertyEnabled: TCheckBox; // @offset $534
    CheckBoxScalePropertyStatic: TCheckBox; // @offset $538
    LabelDefaultScaleX: TLabel; // @offset $53C
    EditDefaultScaleX: TEdit; // @offset $540
    LabelDefaultScaleY: TLabel; // @offset $544
    EditDefaultScaleY: TEdit; // @offset $548
    LabelDefaultScaleZ: TLabel; // @offset $54C
    EditDefaultScaleZ: TEdit; // @offset $550
    CheckBoxRandomScale: TCheckBox; // @offset $554
    LabelMinScaleFactor: TLabel; // @offset $558
    EditMinScaleFactor: TEdit; // @offset $55C
    LabelMaxScaleFactor: TLabel; // @offset $560
    EditMaxScaleFactor: TEdit; // @offset $564
    LabelDefaultScaleFactor: TLabel; // @offset $568
    EditDefaultScaleFactor: TEdit; // @offset $56C
    CheckBoxDirectionUpPropertyEnabled: TCheckBox; // @offset $570
    CheckBoxDirectionUpPropertyStatic: TCheckBox; // @offset $574
    EditDefaultDirectionX: TEdit; // @offset $578
    LabelDefaultDirectionX: TLabel; // @offset $57C
    EditDefaultDirectionY: TEdit; // @offset $580
    LabelDefaultDirectionY: TLabel; // @offset $584
    EditDefaultDirectionZ: TEdit; // @offset $588
    LabelEditDefaultDirectionZ: TLabel; // @offset $58C
    EditDefaultUpX: TEdit; // @offset $590
    LabelDefaultUpX: TLabel; // @offset $594
    EditDefaultUpY: TEdit; // @offset $598
    EditDefaultUpZ: TEdit; // @offset $59C
    LabelDefaultUpY: TLabel; // @offset $5A0
    LabelDefaultUpZ: TLabel; // @offset $5A4
    CheckBoxDispersitionPropertyEnabled: TCheckBox; // @offset $5A8
    CheckBoxDispersitionPropertyStatic: TCheckBox; // @offset $5AC
    CheckBoxRandomDispersition: TCheckBox; // @offset $5B0
    EditDefaultDispersition: TEdit; // @offset $5B4
    LabelDefaultDispersition: TLabel; // @offset $5B8
    LabelMaxDispersition: TLabel; // @offset $5BC
    EditMaxDispersition: TEdit; // @offset $5C0
    CheckBoxOffsetPropertyEnabled: TCheckBox; // @offset $5C4
    CheckBoxOffsetPropertyStatic: TCheckBox; // @offset $5C8
    LabelOffsetX: TLabel; // @offset $5CC
    EditOffsetX: TEdit; // @offset $5D0
    LabelOffsetY: TLabel; // @offset $5D4
    EditOffsetY: TEdit; // @offset $5D8
    LabelOffsetZ: TLabel; // @offset $5DC
    EditOffsetZ: TEdit; // @offset $5E0
    CheckBoxAutoOffset: TCheckBox; // @offset $5E4
    CheckBoxAutoChildrenPropertyEnabled: TCheckBox; // @offset $5E8
    CheckBoxAutoChildrenPropertyStatic: TCheckBox; // @offset $5EC
    LabelMesh: TLabel; // @offset $5F0
    LabelChildrenBaseName: TLabel; // @offset $5F4
    LabelChildrenDefaultMeshName: TLabel; // @offset $5F8
    LabelChildren: TLabel; // @offset $5FC
    LabelChildrenMesh: TLabel; // @offset $600
    ListBoxMeshChildrenMesh: TListBox; // @offset $604
    ButtonMeshChildrenMeshAdd: TButton; // @offset $608
    ButtonMeshChildrenMeshRemove: TButton; // @offset $60C
    ComboBoxChildrenOption: TComboBox; // @offset $610
    LabelChildrenStartStateName: TLabel; // @offset $614
    CheckBoxSelectionPropertyEnabled: TCheckBox; // @offset $618
    CheckBoxSelectionPropertyStatic: TCheckBox; // @offset $61C
    LabelSelectionOption: TLabel; // @offset $620
    ComboBoxSelectionOption: TComboBox; // @offset $624
    LabelSelectionSize: TLabel; // @offset $628
    EditSelectionSize: TEdit; // @offset $62C
    LabelSelectionOffsetY: TLabel; // @offset $630
    EditSelectionOffsetY: TEdit; // @offset $634
    CheckBoxSelectionAutoScale: TCheckBox; // @offset $638
    CheckBoxSelectionTerrainCollide: TCheckBox; // @offset $63C
    LabelSelectionWidth: TLabel; // @offset $640
    EditSelectionWidth: TEdit; // @offset $644
    LabelSelectionColorAlpha: TLabel; // @offset $648
    EditSelectionColorAlpha: TEdit; // @offset $64C
    LabelSelectionColorBlue: TLabel; // @offset $650
    EditSelectionColorBlue: TEdit; // @offset $654
    LabelSelectionColorRed: TLabel; // @offset $658
    EditSelectionColorRed: TEdit; // @offset $65C
    LabelSelectionColorGreen: TLabel; // @offset $660
    EditSelectionColorGreen: TEdit; // @offset $664
    CheckBoxDecalPropertyEnabled: TCheckBox; // @offset $668
    CheckBoxDecalPropertyStatic: TCheckBox; // @offset $66C
    CheckBoxRandomDecal: TCheckBox; // @offset $670
    LabelDefaultDecalName: TLabel; // @offset $674
    EditDefaultDecalName: TEdit; // @offset $678
    LabelDecalLibraryNames: TLabel; // @offset $67C
    ListBoxDecalLibraryNames: TListBox; // @offset $680
    ButtonDecalLibraryNamesAdd: TButton; // @offset $684
    ButtonDecalLibraryNamesRemove: TButton; // @offset $688
    CheckBoxCmdsPropertyEnabled: TCheckBox; // @offset $68C
    CheckBoxCmdsPropertyStatic: TCheckBox; // @offset $690
    LabelDefaultCmd: TLabel; // @offset $694
    EditDefaultCmd: TEdit; // @offset $698
    LabelCmd: TLabel; // @offset $69C
    LabelCmdName: TLabel; // @offset $6A0
    EditCmdName: TEdit; // @offset $6A4
    LabelCmdID: TLabel; // @offset $6A8
    EditCmdID: TEdit; // @offset $6AC
    LabelButtonName: TLabel; // @offset $6B0
    EditButtonName: TEdit; // @offset $6B4
    CheckBoxCmdEnable: TCheckBox; // @offset $6B8
    CheckBoxCmdVisible: TCheckBox; // @offset $6BC
    CheckBoxCmdNeedTargetFriendUnit: TCheckBox; // @offset $6C0
    CheckBoxCmdNeedTargetEnemyUnit: TCheckBox; // @offset $6C4
    CheckBoxCmdNeedTargetTerrain: TCheckBox; // @offset $6C8
    CheckBoxCmdNeedTargetWater: TCheckBox; // @offset $6CC
    CheckBoxCmdNeedTargetSky: TCheckBox; // @offset $6D0
    LabelCmdNeedTargetClassificationUnits: TLabel; // @offset $6D4
    ListBoxCmdNeedTargetClassificationUnits: TListBox; // @offset $6D8
    ButtonCmdNeedTargetClassificationUnitsAdd: TButton; // @offset $6DC
    ButtonCmdNeedTargetClassificationUnitsRemove: TButton; // @offset $6E0
    LabelCmdNeedTargetBaseNameUnits: TLabel; // @offset $6E4
    ListBoxCmdNeedTargetBaseNameUnits: TListBox; // @offset $6E8
    ButtonCmdNeedTargetBaseNameUnitsAdd: TButton; // @offset $6EC
    ButtonCmdNeedTargetBaseNameUnitsRemove: TButton; // @offset $6F0
    LabelCmdNeedChildrenBaseNameUnits: TLabel; // @offset $6F4
    ListBoxCmdNeedChildrenBaseNameUnits: TListBox; // @offset $6F8
    ButtonCmdNeedChildrenBaseNameUnitsAdd: TButton; // @offset $6FC
    ButtonCmdNeedChildrenBaseNameUnitsRemove: TButton; // @offset $700
    LabelCmdParentIndex: TLabel; // @offset $704
    EditCmdParentIndex: TEdit; // @offset $708
    LabelCmdPriority: TLabel; // @offset $70C
    EditCmdPriority: TEdit; // @offset $710
    CheckBoxCmdHasChildren: TCheckBox; // @offset $714
    LabelCmdHint: TLabel; // @offset $718
    MemoCmdHint: TMemo; // @offset $71C
    MemoCmdDescription: TMemo; // @offset $720
    LabelCmdDescription: TLabel; // @offset $724
    LabelCmdHotKey: TLabel; // @offset $728
    EditCmdHotKey: TEdit; // @offset $72C
    LabelCmdStateName: TLabel; // @offset $730
    EditCmdStateName: TEdit; // @offset $734
    LabelMainPropertyPriority: TLabel; // @offset $738
    EditMainPropertyPriority: TEdit; // @offset $73C
    ListBoxMeshMaterials: TListBox; // @offset $740
    ListBoxMesh: TListBox; // @offset $744
    ListBoxMeshChildren: TListBox; // @offset $748
    ListBoxCmd: TListBox; // @offset $74C
    CheckListBoxActorPropertyUseableMeshes: TCheckListBox; // @offset $750
    CheckBoxRandomMaterialName: TCheckBox; // @offset $754
    EditDefaultMaterialName: TEdit; // @offset $758
    LabelDefaultMaterialName: TLabel; // @offset $75C
    MemoInterfaceIconHint: TMemo; // @offset $760
    ComboBoxDefaultFrameAnimationMode: TComboBox; // @offset $764
    CheckBoxChildrenRandomMeshName: TCheckBox; // @offset $768
    LabelOption: TLabel; // @offset $76C
    ButtonCmdAdd: TButton; // @offset $770
    ButtonCmdRemove: TButton; // @offset $774
    CheckBoxChildrenUseable: TCheckBox; // @offset $778
    ButtonMeshChildrenAdd: TButton; // @offset $77C
    ButtonMeshChildrenRemove: TButton; // @offset $780
    EditChildrenBaseName: TEdit; // @offset $784
    EditChildrenDefaultMeshName: TEdit; // @offset $788
    EditChildrenStartStateName: TEdit; // @offset $78C
    ButtonMaterialUseableMaterialsAdd: TButton; // @offset $790
    ButtonMaterialUseableMaterialsRemove: TButton; // @offset $794
    ListBoxUseableMaterials: TListBox; // @offset $798
    EditStateMachineLoadFromFile: TEdit; // @offset $79C
    CheckBoxStateMachinePropertyActive: TCheckBox; // @offset $7A0
    ObjectPropertyMainMenu: TMainMenu; // @offset $7A4
    ObjectItemProperty: TMenuItem; // @offset $7A8
    ObjectItemPropertyOpenFile: TMenuItem; // @offset $7AC
    ObjectItemPropertySaveAs: TMenuItem; // @offset $7B0
    OpenDialogProperty: TOpenDialog; // @offset $7B4
    SaveDialogProperty: TSaveDialog; // @offset $7B8
    LabelMainPropertyBaseName: TLabel; // @offset $7BC
    EditMainPropertyBaseName: TEdit; // @offset $7C0
    LabelMainPropertyPlayerName: TLabel; // @offset $7C4
    EditMainPropertyPlayerName: TEdit; // @offset $7C8
    CheckBoxMainPropertyPlayableObject: TCheckBox; // @offset $7CC
    LabelStringPropertyCategorieName: TLabel; // @offset $7D0
    EditStringPropertyCategorieName: TEdit; // @offset $7D4
    CheckBoxRandomPitchAngle: TCheckBox; // @offset $7D8
    LabelDirectionUpPropertyDefaultPitchAngle: TLabel; // @offset $7DC
    EditDirectionUpPropertyDefaultPitchAngle: TEdit; // @offset $7E0
    LabelDirectionUpPropertyDeltaPitchAngle: TLabel; // @offset $7E4
    EditDefaultDirectionPropertyDeltaPitchAngle: TEdit; // @offset $7E8
    CheckBoxDirectionUpPropertyRandomRollAngle: TCheckBox; // @offset $7EC
    LabelDirectionUpPropertyDefaultRollAngle: TLabel; // @offset $7F0
    EditDirectionUpPropertyDefaultRollAngle: TEdit; // @offset $7F4
    LabelDirectionUpPropertyDeltaRollAngle: TLabel; // @offset $7F8
    EditDirectionUpPropertyDeltaRollAngle: TEdit; // @offset $7FC
    CheckBoxDirectionUpPropertyRandomTurnAngle: TCheckBox; // @offset $800
    LabelDirectionUpPropertyDefaultTurnAngle: TLabel; // @offset $804
    EditDirectionUpPropertyDefaultTurnAngle: TEdit; // @offset $808
    EditDirectionUpPropertyDeltaTurnAngle: TEdit; // @offset $80C
    LabelDirectionUpPropertyDeltaTurnAngle: TLabel; // @offset $810
    CheckBoxAutoPlateauTerrain: TCheckBox; // @offset $814
    LabelChildrenRaceName: TLabel; // @offset $818
    EditChildrenRaceName: TEdit; // @offset $81C
    CheckBoxCmdNeedTargetUnit: TCheckBox; // @offset $820
    CheckBoxCmdNeedTargetPlayableUnit: TCheckBox; // @offset $824
    LabelMoveStep: TLabel; // @offset $828
    EditMoveStep: TEdit; // @offset $82C
    LabelTurnStep: TLabel; // @offset $830
    EditTurnStep: TEdit; // @offset $834
    LabelPropertyDesignInitStateName: TLabel; // @offset $838
    EditPropertyDesignInitStateName: TEdit; // @offset $83C
    EditAutoPlateauTerrainRadius: TEdit; // @offset $840
    LabelAutoPlateauTerrainRadius: TLabel; // @offset $844
    ButtonAutoChildrenPropertyAddMesh: TButton; // @offset $848
    ButtonAutoChildrenPropertyRemoveMesh: TButton; // @offset $84C
    ButtonMaterialPropertyMeshMaterialsAdd: TButton; // @offset $850
    ButtonMaterialPropertyMeshMaterialsRemove: TButton; // @offset $854
    ButtonActorPropertyAddMesh: TButton; // @offset $858
    ButtonActorPropertyRemoveMesh: TButton; // @offset $85C
    LabelCollisionMaskRotate: TLabel; // @offset $860
    EditCollisionMaskRotate: TEdit; // @offset $864
    CheckBoxDecalPropertyAutoDestroyDecal: TCheckBox; // @offset $868
    CheckBoxCmdsPropertyStateRun: TCheckBox; // @offset $86C
    CheckBoxFrameAnimationSwitchChildren: TCheckBox; // @offset $870
    EditDefaultFrameAnimationCycles: TEdit; // @offset $874
    LabelDefaultFrameAnimationCycles: TLabel; // @offset $878
    LabelEpsilonDistance: TLabel; // @offset $87C
    EditEpsilonDistance: TEdit; // @offset $880
    LabelEpsilonAngle: TLabel; // @offset $884
    EditEpsilonAngle: TEdit; // @offset $888
    LabelVirtualUpX: TLabel; // @offset $88C
    EditVirtualUpX: TEdit; // @offset $890
    LabelVirtualUpY: TLabel; // @offset $894
    EditVirtualUpY: TEdit; // @offset $898
    LabelVirtualUpZ: TLabel; // @offset $89C
    EditVirtualUpZ: TEdit; // @offset $8A0
    LabelVirtualDirectionX: TLabel; // @offset $8A4
    LabelVirtualDirectionY: TLabel; // @offset $8A8
    LabelVirtualDirectionZ: TLabel; // @offset $8AC
    EditVirtualDirectionX: TEdit; // @offset $8B0
    EditVirtualDirectionY: TEdit; // @offset $8B4
    EditVirtualDirectionZ: TEdit; // @offset $8B8
    SoundProperty: TTabSheet; // @offset $8BC
    EditSoundLibraryName: TEdit; // @offset $8C0
    LabelSoundLibraryName: TLabel; // @offset $8C4
    CheckBoxSoundPropertyEnabled: TCheckBox; // @offset $8C8
    CheckBoxSoundPropertyStatic: TCheckBox; // @offset $8CC
    CheckBoxCmdNeedTargetArrowLine: TCheckBox; // @offset $8D0
    LabelLODActorName: TLabel; // @offset $8D4
    EditLODActorName: TEdit; // @offset $8D8
    LabelOffsetCollideOption: TLabel; // @offset $8DC
    ComboBoxOffsetCollideOption: TComboBox; // @offset $8E0
    CheckBoxUseSeasonMaterial: TCheckBox; // @offset $8E4
    ListBoxUseableSummerMaterials: TListBox; // @offset $8E8
    LabelUseableSummerMaterials: TLabel; // @offset $8EC
    ButtonUseableSummerMaterialsAdd: TButton; // @offset $8F0
    ButtonUseableSummerMaterialsRemove: TButton; // @offset $8F4
    LabelUseableWinterMaterials: TLabel; // @offset $8F8
    ListBoxUseableWinterMaterials: TListBox; // @offset $8FC
    ButtonUseableWinterMaterialsAdd: TButton; // @offset $900
    ButtonUseableWinterMaterialsRemove: TButton; // @offset $904
    LabelUseableAutumnMaterials: TLabel; // @offset $908
    ListBoxUseableAutumnMaterials: TListBox; // @offset $90C
    ButtonUseableAutumnMaterialsAdd: TButton; // @offset $910
    ButtonUseableAutumnMaterialsRemove: TButton; // @offset $914
    LabelUseableSpringMaterials: TLabel; // @offset $918
    ListBoxUseableSpringMaterials: TListBox; // @offset $91C
    ButtonUseableSpringMaterialsAdd: TButton; // @offset $920
    ButtonUseableSpringMaterialsRemove: TButton; // @offset $924
    CollisionMeshProperty: TTabSheet; // @offset $928
    CheckBoxCollisionMeshPropertyEnabled: TCheckBox; // @offset $92C
    CheckBoxCollisionMeshPropertyStatic: TCheckBox; // @offset $930
    CheckBoxDetection: TCheckBox; // @offset $934
    CheckBoxRayCastIntersect: TCheckBox; // @offset $938
    LabelPriority: TLabel; // @offset $93C
    EditPriority: TEdit; // @offset $940
    LabelBoundingMode: TLabel; // @offset $944
    ComboBoxBoundingMode: TComboBox; // @offset $948
    ComboBoxBoundingData: TComboBox; // @offset $94C
    LabelBoundingData: TLabel; // @offset $950
    ComboBoxBoundingSpace: TComboBox; // @offset $954
    LabelBoundingSpace: TLabel; // @offset $958
    LabelCustomBoundingAABBMinX: TLabel; // @offset $95C
    EditCustomBoundingAABBMinX: TEdit; // @offset $960
    LabelCustomBoundingAABBMinY: TLabel; // @offset $964
    EditCustomBoundingAABBMinY: TEdit; // @offset $968
    LabelCustomBoundingAABBMinZ: TLabel; // @offset $96C
    EditCustomBoundingAABBMinZ: TEdit; // @offset $970
    LabelCustomBoundingAABBMaxX: TLabel; // @offset $974
    EditCustomBoundingAABBMaxX: TEdit; // @offset $978
    LabelCustomBoundingAABBMaxY: TLabel; // @offset $97C
    EditCustomBoundingAABBMaxY: TEdit; // @offset $980
    LabelCustomBoundingAABBMaxZ: TLabel; // @offset $984
    EditCustomBoundingAABBMaxZ: TEdit; // @offset $988
    LabelCustomBoundingSphere: TLabel; // @offset $98C
    EditCustomBoundingSphere: TEdit; // @offset $990
    EditCollidedStateName: TEdit; // @offset $994
    LabelCollidedStateName: TLabel; // @offset $998
    EditUncollidedStateName: TEdit; // @offset $99C
    LabelUncollidedStateName: TLabel; // @offset $9A0
    CheckBoxUseCustAABBinSP: TCheckBox; // @offset $9A4
    CheckBoxCmdNeedTargetStretchLine: TCheckBox; // @offset $9A8
    LabelChildrenDefaultMaterialName: TLabel; // @offset $9AC
    EditChildrenDefaultMaterialName: TEdit; // @offset $9B0
    CheckBoxChildrenRandomMaterialName: TCheckBox; // @offset $9B4
    LabelChildrenMaterial: TLabel; // @offset $9B8
    ListBoxMeshChildrenMaterial: TListBox; // @offset $9BC
    ButtonMeshChildrenMaterialAdd: TButton; // @offset $9C0
    ButtonMeshChildrenMaterialRemove: TButton; // @offset $9C4
    LabelSoundSourceName: TLabel; // @offset $9C8
    EditSoundSourceName: TEdit; // @offset $9CC
    LabelSoundRadius: TLabel; // @offset $9D0
    EditSoundRadius: TEdit; // @offset $9D4
    LabelSoundVolume: TLabel; // @offset $9D8
    EditSoundVolume: TEdit; // @offset $9DC
    PFXProperty: TTabSheet; // @offset $9E0
    CheckBoxPFXPropertyEnabled: TCheckBox; // @offset $9E4
    CheckBoxPFXPropertyStatic: TCheckBox; // @offset $9E8
    LabelLibSourceID: TLabel; // @offset $9EC
    EditLibSourceID: TEdit; // @offset $9F0
    LabelLibSourceName: TLabel; // @offset $9F4
    EditLibSourceName: TEdit; // @offset $9F8
    LabelLibManagerName: TLabel; // @offset $9FC
    EditLibManagerName: TEdit; // @offset $A00
    LabelStateMachineAfterLoadName: TLabel; // @offset $A04
    EditStateMachineAfterLoadName: TEdit; // @offset $A08
    LabelStateMachineInLoadName: TLabel; // @offset $A0C
    EditStateMachineInLoadName: TEdit; // @offset $A10
    LabelStateMachineBeforeSaveName: TLabel; // @offset $A14
    EditStateMachineBeforeSaveName: TEdit; // @offset $A18
    CheckBoxCollisionMeshUseCameraColl: TCheckBox; // @offset $A1C
    LabelUncollideDeltaRadius: TLabel; // @offset $A20
    EditUncollideDeltaRadius: TEdit; // @offset $A24
    ButtonEditFrameAnimationCyclesList: TButton; // @offset $A28
    LabelFrameAnimationCyclesLibName: TLabel; // @offset $A2C
    EditFrameAnimationCyclesLibName: TEdit; // @offset $A30
    LabelStateMachineTagChangedStateName: TLabel; // @offset $A34
    EditStateMachineTagChangedStateName: TEdit; // @offset $A38
    ComboBoxRandomOffsetFrameAnimationCycles: TComboBox; // @offset $A3C
    LabelRandomOffsetFrameAnimationCycles: TLabel; // @offset $A40
    ComboBoxRandomOffsetFrameAnimation: TComboBox; // @offset $A44
    LabelRandomOffsetFrameAnimation: TLabel; // @offset $A48
    ButtonStringPropertyClassificationEdit: TButton; // @offset $A4C
    LabelStringPropertyStringTag: TLabel; // @offset $A50
    EditStringPropertyStringTag: TEdit; // @offset $A54
    CheckBoxActorPropertyUseParentTLFToPosition: TCheckBox; // @offset $A58
    CheckBoxAutoNormalizeTerrain: TCheckBox; // @offset $A5C
    CheckBoxAutoDirectToCenter: TCheckBox; // @offset $A60
    CheckBoxAutoExt: TCheckBox; // @offset $A64
    CheckBoxCIEnabled: TCheckBox; // @offset $A68
    CheckBoxCIMovable: TCheckBox; // @offset $A6C
    EditCIMass: TEdit; // @offset $A70
    LabelCIMass: TLabel; // @offset $A74
    LabelCIIntersectRadius: TLabel; // @offset $A78
    EditCIIntersectRadius: TEdit; // @offset $A7C
    LabelCIMaxDistKoef: TLabel; // @offset $A80
    EditCIMaxDistKoef: TEdit; // @offset $A84
    LabelCIDeltaStep: TLabel; // @offset $A88
    EditCIDeltaStep: TEdit; // @offset $A8C
    LabelCIRotationSpeed: TLabel; // @offset $A90
    EditCIRotationSpeed: TEdit; // @offset $A94
    LabelCIStuckAngle: TLabel; // @offset $A98
    EditCIStuckAngle: TEdit; // @offset $A9C
    LabelCIEpsilonAngle: TLabel; // @offset $AA0
    EditCIEpsilonAngle: TEdit; // @offset $AA4
    LabelCIEpsilonShift: TLabel; // @offset $AA8
    EditCIEpsilonShift: TEdit; // @offset $AAC
    LabelCIEpsilonMove: TLabel; // @offset $AB0
    EditCIEpsilonMove: TEdit; // @offset $AB4
    LabelCIDistExtPointEpsilon: TLabel; // @offset $AB8
    EditCIDistExtPointEpsilon: TEdit; // @offset $ABC
    LabelCIMaxCollideCounter: TLabel; // @offset $AC0
    EditCIMaxCollideCounter: TEdit; // @offset $AC4
    CheckBoxMainPropertyTargetObject: TCheckBox; // @offset $AC8
    EditCIAvoidPointMaxAngle: TEdit; // @offset $ACC
    LabelCIAvoidPointMaxAngle: TLabel; // @offset $AD0
    CheckBoxCollisionMeshUseNoSPCull: TCheckBox; // @offset $AD4
    CheckBoxAutoChildrenPropertyCustom: TCheckBox; // @offset $AD8
    CheckBoxPFXPropertyBehavioursStored: TCheckBox; // @offset $ADC
    CheckBoxPFXPropertyEffectsStored: TCheckBox; // @offset $AE0
    CheckBoxUseCustTransformed: TCheckBox; // @offset $AE4
    CheckBoxCollisionMaskReflect: TCheckBox; // @offset $AE8
    procedure ButtonStringPropertyClassificationAddClick(Sender: TObject); // @addr $67EAB8
    procedure ButtonStringPropertyClassificationRemoveClick(Sender: TObject); // @addr $67EB8C
    procedure ButtonStringPropertyClassificationEditClick(Sender: TObject); // @addr $67EBCC
    procedure ButtonCollisionMaskTestClassificationUnitListAddClick(Sender: TObject); // @addr $67ECC4
    procedure ButtonCollisionMaskTestClassificationUnitListRemoveClick(Sender: TObject); // @addr $67EDA0
    procedure ButtonCollisionMaskTestBaseNameUnitListAddClick(Sender: TObject); // @addr $67EDE4
    procedure ButtonCollisionMaskTestBaseNameUnitListRemoveClick(Sender: TObject); // @addr $67EEC0
    procedure ButtonStateMachineEditClick(Sender: TObject); // @addr $67EF04
    procedure ButtonDecalLibraryNamesAddClick(Sender: TObject); // @addr $67EF4C
    procedure ButtonDecalLibraryNamesRemoveClick(Sender: TObject); // @addr $67F024
    procedure ButtonCmdNeedTargetClassificationUnitsAddClick(Sender: TObject); // @addr $67F064
    procedure ButtonCmdNeedTargetClassificationUnitsRemoveClick(Sender: TObject); // @addr $67F14C
    procedure ButtonCmdNeedTargetBaseNameUnitsAddClick(Sender: TObject); // @addr $67F1BC
    procedure ButtonCmdNeedTargetBaseNameUnitsRemoveClick(Sender: TObject); // @addr $67F2A4
    procedure ButtonCmdNeedChildrenBaseNameUnitsAddClick(Sender: TObject); // @addr $67F314
    procedure ButtonCmdNeedChildrenBaseNameUnitsRemoveClick(Sender: TObject); // @addr $67F3FC
    procedure CheckBoxMovePropertyEnabledClick(Sender: TObject); // @addr $680E10
    procedure CheckBoxMainPropertyEnabledClick(Sender: TObject); // @addr $67F46C
    procedure CheckBoxMainPropertyStaticClick(Sender: TObject); // @addr $67F49C
    procedure CheckBoxDebugPropertyEnabledClick(Sender: TObject); // @addr $67F4CC
    procedure EditMainPropertyCustomNameChange(Sender: TObject); // @addr $67F4FC
    procedure EditMainPropertyPlayerIDChange(Sender: TObject); // @addr $67F568
    procedure EditMainPropertyRaceNameChange(Sender: TObject); // @addr $67F5FC
    procedure EditMainPropertyPriorityChange(Sender: TObject); // @addr $67F668
    procedure CheckBoxDebugPropertyStaticClick(Sender: TObject); // @addr $67F6FC
    procedure CheckBoxDebugPropertyDebugShowAxesClick(Sender: TObject); // @addr $67F72C
    procedure CheckBoxDebugPropertyDebugShowBoundingBoxClick(Sender: TObject); // @addr $67F75C
    procedure CheckBoxDesignPropertyEnabledClick(Sender: TObject); // @addr $67F78C
    procedure CheckBoxDesignPropertyStaticClick(Sender: TObject); // @addr $67F7BC
    procedure CheckBoxDesignPropertyVisibleAtDesignTimeClick(Sender: TObject); // @addr $67F7EC
    procedure EditDesignPropertyDesignPriorityChange(Sender: TObject); // @addr $67F81C
    procedure CheckBoxStringPropertyEnabledClick(Sender: TObject); // @addr $67F8B0
    procedure CheckBoxStringPropertyStaticClick(Sender: TObject); // @addr $67F8E0
    procedure MemoStringPropertyDescriptionChange(Sender: TObject); // @addr $67F910
    procedure CheckBoxCollisionMaskPropertyEnabledClick(Sender: TObject); // @addr $67F97C
    procedure CheckBoxCollisionMaskPropertyStaticClick(Sender: TObject); // @addr $67F9AC
    procedure EditCollisionMaskPriorityChange(Sender: TObject); // @addr $67F9DC
    procedure EditCollisionMaskScaleFactorChange(Sender: TObject); // @addr $67FA70
    procedure CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick(Sender: TObject); // @addr $67FAE0
    procedure CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick(Sender: TObject); // @addr $67FB3C
    procedure CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick(Sender: TObject); // @addr $67FB98
    procedure CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick(Sender: TObject); // @addr $67FBF4
    procedure CheckBoxCollisionMaskLayerOptionsCloTerrainClick(Sender: TObject); // @addr $67FC50
    procedure CheckBoxCollisionMaskLayerOptionsCloWaterClick(Sender: TObject); // @addr $67FCAC
    procedure CheckBoxCollisionMaskLayerOptionsCloSkyClick(Sender: TObject); // @addr $67FD08
    procedure CheckBoxCollisionMaskOptionsCoTestClick(Sender: TObject); // @addr $67FD64
    procedure CheckBoxCollisionMaskOptionsCoWriteClick(Sender: TObject); // @addr $67FDC0
    procedure CheckBoxCollisionMaskChildrenOptionsCoTestClick(Sender: TObject); // @addr $67FE1C
    procedure CheckBoxCollisionMaskChildrenOptionsCoWriteClick(Sender: TObject); // @addr $67FE78
    procedure ComboBoxCollisionMaskTestTypeOptionChange(Sender: TObject); // @addr $67FED4
    procedure ComboBoxCollisionMaskTestPriorityOptionChange(Sender: TObject); // @addr $67FF40
    procedure ComboBoxCollisionMaskTestClassificationUnitOptionChange(Sender: TObject); // @addr $680010
    procedure ButtonCollisionMaskMaskClick(Sender: TObject); // @addr $68007C
    procedure ListBoxCollisionMaskTestClassificationUnitListClick(Sender: TObject); // @addr $6800C4
    procedure ComboBoxCollisionMaskTestBaseNameUnitOptionChange(Sender: TObject); // @addr $6800F0
    procedure ListBoxCollisionMaskTestBaseNameUnitListClick(Sender: TObject); // @addr $68015C
    procedure CheckBoxActorPropertyEnabledClick(Sender: TObject); // @addr $680188
    procedure CheckBoxActorPropertyStaticClick(Sender: TObject); // @addr $6801B8
    procedure CheckBoxActorPropertyRandomMeshNameClick(Sender: TObject); // @addr $6801E8
    procedure EditDefaultMeshNameChange(Sender: TObject); // @addr $680248
    procedure EditLODActorNameChange(Sender: TObject); // @addr $6802B4
    procedure CheckListBoxActorPropertyUseableMeshesClick(Sender: TObject); // @addr $680320
    procedure CheckBoxMaterialPropertyEnabledClick(Sender: TObject); // @addr $680380
    procedure CheckBoxMaterialPropertyStaticClick(Sender: TObject); // @addr $6803B0
    procedure ListBoxMeshMaterialsClick(Sender: TObject); // @addr $6803E0
    procedure CheckBoxStateMachinePropertyEnabledClick(Sender: TObject); // @addr $680914
    procedure CheckBoxStateMachinePropertyStaticClick(Sender: TObject); // @addr $680944
    procedure EditInitStateNameChange(Sender: TObject); // @addr $680974
    procedure ComboBoxProgressOptionChange(Sender: TObject); // @addr $680B88
    procedure ComboBoxProgressChildOptionChange(Sender: TObject); // @addr $680BF4
    procedure EditStateMachineIntervalChange(Sender: TObject); // @addr $680C60
    procedure ProperitesChange(Sender: TObject); // @addr $680CF4
    procedure CheckBoxMiniMapPropertyStaticClick(Sender: TObject); // @addr $680CF8
    procedure CheckBoxMiniMapPropertyEnabledClick(Sender: TObject); // @addr $680D0C
    procedure ComboBoxMiniMapOptionChange(Sender: TObject); // @addr $680D20
    procedure EditMiniMapColorAlphaChange(Sender: TObject); // @addr $680D34
    procedure EditMiniMapColorRedChange(Sender: TObject); // @addr $680D48
    procedure EditMiniMapColorGreenChange(Sender: TObject); // @addr $680D5C
    procedure EditMiniMapColorBlueChange(Sender: TObject); // @addr $680D70
    procedure EditMiniMapSizeChange(Sender: TObject); // @addr $680D84
    procedure EditMiniMapWidthChange(Sender: TObject); // @addr $680D98
    procedure EditMiniMapIconLibraryNameChange(Sender: TObject); // @addr $680DAC
    procedure CheckBoxInterfaceIconPropertyEnabledClick(Sender: TObject); // @addr $680DC0
    procedure CheckBoxInterfaceIconPropertyStaticClick(Sender: TObject); // @addr $680DD4
    procedure EditInterfaceIconLibraryNameChange(Sender: TObject); // @addr $680DE8
    procedure MemoInterfaceIconHintChange(Sender: TObject); // @addr $680DFC
    procedure CheckBoxMovePropertyStaticClick(Sender: TObject); // @addr $680E40
    procedure EditMoveStepIntervalChange(Sender: TObject); // @addr $680E70
    procedure CheckBoxRotatePropertyEnabledClick(Sender: TObject); // @addr $680EDC
    procedure CheckBoxRotatePropertyStaticClick(Sender: TObject); // @addr $680F0C
    procedure EditTurnStepIntervalChange(Sender: TObject); // @addr $680F3C
    procedure CheckBoxFrameAnimationPropertyEnabledClick(Sender: TObject); // @addr $680FA8
    procedure CheckBoxFrameAnimationPropertyStaticClick(Sender: TObject); // @addr $680FD8
    procedure EditDefaultFrameAnimationNameChange(Sender: TObject); // @addr $681008
    procedure ComboBoxDefaultFrameAnimationModeChange(Sender: TObject); // @addr $681074
    procedure ComboBoxFrameAnimationSynchronizeOptionChange(Sender: TObject); // @addr $681118
    procedure CheckBoxScalePropertyEnabledClick(Sender: TObject); // @addr $681184
    procedure EditDefaultScaleXChange(Sender: TObject); // @addr $6811E4
    procedure EditDefaultScaleYChange(Sender: TObject); // @addr $681254
    procedure EditDefaultScaleZChange(Sender: TObject); // @addr $6812C4
    procedure CheckBoxScalePropertyStaticClick(Sender: TObject); // @addr $6811B4
    procedure CheckBoxRandomScaleClick(Sender: TObject); // @addr $681334
    procedure EditMinScaleFactorChange(Sender: TObject); // @addr $681364
    procedure EditMaxScaleFactorChange(Sender: TObject); // @addr $6813D4
    procedure EditDefaultScaleFactorChange(Sender: TObject); // @addr $681444
    procedure CheckBoxDirectionUpPropertyEnabledClick(Sender: TObject); // @addr $6814B4
    procedure CheckBoxDirectionUpPropertyStaticClick(Sender: TObject); // @addr $6814E4
    procedure EditDefaultAngleChange(Sender: TObject); // @addr $681514
    procedure EditDeltaAngleChange(Sender: TObject); // @addr $681528
    procedure EditDefaultDirectionXChange(Sender: TObject); // @addr $68153C
    procedure EditDefaultDirectionYChange(Sender: TObject); // @addr $6815AC
    procedure EditDefaultDirectionZChange(Sender: TObject); // @addr $68161C
    procedure EditDefaultUpXChange(Sender: TObject); // @addr $68168C
    procedure EditDefaultUpYChange(Sender: TObject); // @addr $6816FC
    procedure EditDefaultUpZChange(Sender: TObject); // @addr $68176C
    procedure CheckBoxDispersitionPropertyEnabledClick(Sender: TObject); // @addr $6817DC
    procedure CheckBoxDispersitionPropertyStaticClick(Sender: TObject); // @addr $68180C
    procedure CheckBoxRandomDispersitionClick(Sender: TObject); // @addr $68183C
    procedure EditDefaultDispersitionChange(Sender: TObject); // @addr $68186C
    procedure EditMaxDispersitionChange(Sender: TObject); // @addr $6818DC
    procedure CheckBoxOffsetPropertyEnabledClick(Sender: TObject); // @addr $68194C
    procedure CheckBoxOffsetPropertyStaticClick(Sender: TObject); // @addr $68197C
    procedure EditOffsetXChange(Sender: TObject); // @addr $6819AC
    procedure EditOffsetYChange(Sender: TObject); // @addr $681A1C
    procedure EditOffsetZChange(Sender: TObject); // @addr $681A8C
    procedure CheckBoxAutoOffsetClick(Sender: TObject); // @addr $681AFC
    procedure CheckBoxAutoChildrenPropertyEnabledClick(Sender: TObject); // @addr $681B2C
    procedure CheckBoxAutoChildrenPropertyStaticClick(Sender: TObject); // @addr $681B5C
    procedure ButtonMeshChildrenMeshAddClick(Sender: TObject); // @addr $681B8C
    procedure ButtonMeshChildrenMeshRemoveClick(Sender: TObject); // @addr $681C84
    procedure ListBoxMeshClick(Sender: TObject); // @addr $681D04
    procedure CheckBoxSelectionPropertyEnabledClick(Sender: TObject); // @addr $68209C
    procedure CheckBoxSelectionPropertyStaticClick(Sender: TObject); // @addr $6820CC
    procedure ComboBoxSelectionOptionChange(Sender: TObject); // @addr $6820FC
    procedure EditSelectionSizeChange(Sender: TObject); // @addr $682158
    procedure EditSelectionOffsetYChange(Sender: TObject); // @addr $6821C8
    procedure CheckBoxSelectionAutoScaleClick(Sender: TObject); // @addr $682238
    procedure CheckBoxSelectionTerrainCollideClick(Sender: TObject); // @addr $682268
    procedure EditSelectionWidthChange(Sender: TObject); // @addr $682298
    procedure EditSelectionColorAlphaChange(Sender: TObject); // @addr $682308
    procedure EditSelectionColorRedChange(Sender: TObject); // @addr $682388
    procedure EditSelectionColorGreenChange(Sender: TObject); // @addr $682404
    procedure EditSelectionColorBlueChange(Sender: TObject); // @addr $682484
    procedure CheckBoxDecalPropertyEnabledClick(Sender: TObject); // @addr $682504
    procedure CheckBoxDecalPropertyStaticClick(Sender: TObject); // @addr $682534
    procedure CheckBoxRandomDecalClick(Sender: TObject); // @addr $682564
    procedure EditDefaultDecalNameChange(Sender: TObject); // @addr $682594
    procedure ListBoxDecalLibraryNamesClick(Sender: TObject); // @addr $682600
    procedure EditSightNightDistanceChange(Sender: TObject); // @addr $682624
    procedure CheckBoxCmdsPropertyEnabledClick(Sender: TObject); // @addr $682628
    procedure CheckBoxCmdsPropertyStaticClick(Sender: TObject); // @addr $682658
    procedure EditDefaultCmdChange(Sender: TObject); // @addr $682688
    procedure ListBoxCmdClick(Sender: TObject); // @addr $6826F8
    procedure EditCmdNameChange(Sender: TObject); // @addr $682744
    procedure EditCmdIDChange(Sender: TObject); // @addr $6827D8
    procedure ButtonCmdAddClick(Sender: TObject); // @addr $682928
    procedure ButtonCmdRemoveClick(Sender: TObject); // @addr $682A64
    procedure EditButtonNameChange(Sender: TObject); // @addr $6828A4
    procedure CheckBoxCmdEnableClick(Sender: TObject); // @addr $682AF4
    procedure CheckBoxCmdVisibleClick(Sender: TObject); // @addr $682B40
    procedure CheckBoxCmdNeedTargetFriendUnitClick(Sender: TObject); // @addr $682B8C
    procedure CheckBoxCmdNeedTargetEnemyUnitClick(Sender: TObject); // @addr $682BD8
    procedure CheckBoxCmdNeedTargetTerrainUnitClick(Sender: TObject); // @addr $682C24
    procedure CheckBoxCmdNeedTargetWaterUnitClick(Sender: TObject); // @addr $682C38
    procedure CheckBoxCmdNeedTargetSkyUnitClick(Sender: TObject); // @addr $682C4C
    procedure CheckBoxCmdNeedTargetTerrainClick(Sender: TObject); // @addr $682C60
    procedure CheckBoxCmdNeedTargetWaterClick(Sender: TObject); // @addr $682CAC
    procedure CheckBoxCmdNeedTargetSkyClick(Sender: TObject); // @addr $682CF8
    procedure CheckBoxCmdHasChildrenClick(Sender: TObject); // @addr $682D44
    procedure EditCmdParentIndexChange(Sender: TObject); // @addr $682D90
    procedure EditCmdPriorityChange(Sender: TObject); // @addr $682E74
    procedure MemoCmdHintChange(Sender: TObject); // @addr $682F58
    procedure MemoCmdDescriptionChange(Sender: TObject); // @addr $682FDC
    procedure EditCmdHotKeyChange(Sender: TObject); // @addr $683060
    procedure EditCmdStateNameChange(Sender: TObject); // @addr $6830E4
    procedure CheckBoxChildrenRandomMeshNameClick(Sender: TObject); // @addr $683168
    procedure ButtonMeshChildrenAddClick(Sender: TObject); // @addr $6831E8
    procedure ButtonMeshChildrenRemoveClick(Sender: TObject); // @addr $683290
    procedure ListBoxMeshChildrenClick(Sender: TObject); // @addr $683614
    procedure EditChildrenBaseNameChange(Sender: TObject); // @addr $683CF4
    procedure EditChildrenDefaultMeshNameChange(Sender: TObject); // @addr $683DC4
    procedure EditChildrenStartStateNameChange(Sender: TObject); // @addr $683E94
    procedure CheckBoxChildrenUseableClick(Sender: TObject); // @addr $683F64
    procedure ComboBoxChildrenOptionChange(Sender: TObject); // @addr $683FF4
    procedure ButtonMaterialUseableMaterialsAddClick(Sender: TObject); // @addr $6840D4
    procedure EditDefaultMaterialNameChange(Sender: TObject); // @addr $6841BC
    procedure CheckBoxRandomMaterialNameClick(Sender: TObject); // @addr $684274
    procedure ButtonMaterialUseableMaterialsRemoveClick(Sender: TObject); // @addr $6842F0
    procedure EditStateMachineLoadFromFileChange(Sender: TObject); // @addr $68435C
    procedure CheckBoxStateMachinePropertyActiveClick(Sender: TObject); // @addr $6843C8
    procedure ObjectItemPropertyOpenFileClick(Sender: TObject); // @addr $6843F8
    procedure ObjectItemPropertySaveAsClick(Sender: TObject); // @addr $684508
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $684518
    procedure EditMainPropertyBaseNameChange(Sender: TObject); // @addr $684588
    procedure EditMainPropertyPlayerNameChange(Sender: TObject); // @addr $6845F4
    procedure CheckBoxMainPropertyPlayableObjectClick(Sender: TObject); // @addr $684660
    procedure EditStringPropertyCategorieNameChange(Sender: TObject); // @addr $6846C0
    procedure CheckBoxRandomPitchAngleClick(Sender: TObject); // @addr $6847A4
    procedure EditDirectionUpPropertyDefaultPitchAngleChange(Sender: TObject); // @addr $6847D4
    procedure EditDefaultDirectionPropertyDeltaPitchAngleChange(Sender: TObject); // @addr $684844
    procedure CheckBoxDirectionUpPropertyRandomRollAngleClick(Sender: TObject); // @addr $6848B4
    procedure EditDirectionUpPropertyDefaultRollAngleChange(Sender: TObject); // @addr $6848E4
    procedure EditDirectionUpPropertyDeltaRollAngleChange(Sender: TObject); // @addr $684954
    procedure CheckBoxDirectionUpPropertyRandomTurnAngleClick(Sender: TObject); // @addr $6849C4
    procedure EditDirectionUpPropertyDefaultTurnAngleChange(Sender: TObject); // @addr $6849F4
    procedure EditDirectionUpPropertyDeltaTurnAngleChange(Sender: TObject); // @addr $684A64
    procedure CheckBoxAutoPlateauTerrainClick(Sender: TObject); // @addr $684AD4
    procedure EditChildrenRaceNameChange(Sender: TObject); // @addr $684B04
    procedure CheckBoxCmdNeedTargetUnitClick(Sender: TObject); // @addr $684BD4
    procedure CheckBoxCmdNeedTargetPlayableUnitClick(Sender: TObject); // @addr $684C20
    procedure EditMoveStepChange(Sender: TObject); // @addr $684C6C
    procedure EditTurnStepChange(Sender: TObject); // @addr $684CDC
    procedure EditPropertyDesignInitStateNameChange(Sender: TObject); // @addr $684D4C
    procedure EditAutoPlateauTerrainRadiusChange(Sender: TObject); // @addr $684DB8
    procedure ButtonAutoChildrenPropertyAddMeshClick(Sender: TObject); // @addr $684E28
    procedure ButtonAutoChildrenPropertyRemoveMeshClick(Sender: TObject); // @addr $684EC4
    procedure ButtonMaterialPropertyMeshMaterialsAddClick(Sender: TObject); // @addr $6851F8
    procedure ButtonMaterialPropertyMeshMaterialsRemoveClick(Sender: TObject); // @addr $685294
    procedure ButtonActorPropertyAddMeshClick(Sender: TObject); // @addr $6852D4
    procedure ButtonActorPropertyRemoveMeshClick(Sender: TObject); // @addr $6853D0
    procedure EditCollisionMaskRotateChange(Sender: TObject); // @addr $6854CC
    procedure CheckBoxDecalPropertyAutoDestroyDecalClick(Sender: TObject); // @addr $685560
    procedure CheckBoxCmdsPropertyStateRunClick(Sender: TObject); // @addr $685590
    procedure CheckBoxFrameAnimationSwitchChildrenClick(Sender: TObject); // @addr $6855DC
    procedure EditDefaultFrameAnimationCyclesChange(Sender: TObject); // @addr $685C64
    procedure ComboBoxRandomOffsetFrameAnimationChange(Sender: TObject); // @addr $685D3C
    procedure ComboBoxRandomOffsetFrameAnimationCyclesChange(Sender: TObject); // @addr $685D6C
    procedure EditEpsilonDistanceChange(Sender: TObject); // @addr $685D9C
    procedure EditEpsilonAngleChange(Sender: TObject); // @addr $685E0C
    procedure EditVirtualUpXChange(Sender: TObject); // @addr $685E7C
    procedure EditVirtualUpYChange(Sender: TObject); // @addr $685EEC
    procedure EditVirtualUpZChange(Sender: TObject); // @addr $685F5C
    procedure EditVirtualDirectionXChange(Sender: TObject); // @addr $685FCC
    procedure EditVirtualDirectionYChange(Sender: TObject); // @addr $68603C
    procedure EditVirtualDirectionZChange(Sender: TObject); // @addr $6860AC
    procedure EditSoundLibraryNameChange(Sender: TObject); // @addr $68611C
    procedure CheckBoxSoundPropertyEnabledClick(Sender: TObject); // @addr $686188
    procedure CheckBoxSoundPropertyStaticClick(Sender: TObject); // @addr $6861B8
    procedure CheckBoxCmdNeedTargetArrowLineClick(Sender: TObject); // @addr $6861E8
    procedure ComboBoxOffsetCollideOptionChange(Sender: TObject); // @addr $686280
    procedure CheckBoxUseSeasonMaterialClick(Sender: TObject); // @addr $6862B0
    procedure ButtonUseableSummerMaterialsAddClick(Sender: TObject); // @addr $68632C
    procedure ButtonUseableSummerMaterialsRemoveClick(Sender: TObject); // @addr $686410
    procedure ButtonUseableAutumnMaterialsAddClick(Sender: TObject); // @addr $68647C
    procedure ButtonUseableAutumnMaterialsRemoveClick(Sender: TObject); // @addr $686560
    procedure ButtonUseableWinterMaterialsAddClick(Sender: TObject); // @addr $6865CC
    procedure ButtonUseableWinterMaterialsRemoveClick(Sender: TObject); // @addr $6866B0
    procedure ButtonUseableSpringMaterialsAddClick(Sender: TObject); // @addr $68671C
    procedure ButtonUseableSpringMaterialsRemoveClick(Sender: TObject); // @addr $686800
    procedure CheckBoxCollisionMeshPropertyEnabledClick(Sender: TObject); // @addr $68686C
    procedure CheckBoxCollisionMeshPropertyStaticClick(Sender: TObject); // @addr $68689C
    procedure CheckBoxDetectionClick(Sender: TObject); // @addr $6868CC
    procedure CheckBoxRayCastIntersectClick(Sender: TObject); // @addr $6868FC
    procedure EditPriorityChange(Sender: TObject); // @addr $68692C
    procedure ComboBoxBoundingModeChange(Sender: TObject); // @addr $686998
    procedure ComboBoxBoundingDataChange(Sender: TObject); // @addr $6869C8
    procedure ComboBoxBoundingSpaceChange(Sender: TObject); // @addr $6869F8
    procedure EditCustomBoundingAABBMinXChange(Sender: TObject); // @addr $686A28
    procedure EditCustomBoundingAABBMinYChange(Sender: TObject); // @addr $686A98
    procedure EditCustomBoundingAABBMinZChange(Sender: TObject); // @addr $686B08
    procedure EditCustomBoundingAABBMaxXChange(Sender: TObject); // @addr $686B78
    procedure EditCustomBoundingAABBMaxYChange(Sender: TObject); // @addr $686BE8
    procedure EditCustomBoundingAABBMaxZChange(Sender: TObject); // @addr $686C58
    procedure EditCustomBoundingSphereChange(Sender: TObject); // @addr $686D44
    procedure EditCollidedStateNameChange(Sender: TObject); // @addr $686DB4
    procedure EditUncollidedStateNameChange(Sender: TObject); // @addr $686E18
    procedure CheckBoxUseCustAABBinSPClick(Sender: TObject); // @addr $686E7C
    procedure CheckBoxCmdNeedTargetStretchLineClick(Sender: TObject); // @addr $686234
    procedure EditChildrenDefaultMaterialNameChange(Sender: TObject); // @addr $686EDC
    procedure CheckBoxChildrenRandomMaterialNameClick(Sender: TObject); // @addr $686FAC
    procedure ButtonMeshChildrenMaterialAddClick(Sender: TObject); // @addr $68702C
    procedure ButtonMeshChildrenMaterialRemoveClick(Sender: TObject); // @addr $687124
    procedure EditSoundSourceNameChange(Sender: TObject); // @addr $6871A4
    procedure EditSoundRadiusChange(Sender: TObject); // @addr $687210
    procedure EditSoundVolumeChange(Sender: TObject); // @addr $687280
    procedure CheckBoxPFXPropertyEnabledClick(Sender: TObject); // @addr $6872F0
    procedure CheckBoxPFXPropertyStaticClick(Sender: TObject); // @addr $687320
    procedure EditLibSourceIDChange(Sender: TObject); // @addr $687350
    procedure EditLibSourceNameChange(Sender: TObject); // @addr $6873BC
    procedure EditLibManagerNameChange(Sender: TObject); // @addr $687428
    procedure EditStateMachineAfterLoadNameChange(Sender: TObject); // @addr $6809E0
    procedure EditStateMachineInLoadNameChange(Sender: TObject); // @addr $680A4C
    procedure EditStateMachineBeforeSaveNameChange(Sender: TObject); // @addr $680AB8
    procedure CheckBoxCollisionMeshUseCameraCollClick(Sender: TObject); // @addr $686EAC
    procedure EditUncollideDeltaRadiusChange(Sender: TObject); // @addr $686CC8
    procedure ButtonEditFrameAnimationCyclesListClick(Sender: TObject); // @addr $687494
    procedure EditStateMachineTagChangedStateNameChange(Sender: TObject); // @addr $680B24
    procedure EditFrameAnimationCyclesLibNameChange(Sender: TObject); // @addr $685CD0
    procedure EditStringPropertyStringTagChange(Sender: TObject); // @addr $68472C
    procedure CheckBoxActorPropertyUseParentTLFToPositionClick(Sender: TObject); // @addr $680218
    procedure CheckBoxAutoNormalizeTerrainClick(Sender: TObject); // @addr $687538
    procedure CheckBoxAutoDirectToCenterClick(Sender: TObject); // @addr $687568
    procedure CheckBoxAutoExtClick(Sender: TObject); // @addr $687598
    procedure CheckBoxCIEnabledClick(Sender: TObject); // @addr $6875C8
    procedure CheckBoxCIMovableClick(Sender: TObject); // @addr $6875F8
    procedure EditCIMassChange(Sender: TObject); // @addr $687628
    procedure EditCIIntersectRadiusChange(Sender: TObject); // @addr $6876A0
    procedure EditCIMaxDistKoefChange(Sender: TObject); // @addr $68771C
    procedure EditCIDeltaStepChange(Sender: TObject); // @addr $687794
    procedure EditCIRotationSpeedChange(Sender: TObject); // @addr $687810
    procedure EditCIStuckAngleChange(Sender: TObject); // @addr $687888
    procedure EditCIEpsilonAngleChange(Sender: TObject); // @addr $687900
    procedure EditCIEpsilonShiftChange(Sender: TObject); // @addr $687978
    procedure EditCIEpsilonMoveChange(Sender: TObject); // @addr $6879F4
    procedure EditCIDistExtPointEpsilonChange(Sender: TObject); // @addr $687A70
    procedure EditCIMaxCollideCounterChange(Sender: TObject); // @addr $687AEC
    procedure CheckBoxMainPropertyTargetObjectClick(Sender: TObject); // @addr $684690
    procedure EditCIAvoidPointMaxAngleChange(Sender: TObject); // @addr $687B5C
    procedure CheckBoxCollisionMeshUseNoSPCullClick(Sender: TObject); // @addr $687BD4
    procedure CheckBoxAutoChildrenPropertyCustomClick(Sender: TObject); // @addr $687C04
    procedure CheckBoxPFXPropertyBehavioursStoredClick(Sender: TObject); // @addr $687C34
    procedure CheckBoxPFXPropertyEffectsStoredClick(Sender: TObject); // @addr $687C64
    procedure CheckBoxUseCustTransformedClick(Sender: TObject); // @addr $687C94
    procedure CheckBoxCollisionMaskReflectClick(Sender: TObject); // @addr $687CC4
  private
    FProperties: TXProperties; // @offset $AEC
    FFileName: AnsiString; // @offset $AF0
    FChanged: Boolean; // @offset $AF4
    FAnimationsLibrary: TXAnimationsLibrary; // @offset $AF8
    procedure Save; // @addr $678CE8
    procedure SaveAs; // @addr $678CFC
    procedure ShowCommand; // @addr $678DF0
    procedure ClearCommand; // @addr $6799B8
    procedure SetClassProperties(Value: TXProperties); // @addr $67A068
  public
    procedure DisableControls; // @addr $68560C
    procedure EnableControls; // @addr $685938
  published
    property ClassProperties: TXProperties read FProperties write SetClassProperties;
    property FileName: AnsiString read FFileName write FFileName;
    property AnimationsLibrary: TXAnimationsLibrary read FAnimationsLibrary write FAnimationsLibrary;
  end;

function FormProperties: TFormProperties; // @addr $678CA8
procedure ReleaseFormProperties; // @addr $678CCC

var
  vFormProperties: TFormProperties; // @addr $A39AB0

implementation

uses frmAnimationCycles, Windows, SysUtils, XTypes, XCollisionMask, XStateMachine, XCmd, OSWVectorFileObjects,
  OSWTexture, frmCollisionMask, frmAIXEditor;

{$R *.dfm}

function FormProperties: TFormProperties;
begin
  if vFormProperties = nil then vFormProperties := TFormProperties.Create(nil);
  Result := vFormProperties;
end;

procedure ReleaseFormProperties;
begin
  if vFormProperties <> nil then
  begin
    vFormProperties.Free;
    vFormProperties := nil;
  end;
end;

procedure TFormProperties.Save;
begin
  FProperties.SaveToFile(FFileName);
end;

procedure TFormProperties.SaveAs;
var
  Path: AnsiString;
begin
  if SaveDialogProperty.Execute then
  begin
    FFileName := SaveDialogProperty.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FProperties.SaveToFile(FFileName);
  end;
end;

procedure TFormProperties.ShowCommand;
var
  I, J, K: Integer;
begin
  LabelCmdName.Enabled := True;
  EditCmdName.Enabled := True;
  LabelCmdID.Enabled := True;
  EditCmdID.Enabled := True;
  LabelButtonName.Enabled := True;
  EditButtonName.Enabled := True;
  LabelCmdParentIndex.Enabled := True;
  EditCmdParentIndex.Enabled := True;
  LabelCmdPriority.Enabled := True;
  EditCmdPriority.Enabled := True;
  LabelCmdHint.Enabled := True;
  MemoCmdHint.Enabled := True;
  LabelCmdDescription.Enabled := True;
  MemoCmdDescription.Enabled := True;
  LabelCmdHotKey.Enabled := True;
  EditCmdHotKey.Enabled := True;
  LabelCmdStateName.Enabled := True;
  EditCmdStateName.Enabled := True;
  CheckBoxCmdEnable.Enabled := True;
  CheckBoxCmdVisible.Enabled := True;
  CheckBoxCmdNeedTargetUnit.Enabled := True;
  CheckBoxCmdNeedTargetPlayableUnit.Enabled := True;
  CheckBoxCmdNeedTargetFriendUnit.Enabled := True;
  CheckBoxCmdNeedTargetEnemyUnit.Enabled := True;
  CheckBoxCmdNeedTargetArrowLine.Enabled := True;
  CheckBoxCmdNeedTargetStretchLine.Enabled := True;
  CheckBoxCmdNeedTargetTerrain.Enabled := True;
  CheckBoxCmdNeedTargetWater.Enabled := True;
  CheckBoxCmdNeedTargetSky.Enabled := True;
  CheckBoxCmdHasChildren.Enabled := True;
  CheckBoxCmdsPropertyStateRun.Enabled := True;
  LabelCmdNeedTargetClassificationUnits.Enabled := True;
  ListBoxCmdNeedTargetClassificationUnits.Enabled := True;
  ButtonCmdNeedTargetClassificationUnitsAdd.Enabled := True;
  ButtonCmdNeedTargetClassificationUnitsRemove.Enabled := True;
  LabelCmdNeedTargetBaseNameUnits.Enabled := True;
  ListBoxCmdNeedTargetBaseNameUnits.Enabled := True;
  ButtonCmdNeedTargetBaseNameUnitsAdd.Enabled := True;
  ButtonCmdNeedTargetBaseNameUnitsRemove.Enabled := True;
  LabelCmdNeedChildrenBaseNameUnits.Enabled := True;
  ListBoxCmdNeedChildrenBaseNameUnits.Enabled := True;
  ButtonCmdNeedChildrenBaseNameUnitsAdd.Enabled := True;
  ButtonCmdNeedChildrenBaseNameUnitsRemove.Enabled := True;
  EditCmdName.OnChange := nil;
  EditCmdName.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FName;
  EditCmdName.OnChange := EditCmdNameChange;
  EditCmdID.OnChange := nil;
  EditCmdID.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FID);
  EditCmdID.OnChange := EditCmdIDChange;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FButtonName;
  EditButtonName.OnChange := EditButtonNameChange;
  EditCmdParentIndex.OnChange := nil;
  EditCmdParentIndex.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FParentIndex);
  EditCmdParentIndex.OnChange := EditCmdParentIndexChange;
  EditCmdPriority.OnChange := nil;
  EditCmdPriority.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FPriority);
  EditCmdPriority.OnChange := EditCmdPriorityChange;
  MemoCmdHint.OnChange := nil;
  MemoCmdHint.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHint;
  MemoCmdHint.OnChange := MemoCmdHintChange;
  MemoCmdDescription.OnChange := nil;
  MemoCmdDescription.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FDescription;
  MemoCmdDescription.OnChange := MemoCmdDescriptionChange;
  EditCmdHotKey.OnChange := nil;
  EditCmdHotKey.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHotKey;
  EditCmdHotKey.OnChange := EditCmdHotKeyChange;
  EditCmdStateName.OnChange := nil;
  EditCmdStateName.Text := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FStateName;
  EditCmdStateName.OnChange := EditCmdStateNameChange;
  CheckBoxCmdEnable.OnClick := nil;
  CheckBoxCmdEnable.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FEnable;
  CheckBoxCmdEnable.OnClick := CheckBoxCmdEnableClick;
  CheckBoxCmdVisible.OnClick := nil;
  CheckBoxCmdVisible.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FVisible;
  CheckBoxCmdVisible.OnClick := CheckBoxCmdVisibleClick;
  CheckBoxCmdNeedTargetUnit.OnClick := nil;
  CheckBoxCmdNeedTargetUnit.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetUnit;
  CheckBoxCmdNeedTargetUnit.OnClick := CheckBoxCmdNeedTargetUnitClick;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := nil;
  CheckBoxCmdNeedTargetFriendUnit.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetFriendUnit;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := CheckBoxCmdNeedTargetFriendUnitClick;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := nil;
  CheckBoxCmdNeedTargetPlayableUnit.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetPlayableUnit;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := CheckBoxCmdNeedTargetPlayableUnitClick;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := nil;
  CheckBoxCmdNeedTargetEnemyUnit.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetEnemyUnit;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := CheckBoxCmdNeedTargetEnemyUnitClick;
  CheckBoxCmdNeedTargetArrowLine.OnClick := nil;
  CheckBoxCmdNeedTargetArrowLine.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetArrowLine;
  CheckBoxCmdNeedTargetArrowLine.OnClick := CheckBoxCmdNeedTargetArrowLineClick;
  CheckBoxCmdNeedTargetStretchLine.OnClick := nil;
  CheckBoxCmdNeedTargetStretchLine.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetStretchLine;
  CheckBoxCmdNeedTargetStretchLine.OnClick := CheckBoxCmdNeedTargetStretchLineClick;
  CheckBoxCmdNeedTargetTerrain.OnClick := nil;
  CheckBoxCmdNeedTargetTerrain.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetTerrain;
  CheckBoxCmdNeedTargetTerrain.OnClick := CheckBoxCmdNeedTargetTerrainClick;
  CheckBoxCmdNeedTargetWater.OnClick := nil;
  CheckBoxCmdNeedTargetWater.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetWater;
  CheckBoxCmdNeedTargetWater.OnClick := CheckBoxCmdNeedTargetWaterClick;
  CheckBoxCmdNeedTargetSky.OnClick := nil;
  CheckBoxCmdNeedTargetSky.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetSky;
  CheckBoxCmdNeedTargetSky.OnClick := CheckBoxCmdNeedTargetSkyClick;
  CheckBoxCmdHasChildren.OnClick := nil;
  CheckBoxCmdHasChildren.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHasChildren;
  CheckBoxCmdHasChildren.OnClick := CheckBoxCmdHasChildrenClick;
  CheckBoxCmdsPropertyStateRun.OnClick := nil;
  CheckBoxCmdsPropertyStateRun.Checked := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FStateRun;
  CheckBoxCmdsPropertyStateRun.OnClick := CheckBoxCmdsPropertyStateRunClick;
  ListBoxCmdNeedTargetClassificationUnits.Clear;
  for I := 0 to FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetClassificationUnits.Count - 1 do
    ListBoxCmdNeedTargetClassificationUnits.Items[I] := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetClassificationUnits[I];
  ListBoxCmdNeedTargetBaseNameUnits.Clear;
  for J := 0 to FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetBaseNameUnits.Count - 1 do
    ListBoxCmdNeedTargetBaseNameUnits.Items[J] := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetBaseNameUnits[J];
  ListBoxCmdNeedChildrenBaseNameUnits.Clear;
  for K := 0 to FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedChildrenBaseNameUnits.Count - 1 do
    ListBoxCmdNeedChildrenBaseNameUnits.Items[K] := FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedChildrenBaseNameUnits[K];
end;

procedure TFormProperties.ClearCommand;
var
  I: Integer; // The original reserves one unused four-byte local.
begin
  LabelCmdName.Enabled := False;
  EditCmdName.OnChange := nil;
  EditCmdName.Text := '';
  EditCmdName.OnChange := EditCmdNameChange;
  EditCmdName.Enabled := False;
  LabelCmdID.Enabled := False;
  EditCmdID.OnChange := nil;
  EditCmdID.Text := '';
  EditCmdID.OnChange := EditCmdIDChange;
  EditCmdID.Enabled := False;
  LabelButtonName.Enabled := False;
  EditButtonName.OnChange := nil;
  EditButtonName.Text := '';
  EditButtonName.OnChange := EditButtonNameChange;
  EditButtonName.Enabled := False;
  LabelCmdParentIndex.Enabled := False;
  EditCmdParentIndex.OnChange := nil;
  EditCmdParentIndex.Text := '';
  EditCmdParentIndex.OnChange := EditCmdParentIndexChange;
  EditCmdParentIndex.Enabled := False;
  LabelCmdPriority.Enabled := False;
  EditCmdPriority.OnChange := nil;
  EditCmdPriority.Text := '';
  EditCmdPriority.OnChange := EditCmdPriorityChange;
  EditCmdPriority.Enabled := False;
  LabelCmdHint.Enabled := False;
  MemoCmdHint.OnChange := nil;
  MemoCmdHint.Text := '';
  MemoCmdHint.OnChange := MemoCmdHintChange;
  MemoCmdHint.Enabled := False;
  LabelCmdDescription.Enabled := False;
  MemoCmdDescription.OnChange := nil;
  MemoCmdDescription.Text := '';
  MemoCmdDescription.OnChange := MemoCmdDescriptionChange;
  MemoCmdDescription.Enabled := False;
  LabelCmdHotKey.Enabled := False;
  EditCmdHotKey.OnChange := nil;
  EditCmdHotKey.Text := '';
  EditCmdHotKey.OnChange := EditCmdHotKeyChange;
  EditCmdHotKey.Enabled := False;
  LabelCmdStateName.Enabled := False;
  EditCmdStateName.OnChange := nil;
  EditCmdStateName.Text := '';
  EditCmdStateName.OnChange := EditCmdStateNameChange;
  EditCmdStateName.Enabled := False;
  CheckBoxCmdEnable.OnClick := nil;
  CheckBoxCmdEnable.Checked := False;
  CheckBoxCmdEnable.OnClick := CheckBoxCmdEnableClick;
  CheckBoxCmdEnable.Enabled := False;
  CheckBoxCmdVisible.OnClick := nil;
  CheckBoxCmdVisible.Checked := False;
  CheckBoxCmdVisible.OnClick := CheckBoxCmdVisibleClick;
  CheckBoxCmdVisible.Enabled := False;
  CheckBoxCmdNeedTargetUnit.OnClick := nil;
  CheckBoxCmdNeedTargetUnit.Checked := False;
  CheckBoxCmdNeedTargetUnit.OnClick := CheckBoxCmdNeedTargetUnitClick;
  CheckBoxCmdNeedTargetUnit.Enabled := False;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := nil;
  CheckBoxCmdNeedTargetPlayableUnit.Checked := False;
  CheckBoxCmdNeedTargetPlayableUnit.OnClick := CheckBoxCmdNeedTargetPlayableUnitClick;
  CheckBoxCmdNeedTargetPlayableUnit.Enabled := False;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := nil;
  CheckBoxCmdNeedTargetFriendUnit.Checked := False;
  CheckBoxCmdNeedTargetFriendUnit.OnClick := CheckBoxCmdNeedTargetFriendUnitClick;
  CheckBoxCmdNeedTargetFriendUnit.Enabled := False;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := nil;
  CheckBoxCmdNeedTargetEnemyUnit.Checked := False;
  CheckBoxCmdNeedTargetEnemyUnit.OnClick := CheckBoxCmdNeedTargetEnemyUnitClick;
  CheckBoxCmdNeedTargetEnemyUnit.Enabled := False;
  CheckBoxCmdNeedTargetArrowLine.OnClick := nil;
  CheckBoxCmdNeedTargetArrowLine.Checked := False;
  CheckBoxCmdNeedTargetArrowLine.OnClick := CheckBoxCmdNeedTargetArrowLineClick;
  CheckBoxCmdNeedTargetArrowLine.Enabled := False;
  CheckBoxCmdNeedTargetStretchLine.OnClick := nil;
  CheckBoxCmdNeedTargetStretchLine.Checked := False;
  CheckBoxCmdNeedTargetStretchLine.OnClick := CheckBoxCmdNeedTargetStretchLineClick;
  CheckBoxCmdNeedTargetStretchLine.Enabled := False;
  CheckBoxCmdNeedTargetTerrain.OnClick := nil;
  CheckBoxCmdNeedTargetTerrain.Checked := False;
  CheckBoxCmdNeedTargetTerrain.OnClick := CheckBoxCmdNeedTargetTerrainClick;
  CheckBoxCmdNeedTargetTerrain.Enabled := False;
  CheckBoxCmdNeedTargetWater.OnClick := nil;
  CheckBoxCmdNeedTargetWater.Checked := False;
  CheckBoxCmdNeedTargetWater.OnClick := CheckBoxCmdNeedTargetWaterClick;
  CheckBoxCmdNeedTargetWater.Enabled := False;
  CheckBoxCmdNeedTargetSky.OnClick := nil;
  CheckBoxCmdNeedTargetSky.Checked := False;
  CheckBoxCmdNeedTargetSky.OnClick := CheckBoxCmdNeedTargetSkyClick;
  CheckBoxCmdNeedTargetSky.Enabled := False;
  CheckBoxCmdHasChildren.OnClick := nil;
  CheckBoxCmdHasChildren.Checked := False;
  CheckBoxCmdHasChildren.OnClick := CheckBoxCmdHasChildrenClick;
  CheckBoxCmdHasChildren.Enabled := False;
  CheckBoxCmdsPropertyStateRun.OnClick := nil;
  CheckBoxCmdsPropertyStateRun.Checked := False;
  CheckBoxCmdsPropertyStateRun.OnClick := CheckBoxCmdsPropertyStateRunClick;
  CheckBoxCmdsPropertyStateRun.Enabled := False;
  LabelCmdNeedTargetClassificationUnits.Enabled := False;
  ListBoxCmdNeedTargetClassificationUnits.Clear;
  ListBoxCmdNeedTargetClassificationUnits.Enabled := False;
  ButtonCmdNeedTargetClassificationUnitsAdd.Enabled := False;
  ButtonCmdNeedTargetClassificationUnitsRemove.Enabled := False;
  LabelCmdNeedTargetBaseNameUnits.Enabled := False;
  ListBoxCmdNeedTargetBaseNameUnits.Clear;
  ListBoxCmdNeedTargetBaseNameUnits.Enabled := False;
  ButtonCmdNeedTargetBaseNameUnitsAdd.Enabled := False;
  ButtonCmdNeedTargetBaseNameUnitsRemove.Enabled := False;
  LabelCmdNeedChildrenBaseNameUnits.Enabled := False;
  ListBoxCmdNeedChildrenBaseNameUnits.Clear;
  ListBoxCmdNeedChildrenBaseNameUnits.Enabled := False;
  ButtonCmdNeedChildrenBaseNameUnitsAdd.Enabled := False;
  ButtonCmdNeedChildrenBaseNameUnitsRemove.Enabled := False;
end;

procedure TFormProperties.SetClassProperties(Value: TXProperties);
var
  I: Integer;
begin
  FFileName := '';
  FProperties := Value;
  if FProperties <> nil then
  begin
    FChanged := False;
    CheckBoxMainPropertyEnabled.OnClick := nil;
    CheckBoxMainPropertyEnabled.Checked := FProperties.FMain.FEnabled;
    CheckBoxMainPropertyEnabled.OnClick := CheckBoxMainPropertyEnabledClick;
    CheckBoxMainPropertyStatic.OnClick := nil;
    CheckBoxMainPropertyStatic.Checked := FProperties.FMain.FStatic;
    CheckBoxMainPropertyStatic.OnClick := CheckBoxMainPropertyStaticClick;
    EditMainPropertyCustomName.OnChange := nil;
    EditMainPropertyCustomName.Text := FProperties.FMain.FCustomName;
    EditMainPropertyCustomName.OnChange := EditMainPropertyCustomNameChange;
    EditMainPropertyRaceName.OnChange := nil;
    EditMainPropertyRaceName.Text := FProperties.FMain.FRaceName;
    EditMainPropertyRaceName.OnChange := EditMainPropertyRaceNameChange;
    EditMainPropertyBaseName.OnChange := nil;
    EditMainPropertyBaseName.Text := FProperties.FMain.FBaseName;
    EditMainPropertyBaseName.OnChange := EditMainPropertyBaseNameChange;
    EditMainPropertyPlayerName.OnChange := nil;
    EditMainPropertyPlayerName.Text := FProperties.FMain.FPlayerName;
    EditMainPropertyPlayerName.OnChange := EditMainPropertyPlayerNameChange;
    EditMainPropertyPlayerID.OnChange := nil;
    EditMainPropertyPlayerID.Text := IntToStr(FProperties.FMain.FPlayerID);
    EditMainPropertyPlayerID.OnChange := EditMainPropertyPlayerIDChange;
    EditMainPropertyPriority.OnChange := nil;
    EditMainPropertyPriority.Text := IntToStr(FProperties.FMain.FPriority);
    EditMainPropertyPriority.OnChange := EditMainPropertyPriorityChange;
    CheckBoxMainPropertyPlayableObject.OnClick := nil;
    CheckBoxMainPropertyPlayableObject.Checked := FProperties.FMain.FPlayableObject;
    CheckBoxMainPropertyPlayableObject.OnClick := CheckBoxMainPropertyPlayableObjectClick;
    CheckBoxMainPropertyTargetObject.OnClick := nil;
    CheckBoxMainPropertyTargetObject.Checked := FProperties.FMain.FTargetObject;
    CheckBoxMainPropertyTargetObject.OnClick := CheckBoxMainPropertyTargetObjectClick;
    CheckBoxDebugPropertyEnabled.OnClick := nil;
    CheckBoxDebugPropertyEnabled.Checked := FProperties.FDebug.FEnabled;
    CheckBoxDebugPropertyEnabled.OnClick := CheckBoxDebugPropertyEnabledClick;
    CheckBoxDebugPropertyStatic.OnClick := nil;
    CheckBoxDebugPropertyStatic.Checked := FProperties.FDebug.FStatic;
    CheckBoxDebugPropertyStatic.OnClick := CheckBoxDebugPropertyStaticClick;
    CheckBoxDebugPropertyDebugShowAxes.OnClick := nil;
    CheckBoxDebugPropertyDebugShowAxes.Checked := FProperties.FDebug.FDebugShowAxes;
    CheckBoxDebugPropertyDebugShowAxes.OnClick := CheckBoxDebugPropertyDebugShowAxesClick;
    CheckBoxDebugPropertyDebugShowBoundingBox.OnClick := nil;
    CheckBoxDebugPropertyDebugShowBoundingBox.Checked := FProperties.FDebug.FDebugShowBoundingBox;
    CheckBoxDebugPropertyDebugShowBoundingBox.OnClick := CheckBoxDebugPropertyDebugShowBoundingBoxClick;
    CheckBoxDesignPropertyEnabled.OnClick := nil;
    CheckBoxDesignPropertyEnabled.Checked := FProperties.FDesign.FEnabled;
    CheckBoxDesignPropertyEnabled.OnClick := CheckBoxDesignPropertyEnabledClick;
    CheckBoxDesignPropertyStatic.OnClick := nil;
    CheckBoxDesignPropertyStatic.Checked := FProperties.FDesign.FStatic;
    CheckBoxDesignPropertyStatic.OnClick := CheckBoxDesignPropertyStaticClick;
    CheckBoxDesignPropertyVisibleAtDesignTime.OnClick := nil;
    CheckBoxDesignPropertyVisibleAtDesignTime.Checked := FProperties.FDesign.FVisibleAtDesignTime;
    CheckBoxDesignPropertyVisibleAtDesignTime.OnClick := CheckBoxDesignPropertyVisibleAtDesignTimeClick;
    EditDesignPropertyDesignPriority.OnChange := nil;
    EditDesignPropertyDesignPriority.Text := IntToStr(FProperties.FDesign.FDesignPriority);
    EditDesignPropertyDesignPriority.OnChange := EditDesignPropertyDesignPriorityChange;
    CheckBoxStringPropertyEnabled.OnClick := nil;
    CheckBoxStringPropertyEnabled.Checked := FProperties.FString.FEnabled;
    CheckBoxStringPropertyEnabled.OnClick := CheckBoxStringPropertyEnabledClick;
    CheckBoxStringPropertyStatic.OnClick := nil;
    CheckBoxStringPropertyStatic.Checked := FProperties.FString.FStatic;
    CheckBoxStringPropertyStatic.OnClick := CheckBoxStringPropertyStaticClick;
    EditStringPropertyCategorieName.OnChange := nil;
    EditStringPropertyCategorieName.Text := FProperties.FString.FCategorieName;
    EditStringPropertyCategorieName.OnChange := EditStringPropertyCategorieNameChange;
    EditStringPropertyStringTag.OnChange := nil;
    EditStringPropertyStringTag.Text := IntToStr(FProperties.FString.FStringTag);
    EditStringPropertyStringTag.OnChange := EditStringPropertyStringTagChange;
    MemoStringPropertyDescription.OnChange := nil;
    MemoStringPropertyDescription.Text := FProperties.FString.FDescription;
    MemoStringPropertyDescription.OnChange := MemoStringPropertyDescriptionChange;
    ListBoxStringPropertyClassification.Items.Assign(FProperties.FString.FClassification);
    CheckBoxCollisionMaskPropertyEnabled.OnClick := nil;
    CheckBoxCollisionMaskPropertyEnabled.Checked := FProperties.FCollisionMask.FEnabled;
    CheckBoxCollisionMaskPropertyEnabled.OnClick := CheckBoxCollisionMaskPropertyEnabledClick;
    CheckBoxCollisionMaskPropertyStatic.OnClick := nil;
    CheckBoxCollisionMaskPropertyStatic.Checked := FProperties.FCollisionMask.FStatic;
    CheckBoxCollisionMaskPropertyStatic.OnClick := CheckBoxCollisionMaskPropertyStaticClick;
    EditCollisionMaskPriority.OnChange := nil;
    EditCollisionMaskPriority.Text := IntToStr(FProperties.FCollisionMask.FPriority);
    EditCollisionMaskPriority.OnChange := EditCollisionMaskPriorityChange;
    EditCollisionMaskRotate.OnChange := nil;
    EditCollisionMaskRotate.Text := IntToStr(FProperties.FCollisionMask.FRotate);
    EditCollisionMaskRotate.OnChange := EditCollisionMaskRotateChange;
    EditCollisionMaskScaleFactor.OnChange := nil;
    EditCollisionMaskScaleFactor.Text := FloatToStr(FProperties.FCollisionMask.FScaleFactor);
    EditCollisionMaskScaleFactor.OnChange := EditCollisionMaskScaleFactorChange;
    CheckBoxCollisionMaskReflect.OnClick := nil;
    CheckBoxCollisionMaskReflect.Checked := FProperties.FCollisionMask.FReflect;
    CheckBoxCollisionMaskReflect.OnClick := CheckBoxCollisionMaskReflectClick;
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale.OnClick := nil;
    if tmoScale in FProperties.FCollisionMask.FTransformMaskOptions then
      CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked := True
    else
      CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked := False;
    CheckBoxCollisionMaskTransformMaskOptionsTmoScale.OnClick := CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick;
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate.OnClick := nil;
    if tmoRotate in FProperties.FCollisionMask.FTransformMaskOptions then
      CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked := True
    else
      CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked := False;
    CheckBoxCollisionMaskTransformMaskOptionstmoRotate.OnClick := CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick;
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.OnClick := nil;
    if tmoScale in FProperties.FCollisionMask.FTransformChildrenMaskOptions then
      CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked := True
    else
      CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked := False;
    CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.OnClick := CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick;
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.OnClick := nil;
    if tmoRotate in FProperties.FCollisionMask.FTransformChildrenMaskOptions then
      CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked := True
    else
      CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked := False;
    CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.OnClick := CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick;
    CheckBoxCollisionMaskLayerOptionsCloTerrain.OnClick := nil;
    if cloTerrain in FProperties.FCollisionMask.FLayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloTerrain.OnClick := CheckBoxCollisionMaskLayerOptionsCloTerrainClick;
    CheckBoxCollisionMaskLayerOptionsCloWater.OnClick := nil;
    if cloWater in FProperties.FCollisionMask.FLayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloWater.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloWater.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloWater.OnClick := CheckBoxCollisionMaskLayerOptionsCloWaterClick;
    CheckBoxCollisionMaskLayerOptionsCloSky.OnClick := nil;
    if cloSky in FProperties.FCollisionMask.FLayerOptions then
      CheckBoxCollisionMaskLayerOptionsCloSky.Checked := True
    else
      CheckBoxCollisionMaskLayerOptionsCloSky.Checked := False;
    CheckBoxCollisionMaskLayerOptionsCloSky.OnClick := CheckBoxCollisionMaskLayerOptionsCloSkyClick;
    CheckBoxCollisionMaskOptionsCoTest.OnClick := nil;
    if coTest in FProperties.FCollisionMask.FOptions then
      CheckBoxCollisionMaskOptionsCoTest.Checked := True
    else
      CheckBoxCollisionMaskOptionsCoTest.Checked := False;
    CheckBoxCollisionMaskOptionsCoTest.OnClick := CheckBoxCollisionMaskOptionsCoTestClick;
    CheckBoxCollisionMaskOptionsCoWrite.OnClick := nil;
    if coWrite in FProperties.FCollisionMask.FOptions then
      CheckBoxCollisionMaskOptionsCoWrite.Checked := True
    else
      CheckBoxCollisionMaskOptionsCoWrite.Checked := False;
    CheckBoxCollisionMaskOptionsCoWrite.OnClick := CheckBoxCollisionMaskOptionsCoWriteClick;
    CheckBoxCollisionMaskChildrenOptionsCoTest.OnClick := nil;
    if coTest in FProperties.FCollisionMask.FChildrenOptions then
      CheckBoxCollisionMaskChildrenOptionsCoTest.Checked := True
    else
      CheckBoxCollisionMaskChildrenOptionsCoTest.Checked := False;
    CheckBoxCollisionMaskChildrenOptionsCoTest.OnClick := CheckBoxCollisionMaskChildrenOptionsCoTestClick;
    CheckBoxCollisionMaskChildrenOptionsCoWrite.OnClick := nil;
    if coWrite in FProperties.FCollisionMask.FChildrenOptions then
      CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked := True
    else
      CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked := False;
    CheckBoxCollisionMaskChildrenOptionsCoWrite.OnClick := CheckBoxCollisionMaskChildrenOptionsCoWriteClick;
    ComboBoxCollisionMaskTestTypeOption.OnChange := nil;
    case FProperties.FCollisionMask.FTestTypeOption of
      cttoNone: ComboBoxCollisionMaskTestTypeOption.ItemIndex := 0;
      cttoPriority: ComboBoxCollisionMaskTestTypeOption.ItemIndex := 1;
      cttoClassificationUnit: ComboBoxCollisionMaskTestTypeOption.ItemIndex := 2;
      cttoBaseNameUnit: ComboBoxCollisionMaskTestTypeOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestTypeOption.OnChange := ComboBoxCollisionMaskTestTypeOptionChange;
    ComboBoxCollisionMaskTestPriorityOption.OnChange := nil;
    case FProperties.FCollisionMask.FTestPriorityOption of
      ctpoNever: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 0;
      ctpoAlways: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 1;
      ctpoLess: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 2;
      ctpoLequal: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 3;
      ctpoEqual: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 4;
      ctpoGequal: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 5;
      ctpoGreater: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 6;
      ctpoNotEqual: ComboBoxCollisionMaskTestPriorityOption.ItemIndex := 7;
    end;
    ComboBoxCollisionMaskTestPriorityOption.OnChange := ComboBoxCollisionMaskTestPriorityOptionChange;
    ComboBoxCollisionMaskTestClassificationUnitOption.OnChange := nil;
    case FProperties.FCollisionMask.FTestClassificationUnitOption of
      ctuoAlways: ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 0;
      ctuoNever: ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 1;
      ctuoAlwaysWithList: ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 2;
      ctuoNeverWithList: ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestClassificationUnitOption.OnChange := ComboBoxCollisionMaskTestClassificationUnitOptionChange;
    ListBoxCollisionMaskTestClassificationUnitList.Items.Assign(FProperties.FCollisionMask.GetTestClassificationUnitList);
    ComboBoxCollisionMaskTestBaseNameUnitOption.OnChange := nil;
    case FProperties.FCollisionMask.FTestBaseNameUnitOption of
      ctuoAlways: ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 0;
      ctuoNever: ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 1;
      ctuoAlwaysWithList: ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 2;
      ctuoNeverWithList: ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex := 3;
    end;
    ComboBoxCollisionMaskTestBaseNameUnitOption.OnChange := ComboBoxCollisionMaskTestBaseNameUnitOptionChange;
    ListBoxCollisionMaskTestBaseNameUnitList.Items.Assign(FProperties.FCollisionMask.GetTestBaseNameUnitList);
    CheckBoxActorPropertyEnabled.OnClick := nil;
    CheckBoxActorPropertyEnabled.Checked := FProperties.FActor.FEnabled;
    CheckBoxActorPropertyEnabled.OnClick := CheckBoxActorPropertyEnabledClick;
    CheckBoxActorPropertyStatic.OnClick := nil;
    CheckBoxActorPropertyStatic.Checked := FProperties.FActor.FStatic;
    CheckBoxActorPropertyStatic.OnClick := CheckBoxActorPropertyStaticClick;
    CheckBoxActorPropertyRandomMeshName.OnClick := nil;
    CheckBoxActorPropertyRandomMeshName.Checked := FProperties.FActor.FRandomMeshName;
    CheckBoxActorPropertyRandomMeshName.OnClick := CheckBoxActorPropertyRandomMeshNameClick;
    CheckBoxActorPropertyUseParentTLFToPosition.OnClick := nil;
    CheckBoxActorPropertyUseParentTLFToPosition.Checked := FProperties.FActor.FUseParentTLFToPosition;
    CheckBoxActorPropertyUseParentTLFToPosition.OnClick := CheckBoxActorPropertyUseParentTLFToPositionClick;
    EditDefaultMeshName.OnChange := nil;
    EditDefaultMeshName.Text := FProperties.FActor.FDefaultMeshName;
    EditDefaultMeshName.OnChange := EditDefaultMeshNameChange;
    EditLODActorName.OnChange := nil;
    EditLODActorName.Text := FProperties.FActor.FLODActorName;
    EditLODActorName.OnChange := EditLODActorNameChange;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.FActor.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.FActor.GetUseableMesh(I);
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
    ListBoxMeshMaterials.Clear;
    for I := 0 to FProperties.FMaterial.MeshMaterialsCount - 1 do
      ListBoxMeshMaterials.Items.Add(IntToStr(I));
    CheckBoxMaterialPropertyEnabled.OnClick := nil;
    CheckBoxMaterialPropertyEnabled.Checked := FProperties.FMaterial.FEnabled;
    CheckBoxMaterialPropertyEnabled.OnClick := CheckBoxMaterialPropertyEnabledClick;
    CheckBoxMaterialPropertyStatic.OnClick := nil;
    CheckBoxMaterialPropertyStatic.Checked := FProperties.FMaterial.FStatic;
    CheckBoxMaterialPropertyStatic.OnClick := CheckBoxMaterialPropertyStaticClick;
    EditDefaultMaterialName.OnChange := nil;
    EditDefaultMaterialName.Text := '';
    EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
    EditDefaultMaterialName.OnChange := nil;
    EditDefaultMaterialName.Enabled := False;
    EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
    CheckBoxRandomMaterialName.OnClick := nil;
    CheckBoxRandomMaterialName.Checked := False;
    CheckBoxRandomMaterialName.OnClick := CheckBoxRandomMaterialNameClick;
    CheckBoxUseSeasonMaterial.OnClick := nil;
    CheckBoxUseSeasonMaterial.Enabled := False;
    CheckBoxUseSeasonMaterial.OnClick := CheckBoxUseSeasonMaterialClick;
    LabelDefaultMaterialName.Enabled := False;
    LabelUseableMaterials.Enabled := False;
    ListBoxUseableMaterials.Clear;
    ListBoxUseableMaterials.Enabled := False;
    ButtonMaterialUseableMaterialsAdd.Enabled := False;
    ButtonMaterialUseableMaterialsRemove.Enabled := False;
    ListBoxUseableSummerMaterials.Clear;
    ListBoxUseableSummerMaterials.Enabled := False;
    ButtonUseableSummerMaterialsAdd.Enabled := False;
    ButtonUseableSummerMaterialsRemove.Enabled := False;
    ListBoxUseableAutumnMaterials.Clear;
    ListBoxUseableAutumnMaterials.Enabled := False;
    ButtonUseableAutumnMaterialsAdd.Enabled := False;
    ButtonUseableAutumnMaterialsRemove.Enabled := False;
    ListBoxUseableWinterMaterials.Clear;
    ListBoxUseableWinterMaterials.Enabled := False;
    ButtonUseableWinterMaterialsAdd.Enabled := False;
    ButtonUseableWinterMaterialsRemove.Enabled := False;
    ListBoxUseableSpringMaterials.Clear;
    ListBoxUseableSpringMaterials.Enabled := False;
    ButtonUseableSpringMaterialsAdd.Enabled := False;
    ButtonUseableSpringMaterialsRemove.Enabled := False;
    CheckBoxStateMachinePropertyEnabled.OnClick := nil;
    CheckBoxStateMachinePropertyEnabled.Checked := FProperties.FStateMachine.FEnabled;
    CheckBoxStateMachinePropertyEnabled.OnClick := CheckBoxStateMachinePropertyEnabledClick;
    CheckBoxStateMachinePropertyStatic.OnClick := nil;
    CheckBoxStateMachinePropertyStatic.Checked := FProperties.FStateMachine.FStatic;
    CheckBoxStateMachinePropertyStatic.OnClick := CheckBoxStateMachinePropertyStaticClick;
    CheckBoxStateMachinePropertyActive.OnClick := nil;
    CheckBoxStateMachinePropertyActive.Checked := FProperties.FStateMachine.FActive;
    CheckBoxStateMachinePropertyActive.OnClick := CheckBoxStateMachinePropertyActiveClick;
    EditStateMachineLoadFromFile.OnChange := nil;
    EditStateMachineLoadFromFile.Text := FProperties.FStateMachine.FStateMachine.FFileScript;
    EditStateMachineLoadFromFile.OnChange := EditStateMachineLoadFromFileChange;
    EditInitStateName.OnChange := nil;
    EditInitStateName.Text := FProperties.FStateMachine.FInitStateName;
    EditInitStateName.OnChange := EditInitStateNameChange;
    EditStateMachineAfterLoadName.OnChange := nil;
    EditStateMachineAfterLoadName.Text := FProperties.FStateMachine.FAfterLoadStateName;
    EditStateMachineAfterLoadName.OnChange := EditStateMachineAfterLoadNameChange;
    EditStateMachineInLoadName.OnChange := nil;
    EditStateMachineInLoadName.Text := FProperties.FStateMachine.FInLoadStateName;
    EditStateMachineInLoadName.OnChange := EditStateMachineInLoadNameChange;
    EditStateMachineBeforeSaveName.OnChange := nil;
    EditStateMachineBeforeSaveName.Text := FProperties.FStateMachine.FBeforeSaveStateName;
    EditStateMachineBeforeSaveName.OnChange := EditStateMachineBeforeSaveNameChange;
    EditStateMachineTagChangedStateName.OnChange := nil;
    EditStateMachineTagChangedStateName.Text := FProperties.FStateMachine.FTagChangedStateName;
    EditStateMachineTagChangedStateName.OnChange := EditStateMachineTagChangedStateNameChange;
    EditPropertyDesignInitStateName.OnChange := nil;
    EditPropertyDesignInitStateName.Text := FProperties.FStateMachine.FDesignInitStateName;
    EditPropertyDesignInitStateName.OnChange := EditPropertyDesignInitStateNameChange;
    ComboBoxProgressOption.OnChange := nil;
    case FProperties.FStateMachine.FProgressOption of
      smpoVisible: ComboBoxProgressOption.ItemIndex := 0;
      smpoAlways: ComboBoxProgressOption.ItemIndex := 1;
      smpoActive: ComboBoxProgressOption.ItemIndex := 2;
      smpoNever: ComboBoxProgressOption.ItemIndex := 3;
    end;
    ComboBoxProgressOption.OnChange := ComboBoxProgressOptionChange;
    ComboBoxProgressChildOption.OnChange := nil;
    case FProperties.FStateMachine.FProgressChildOption of
      smpcoHigherPriority: ComboBoxProgressChildOption.ItemIndex := 0;
      smpcoLowerPriority: ComboBoxProgressChildOption.ItemIndex := 1;
      smpcoAnyPriority: ComboBoxProgressChildOption.ItemIndex := 2;
      smpcoNever: ComboBoxProgressChildOption.ItemIndex := 3;
    end;
    ComboBoxProgressChildOption.OnChange := ComboBoxProgressChildOptionChange;
    EditStateMachineInterval.OnChange := nil;
    EditStateMachineInterval.Text := IntToStr(FProperties.FStateMachine.FInterval);
    EditStateMachineInterval.OnChange := EditStateMachineIntervalChange;
    CheckBoxMiniMapPropertyEnabled.OnClick := nil;
    CheckBoxMiniMapPropertyEnabled.OnClick := CheckBoxMiniMapPropertyEnabledClick;
    CheckBoxMiniMapPropertyStatic.OnClick := nil;
    CheckBoxMiniMapPropertyStatic.OnClick := CheckBoxMiniMapPropertyStaticClick;
    ComboBoxMiniMapOption.OnChange := nil;
    ComboBoxMiniMapOption.OnChange := ComboBoxMiniMapOptionChange;
    EditMiniMapColorAlpha.OnChange := nil;
    EditMiniMapColorAlpha.OnChange := EditMiniMapColorAlphaChange;
    EditMiniMapColorRed.OnChange := nil;
    EditMiniMapColorRed.OnChange := EditMiniMapColorRedChange;
    EditMiniMapColorGreen.OnChange := nil;
    EditMiniMapColorGreen.OnChange := EditMiniMapColorGreenChange;
    EditMiniMapColorBlue.OnChange := nil;
    EditMiniMapColorBlue.OnChange := EditMiniMapColorBlueChange;
    EditMiniMapSize.OnChange := nil;
    EditMiniMapSize.OnChange := EditMiniMapSizeChange;
    EditMiniMapWidth.OnChange := nil;
    EditMiniMapWidth.OnChange := EditMiniMapWidthChange;
    EditMiniMapIconLibraryName.OnChange := nil;
    EditMiniMapIconLibraryName.OnChange := EditMiniMapIconLibraryNameChange;
    CheckBoxInterfaceIconPropertyEnabled.OnClick := nil;
    CheckBoxInterfaceIconPropertyEnabled.OnClick := CheckBoxInterfaceIconPropertyEnabledClick;
    CheckBoxInterfaceIconPropertyStatic.OnClick := nil;
    CheckBoxInterfaceIconPropertyStatic.OnClick := CheckBoxInterfaceIconPropertyStaticClick;
    EditInterfaceIconLibraryName.OnChange := nil;
    EditInterfaceIconLibraryName.OnChange := EditInterfaceIconLibraryNameChange;
    MemoInterfaceIconHint.OnChange := nil;
    MemoInterfaceIconHint.OnChange := MemoInterfaceIconHintChange;
    CheckBoxMovePropertyEnabled.OnClick := nil;
    CheckBoxMovePropertyEnabled.Checked := FProperties.FMove.FEnabled;
    CheckBoxMovePropertyEnabled.OnClick := CheckBoxMovePropertyEnabledClick;
    CheckBoxMovePropertyStatic.OnClick := nil;
    CheckBoxMovePropertyStatic.Checked := FProperties.FMove.FStatic;
    CheckBoxMovePropertyStatic.OnClick := CheckBoxMovePropertyStaticClick;
    EditMoveStepInterval.OnChange := nil;
    EditMoveStepInterval.Text := IntToStr(FProperties.FMove.FDistanceStepInterval);
    EditMoveStepInterval.OnChange := EditMoveStepIntervalChange;
    EditMoveStep.OnChange := nil;
    EditMoveStep.Text := FloatToStr(FProperties.FMove.FDistanceStep);
    EditMoveStep.OnChange := EditMoveStepChange;
    EditEpsilonDistance.OnChange := nil;
    EditEpsilonDistance.Text := FloatToStr(FProperties.FMove.FEpsilonDistance);
    EditEpsilonDistance.OnChange := EditEpsilonDistanceChange;
    EditVirtualDirectionX.OnChange := nil;
    EditVirtualDirectionX.Text := FloatToStr(FProperties.FMove.FVirtualDirection[0]);
    EditVirtualDirectionX.OnChange := EditVirtualDirectionXChange;
    EditVirtualDirectionY.OnChange := nil;
    EditVirtualDirectionY.Text := FloatToStr(FProperties.FMove.FVirtualDirection[1]);
    EditVirtualDirectionY.OnChange := EditVirtualDirectionYChange;
    EditVirtualDirectionZ.OnChange := nil;
    EditVirtualDirectionZ.Text := FloatToStr(FProperties.FMove.FVirtualDirection[2]);
    EditVirtualDirectionZ.OnChange := EditVirtualDirectionZChange;
    CheckBoxRotatePropertyEnabled.OnClick := nil;
    CheckBoxRotatePropertyEnabled.Checked := FProperties.FRotate.FEnabled;
    CheckBoxRotatePropertyEnabled.OnClick := CheckBoxRotatePropertyEnabledClick;
    CheckBoxRotatePropertyStatic.OnClick := nil;
    CheckBoxRotatePropertyStatic.Checked := FProperties.FRotate.FStatic;
    CheckBoxRotatePropertyStatic.OnClick := CheckBoxRotatePropertyStaticClick;
    EditTurnStepInterval.OnChange := nil;
    EditTurnStepInterval.Text := FloatToStr(FProperties.FRotate.FTurnStepInterval);
    EditTurnStepInterval.OnChange := EditTurnStepIntervalChange;
    EditTurnStep.OnChange := nil;
    EditTurnStep.Text := FloatToStr(FProperties.FRotate.FTurnStep);
    EditTurnStep.OnChange := EditTurnStepChange;
    EditEpsilonAngle.OnChange := nil;
    EditEpsilonAngle.Text := FloatToStr(FProperties.FRotate.FEpsilonAngle);
    EditEpsilonAngle.OnChange := EditEpsilonAngleChange;
    EditVirtualUpX.OnChange := nil;
    EditVirtualUpX.Text := FloatToStr(FProperties.FRotate.FVirtualUp[0]);
    EditVirtualUpX.OnChange := EditVirtualUpXChange;
    EditVirtualUpY.OnChange := nil;
    EditVirtualUpY.Text := FloatToStr(FProperties.FRotate.FVirtualUp[1]);
    EditVirtualUpY.OnChange := EditVirtualUpYChange;
    EditVirtualUpZ.OnChange := nil;
    EditVirtualUpZ.Text := FloatToStr(FProperties.FRotate.FVirtualUp[2]);
    EditVirtualUpZ.OnChange := EditVirtualUpZChange;
    CheckBoxFrameAnimationPropertyEnabled.OnClick := nil;
    CheckBoxFrameAnimationPropertyEnabled.Checked := FProperties.FFrameAnimation.FEnabled;
    CheckBoxFrameAnimationPropertyEnabled.OnClick := CheckBoxFrameAnimationPropertyEnabledClick;
    CheckBoxFrameAnimationPropertyStatic.OnClick := nil;
    CheckBoxFrameAnimationPropertyStatic.Checked := FProperties.FFrameAnimation.FStatic;
    CheckBoxFrameAnimationPropertyStatic.OnClick := CheckBoxFrameAnimationPropertyStaticClick;
    ComboBoxRandomOffsetFrameAnimation.OnChange := nil;
    ComboBoxRandomOffsetFrameAnimation.ItemIndex := Ord(FProperties.FFrameAnimation.FRandomOffsetFrameAnimation);
    ComboBoxRandomOffsetFrameAnimation.OnChange := ComboBoxRandomOffsetFrameAnimationChange;
    ComboBoxRandomOffsetFrameAnimationCycles.OnChange := nil;
    ComboBoxRandomOffsetFrameAnimationCycles.ItemIndex := Ord(FProperties.FFrameAnimation.FRandomOffsetFrameAnimationCycles);
    ComboBoxRandomOffsetFrameAnimationCycles.OnChange := ComboBoxRandomOffsetFrameAnimationCyclesChange;
    CheckBoxFrameAnimationSwitchChildren.OnClick := nil;
    CheckBoxFrameAnimationSwitchChildren.Checked := FProperties.FFrameAnimation.FChildren;
    CheckBoxFrameAnimationSwitchChildren.OnClick := CheckBoxFrameAnimationSwitchChildrenClick;
    EditDefaultFrameAnimationName.OnChange := nil;
    EditDefaultFrameAnimationName.Text := FProperties.FFrameAnimation.FDefaultFrameAnimationName;
    EditDefaultFrameAnimationName.OnChange := EditDefaultFrameAnimationNameChange;
    EditDefaultFrameAnimationCycles.OnChange := nil;
    EditDefaultFrameAnimationCycles.Text := FProperties.FFrameAnimation.FDefaultFrameAnimationCycles;
    EditDefaultFrameAnimationCycles.OnChange := EditDefaultFrameAnimationCyclesChange;
    EditFrameAnimationCyclesLibName.OnChange := nil;
    EditFrameAnimationCyclesLibName.Text := FProperties.FFrameAnimation.FFrameAnimationCyclesLibName;
    EditFrameAnimationCyclesLibName.OnChange := EditFrameAnimationCyclesLibNameChange;
    ComboBoxDefaultFrameAnimationMode.OnChange := nil;
    case FProperties.FFrameAnimation.FDefaultFrameAnimationMode of
      aamNone: ComboBoxDefaultFrameAnimationMode.ItemIndex := 0;
      aamPlayOnce: ComboBoxDefaultFrameAnimationMode.ItemIndex := 1;
      aamLoop: ComboBoxDefaultFrameAnimationMode.ItemIndex := 2;
      aamBounceForward: ComboBoxDefaultFrameAnimationMode.ItemIndex := 3;
      aamBounceBackward: ComboBoxDefaultFrameAnimationMode.ItemIndex := 4;
      aamLoopBackward: ComboBoxDefaultFrameAnimationMode.ItemIndex := 5;
    end;
    ComboBoxDefaultFrameAnimationMode.OnChange := ComboBoxDefaultFrameAnimationModeChange;
    ComboBoxFrameAnimationSynchronizeOption.OnChange := nil;
    case FProperties.FFrameAnimation.FMode of
      fasoInherited: ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 0;
      fasoFrame: ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 1;
      fasoAnimation: ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 2;
      fasoNone: ComboBoxFrameAnimationSynchronizeOption.ItemIndex := 3;
    end;
    ComboBoxFrameAnimationSynchronizeOption.OnChange := ComboBoxFrameAnimationSynchronizeOptionChange;
    CheckBoxScalePropertyEnabled.OnClick := nil;
    CheckBoxScalePropertyEnabled.Checked := FProperties.FScale.FEnabled;
    CheckBoxScalePropertyEnabled.OnClick := CheckBoxScalePropertyEnabledClick;
    CheckBoxScalePropertyStatic.OnClick := nil;
    CheckBoxScalePropertyStatic.Checked := FProperties.FScale.FStatic;
    CheckBoxScalePropertyStatic.OnClick := CheckBoxScalePropertyStaticClick;
    EditDefaultScaleX.OnChange := nil;
    EditDefaultScaleX.Text := FloatToStr(FProperties.FScale.FDefaultScale[0]);
    EditDefaultScaleX.OnChange := EditDefaultScaleXChange;
    EditDefaultScaleY.OnChange := nil;
    EditDefaultScaleY.Text := FloatToStr(FProperties.FScale.FDefaultScale[1]);
    EditDefaultScaleY.OnChange := EditDefaultScaleYChange;
    EditDefaultScaleZ.OnChange := nil;
    EditDefaultScaleZ.Text := FloatToStr(FProperties.FScale.FDefaultScale[2]);
    EditDefaultScaleZ.OnChange := EditDefaultScaleZChange;
    CheckBoxRandomScale.OnClick := nil;
    CheckBoxRandomScale.Checked := FProperties.FScale.FRandomScale;
    CheckBoxRandomScale.OnClick := CheckBoxRandomScaleClick;
    EditMinScaleFactor.OnChange := nil;
    EditMinScaleFactor.Text := FloatToStr(FProperties.FScale.FMinScaleFactor);
    EditMinScaleFactor.OnChange := EditMinScaleFactorChange;
    EditMaxScaleFactor.OnChange := nil;
    EditMaxScaleFactor.Text := FloatToStr(FProperties.FScale.FMaxScaleFactor);
    EditMaxScaleFactor.OnChange := EditMaxScaleFactorChange;
    EditDefaultScaleFactor.OnChange := nil;
    EditDefaultScaleFactor.Text := FloatToStr(FProperties.FScale.FDefaultScaleFactor);
    EditDefaultScaleFactor.OnChange := EditDefaultScaleFactorChange;
    CheckBoxDirectionUpPropertyEnabled.OnClick := nil;
    CheckBoxDirectionUpPropertyEnabled.Checked := FProperties.FDirectionUp.FEnabled;
    CheckBoxDirectionUpPropertyEnabled.OnClick := CheckBoxDirectionUpPropertyEnabledClick;
    CheckBoxDirectionUpPropertyStatic.OnClick := nil;
    CheckBoxDirectionUpPropertyStatic.Checked := FProperties.FDirectionUp.FStatic;
    CheckBoxDirectionUpPropertyStatic.OnClick := CheckBoxDirectionUpPropertyStaticClick;
    EditDefaultDirectionX.OnChange := nil;
    EditDefaultDirectionX.Text := FloatToStr(FProperties.FDirectionUp.FDirection[0]);
    EditDefaultDirectionX.OnChange := EditDefaultDirectionXChange;
    EditDefaultDirectionY.OnChange := nil;
    EditDefaultDirectionY.Text := FloatToStr(FProperties.FDirectionUp.FDirection[1]);
    EditDefaultDirectionY.OnChange := EditDefaultDirectionYChange;
    EditDefaultDirectionZ.OnChange := nil;
    EditDefaultDirectionZ.Text := FloatToStr(FProperties.FDirectionUp.FDirection[2]);
    EditDefaultDirectionZ.OnChange := EditDefaultDirectionZChange;
    EditDefaultUpX.OnChange := nil;
    EditDefaultUpX.Text := FloatToStr(FProperties.FDirectionUp.FUp[0]);
    EditDefaultUpX.OnChange := EditDefaultUpXChange;
    EditDefaultUpY.OnChange := nil;
    EditDefaultUpY.Text := FloatToStr(FProperties.FDirectionUp.FUp[1]);
    EditDefaultUpY.OnChange := EditDefaultUpYChange;
    EditDefaultUpZ.OnChange := nil;
    EditDefaultUpZ.Text := FloatToStr(FProperties.FDirectionUp.FUp[2]);
    EditDefaultUpZ.OnChange := EditDefaultUpZChange;
    CheckBoxRandomPitchAngle.OnClick := nil;
    CheckBoxRandomPitchAngle.Checked := FProperties.FDirectionUp.FRandomPitch;
    CheckBoxRandomPitchAngle.OnClick := CheckBoxRandomPitchAngleClick;
    EditDirectionUpPropertyDefaultPitchAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultPitchAngle.Text := FloatToStr(FProperties.FDirectionUp.FPitch);
    EditDirectionUpPropertyDefaultPitchAngle.OnChange := EditDirectionUpPropertyDefaultPitchAngleChange;
    EditDefaultDirectionPropertyDeltaPitchAngle.OnChange := nil;
    EditDefaultDirectionPropertyDeltaPitchAngle.Text := FloatToStr(FProperties.FDirectionUp.FPitchStep);
    EditDefaultDirectionPropertyDeltaPitchAngle.OnChange := EditDefaultDirectionPropertyDeltaPitchAngleChange;
    CheckBoxDirectionUpPropertyRandomRollAngle.OnClick := nil;
    CheckBoxDirectionUpPropertyRandomRollAngle.Checked := FProperties.FDirectionUp.FRandomTurn;
    CheckBoxDirectionUpPropertyRandomRollAngle.OnClick := CheckBoxDirectionUpPropertyRandomRollAngleClick;
    EditDirectionUpPropertyDefaultRollAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultRollAngle.Text := FloatToStr(FProperties.FDirectionUp.FTurn);
    EditDirectionUpPropertyDefaultRollAngle.OnChange := EditDirectionUpPropertyDefaultRollAngleChange;
    EditDirectionUpPropertyDeltaRollAngle.OnChange := nil;
    EditDirectionUpPropertyDeltaRollAngle.Text := FloatToStr(FProperties.FDirectionUp.FTurnStep);
    EditDirectionUpPropertyDeltaRollAngle.OnChange := EditDirectionUpPropertyDeltaRollAngleChange;
    CheckBoxDirectionUpPropertyRandomTurnAngle.OnClick := nil;
    CheckBoxDirectionUpPropertyRandomTurnAngle.Checked := FProperties.FDirectionUp.FRandomRoll;
    CheckBoxDirectionUpPropertyRandomTurnAngle.OnClick := CheckBoxDirectionUpPropertyRandomTurnAngleClick;
    EditDirectionUpPropertyDefaultTurnAngle.OnChange := nil;
    EditDirectionUpPropertyDefaultTurnAngle.Text := FloatToStr(FProperties.FDirectionUp.FRoll);
    EditDirectionUpPropertyDefaultTurnAngle.OnChange := EditDirectionUpPropertyDefaultTurnAngleChange;
    EditDirectionUpPropertyDeltaTurnAngle.OnChange := nil;
    EditDirectionUpPropertyDeltaTurnAngle.Text := FloatToStr(FProperties.FDirectionUp.FRollStep);
    EditDirectionUpPropertyDeltaTurnAngle.OnChange := EditDirectionUpPropertyDeltaTurnAngleChange;
    CheckBoxDispersitionPropertyEnabled.OnClick := nil;
    CheckBoxDispersitionPropertyEnabled.Checked := FProperties.FDispersition.FEnabled;
    CheckBoxDispersitionPropertyEnabled.OnClick := CheckBoxDispersitionPropertyEnabledClick;
    CheckBoxDispersitionPropertyStatic.OnClick := nil;
    CheckBoxDispersitionPropertyStatic.Checked := FProperties.FDispersition.FStatic;
    CheckBoxDispersitionPropertyStatic.OnClick := CheckBoxDispersitionPropertyStaticClick;
    CheckBoxRandomDispersition.OnClick := nil;
    CheckBoxRandomDispersition.Checked := FProperties.FDispersition.FRandom;
    CheckBoxRandomDispersition.OnClick := CheckBoxRandomDispersitionClick;
    EditDefaultDispersition.OnChange := nil;
    EditDefaultDispersition.Text := FloatToStr(FProperties.FDispersition.FAngle);
    EditDefaultDispersition.OnChange := EditDefaultDispersitionChange;
    EditMaxDispersition.OnChange := nil;
    EditMaxDispersition.Text := FloatToStr(FProperties.FDispersition.FMaximumAngle);
    EditMaxDispersition.OnChange := EditMaxDispersitionChange;
    CheckBoxOffsetPropertyEnabled.OnClick := nil;
    CheckBoxOffsetPropertyEnabled.Checked := FProperties.FOffset.FEnabled;
    CheckBoxOffsetPropertyEnabled.OnClick := CheckBoxOffsetPropertyEnabledClick;
    CheckBoxOffsetPropertyStatic.OnClick := nil;
    CheckBoxOffsetPropertyStatic.Checked := FProperties.FOffset.FStatic;
    CheckBoxOffsetPropertyStatic.OnClick := CheckBoxOffsetPropertyStaticClick;
    EditOffsetX.OnChange := nil;
    EditOffsetX.Text := FloatToStr(FProperties.FOffset.FOffset[0]);
    EditOffsetX.OnChange := EditOffsetXChange;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := FloatToStr(FProperties.FOffset.FOffset[1]);
    EditOffsetY.OnChange := EditOffsetYChange;
    EditOffsetZ.OnChange := nil;
    EditOffsetZ.Text := FloatToStr(FProperties.FOffset.FOffset[2]);
    EditOffsetZ.OnChange := EditOffsetZChange;
    EditAutoPlateauTerrainRadius.OnChange := nil;
    EditAutoPlateauTerrainRadius.Text := FloatToStr(FProperties.FOffset.FAutoPlateauTerrainRadius);
    EditAutoPlateauTerrainRadius.OnChange := EditAutoPlateauTerrainRadiusChange;
    CheckBoxAutoOffset.OnClick := nil;
    CheckBoxAutoOffset.Checked := FProperties.FOffset.FAutoOffset;
    CheckBoxAutoOffset.OnClick := CheckBoxAutoOffsetClick;
    CheckBoxAutoNormalizeTerrain.OnClick := nil;
    CheckBoxAutoNormalizeTerrain.Checked := FProperties.FOffset.FAutoNormalizeTerrain;
    CheckBoxAutoNormalizeTerrain.OnClick := CheckBoxAutoNormalizeTerrainClick;
    CheckBoxAutoExt.OnClick := nil;
    CheckBoxAutoExt.Checked := FProperties.FOffset.FAutoExt;
    CheckBoxAutoExt.OnClick := CheckBoxAutoExtClick;
    CheckBoxAutoDirectToCenter.OnClick := nil;
    CheckBoxAutoDirectToCenter.Checked := FProperties.FOffset.FAutoDirectToCenter;
    CheckBoxAutoDirectToCenter.OnClick := CheckBoxAutoDirectToCenterClick;
    ComboBoxOffsetCollideOption.OnChange := nil;
    ComboBoxOffsetCollideOption.ItemIndex := Ord(FProperties.FOffset.FCollideOption);
    ComboBoxOffsetCollideOption.OnChange := ComboBoxOffsetCollideOptionChange;
    CheckBoxAutoPlateauTerrain.OnClick := nil;
    CheckBoxAutoPlateauTerrain.Checked := FProperties.FOffset.FAutoPlateauTerrain;
    CheckBoxAutoPlateauTerrain.OnClick := CheckBoxAutoPlateauTerrainClick;
    CheckBoxAutoChildrenPropertyEnabled.OnClick := nil;
    CheckBoxAutoChildrenPropertyEnabled.Checked := FProperties.FAutoChildren.FEnabled;
    CheckBoxAutoChildrenPropertyEnabled.OnClick := CheckBoxAutoChildrenPropertyEnabledClick;
    CheckBoxAutoChildrenPropertyStatic.OnClick := nil;
    CheckBoxAutoChildrenPropertyStatic.Checked := FProperties.FAutoChildren.FStatic;
    CheckBoxAutoChildrenPropertyStatic.OnClick := CheckBoxAutoChildrenPropertyStaticClick;
    CheckBoxAutoChildrenPropertyCustom.OnClick := nil;
    CheckBoxAutoChildrenPropertyCustom.Checked := FProperties.FAutoChildren.FCustom;
    CheckBoxAutoChildrenPropertyCustom.OnClick := CheckBoxAutoChildrenPropertyCustomClick;
    ListBoxMesh.Clear;
    for I := 0 to FProperties.FAutoChildren.Count - 1 do
      ListBoxMesh.Items.Add(IntToStr(I));
    LabelChildren.Enabled := False;
    ListBoxMeshChildren.Clear;
    ListBoxMeshChildren.Enabled := False;
    ButtonMeshChildrenAdd.Enabled := False;
    ButtonMeshChildrenRemove.Enabled := False;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := '';
    EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := '';
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := '';
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := '';
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := '';
    EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
    LabelChildrenBaseName.Enabled := False;
    EditChildrenBaseName.Enabled := False;
    LabelChildrenRaceName.Enabled := False;
    EditChildrenRaceName.Enabled := False;
    LabelChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMaterialName.Enabled := False;
    LabelChildrenStartStateName.Enabled := False;
    EditChildrenStartStateName.Enabled := False;
    CheckBoxChildrenRandomMeshName.OnClick := nil;
    CheckBoxChildrenRandomMeshName.Enabled := False;
    CheckBoxChildrenRandomMeshName.OnClick := CheckBoxChildrenRandomMeshNameClick;
    CheckBoxChildrenRandomMaterialName.OnClick := nil;
    CheckBoxChildrenRandomMaterialName.Enabled := False;
    CheckBoxChildrenRandomMaterialName.OnClick := CheckBoxChildrenRandomMaterialNameClick;
    CheckBoxChildrenUseable.OnClick := nil;
    CheckBoxChildrenUseable.Enabled := False;
    CheckBoxChildrenUseable.OnClick := CheckBoxChildrenUseableClick;
    LabelOption.Enabled := False;
    ComboBoxChildrenOption.ItemIndex := -1;
    ComboBoxChildrenOption.Enabled := False;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Clear;
    LabelChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMaterial.Enabled := False;
    ButtonMeshChildrenMeshAdd.Enabled := False;
    ButtonMeshChildrenMaterialAdd.Enabled := False;
    ButtonMeshChildrenMeshRemove.Enabled := False;
    ButtonMeshChildrenMaterialRemove.Enabled := False;
    CheckBoxSelectionPropertyEnabled.OnClick := nil;
    CheckBoxSelectionPropertyEnabled.Checked := FProperties.FSelection.FEnabled;
    CheckBoxSelectionPropertyEnabled.OnClick := CheckBoxSelectionPropertyEnabledClick;
    CheckBoxSelectionPropertyStatic.OnClick := nil;
    CheckBoxSelectionPropertyStatic.Checked := FProperties.FSelection.FStatic;
    CheckBoxSelectionPropertyStatic.OnClick := CheckBoxSelectionPropertyStaticClick;
    ComboBoxSelectionOption.OnChange := nil;
    case FProperties.FSelection.FSelectionOption of
      stoCircle: ComboBoxSelectionOption.ItemIndex := 0;
      stoTexture: ComboBoxSelectionOption.ItemIndex := 1;
      stoBox: ComboBoxSelectionOption.ItemIndex := 2;
    end;
    ComboBoxSelectionOption.OnChange := ComboBoxSelectionOptionChange;
    EditSelectionSize.OnChange := nil;
    EditSelectionSize.Text := FloatToStr(FProperties.FSelection.FSelectionSize);
    EditSelectionSize.OnChange := EditSelectionSizeChange;
    EditSelectionOffsetY.OnChange := nil;
    EditSelectionOffsetY.Text := FloatToStr(FProperties.FSelection.FSelectionOffsetY);
    EditSelectionOffsetY.OnChange := EditSelectionOffsetYChange;
    CheckBoxSelectionAutoScale.OnClick := nil;
    CheckBoxSelectionAutoScale.Checked := FProperties.FSelection.FSelectionAutoScale;
    CheckBoxSelectionAutoScale.OnClick := CheckBoxSelectionAutoScaleClick;
    CheckBoxSelectionTerrainCollide.OnClick := nil;
    CheckBoxSelectionTerrainCollide.Checked := FProperties.FSelection.FSelectionTerrainCollide;
    CheckBoxSelectionTerrainCollide.OnClick := CheckBoxSelectionTerrainCollideClick;
    EditSelectionWidth.OnChange := nil;
    EditSelectionWidth.Text := FloatToStr(FProperties.FSelection.FSelectionWidth);
    EditSelectionWidth.OnChange := EditSelectionWidthChange;
    EditSelectionColorAlpha.OnChange := nil;
    EditSelectionColorAlpha.Text := FloatToStr(FProperties.FSelection.FSelectionColor.Alpha);
    EditSelectionColorAlpha.OnChange := EditSelectionColorAlphaChange;
    EditSelectionColorRed.OnChange := nil;
    EditSelectionColorRed.Text := FloatToStr(FProperties.FSelection.FSelectionColor.Red);
    EditSelectionColorRed.OnChange := EditSelectionColorRedChange;
    EditSelectionColorGreen.OnChange := nil;
    EditSelectionColorGreen.Text := FloatToStr(FProperties.FSelection.FSelectionColor.Green);
    EditSelectionColorGreen.OnChange := EditSelectionColorGreenChange;
    EditSelectionColorBlue.OnChange := nil;
    EditSelectionColorBlue.Text := FloatToStr(FProperties.FSelection.FSelectionColor.Blue);
    EditSelectionColorBlue.OnChange := EditSelectionColorBlueChange;
    CheckBoxDecalPropertyEnabled.OnClick := nil;
    CheckBoxDecalPropertyEnabled.Checked := FProperties.FDecal.FEnabled;
    CheckBoxDecalPropertyEnabled.OnClick := CheckBoxDecalPropertyEnabledClick;
    CheckBoxDecalPropertyStatic.OnClick := nil;
    CheckBoxDecalPropertyStatic.Checked := FProperties.FDecal.FStatic;
    CheckBoxDecalPropertyStatic.OnClick := CheckBoxDecalPropertyStaticClick;
    CheckBoxRandomDecal.OnClick := nil;
    CheckBoxRandomDecal.Checked := FProperties.FDecal.FRandomDecal;
    CheckBoxRandomDecal.OnClick := CheckBoxRandomDecalClick;
    CheckBoxDecalPropertyAutoDestroyDecal.OnClick := nil;
    CheckBoxDecalPropertyAutoDestroyDecal.Checked := FProperties.FDecal.FAutoDestroyDecal;
    CheckBoxDecalPropertyAutoDestroyDecal.OnClick := CheckBoxDecalPropertyAutoDestroyDecalClick;
    EditDefaultDecalName.OnChange := nil;
    EditDefaultDecalName.Text := FProperties.FDecal.FDefaultDecalName;
    EditDefaultDecalName.OnChange := EditDefaultDecalNameChange;
    ListBoxDecalLibraryNames.Clear;
    for I := 0 to FProperties.FDecal.FDecalLibraryNames.Count - 1 do
      ListBoxDecalLibraryNames.Items.Add(FProperties.FDecal.FDecalLibraryNames[I]);
    CheckBoxCmdsPropertyEnabled.OnClick := nil;
    CheckBoxCmdsPropertyEnabled.Checked := FProperties.FCmds.FEnabled;
    CheckBoxCmdsPropertyEnabled.OnClick := CheckBoxCmdsPropertyEnabledClick;
    CheckBoxCmdsPropertyStatic.OnClick := nil;
    CheckBoxCmdsPropertyStatic.Checked := FProperties.FCmds.FStatic;
    CheckBoxCmdsPropertyStatic.OnClick := CheckBoxCmdsPropertyStaticClick;
    EditDefaultCmd.OnChange := nil;
    EditDefaultCmd.Text := IntToStr(FProperties.FCmds.FCmds.DefaultCmdIndex);
    EditDefaultCmd.OnChange := EditDefaultCmdChange;
    ListBoxCmd.Clear;
    for I := 0 to FProperties.FCmds.FCmds.Count - 1 do
      ListBoxCmd.Items.Add(FProperties.FCmds.FCmds.GetItems(I).FName);
    if ListBoxCmd.ItemIndex = -1 then ClearCommand;
    CheckBoxSoundPropertyEnabled.OnClick := nil;
    CheckBoxSoundPropertyEnabled.Checked := FProperties.FSound.FEnabled;
    CheckBoxSoundPropertyEnabled.OnClick := CheckBoxSoundPropertyEnabledClick;
    CheckBoxSoundPropertyStatic.OnClick := nil;
    CheckBoxSoundPropertyStatic.Checked := FProperties.FSound.FStatic;
    CheckBoxSoundPropertyStatic.OnClick := CheckBoxSoundPropertyStaticClick;
    EditSoundLibraryName.OnChange := nil;
    EditSoundLibraryName.Text := FProperties.FSound.FSoundLibraryName;
    EditSoundLibraryName.OnChange := EditSoundLibraryNameChange;
    EditSoundSourceName.OnChange := nil;
    EditSoundSourceName.Text := FProperties.FSound.FSoundSourceName;
    EditSoundSourceName.OnChange := EditSoundSourceNameChange;
    EditSoundRadius.OnChange := nil;
    EditSoundRadius.Text := FloatToStr(FProperties.FSound.FSoundRadius);
    EditSoundRadius.OnChange := EditSoundRadiusChange;
    EditSoundVolume.OnChange := nil;
    EditSoundVolume.Text := FloatToStr(FProperties.FSound.FSoundVolume);
    EditSoundVolume.OnChange := EditSoundVolumeChange;
    CheckBoxCollisionMeshPropertyEnabled.OnClick := nil;
    CheckBoxCollisionMeshPropertyEnabled.Checked := FProperties.FCollisionMesh.FEnabled;
    CheckBoxCollisionMeshPropertyEnabled.OnClick := CheckBoxCollisionMeshPropertyEnabledClick;
    CheckBoxCollisionMeshPropertyStatic.OnClick := nil;
    CheckBoxCollisionMeshPropertyStatic.Checked := FProperties.FCollisionMesh.FStatic;
    CheckBoxCollisionMeshPropertyStatic.OnClick := CheckBoxCollisionMeshPropertyStaticClick;
    CheckBoxDetection.OnClick := nil;
    CheckBoxDetection.Checked := FProperties.FCollisionMesh.FDetection;
    CheckBoxDetection.OnClick := CheckBoxDetectionClick;
    CheckBoxRayCastIntersect.OnClick := nil;
    CheckBoxRayCastIntersect.Checked := FProperties.FCollisionMesh.FRayCastIntersect;
    CheckBoxRayCastIntersect.OnClick := CheckBoxRayCastIntersectClick;
    EditPriority.OnChange := nil;
    EditPriority.Text := IntToStr(FProperties.FCollisionMesh.FPriority);
    EditPriority.OnChange := EditPriorityChange;
    CheckBoxUseCustAABBinSP.OnClick := nil;
    CheckBoxUseCustAABBinSP.Checked := FProperties.FCollisionMesh.FUseCustAABBinSP;
    CheckBoxUseCustAABBinSP.OnClick := CheckBoxUseCustAABBinSPClick;
    CheckBoxCollisionMeshUseCameraColl.OnClick := nil;
    CheckBoxCollisionMeshUseCameraColl.Checked := FProperties.FCollisionMesh.FUseCameraCollision;
    CheckBoxCollisionMeshUseCameraColl.OnClick := CheckBoxCollisionMeshUseCameraCollClick;
    CheckBoxCollisionMeshUseNoSPCull.OnClick := nil;
    CheckBoxCollisionMeshUseNoSPCull.Checked := FProperties.FCollisionMesh.FUseNoSPCull;
    CheckBoxCollisionMeshUseNoSPCull.OnClick := CheckBoxCollisionMeshUseNoSPCullClick;
    CheckBoxUseCustTransformed.OnClick := nil;
    CheckBoxUseCustTransformed.Checked := FProperties.FCollisionMesh.FUseCustTransformed;
    CheckBoxUseCustTransformed.OnClick := CheckBoxUseCustTransformedClick;
    ComboBoxBoundingMode.OnChange := nil;
    ComboBoxBoundingMode.ItemIndex := Ord(FProperties.FCollisionMesh.FBoundingMode);
    ComboBoxBoundingMode.OnChange := ComboBoxBoundingModeChange;
    ComboBoxBoundingData.OnChange := nil;
    ComboBoxBoundingData.ItemIndex := Ord(FProperties.FCollisionMesh.FBoundingData);
    ComboBoxBoundingData.OnChange := ComboBoxBoundingDataChange;
    ComboBoxBoundingSpace.OnChange := nil;
    ComboBoxBoundingSpace.ItemIndex := Ord(FProperties.FCollisionMesh.FBoundingSpace);
    ComboBoxBoundingSpace.OnChange := ComboBoxBoundingSpaceChange;
    EditCustomBoundingAABBMinX.OnChange := nil;
    EditCustomBoundingAABBMinX.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Min[0]);
    EditCustomBoundingAABBMinX.OnChange := EditCustomBoundingAABBMinXChange;
    EditCustomBoundingAABBMinY.OnChange := nil;
    EditCustomBoundingAABBMinY.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Min[1]);
    EditCustomBoundingAABBMinY.OnChange := EditCustomBoundingAABBMinYChange;
    EditCustomBoundingAABBMinZ.OnChange := nil;
    EditCustomBoundingAABBMinZ.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Min[2]);
    EditCustomBoundingAABBMinZ.OnChange := EditCustomBoundingAABBMinZChange;
    EditCustomBoundingAABBMaxX.OnChange := nil;
    EditCustomBoundingAABBMaxX.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Max[0]);
    EditCustomBoundingAABBMaxX.OnChange := EditCustomBoundingAABBMaxXChange;
    EditCustomBoundingAABBMaxY.OnChange := nil;
    EditCustomBoundingAABBMaxY.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Max[1]);
    EditCustomBoundingAABBMaxY.OnChange := EditCustomBoundingAABBMaxYChange;
    EditCustomBoundingAABBMaxZ.OnChange := nil;
    EditCustomBoundingAABBMaxZ.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBounds.Max[2]);
    EditCustomBoundingAABBMaxZ.OnChange := EditCustomBoundingAABBMaxZChange;
    EditUncollideDeltaRadius.OnChange := nil;
    EditUncollideDeltaRadius.Text := FloatToStr(FProperties.FCollisionMesh.FUncollideDelta);
    EditUncollideDeltaRadius.OnChange := EditUncollideDeltaRadiusChange;
    EditCustomBoundingSphere.OnChange := nil;
    EditCustomBoundingSphere.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBoundingSphere);
    EditCustomBoundingSphere.OnChange := EditCustomBoundingSphereChange;
    EditCustomBoundingSphere.OnChange := nil;
    EditCustomBoundingSphere.Text := FloatToStr(FProperties.FCollisionMesh.FCustomBoundingSphere);
    EditCustomBoundingSphere.OnChange := EditCustomBoundingSphereChange;
    EditCollidedStateName.OnChange := nil;
    EditCollidedStateName.Text := FProperties.FCollisionMesh.FOnEnter;
    EditCollidedStateName.OnChange := EditCollidedStateNameChange;
    EditUncollidedStateName.OnChange := nil;
    EditUncollidedStateName.Text := FProperties.FCollisionMesh.FOnExit;
    EditUncollidedStateName.OnChange := EditUncollidedStateNameChange;
    CheckBoxCIEnabled.OnClick := nil;
    CheckBoxCIEnabled.Checked := FProperties.FCollisionMesh.FCIEnabled;
    CheckBoxCIEnabled.OnClick := CheckBoxCIEnabledClick;
    CheckBoxCIMovable.OnClick := nil;
    CheckBoxCIMovable.Checked := FProperties.FCollisionMesh.FCIMovable;
    CheckBoxCIMovable.OnClick := CheckBoxCIMovableClick;
    EditCIMass.OnChange := nil;
    EditCIMass.Text := FloatToStr(FProperties.FCollisionMesh.FCIMass);
    EditCIMass.OnChange := EditCIMassChange;
    EditCIIntersectRadius.OnChange := nil;
    EditCIIntersectRadius.Text := FloatToStr(FProperties.FCollisionMesh.FCIIntersectRadius);
    EditCIIntersectRadius.OnChange := EditCIIntersectRadiusChange;
    EditCIMaxDistKoef.OnChange := nil;
    EditCIMaxDistKoef.Text := FloatToStr(FProperties.FCollisionMesh.FCIMaxDistKoef);
    EditCIMaxDistKoef.OnChange := EditCIMaxDistKoefChange;
    EditCIDeltaStep.OnChange := nil;
    EditCIDeltaStep.Text := FloatToStr(FProperties.FCollisionMesh.FCIDeltaStep);
    EditCIDeltaStep.OnChange := EditCIDeltaStepChange;
    EditCIRotationSpeed.OnChange := nil;
    EditCIRotationSpeed.Text := FloatToStr(FProperties.FCollisionMesh.FCIRotationSpeed);
    EditCIRotationSpeed.OnChange := EditCIRotationSpeedChange;
    EditCIStuckAngle.OnChange := nil;
    EditCIStuckAngle.Text := FloatToStr(FProperties.FCollisionMesh.FCIStuckAngle);
    EditCIStuckAngle.OnChange := EditCIStuckAngleChange;
    EditCIEpsilonAngle.OnChange := nil;
    EditCIEpsilonAngle.Text := FloatToStr(FProperties.FCollisionMesh.FCIEpsilonAngle);
    EditCIEpsilonAngle.OnChange := EditCIEpsilonAngleChange;
    EditCIEpsilonShift.OnChange := nil;
    EditCIEpsilonShift.Text := FloatToStr(FProperties.FCollisionMesh.FCIEpsilonShift);
    EditCIEpsilonShift.OnChange := EditCIEpsilonShiftChange;
    EditCIEpsilonMove.OnChange := nil;
    EditCIEpsilonMove.Text := FloatToStr(FProperties.FCollisionMesh.FCIEpsilonMove);
    EditCIEpsilonMove.OnChange := EditCIEpsilonMoveChange;
    EditCIDistExtPointEpsilon.OnChange := nil;
    EditCIDistExtPointEpsilon.Text := FloatToStr(FProperties.FCollisionMesh.FCIDistExtPointEpsilon);
    EditCIDistExtPointEpsilon.OnChange := EditCIDistExtPointEpsilonChange;
    EditCIAvoidPointMaxAngle.OnChange := nil;
    EditCIAvoidPointMaxAngle.Text := FloatToStr(FProperties.FCollisionMesh.FCIAvoidPointMaxAngle);
    EditCIAvoidPointMaxAngle.OnChange := EditCIAvoidPointMaxAngleChange;
    EditCIMaxCollideCounter.OnChange := nil;
    EditCIMaxCollideCounter.Text := IntToStr(FProperties.FCollisionMesh.FCIMaxCollideCounter);
    EditCIMaxCollideCounter.OnChange := EditCIMaxCollideCounterChange;
    CheckBoxPFXPropertyEnabled.OnClick := nil;
    CheckBoxPFXPropertyEnabled.Checked := FProperties.FPFX.FEnabled;
    CheckBoxPFXPropertyEnabled.OnClick := CheckBoxPFXPropertyEnabledClick;
    CheckBoxPFXPropertyStatic.OnClick := nil;
    CheckBoxPFXPropertyStatic.Checked := FProperties.FPFX.FStatic;
    CheckBoxPFXPropertyStatic.OnClick := CheckBoxPFXPropertyStaticClick;
    CheckBoxPFXPropertyBehavioursStored.OnClick := nil;
    CheckBoxPFXPropertyBehavioursStored.Checked := FProperties.FPFX.FBehavioursStored;
    CheckBoxPFXPropertyBehavioursStored.OnClick := CheckBoxPFXPropertyBehavioursStoredClick;
    CheckBoxPFXPropertyEffectsStored.OnClick := nil;
    CheckBoxPFXPropertyEffectsStored.Checked := FProperties.FPFX.FEffectsStored;
    CheckBoxPFXPropertyEffectsStored.OnClick := CheckBoxPFXPropertyEffectsStoredClick;
    EditLibSourceID.OnChange := nil;
    EditLibSourceID.Text := IntToStr(FProperties.FPFX.FLibSourceID);
    EditLibSourceID.OnChange := EditLibSourceIDChange;
    EditLibSourceName.OnChange := nil;
    EditLibSourceName.Text := FProperties.FPFX.FLibSourceName;
    EditLibSourceName.OnChange := EditLibSourceNameChange;
    EditLibManagerName.OnChange := nil;
    EditLibManagerName.Text := FProperties.FPFX.FLibManagerName;
    EditLibManagerName.OnChange := EditLibManagerNameChange;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Name=Value';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxStringPropertyClassification.Items.Add(S);
      FProperties.FString.FClassification.Assign(ListBoxStringPropertyClassification.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxStringPropertyClassification.DeleteSelected;
    FProperties.FString.FClassification.Assign(ListBoxStringPropertyClassification.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonStringPropertyClassificationEditClick(Sender: TObject);
var
  S: AnsiString;
begin
  if (FProperties <> nil) and (ListBoxStringPropertyClassification.ItemIndex >= 0) then
  begin
    S := ListBoxStringPropertyClassification.Items[ListBoxStringPropertyClassification.ItemIndex];
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxStringPropertyClassification.Items[ListBoxStringPropertyClassification.ItemIndex] := S;
      FProperties.FString.FClassification.Assign(ListBoxStringPropertyClassification.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCollisionMaskTestClassificationUnitList.Items.Add(S);
      FProperties.FCollisionMask.GetTestClassificationUnitList.Assign(ListBoxCollisionMaskTestClassificationUnitList.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestClassificationUnitListRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxCollisionMaskTestClassificationUnitList.DeleteSelected;
    FProperties.FCollisionMask.GetTestClassificationUnitList.Assign(ListBoxCollisionMaskTestClassificationUnitList.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCollisionMaskTestBaseNameUnitList.Items.Add(S);
      FProperties.FCollisionMask.GetTestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskTestBaseNameUnitListRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxCollisionMaskTestBaseNameUnitList.DeleteSelected;
    FProperties.FCollisionMask.GetTestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonStateMachineEditClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    AIXEditor.SetStateMachine(FProperties.FStateMachine.FStateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
  end;
end;

procedure TFormProperties.ButtonDecalLibraryNamesAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxDecalLibraryNames.Items.Add(S);
      FProperties.FDecal.FDecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonDecalLibraryNamesRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    ListBoxDecalLibraryNames.DeleteSelected;
    FProperties.FDecal.FDecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedTargetClassificationUnits.Items.Add(S);
      FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetClassificationUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetClassificationUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmdNeedTargetClassificationUnits.ItemIndex = -1) then Exit;
  FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetClassificationUnits.Delete(ListBoxCmdNeedTargetClassificationUnits.ItemIndex);
  ListBoxCmdNeedTargetClassificationUnits.DeleteSelected;
  FChanged := True;
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedTargetBaseNameUnits.Items.Add(S);
      FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetBaseNameUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedTargetBaseNameUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmdNeedTargetBaseNameUnits.ItemIndex = -1) then Exit;
  FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetBaseNameUnits.Delete(ListBoxCmdNeedTargetBaseNameUnits.ItemIndex);
  ListBoxCmdNeedTargetBaseNameUnits.DeleteSelected;
  FChanged := True;
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxCmdNeedChildrenBaseNameUnits.Items.Add(S);
      FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedChildrenBaseNameUnits.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdNeedChildrenBaseNameUnitsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmdNeedChildrenBaseNameUnits.ItemIndex = -1) then Exit;
  FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedChildrenBaseNameUnits.Delete(ListBoxCmdNeedChildrenBaseNameUnits.ItemIndex);
  ListBoxCmdNeedChildrenBaseNameUnits.DeleteSelected;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxMainPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FEnabled := CheckBoxMainPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FStatic := CheckBoxMainPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDebug.FEnabled := CheckBoxDebugPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyCustomNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FCustomName := EditMainPropertyCustomName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPlayerIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FPlayerID := StrToIntDef(EditMainPropertyPlayerID.Text, 0);
    EditMainPropertyPlayerID.Text := IntToStr(FProperties.FMain.FPlayerID);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyRaceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FRaceName := EditMainPropertyRaceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FPriority := StrToIntDef(EditMainPropertyPriority.Text, 0);
    EditMainPropertyPriority.Text := IntToStr(FProperties.FMain.FPriority);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDebug.FStatic := CheckBoxDebugPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowAxesClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDebug.FDebugShowAxes := CheckBoxDebugPropertyDebugShowAxes.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDebugPropertyDebugShowBoundingBoxClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDebug.FDebugShowBoundingBox := CheckBoxDebugPropertyDebugShowBoundingBox.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDesign.FEnabled := CheckBoxDesignPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDesign.FStatic := CheckBoxDesignPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDesignPropertyVisibleAtDesignTimeClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDesign.FVisibleAtDesignTime := CheckBoxDesignPropertyVisibleAtDesignTime.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDesignPropertyDesignPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDesign.FDesignPriority := StrToIntDef(EditDesignPropertyDesignPriority.Text, 0);
    EditDesignPropertyDesignPriority.Text := IntToStr(FProperties.FDesign.FDesignPriority);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStringPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FString.FEnabled := CheckBoxStringPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStringPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FString.FStatic := CheckBoxStringPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.MemoStringPropertyDescriptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FString.FDescription := MemoStringPropertyDescription.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.FEnabled := CheckBoxCollisionMaskPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.FStatic := CheckBoxCollisionMaskPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollisionMaskPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.FPriority := StrToIntDef(EditCollisionMaskPriority.Text, 0);
    EditCollisionMaskPriority.Text := IntToStr(FProperties.FCollisionMask.FPriority);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollisionMaskScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.FScaleFactor := StrToFloatDef(EditCollisionMaskScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionsTmoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskTransformMaskOptionsTmoScale.Checked then
      FProperties.FCollisionMask.FTransformMaskOptions := FProperties.FCollisionMask.FTransformMaskOptions + [tmoScale]
    else
      FProperties.FCollisionMask.FTransformMaskOptions := FProperties.FCollisionMask.FTransformMaskOptions - [tmoScale];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformMaskOptionstmoRotateClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskTransformMaskOptionstmoRotate.Checked then
      FProperties.FCollisionMask.FTransformMaskOptions := FProperties.FCollisionMask.FTransformMaskOptions + [tmoRotate]
    else
      FProperties.FCollisionMask.FTransformMaskOptions := FProperties.FCollisionMask.FTransformMaskOptions - [tmoRotate];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskTransformChildrenMaskOptionsTmoScale.Checked then
      FProperties.FCollisionMask.FTransformChildrenMaskOptions := FProperties.FCollisionMask.FTransformChildrenMaskOptions + [tmoScale]
    else
      FProperties.FCollisionMask.FTransformChildrenMaskOptions := FProperties.FCollisionMask.FTransformChildrenMaskOptions - [tmoScale];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotateClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskTransformChildrenMaskOptionstmoRotate.Checked then
      FProperties.FCollisionMask.FTransformChildrenMaskOptions := FProperties.FCollisionMask.FTransformChildrenMaskOptions + [tmoRotate]
    else
      FProperties.FCollisionMask.FTransformChildrenMaskOptions := FProperties.FCollisionMask.FTransformChildrenMaskOptions - [tmoRotate];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskLayerOptionsCloTerrain.Checked then
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions + [cloTerrain]
    else
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions - [cloTerrain];
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloWaterClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskLayerOptionsCloWater.Checked then
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions + [cloWater]
    else
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions - [cloWater];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskLayerOptionsCloSkyClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskLayerOptionsCloSky.Checked then
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions + [cloSky]
    else
      FProperties.FCollisionMask.FLayerOptions := FProperties.FCollisionMask.FLayerOptions - [cloSky];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoTestClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskOptionsCoTest.Checked then
      FProperties.FCollisionMask.FOptions := FProperties.FCollisionMask.FOptions + [coTest]
    else
      FProperties.FCollisionMask.FOptions := FProperties.FCollisionMask.FOptions - [coTest];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskOptionsCoWriteClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskOptionsCoWrite.Checked then
      FProperties.FCollisionMask.FOptions := FProperties.FCollisionMask.FOptions + [coWrite]
    else
      FProperties.FCollisionMask.FOptions := FProperties.FCollisionMask.FOptions - [coWrite];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoTestClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskChildrenOptionsCoTest.Checked then
      FProperties.FCollisionMask.FChildrenOptions := FProperties.FCollisionMask.FChildrenOptions + [coTest]
    else
      FProperties.FCollisionMask.FChildrenOptions := FProperties.FCollisionMask.FChildrenOptions - [coTest];
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxCollisionMaskChildrenOptionsCoWriteClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if CheckBoxCollisionMaskChildrenOptionsCoWrite.Checked then
      FProperties.FCollisionMask.FChildrenOptions := FProperties.FCollisionMask.FChildrenOptions + [coWrite]
    else
      FProperties.FCollisionMask.FChildrenOptions := FProperties.FCollisionMask.FChildrenOptions - [coWrite];
  end;
  FChanged := True;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestTypeOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestTypeOption.ItemIndex of
      0: FProperties.FCollisionMask.FTestTypeOption := cttoNone;
      1: FProperties.FCollisionMask.FTestTypeOption := cttoPriority;
      2: FProperties.FCollisionMask.FTestTypeOption := cttoClassificationUnit;
      3: FProperties.FCollisionMask.FTestTypeOption := cttoBaseNameUnit;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestPriorityOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestPriorityOption.ItemIndex of
      0: FProperties.FCollisionMask.FTestPriorityOption := ctpoNever;
      1: FProperties.FCollisionMask.FTestPriorityOption := ctpoAlways;
      2: FProperties.FCollisionMask.FTestPriorityOption := ctpoLess;
      3: FProperties.FCollisionMask.FTestPriorityOption := ctpoLequal;
      4: FProperties.FCollisionMask.FTestPriorityOption := ctpoEqual;
      5: FProperties.FCollisionMask.FTestPriorityOption := ctpoGequal;
      6: FProperties.FCollisionMask.FTestPriorityOption := ctpoGreater;
      7: FProperties.FCollisionMask.FTestPriorityOption := ctpoNotEqual;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxCollisionMaskTestClassificationUnitOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestClassificationUnitOption.ItemIndex of
      0: FProperties.FCollisionMask.FTestClassificationUnitOption := ctuoAlways;
      1: FProperties.FCollisionMask.FTestClassificationUnitOption := ctuoNever;
      2: FProperties.FCollisionMask.FTestClassificationUnitOption := ctuoAlwaysWithList;
      3: FProperties.FCollisionMask.FTestClassificationUnitOption := ctuoNeverWithList;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCollisionMaskMaskClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    CollisionMaskForm.SetMask(FProperties.FCollisionMask.FMask);
    CollisionMaskForm.ShowModal;
    if CollisionMaskForm.MaskChanged = True then FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCollisionMaskTestClassificationUnitListClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.FCollisionMask.GetTestClassificationUnitList.Assign(ListBoxCollisionMaskTestClassificationUnitList.Items);
end;

procedure TFormProperties.ComboBoxCollisionMaskTestBaseNameUnitOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxCollisionMaskTestBaseNameUnitOption.ItemIndex of
      0: FProperties.FCollisionMask.FTestBaseNameUnitOption := ctuoAlways;
      1: FProperties.FCollisionMask.FTestBaseNameUnitOption := ctuoNever;
      2: FProperties.FCollisionMask.FTestBaseNameUnitOption := ctuoAlwaysWithList;
      3: FProperties.FCollisionMask.FTestBaseNameUnitOption := ctuoNeverWithList;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCollisionMaskTestBaseNameUnitListClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.FCollisionMask.GetTestBaseNameUnitList.Assign(ListBoxCollisionMaskTestBaseNameUnitList.Items);
end;

procedure TFormProperties.CheckBoxActorPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FEnabled := CheckBoxActorPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxActorPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FStatic := CheckBoxActorPropertyStatic.Checked;
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxActorPropertyRandomMeshNameClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FRandomMeshName := CheckBoxActorPropertyRandomMeshName.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxActorPropertyUseParentTLFToPositionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FUseParentTLFToPosition := CheckBoxActorPropertyUseParentTLFToPosition.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultMeshNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FDefaultMeshName := EditDefaultMeshName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLODActorNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.FLODActorName := EditLODActorName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckListBoxActorPropertyUseableMeshesClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    if FProperties.FActor.CountUseableMeshes = 0 then Exit;
    FProperties.FActor.SetUseableMesh(CheckListBoxActorPropertyUseableMeshes.ItemIndex,
      CheckListBoxActorPropertyUseableMeshes.Checked[CheckListBoxActorPropertyUseableMeshes.ItemIndex]);
  end;
  FChanged := True;
end;

procedure TFormProperties.CheckBoxMaterialPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMaterial.FEnabled := CheckBoxMaterialPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMaterialPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMaterial.FStatic := CheckBoxMaterialPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxMeshMaterialsClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    ListBoxUseableMaterials.Clear;
    ListBoxUseableSummerMaterials.Clear;
    ListBoxUseableAutumnMaterials.Clear;
    ListBoxUseableWinterMaterials.Clear;
    ListBoxUseableSpringMaterials.Clear;
    if (ListBoxMeshMaterials.ItemIndex > -1) and (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
    begin
      LabelDefaultMaterialName.Enabled := True;
      EditDefaultMaterialName.Enabled := True;
      EditDefaultMaterialName.OnChange := nil;
      EditDefaultMaterialName.Text := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FDefaultMaterialName;
      EditDefaultMaterialName.OnChange := EditDefaultMaterialNameChange;
      LabelUseableMaterials.Enabled := True;
      CheckBoxRandomMaterialName.Enabled := True;
      CheckBoxRandomMaterialName.OnClick := nil;
      CheckBoxRandomMaterialName.Checked := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FRandomMaterialName;
      CheckBoxRandomMaterialName.OnClick := CheckBoxRandomMaterialNameClick;
      CheckBoxUseSeasonMaterial.Enabled := True;
      CheckBoxUseSeasonMaterial.OnClick := nil;
      CheckBoxUseSeasonMaterial.Checked := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseSeasonMaterial;
      CheckBoxUseSeasonMaterial.OnClick := CheckBoxUseSeasonMaterialClick;
      ListBoxUseableMaterials.Enabled := True;
      ButtonMaterialUseableMaterialsAdd.Enabled := True;
      ButtonMaterialUseableMaterialsRemove.Enabled := True;
      for I := 0 to FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).GetUseableMaterials.Count - 1 do
        ListBoxUseableMaterials.Items[I] := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).GetUseableMaterials[I];
      ListBoxUseableSummerMaterials.Enabled := True;
      ButtonUseableSummerMaterialsAdd.Enabled := True;
      ButtonUseableSummerMaterialsRemove.Enabled := True;
      for I := 0 to FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSummerMaterials.Count - 1 do
        ListBoxUseableSummerMaterials.Items[I] := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSummerMaterials[I];
      ListBoxUseableAutumnMaterials.Enabled := True;
      ButtonUseableAutumnMaterialsAdd.Enabled := True;
      ButtonUseableAutumnMaterialsRemove.Enabled := True;
      for I := 0 to FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableAutumnMaterials.Count - 1 do
        ListBoxUseableAutumnMaterials.Items[I] := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableAutumnMaterials[I];
      ListBoxUseableWinterMaterials.Enabled := True;
      ButtonUseableWinterMaterialsAdd.Enabled := True;
      ButtonUseableWinterMaterialsRemove.Enabled := True;
      for I := 0 to FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableWinterMaterials.Count - 1 do
        ListBoxUseableWinterMaterials.Items[I] := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableWinterMaterials[I];
      ListBoxUseableSpringMaterials.Enabled := True;
      ButtonUseableSpringMaterialsAdd.Enabled := True;
      ButtonUseableSpringMaterialsRemove.Enabled := True;
      for I := 0 to FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSpringMaterials.Count - 1 do
        ListBoxUseableSpringMaterials.Items[I] := FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSpringMaterials[I];
    end;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FEnabled := CheckBoxStateMachinePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FStatic := CheckBoxStateMachinePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditInitStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FInitStateName := EditInitStateName.Text;
  end;
  FChanged := True;
end;

procedure TFormProperties.EditStateMachineAfterLoadNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FAfterLoadStateName := EditStateMachineAfterLoadName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineInLoadNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FInLoadStateName := EditStateMachineInLoadName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineBeforeSaveNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FBeforeSaveStateName := EditStateMachineBeforeSaveName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineTagChangedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.SetTagChangedStateName(EditStateMachineTagChangedStateName.Text);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxProgressOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxProgressOption.ItemIndex of
      0: FProperties.FStateMachine.FProgressOption := smpoVisible;
      1: FProperties.FStateMachine.FProgressOption := smpoAlways;
      2: FProperties.FStateMachine.FProgressOption := smpoActive;
      3: FProperties.FStateMachine.FProgressOption := smpoNever;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxProgressChildOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxProgressChildOption.ItemIndex of
      0: FProperties.FStateMachine.FProgressChildOption := smpcoHigherPriority;
      1: FProperties.FStateMachine.FProgressChildOption := smpcoLowerPriority;
      2: FProperties.FStateMachine.FProgressChildOption := smpcoAnyPriority;
      3: FProperties.FStateMachine.FProgressChildOption := smpcoNever;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FInterval := StrToIntDef(EditStateMachineInterval.Text, 0);
    EditStateMachineInterval.Text := IntToStr(FProperties.FStateMachine.FInterval);
    FChanged := True;
  end;
end;

procedure TFormProperties.ProperitesChange(Sender: TObject);
begin
end;

procedure TFormProperties.CheckBoxMiniMapPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxMiniMapPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.ComboBoxMiniMapOptionChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorAlphaChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorRedChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorGreenChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapColorBlueChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapSizeChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapWidthChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditMiniMapIconLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxInterfaceIconPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditInterfaceIconLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.MemoInterfaceIconHintChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxMovePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FEnabled := CheckBoxMovePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMovePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FStatic := CheckBoxMovePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMoveStepIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FDistanceStepInterval := StrToIntDef(EditMoveStepInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRotatePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FEnabled := CheckBoxRotatePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRotatePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FStatic := CheckBoxRotatePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditTurnStepIntervalChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FTurnStepInterval := StrToIntDef(EditTurnStepInterval.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FEnabled := CheckBoxFrameAnimationPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FStatic := CheckBoxFrameAnimationPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultFrameAnimationNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FDefaultFrameAnimationName := EditDefaultFrameAnimationName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxDefaultFrameAnimationModeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxDefaultFrameAnimationMode.ItemIndex of
      0: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamNone;
      1: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamPlayOnce;
      2: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamLoop;
      3: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamBounceForward;
      4: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamBounceBackward;
      5: FProperties.FFrameAnimation.FDefaultFrameAnimationMode := aamLoopBackward;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxFrameAnimationSynchronizeOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxFrameAnimationSynchronizeOption.ItemIndex of
      0: FProperties.FFrameAnimation.FMode := fasoInherited;
      1: FProperties.FFrameAnimation.FMode := fasoFrame;
      2: FProperties.FFrameAnimation.FMode := fasoAnimation;
      3: FProperties.FFrameAnimation.FMode := fasoNone;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxScalePropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FEnabled := CheckBoxScalePropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxScalePropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FStatic := CheckBoxScalePropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FDefaultScale[0] := StrToFloatDef(EditDefaultScaleX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FDefaultScale[1] := StrToFloatDef(EditDefaultScaleY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FDefaultScale[2] := StrToFloatDef(EditDefaultScaleZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FRandomScale := CheckBoxRandomScale.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMinScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FMinScaleFactor := StrToFloatDef(EditMinScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMaxScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FMaxScaleFactor := StrToFloatDef(EditMaxScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultScaleFactorChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FScale.FDefaultScaleFactor := StrToFloatDef(EditDefaultScaleFactor.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FEnabled := CheckBoxDirectionUpPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FStatic := CheckBoxDirectionUpPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultAngleChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditDeltaAngleChange(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.EditDefaultDirectionXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FDirection[0] := StrToFloatDef(EditDefaultDirectionX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FDirection[1] := StrToFloatDef(EditDefaultDirectionY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FDirection[2] := StrToFloatDef(EditDefaultDirectionZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FUp[0] := StrToFloatDef(EditDefaultUpX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FUp[1] := StrToFloatDef(EditDefaultUpY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultUpZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FUp[2] := StrToFloatDef(EditDefaultUpZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDispersitionPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDispersition.FEnabled := CheckBoxDispersitionPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDispersitionPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDispersition.FStatic := CheckBoxDispersitionPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomDispersitionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDispersition.FRandom := CheckBoxRandomDispersition.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDispersitionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDispersition.FAngle := StrToFloatDef(EditDefaultDispersition.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMaxDispersitionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDispersition.FMaximumAngle := StrToFloatDef(EditMaxDispersition.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxOffsetPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FEnabled := CheckBoxOffsetPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxOffsetPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FStatic := CheckBoxOffsetPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FOffset[0] := StrToFloatDef(EditOffsetX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FOffset[1] := StrToFloatDef(EditOffsetY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditOffsetZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FOffset[2] := StrToFloatDef(EditOffsetZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoOffsetClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoOffset := CheckBoxAutoOffset.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.FEnabled := CheckBoxAutoChildrenPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.FStatic := CheckBoxAutoChildrenPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMeshAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxMeshChildrenMesh.Items.Add(S);
      FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMesh.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMeshRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildrenMesh.ItemIndex <> -1) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMesh.Delete(ListBoxMeshChildrenMesh.ItemIndex);
    ListBoxMeshChildrenMesh.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if (FProperties <> nil) and (ListBoxMesh.ItemIndex > -1) and (ListBoxMesh.ItemIndex < ListBoxMesh.Count) then
  begin
    ListBoxMeshChildren.Clear;
    LabelChildren.Enabled := True;
    ListBoxMeshChildren.Enabled := True;
    ButtonMeshChildrenAdd.Enabled := True;
    ButtonMeshChildrenRemove.Enabled := True;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := '';
    EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := '';
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := '';
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := '';
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := '';
    EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
    LabelChildrenBaseName.Enabled := False;
    EditChildrenBaseName.Enabled := False;
    LabelChildrenRaceName.Enabled := False;
    EditChildrenRaceName.Enabled := False;
    LabelChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMaterialName.Enabled := False;
    LabelChildrenStartStateName.Enabled := False;
    EditChildrenStartStateName.Enabled := False;
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      CheckBoxChildrenRandomMeshName.Checked := False;
      CheckBoxChildrenRandomMaterialName.Checked := False;
      CheckBoxChildrenUseable.Checked := False;
      CheckBoxChildrenRandomMeshName.Enabled := False;
      CheckBoxChildrenRandomMaterialName.Enabled := False;
      CheckBoxChildrenUseable.Enabled := False;
    end;
    LabelOption.Enabled := False;
    ComboBoxChildrenOption.ItemIndex := -1;
    ComboBoxChildrenOption.Enabled := False;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Clear;
    LabelChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMaterial.Enabled := False;
    ButtonMeshChildrenMeshAdd.Enabled := False;
    ButtonMeshChildrenMaterialAdd.Enabled := False;
    ButtonMeshChildrenMeshRemove.Enabled := False;
    ButtonMeshChildrenMaterialRemove.Enabled := False;
    for I := 0 to FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).FChildren.Count - 1 do
      ListBoxMeshChildren.Items[I] := IntToStr(I);
  end;
end;

procedure TFormProperties.CheckBoxSelectionPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FEnabled := CheckBoxSelectionPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FStatic := CheckBoxSelectionPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxSelectionOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxSelectionOption.ItemIndex of
      0: FProperties.FSelection.FSelectionOption := stoCircle;
      1: FProperties.FSelection.FSelectionOption := stoTexture;
      2: FProperties.FSelection.FSelectionOption := stoBox;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionSizeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionSize := StrToFloatDef(EditSelectionSize.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionOffsetYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionOffsetY := StrToFloatDef(EditSelectionOffsetY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionAutoScaleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionAutoScale := CheckBoxSelectionAutoScale.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSelectionTerrainCollideClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionTerrainCollide := CheckBoxSelectionTerrainCollide.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionWidthChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionWidth := StrToFloatDef(EditSelectionWidth.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorAlphaChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionColor.Alpha := StrToFloatDef(EditSelectionColorAlpha.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorRedChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionColor.Red := StrToFloatDef(EditSelectionColorRed.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorGreenChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionColor.Green := StrToFloatDef(EditSelectionColorGreen.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSelectionColorBlueChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSelection.FSelectionColor.Blue := StrToFloatDef(EditSelectionColorBlue.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDecal.FEnabled := CheckBoxDecalPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDecal.FStatic := CheckBoxDecalPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomDecalClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDecal.FRandomDecal := CheckBoxRandomDecal.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDecalNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDecal.FDefaultDecalName := EditDefaultDecalName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxDecalLibraryNamesClick(Sender: TObject);
begin
  if FProperties <> nil then
    FProperties.FDecal.FDecalLibraryNames.Assign(ListBoxDecalLibraryNames.Items);
end;

procedure TFormProperties.EditSightNightDistanceChange(Sender: TObject);
begin
end;

procedure TFormProperties.CheckBoxCmdsPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FEnabled := CheckBoxCmdsPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdsPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FStatic := CheckBoxCmdsPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultCmdChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.DefaultCmdIndex := StrToInt(EditDefaultCmd.Text);
    FChanged := True;
  end;
end;

procedure TFormProperties.ListBoxCmdClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmd.ItemIndex > -1) and (ListBoxCmd.ItemIndex < ListBoxCmd.Count) then
    ShowCommand;
end;

procedure TFormProperties.EditCmdNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmd.ItemIndex <> -1) then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FName := EditCmdName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FID := StrToIntDef(EditCmdID.Text, 0);
    EditCmdID.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FID);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditButtonNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FButtonName := EditButtonName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonCmdAddClick(Sender: TObject);
var
  I: Integer;
S: AnsiString;
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.Add;
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FProperties.FCmds.FCmds.GetItems(FProperties.FCmds.FCmds.Count - 1).FName := S;
      ListBoxCmd.Clear;
      for I := 0 to FProperties.FCmds.FCmds.Count - 1 do
        ListBoxCmd.Items.Add(FProperties.FCmds.FCmds.GetItems(I).FName);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonCmdRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.Delete(ListBoxCmd.ItemIndex);
    ListBoxCmd.Clear;
    for I := 0 to FProperties.FCmds.FCmds.Count - 1 do
      ListBoxCmd.Items.Add(FProperties.FCmds.FCmds.GetItems(I).FName);
    ClearCommand;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdEnableClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FEnable := CheckBoxCmdEnable.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdVisibleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FVisible := CheckBoxCmdVisible.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetFriendUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetFriendUnit := CheckBoxCmdNeedTargetFriendUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetEnemyUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetEnemyUnit := CheckBoxCmdNeedTargetEnemyUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainUnitClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterUnitClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyUnitClick(Sender: TObject);
begin
  if FProperties <> nil then FChanged := True;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetTerrain := CheckBoxCmdNeedTargetTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetWaterClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetWater := CheckBoxCmdNeedTargetWater.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetSkyClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetSky := CheckBoxCmdNeedTargetSky.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdHasChildrenClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHasChildren := CheckBoxCmdHasChildren.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdParentIndexChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmd.ItemIndex <> -1) then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FParentIndex := StrToIntDef(EditCmdParentIndex.Text, 0);
    EditCmdParentIndex.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FParentIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdPriorityChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxCmd.ItemIndex <> -1) then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FPriority := StrToIntDef(EditCmdPriority.Text, 0);
    EditCmdPriority.Text := IntToStr(FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FPriority);
    FChanged := True;
  end;
end;

procedure TFormProperties.MemoCmdHintChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHint := MemoCmdHint.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.MemoCmdDescriptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FDescription := MemoCmdDescription.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdHotKeyChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FHotKey := EditCmdHotKey.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCmdStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FStateName := EditCmdStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxChildrenRandomMeshNameClick(Sender: TObject);
begin
  if FProperties = nil then Exit;
  if (ListBoxMeshChildren.ItemIndex = -1) then
  begin
    CheckBoxChildrenRandomMeshName.Checked := False;
    Exit;
  end;
  FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRandomMeshName :=
    CheckBoxChildrenRandomMeshName.Checked;
  FChanged := True;
end;

procedure TFormProperties.ButtonMeshChildrenAddClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Add;
    ListBoxMeshChildren.Items.Add(IntToStr(FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).FChildren.Count - 1));
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenRemoveClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FChanged := True;
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Delete(ListBoxMeshChildren.ItemIndex);
    ListBoxMeshChildren.DeleteSelected;
    ListBoxMeshChildren.Clear;
    for I := 0 to FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).FChildren.Count - 1 do
      ListBoxMeshChildren.Items[I] := IntToStr(I);
    if ListBoxMeshChildren.ItemIndex = -1 then
    begin
      EditChildrenBaseName.OnChange := nil;
      EditChildrenBaseName.Text := '';
      EditChildrenBaseName.OnChange := EditChildrenBaseName.OnChange;
      EditChildrenRaceName.OnChange := nil;
      EditChildrenRaceName.Text := '';
      EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
      EditChildrenDefaultMeshName.OnChange := nil;
      EditChildrenDefaultMeshName.Text := '';
      EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
      EditChildrenDefaultMaterialName.OnChange := nil;
      EditChildrenDefaultMaterialName.Text := '';
      EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
      EditChildrenStartStateName.OnChange := nil;
      EditChildrenStartStateName.Text := '';
      EditChildrenStartStateName.OnChange := EditChildrenStartStateName.OnChange;
      LabelChildrenBaseName.Enabled := False;
      LabelChildrenRaceName.Enabled := False;
      EditChildrenBaseName.Enabled := False;
      EditChildrenRaceName.Enabled := False;
      LabelChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMeshName.Enabled := False;
      EditChildrenDefaultMaterialName.Enabled := False;
      LabelChildrenStartStateName.Enabled := False;
      EditChildrenStartStateName.Enabled := False;
      CheckBoxChildrenRandomMeshName.Checked := False;
      CheckBoxChildrenRandomMeshName.Enabled := False;
      CheckBoxChildrenRandomMaterialName.Checked := False;
      CheckBoxChildrenRandomMaterialName.Enabled := False;
      CheckBoxChildrenUseable.Checked := False;
      CheckBoxChildrenUseable.Enabled := False;
      LabelOption.Enabled := False;
      ComboBoxChildrenOption.ItemIndex := -1;
      ComboBoxChildrenOption.Enabled := False;
      ListBoxMeshChildrenMesh.Clear;
      ListBoxMeshChildrenMaterial.Clear;
      LabelChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMesh.Enabled := False;
      ListBoxMeshChildrenMaterial.Enabled := False;
      ButtonMeshChildrenMeshAdd.Enabled := False;
      ButtonMeshChildrenMaterialAdd.Enabled := False;
      ButtonMeshChildrenMeshRemove.Enabled := False;
      ButtonMeshChildrenMaterialRemove.Enabled := False;
    end;
  end;
end;

procedure TFormProperties.ListBoxMeshChildrenClick(Sender: TObject);
var
  I: Integer;
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    LabelChildrenBaseName.Enabled := True;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FBaseName;
    EditChildrenBaseName.OnChange := EditChildrenBaseNameChange;
    EditChildrenBaseName.Enabled := True;
    LabelChildrenRaceName.Enabled := True;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRaceName;
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenRaceName.Enabled := True;
    LabelChildrenDefaultMeshName.Enabled := True;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FDefaultMeshName;
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMeshName.Enabled := True;
    LabelChildrenDefaultMaterialName.Enabled := True;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FDefaultMaterialName;
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenDefaultMaterialName.Enabled := True;
    LabelChildrenStartStateName.Enabled := True;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FStartStateName;
    EditChildrenStartStateName.OnChange := EditChildrenStartStateNameChange;
    EditChildrenStartStateName.Enabled := True;
    CheckBoxChildrenRandomMeshName.Enabled := True;
    CheckBoxChildrenRandomMeshName.OnClick := nil;
    CheckBoxChildrenRandomMeshName.Checked := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRandomMeshName;
    CheckBoxChildrenRandomMeshName.OnClick := CheckBoxChildrenRandomMeshNameClick;
    CheckBoxChildrenRandomMaterialName.Enabled := True;
    CheckBoxChildrenRandomMaterialName.OnClick := nil;
    CheckBoxChildrenRandomMaterialName.Checked := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRandomMaterialName;
    CheckBoxChildrenRandomMaterialName.OnClick := CheckBoxChildrenRandomMaterialNameClick;
    CheckBoxChildrenUseable.Enabled := True;
    CheckBoxChildrenUseable.OnClick := nil;
    CheckBoxChildrenUseable.Checked := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FUseable;
    CheckBoxChildrenUseable.OnClick := CheckBoxChildrenUseableClick;
    LabelOption.Enabled := True;
    ComboBoxChildrenOption.Enabled := True;
    ComboBoxChildrenOption.OnChange := nil;
    case FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FOption of
      achildRequered: ComboBoxChildrenOption.ItemIndex := 0;
      achildAdditional: ComboBoxChildrenOption.ItemIndex := 1;
      achildDisabled: ComboBoxChildrenOption.ItemIndex := 2;
    end;
    ComboBoxChildrenOption.OnChange := ComboBoxChildrenOptionChange;
    LabelChildrenMesh.Enabled := True;
    ListBoxMeshChildrenMesh.Enabled := True;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Enabled := True;
    ListBoxMeshChildrenMaterial.Clear;
    ButtonMeshChildrenMeshAdd.Enabled := True;
    ButtonMeshChildrenMaterialAdd.Enabled := True;
    ButtonMeshChildrenMeshRemove.Enabled := True;
    ButtonMeshChildrenMaterialRemove.Enabled := True;
    for I := 0 to FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMesh.Count - 1 do
      ListBoxMeshChildrenMesh.Items[I] := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMesh[I];
    for I := 0 to FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMaterials.Count - 1 do
      ListBoxMeshChildrenMaterial.Items[I] := FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMaterials[I];
  end;
end;

procedure TFormProperties.EditChildrenBaseNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and
     (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FBaseName := EditChildrenBaseName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenDefaultMeshNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and
     (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FDefaultMeshName := EditChildrenDefaultMeshName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenStartStateNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and
     (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FStartStateName := EditChildrenStartStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxChildrenUseableClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex = -1) then
  begin
    CheckBoxChildrenRandomMeshName.Checked := False;
    CheckBoxChildrenRandomMaterialName.Checked := False;
    Exit;
  end;
  FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FUseable :=
    CheckBoxChildrenUseable.Checked;
  FChanged := True;
end;

procedure TFormProperties.ComboBoxChildrenOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    case ComboBoxChildrenOption.ItemIndex of
      0: FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FOption := achildRequered;
      1: FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FOption := achildAdditional;
      2: FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FOption := achildDisabled;
    end;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableMaterials.Items.Add(S);
      FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).GetUseableMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.EditDefaultMaterialNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshMaterials.ItemIndex > -1) and
     (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FDefaultMaterialName := EditDefaultMaterialName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomMaterialNameClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshMaterials.ItemIndex > -1) and
     (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FRandomMaterialName := CheckBoxRandomMaterialName.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonMaterialUseableMaterialsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxUseableMaterials.ItemIndex <> -1) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).GetUseableMaterials.Delete(ListBoxUseableMaterials.ItemIndex);
    ListBoxUseableMaterials.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStateMachineLoadFromFileChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FStateMachine.FFileScript := EditStateMachineLoadFromFile.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxStateMachinePropertyActiveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FActive := CheckBoxStateMachinePropertyActive.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ObjectItemPropertyOpenFileClick(Sender: TObject);
var
  Path: AnsiString;
begin
  if (FProperties <> nil) and OpenDialogProperty.Execute then
  begin
    FFileName := OpenDialogProperty.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FProperties.LoadFromFile(FFileName);
    SetClassProperties(FProperties);
  end;
end;

procedure TFormProperties.ObjectItemPropertySaveAsClick(Sender: TObject);
begin
  if FProperties <> nil then SaveAs;
end;

procedure TFormProperties.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FProperties <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

procedure TFormProperties.EditMainPropertyBaseNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FBaseName := EditMainPropertyBaseName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMainPropertyPlayerNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FPlayerName := EditMainPropertyPlayerName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyPlayableObjectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FPlayableObject := CheckBoxMainPropertyPlayableObject.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxMainPropertyTargetObjectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMain.FTargetObject := CheckBoxMainPropertyTargetObject.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStringPropertyCategorieNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FString.FCategorieName := EditStringPropertyCategorieName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditStringPropertyStringTagChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FString.FStringTag := StrToIntDef(EditStringPropertyStringTag.Text, FProperties.FString.FStringTag);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRandomPitchAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FRandomPitch := CheckBoxRandomPitchAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultPitchAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FPitch := StrToFloatDef(EditDirectionUpPropertyDefaultPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDefaultDirectionPropertyDeltaPitchAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FPitchStep := StrToFloatDef(EditDefaultDirectionPropertyDeltaPitchAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomRollAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FRandomTurn := CheckBoxDirectionUpPropertyRandomRollAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultRollAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FTurn := StrToFloatDef(EditDirectionUpPropertyDefaultRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaRollAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FTurnStep := StrToFloatDef(EditDirectionUpPropertyDeltaRollAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDirectionUpPropertyRandomTurnAngleClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FRandomRoll := CheckBoxDirectionUpPropertyRandomTurnAngle.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDefaultTurnAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FRoll := StrToFloatDef(EditDirectionUpPropertyDefaultTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditDirectionUpPropertyDeltaTurnAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDirectionUp.FRollStep := StrToFloatDef(EditDirectionUpPropertyDeltaTurnAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoPlateauTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoPlateauTerrain := CheckBoxAutoPlateauTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenRaceNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and
     (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRaceName := EditChildrenRaceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetUnit := CheckBoxCmdNeedTargetUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetPlayableUnitClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetPlayableUnit := CheckBoxCmdNeedTargetPlayableUnit.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditMoveStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FDistanceStep := StrToFloatDef(EditMoveStep.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditTurnStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FTurnStep := StrToFloatDef(EditTurnStep.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditPropertyDesignInitStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FStateMachine.FDesignInitStateName := EditPropertyDesignInitStateName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditAutoPlateauTerrainRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoPlateauTerrainRadius := StrToFloatDef(EditAutoPlateauTerrainRadius.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonAutoChildrenPropertyAddMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.Add;
    ListBoxMesh.Clear;
    for I := 0 to FProperties.FAutoChildren.Count - 1 do
      ListBoxMesh.Items.Add(IntToStr(I));
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonAutoChildrenPropertyRemoveMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.Delete(ListBoxMesh.ItemIndex);
    ListBoxMesh.Clear;
    for I := 0 to FProperties.FAutoChildren.Count - 1 do ListBoxMesh.Items.Add(IntToStr(I));
    FChanged := True;
    ListBoxMeshChildren.Clear;
    EditChildrenBaseName.OnChange := nil;
    EditChildrenBaseName.Text := '';
    EditChildrenBaseName.OnChange := EditChildrenBaseName.OnChange;
    EditChildrenRaceName.OnChange := nil;
    EditChildrenRaceName.Text := '';
    EditChildrenRaceName.OnChange := EditChildrenRaceNameChange;
    EditChildrenDefaultMeshName.OnChange := nil;
    EditChildrenDefaultMeshName.Text := '';
    EditChildrenDefaultMeshName.OnChange := EditChildrenDefaultMeshNameChange;
    EditChildrenDefaultMaterialName.OnChange := nil;
    EditChildrenDefaultMaterialName.Text := '';
    EditChildrenDefaultMaterialName.OnChange := EditChildrenDefaultMaterialNameChange;
    EditChildrenStartStateName.OnChange := nil;
    EditChildrenStartStateName.Text := '';
    EditChildrenStartStateName.OnChange := EditChildrenStartStateName.OnChange;
    LabelChildrenBaseName.Enabled := False;
    LabelChildrenRaceName.Enabled := False;
    EditChildrenBaseName.Enabled := False;
    EditChildrenRaceName.Enabled := False;
    LabelChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMeshName.Enabled := False;
    EditChildrenDefaultMaterialName.Enabled := False;
    LabelChildrenStartStateName.Enabled := False;
    EditChildrenStartStateName.Enabled := False;
    CheckBoxChildrenRandomMeshName.Checked := False;
    CheckBoxChildrenRandomMeshName.Enabled := False;
    CheckBoxChildrenRandomMaterialName.Checked := False;
    CheckBoxChildrenRandomMaterialName.Enabled := False;
    CheckBoxChildrenUseable.Checked := False;
    CheckBoxChildrenUseable.Enabled := False;
    LabelOption.Enabled := False;
    ComboBoxChildrenOption.ItemIndex := -1;
    ComboBoxChildrenOption.Enabled := False;
    ListBoxMeshChildrenMesh.Clear;
    ListBoxMeshChildrenMaterial.Clear;
    LabelChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMesh.Enabled := False;
    ListBoxMeshChildrenMaterial.Enabled := False;
    ButtonMeshChildrenMeshAdd.Enabled := False;
    ButtonMeshChildrenMaterialAdd.Enabled := False;
    ButtonMeshChildrenMeshRemove.Enabled := False;
    ButtonMeshChildrenMaterialRemove.Enabled := False;
  end;
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsAddClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FMaterial.MeshMaterialsAdd;
    FChanged := True;
    ListBoxMeshMaterials.Clear;
    for I := 0 to FProperties.FMaterial.MeshMaterialsCount - 1 do
      ListBoxMeshMaterials.Items.Add(IntToStr(I));
  end;
end;

procedure TFormProperties.ButtonMaterialPropertyMeshMaterialsRemoveClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMaterial.MeshMaterialsRemove(ListBoxMeshMaterials.ItemIndex);
    SetClassProperties(FProperties);
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonActorPropertyAddMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.SetUseableMesh(FProperties.FActor.CountUseableMeshes, False);
    FChanged := True;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.FActor.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.FActor.GetUseableMesh(I);
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
  end;
end;

procedure TFormProperties.ButtonActorPropertyRemoveMeshClick(Sender: TObject);
var
  I: Integer;
begin
  if FProperties <> nil then
  begin
    FProperties.FActor.RemoveUseableMesh(CheckListBoxActorPropertyUseableMeshes.ItemIndex);
    FChanged := True;
    CheckListBoxActorPropertyUseableMeshes.Clear;
    CheckListBoxActorPropertyUseableMeshes.OnClick := nil;
    for I := 0 to FProperties.FActor.CountUseableMeshes - 1 do
    begin
      CheckListBoxActorPropertyUseableMeshes.Items.Add(IntToStr(I));
      CheckListBoxActorPropertyUseableMeshes.Checked[I] := FProperties.FActor.GetUseableMesh(I);
    end;
    CheckListBoxActorPropertyUseableMeshes.OnClick := CheckListBoxActorPropertyUseableMeshesClick;
  end;
end;

procedure TFormProperties.EditCollisionMaskRotateChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.FRotate := StrToIntDef(EditCollisionMaskRotate.Text, 0);
    EditCollisionMaskRotate.Text := IntToStr(FProperties.FCollisionMask.FRotate);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDecalPropertyAutoDestroyDecalClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FDecal.FAutoDestroyDecal := CheckBoxDecalPropertyAutoDestroyDecal.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdsPropertyStateRunClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FStateRun := CheckBoxCmdsPropertyStateRun.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxFrameAnimationSwitchChildrenClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FChildren := CheckBoxFrameAnimationSwitchChildren.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.DisableControls;
begin
  if FProperties <> nil then
  begin
    CheckBoxMainPropertyEnabled.Enabled := False;
    CheckBoxMainPropertyStatic.Enabled := False;
    LabelMainPropertyCustomName.Enabled := False;
    EditMainPropertyCustomName.Enabled := False;
    LabelMainPropertyRaceName.Enabled := False;
    EditMainPropertyRaceName.Enabled := False;
    LabelMainPropertyBaseName.Enabled := False;
    EditMainPropertyBaseName.Enabled := False;
    LabelMainPropertyPriority.Enabled := False;
    EditMainPropertyPriority.Enabled := False;
    LabelMainPropertyPlayerID.Enabled := False;
    EditMainPropertyPlayerID.Enabled := False;
    LabelMainPropertyPlayerName.Enabled := False;
    EditMainPropertyPlayerName.Enabled := False;
    CheckBoxDebugPropertyEnabled.Enabled := False;
    CheckBoxDebugPropertyStatic.Enabled := False;
    CheckBoxDesignPropertyEnabled.Enabled := False;
    CheckBoxDesignPropertyStatic.Enabled := False;
    CheckBoxStringPropertyEnabled.Enabled := False;
    CheckBoxStringPropertyStatic.Enabled := False;
    CheckBoxCollisionMaskPropertyEnabled.Enabled := False;
    CheckBoxCollisionMaskPropertyStatic.Enabled := False;
    CheckBoxActorPropertyEnabled.Enabled := False;
    CheckBoxActorPropertyStatic.Enabled := False;
    CheckBoxMaterialPropertyEnabled.Enabled := False;
    CheckBoxMaterialPropertyStatic.Enabled := False;
    CheckBoxStateMachinePropertyEnabled.Enabled := False;
    CheckBoxStateMachinePropertyStatic.Enabled := False;
    CheckBoxMiniMapPropertyEnabled.Enabled := False;
    CheckBoxMiniMapPropertyStatic.Enabled := False;
    CheckBoxInterfaceIconPropertyEnabled.Enabled := False;
    CheckBoxInterfaceIconPropertyStatic.Enabled := False;
    CheckBoxMovePropertyEnabled.Enabled := False;
    CheckBoxMovePropertyStatic.Enabled := False;
    CheckBoxRotatePropertyEnabled.Enabled := False;
    CheckBoxRotatePropertyStatic.Enabled := False;
    CheckBoxFrameAnimationPropertyEnabled.Enabled := False;
    CheckBoxFrameAnimationPropertyStatic.Enabled := False;
    CheckBoxScalePropertyEnabled.Enabled := False;
    CheckBoxScalePropertyStatic.Enabled := False;
    CheckBoxDirectionUpPropertyEnabled.Enabled := False;
    CheckBoxDirectionUpPropertyStatic.Enabled := False;
    CheckBoxDispersitionPropertyEnabled.Enabled := False;
    CheckBoxDispersitionPropertyStatic.Enabled := False;
    CheckBoxDispersitionPropertyStatic.Enabled := False;
    CheckBoxOffsetPropertyEnabled.Enabled := False;
    CheckBoxOffsetPropertyStatic.Enabled := False;
    CheckBoxAutoChildrenPropertyEnabled.Enabled := False;
    CheckBoxAutoChildrenPropertyStatic.Enabled := False;
    CheckBoxSelectionPropertyEnabled.Enabled := False;
    CheckBoxSelectionPropertyStatic.Enabled := False;
    CheckBoxDecalPropertyEnabled.Enabled := False;
    CheckBoxDecalPropertyStatic.Enabled := False;
    CheckBoxCmdsPropertyEnabled.Enabled := False;
    CheckBoxCmdsPropertyStatic.Enabled := False;
    CheckBoxSoundPropertyEnabled.Enabled := False;
    CheckBoxSoundPropertyStatic.Enabled := False;
    CheckBoxCollisionMeshPropertyEnabled.Enabled := False;
    CheckBoxCollisionMeshPropertyStatic.Enabled := False;
    CheckBoxPFXPropertyEnabled.Enabled := False;
    CheckBoxPFXPropertyStatic.Enabled := False;
  end;
end;

procedure TFormProperties.EnableControls;
begin
  if FProperties <> nil then
  begin
    CheckBoxMainPropertyEnabled.Enabled := True;
    CheckBoxMainPropertyStatic.Enabled := True;
    LabelMainPropertyCustomName.Enabled := True;
    EditMainPropertyCustomName.Enabled := True;
    LabelMainPropertyRaceName.Enabled := True;
    EditMainPropertyRaceName.Enabled := True;
    LabelMainPropertyBaseName.Enabled := True;
    EditMainPropertyBaseName.Enabled := True;
    LabelMainPropertyPriority.Enabled := True;
    EditMainPropertyPriority.Enabled := True;
    LabelMainPropertyPlayerID.Enabled := True;
    EditMainPropertyPlayerID.Enabled := True;
    LabelMainPropertyPlayerName.Enabled := True;
    EditMainPropertyPlayerName.Enabled := True;
    CheckBoxDebugPropertyEnabled.Enabled := True;
    CheckBoxDebugPropertyStatic.Enabled := True;
    CheckBoxDesignPropertyEnabled.Enabled := True;
    CheckBoxDesignPropertyStatic.Enabled := True;
    CheckBoxStringPropertyEnabled.Enabled := True;
    CheckBoxStringPropertyStatic.Enabled := True;
    CheckBoxCollisionMaskPropertyEnabled.Enabled := True;
    CheckBoxCollisionMaskPropertyStatic.Enabled := True;
    CheckBoxActorPropertyEnabled.Enabled := True;
    CheckBoxActorPropertyStatic.Enabled := True;
    CheckBoxMaterialPropertyEnabled.Enabled := True;
    CheckBoxMaterialPropertyStatic.Enabled := True;
    CheckBoxStateMachinePropertyEnabled.Enabled := True;
    CheckBoxStateMachinePropertyStatic.Enabled := True;
    CheckBoxMiniMapPropertyEnabled.Enabled := True;
    CheckBoxMiniMapPropertyStatic.Enabled := True;
    CheckBoxInterfaceIconPropertyEnabled.Enabled := True;
    CheckBoxInterfaceIconPropertyStatic.Enabled := True;
    CheckBoxMovePropertyEnabled.Enabled := True;
    CheckBoxMovePropertyStatic.Enabled := True;
    CheckBoxRotatePropertyEnabled.Enabled := True;
    CheckBoxRotatePropertyStatic.Enabled := True;
    CheckBoxFrameAnimationPropertyEnabled.Enabled := True;
    CheckBoxFrameAnimationPropertyStatic.Enabled := True;
    CheckBoxScalePropertyEnabled.Enabled := True;
    CheckBoxScalePropertyStatic.Enabled := True;
    CheckBoxDirectionUpPropertyEnabled.Enabled := True;
    CheckBoxDirectionUpPropertyStatic.Enabled := True;
    CheckBoxDispersitionPropertyEnabled.Enabled := True;
    CheckBoxDispersitionPropertyStatic.Enabled := True;
    CheckBoxDispersitionPropertyStatic.Enabled := True;
    CheckBoxOffsetPropertyEnabled.Enabled := True;
    CheckBoxOffsetPropertyStatic.Enabled := True;
    CheckBoxAutoChildrenPropertyEnabled.Enabled := True;
    CheckBoxAutoChildrenPropertyStatic.Enabled := True;
    CheckBoxSelectionPropertyEnabled.Enabled := True;
    CheckBoxSelectionPropertyStatic.Enabled := True;
    CheckBoxDecalPropertyEnabled.Enabled := True;
    CheckBoxDecalPropertyStatic.Enabled := True;
    CheckBoxCmdsPropertyEnabled.Enabled := True;
    CheckBoxCmdsPropertyStatic.Enabled := True;
    CheckBoxSoundPropertyEnabled.Enabled := True;
    CheckBoxSoundPropertyStatic.Enabled := True;
    CheckBoxCollisionMeshPropertyEnabled.Enabled := True;
    CheckBoxCollisionMeshPropertyStatic.Enabled := True;
    CheckBoxPFXPropertyEnabled.Enabled := True;
    CheckBoxPFXPropertyStatic.Enabled := True;
  end;
end;

procedure TFormProperties.EditDefaultFrameAnimationCyclesChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FDefaultFrameAnimationCycles := EditDefaultFrameAnimationCycles.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditFrameAnimationCyclesLibNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FFrameAnimationCyclesLibName := EditFrameAnimationCyclesLibName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FRandomOffsetFrameAnimation := TXAnimationControllerSwitchAnimation(ComboBoxRandomOffsetFrameAnimation.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxRandomOffsetFrameAnimationCyclesChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FFrameAnimation.FRandomOffsetFrameAnimationCycles := TXAnimationControllerSwitchAnimation(ComboBoxRandomOffsetFrameAnimationCycles.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditEpsilonDistanceChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FEpsilonDistance := StrToFloatDef(EditEpsilonDistance.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditEpsilonAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FEpsilonAngle := StrToFloatDef(EditEpsilonAngle.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FVirtualUp[0] := StrToFloatDef(EditVirtualUpX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FVirtualUp[1] := StrToFloatDef(EditVirtualUpY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualUpZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FRotate.FVirtualUp[2] := StrToFloatDef(EditVirtualUpZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FVirtualDirection[0] := StrToFloatDef(EditVirtualDirectionX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FVirtualDirection[1] := StrToFloatDef(EditVirtualDirectionY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditVirtualDirectionZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FMove.FVirtualDirection[2] := StrToFloatDef(EditVirtualDirectionZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundLibraryNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FSoundLibraryName := EditSoundLibraryName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSoundPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FEnabled := CheckBoxSoundPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxSoundPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FStatic := CheckBoxSoundPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetArrowLineClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetArrowLine := CheckBoxCmdNeedTargetArrowLine.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCmdNeedTargetStretchLineClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCmds.FCmds.GetItems(ListBoxCmd.ItemIndex).FNeedTargetStretchLine := CheckBoxCmdNeedTargetStretchLine.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxOffsetCollideOptionChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FCollideOption := TXOffsetCollideOption(ComboBoxOffsetCollideOption.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseSeasonMaterialClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshMaterials.ItemIndex > -1) and
     (ListBoxMeshMaterials.ItemIndex < ListBoxMeshMaterials.Count) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseSeasonMaterial := CheckBoxUseSeasonMaterial.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonUseableSummerMaterialsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableSummerMaterials.Items.Add(S);
      FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSummerMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableSummerMaterialsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxUseableSummerMaterials.ItemIndex <> -1) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSummerMaterials.Delete(ListBoxUseableSummerMaterials.ItemIndex);
    ListBoxUseableSummerMaterials.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableAutumnMaterials.Items.Add(S);
      FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableAutumnMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableAutumnMaterialsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxUseableAutumnMaterials.ItemIndex <> -1) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableAutumnMaterials.Delete(ListBoxUseableAutumnMaterials.ItemIndex);
    ListBoxUseableAutumnMaterials.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonUseableWinterMaterialsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableWinterMaterials.Items.Add(S);
      FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableWinterMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableWinterMaterialsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxUseableWinterMaterials.ItemIndex <> -1) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableWinterMaterials.Delete(ListBoxUseableWinterMaterials.ItemIndex);
    ListBoxUseableWinterMaterials.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonUseableSpringMaterialsAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxUseableSpringMaterials.Items.Add(S);
      FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSpringMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonUseableSpringMaterialsRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxUseableSpringMaterials.ItemIndex <> -1) then
  begin
    FProperties.FMaterial.GetMeshMaterial(ListBoxMeshMaterials.ItemIndex).FUseableSpringMaterials.Delete(ListBoxUseableSpringMaterials.ItemIndex);
    ListBoxUseableSpringMaterials.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FEnabled := CheckBoxCollisionMeshPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FStatic := CheckBoxCollisionMeshPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxDetectionClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FDetection := CheckBoxDetection.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxRayCastIntersectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FRayCastIntersect := CheckBoxRayCastIntersect.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditPriorityChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FPriority := StrToIntDef(EditPriority.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingModeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FBoundingMode := TXCollisionBoundingMode(ComboBoxBoundingMode.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingDataChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FBoundingData := TXCollisionBoundingData(ComboBoxBoundingData.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.ComboBoxBoundingSpaceChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FBoundingSpace := TXCollisionBoundingSpace(ComboBoxBoundingSpace.ItemIndex);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Min[0] := StrToFloatDef(EditCustomBoundingAABBMinX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Min[1] := StrToFloatDef(EditCustomBoundingAABBMinY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMinZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Min[2] := StrToFloatDef(EditCustomBoundingAABBMinZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxXChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Max[0] := StrToFloatDef(EditCustomBoundingAABBMaxX.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxYChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Max[1] := StrToFloatDef(EditCustomBoundingAABBMaxY.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingAABBMaxZChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBounds.Max[2] := StrToFloatDef(EditCustomBoundingAABBMaxZ.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditUncollideDeltaRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FUncollideDelta := StrToFloatDef(EditUncollideDeltaRadius.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCustomBoundingSphereChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCustomBoundingSphere := StrToFloatDef(EditCustomBoundingSphere.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCollidedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.SetCollidedStateName(EditCollidedStateName.Text);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditUncollidedStateNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.SetUncollidedStateName(EditUncollidedStateName.Text);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseCustAABBinSPClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FUseCustAABBinSP := CheckBoxUseCustAABBinSP.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshUseCameraCollClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FUseCameraCollision := CheckBoxCollisionMeshUseCameraColl.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditChildrenDefaultMaterialNameChange(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildren.ItemIndex > -1) and
     (ListBoxMeshChildren.ItemIndex < ListBoxMeshChildren.Count) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FDefaultMaterialName := EditChildrenDefaultMaterialName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxChildrenRandomMaterialNameClick(Sender: TObject);
begin
  if FProperties = nil then Exit;
  if (ListBoxMeshChildren.ItemIndex = -1) then
  begin
    CheckBoxChildrenRandomMaterialName.Checked := False;
    Exit;
  end;
  FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FRandomMaterialName :=
    CheckBoxChildrenRandomMaterialName.Checked;
  FChanged := True;
end;

procedure TFormProperties.ButtonMeshChildrenMaterialAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProperties <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      ListBoxMeshChildrenMaterial.Items.Add(S);
      FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMaterials.Add(S);
      FChanged := True;
    end;
  end;
end;

procedure TFormProperties.ButtonMeshChildrenMaterialRemoveClick(Sender: TObject);
begin
  if (FProperties <> nil) and (ListBoxMeshChildrenMaterial.ItemIndex <> -1) then
  begin
    FProperties.FAutoChildren.Get(ListBoxMesh.ItemIndex).Get(ListBoxMeshChildren.ItemIndex).FMaterials.Delete(ListBoxMeshChildrenMaterial.ItemIndex);
    ListBoxMeshChildrenMaterial.DeleteSelected;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundSourceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FSoundSourceName := EditSoundSourceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FSoundRadius := StrToFloatDef(EditSoundRadius.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditSoundVolumeChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FSound.FSoundVolume := StrToFloatDef(EditSoundVolume.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FEnabled := CheckBoxPFXPropertyEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyStaticClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FStatic := CheckBoxPFXPropertyStatic.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibSourceIDChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FLibSourceID := StrToIntDef(EditLibSourceID.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibSourceNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FLibSourceName := EditLibSourceName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditLibManagerNameChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FLibManagerName := EditLibManagerName.Text;
    FChanged := True;
  end;
end;

procedure TFormProperties.ButtonEditFrameAnimationCyclesListClick(Sender: TObject);
begin
  if (FProperties <> nil) and (FAnimationsLibrary <> nil) then
  begin
    FormAnimationCycles.SetCycles(FAnimationsLibrary.GetAnimationCyclesListName(
      FProperties.FFrameAnimation.FFrameAnimationCyclesLibName));
    if FormAnimationCycles.Cycles <> nil then
    begin
      FormAnimationCycles.ShowModal;
      Exit;
    end;
  end;
  ShowMessage('Unknown animations library name or no library reference');
end;

procedure TFormProperties.CheckBoxAutoNormalizeTerrainClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoNormalizeTerrain := CheckBoxAutoNormalizeTerrain.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoDirectToCenterClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoDirectToCenter := CheckBoxAutoDirectToCenter.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoExtClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FOffset.FAutoExt := CheckBoxAutoExt.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCIEnabledClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIEnabled := CheckBoxCIEnabled.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCIMovableClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIMovable := CheckBoxCIMovable.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMassChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIMass := StrToFloatDef(EditCIMass.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIIntersectRadiusChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIIntersectRadius := StrToFloatDef(EditCIIntersectRadius.Text, 0.08);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMaxDistKoefChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIMaxDistKoef := StrToFloatDef(EditCIMaxDistKoef.Text, 1.5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIDeltaStepChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIDeltaStep := StrToFloatDef(EditCIDeltaStep.Text, 0.01);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIRotationSpeedChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIRotationSpeed := StrToFloatDef(EditCIRotationSpeed.Text, 5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIStuckAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIStuckAngle := StrToFloatDef(EditCIStuckAngle.Text, 0.5);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIEpsilonAngle := StrToFloatDef(EditCIEpsilonAngle.Text, 4);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonShiftChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIEpsilonShift := StrToFloatDef(EditCIEpsilonShift.Text, 0.01);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIEpsilonMoveChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIEpsilonMove := StrToFloatDef(EditCIEpsilonMove.Text, 0.02);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIDistExtPointEpsilonChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIDistExtPointEpsilon := StrToFloatDef(EditCIDistExtPointEpsilon.Text, 0.003);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIMaxCollideCounterChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIMaxCollideCounter := StrToIntDef(EditCIMaxCollideCounter.Text, 4);
    FChanged := True;
  end;
end;

procedure TFormProperties.EditCIAvoidPointMaxAngleChange(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FCIAvoidPointMaxAngle := StrToFloatDef(EditCIAvoidPointMaxAngle.Text, 45);
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMeshUseNoSPCullClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FUseNoSPCull := CheckBoxCollisionMeshUseNoSPCull.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxAutoChildrenPropertyCustomClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FAutoChildren.FCustom := CheckBoxAutoChildrenPropertyCustom.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyBehavioursStoredClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FBehavioursStored := CheckBoxPFXPropertyBehavioursStored.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxPFXPropertyEffectsStoredClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FPFX.FEffectsStored := CheckBoxPFXPropertyEffectsStored.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxUseCustTransformedClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMesh.FUseCustTransformed := CheckBoxUseCustTransformed.Checked;
    FChanged := True;
  end;
end;

procedure TFormProperties.CheckBoxCollisionMaskReflectClick(Sender: TObject);
begin
  if FProperties <> nil then
  begin
    FProperties.FCollisionMask.SetReflect(CheckBoxCollisionMaskReflect.Checked);
    FChanged := True;
  end;
end;

initialization
finalization
  ReleaseFormProperties;
end.
