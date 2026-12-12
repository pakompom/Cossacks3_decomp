unit frmPFXSourceEditor;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, Dialogs, XParticleFX,
  OSWAnimatedSprite, OSWScene, XGameObject;

type
  TFormPFXSourceEditor = class(TForm) // @size $AD4
  published
    ListBoxPFXSourceLibrary: TListBox; // @offset $2F8
    ButtonAddPFXLibSource: TButton; // @offset $2FC
    ButtonRemovePFXLibSource: TButton; // @offset $300
    ButtonOpen: TButton; // @offset $304
    ButtonSaveAs: TButton; // @offset $308
    GroupBoxSourcePFXEffect: TGroupBox; // @offset $30C
    EditLibSourceName: TEdit; // @offset $310
    LabelSrcInitialVelocity: TLabel; // @offset $314
    EditSrcInitialVelocity: TEdit; // @offset $318
    ButtonSrcInitialVelocity: TButton; // @offset $31C
    LabelSrcVelocityDispersion: TLabel; // @offset $320
    EditSrcVelocityDispersion: TEdit; // @offset $324
    LabelSrcInitialPosition: TLabel; // @offset $328
    EditSrcInitialPosition: TEdit; // @offset $32C
    ButtonSrcInitialPosition: TButton; // @offset $330
    LabelSrcPositionDispersion: TLabel; // @offset $334
    EditSrcPositionDispersion: TEdit; // @offset $338
    LabelSrcPositionDispersionRange: TLabel; // @offset $33C
    EditSrcPositionDispersionRange: TEdit; // @offset $340
    ButtonSrcPositionDispersionRange: TButton; // @offset $344
    LabelSrcParticleInterval: TLabel; // @offset $348
    EditSrcParticleInterval: TEdit; // @offset $34C
    LabelSrcVelocityMode: TLabel; // @offset $350
    ComboBoxSrcVelocityMode: TComboBox; // @offset $354
    LabelSrcDispersionMode: TLabel; // @offset $358
    ComboBoxSrcDispersionMode: TComboBox; // @offset $35C
    LabelSrcRotationDispersion: TLabel; // @offset $360
    EditSrcRotationDispersion: TEdit; // @offset $364
    CheckBoxSrcEnabled: TCheckBox; // @offset $368
    CheckBoxSrcDisabledIfOwnerInvisible: TCheckBox; // @offset $36C
    LabelSrcEffectScale: TLabel; // @offset $370
    EditSrcEffectScale: TEdit; // @offset $374
    OpenDialog: TOpenDialog; // @offset $378
    SaveDialog: TSaveDialog; // @offset $37C
    LabelSrcLifeTime: TLabel; // @offset $380
    EditSrcLifeTime: TEdit; // @offset $384
    LabelSrcProgressMode: TLabel; // @offset $388
    ComboBoxSrcProgressMode: TComboBox; // @offset $38C
    LabelSrcExpNumbParticles: TLabel; // @offset $390
    EditSrcExpNumbParticles: TEdit; // @offset $394
    LabelSrcMinExpInitSpeed: TLabel; // @offset $398
    EditSrcMinExpInitSpeed: TEdit; // @offset $39C
    LabelSrcMaxExpInitSpeed: TLabel; // @offset $3A0
    EditSrcMaxExpInitSpeed: TEdit; // @offset $3A4
    LabelSrcSleepTime: TLabel; // @offset $3A8
    EditSrcSleepTime: TEdit; // @offset $3AC
    ListBoxEffects: TListBox; // @offset $3B0
    ButtonCreateEffect: TButton; // @offset $3B4
    ButtonDeleteEffect: TButton; // @offset $3B8
    ButtonAssignToEffect: TButton; // @offset $3BC
    LabelSourceLibrary: TLabel; // @offset $3C0
    LabelEffects: TLabel; // @offset $3C4
    ButtonAssignToSource: TButton; // @offset $3C8
    ButtonSingleParser: TButton; // @offset $3CC
    ButtonFullParser: TButton; // @offset $3D0
    PanelTop: TPanel; // @offset $3D4
    LabelLibManager: TLabel; // @offset $3D8
    ComboBoxLibManager: TComboBox; // @offset $3DC
    ButtonLibManager: TButton; // @offset $3E0
    GroupBoxBThorFX: TGroupBox; // @offset $3E4
    LabelLibSourceID: TLabel; // @offset $3E8
    EditLibSourceID: TEdit; // @offset $3EC
    LabelLibSourceName: TLabel; // @offset $3F0
    PanelLeft: TPanel; // @offset $3F4
    LabelBThorFXTarget: TLabel; // @offset $3F8
    EditBThorFXTarget: TEdit; // @offset $3FC
    ButtonBThorFXTarget: TButton; // @offset $400
    LabelBThorFXOffset: TLabel; // @offset $404
    EditBThorFXOffset: TEdit; // @offset $408
    ButtonBThorFXOffset: TButton; // @offset $40C
    LabelBThorFXGlowSize: TLabel; // @offset $410
    EditBThorFXGlowSize: TEdit; // @offset $414
    LabelBThorFXVibrate: TLabel; // @offset $418
    EditBThorFXVibrate: TEdit; // @offset $41C
    LabelBThorFXInnerColor: TLabel; // @offset $420
    EditBThorFXInnerColor: TEdit; // @offset $424
    ButtonBThorFXInnerColor: TButton; // @offset $428
    LabelBThorFXOuterColor: TLabel; // @offset $42C
    EditBThorFXOuterColor: TEdit; // @offset $430
    ButtonBThorFXOuterColor: TButton; // @offset $434
    LabelBThorFXCoreColor: TLabel; // @offset $438
    EditBThorFXCoreColor: TEdit; // @offset $43C
    ButtonBThorFXCoreColor: TButton; // @offset $440
    CheckBoxBThorFXCore: TCheckBox; // @offset $444
    CheckBoxBThorFXGlow: TCheckBox; // @offset $448
    LabelBThorFXWildness: TLabel; // @offset $44C
    EditBThorFXWildness: TEdit; // @offset $450
    CheckBoxBThorFXZWrite: TCheckBox; // @offset $454
    CheckBoxBThorFXZTest: TCheckBox; // @offset $458
    LabelBThorFXOnCalcPointState: TLabel; // @offset $45C
    EditBThorFXOnCalcPointState: TEdit; // @offset $460
    LabelBThorFXCoreBlendingMode: TLabel; // @offset $464
    ComboBoxBThorFXCoreBlendingMode: TComboBox; // @offset $468
    LabelBThorFXGlowBlendingMode: TLabel; // @offset $46C
    ComboBoxBThorFXGlowBlendingMode: TComboBox; // @offset $470
    LabelSrcPositionMode: TLabel; // @offset $474
    ComboBoxSrcPositionMode: TComboBox; // @offset $478
    GroupBoxBFountainFX: TGroupBox; // @offset $47C
    CheckBoxBFountainFXActived: TCheckBox; // @offset $480
    LabelBFountainFXMaxParticles: TLabel; // @offset $484
    EditBFountainFXMaxParticles: TEdit; // @offset $488
    LabelBFountainFXAddPerTime: TLabel; // @offset $48C
    EditBFountainFXAddPerTime: TEdit; // @offset $490
    LabelBFountainFXDelPerTime: TLabel; // @offset $494
    EditBFountainFXDelPerTime: TEdit; // @offset $498
    LabelBFountainFXVelocityMax: TLabel; // @offset $49C
    EditBFountainFXVelocityMax: TEdit; // @offset $4A0
    LabelBFountainFXVelocityMin: TLabel; // @offset $4A4
    EditBFountainFXVelocityMin: TEdit; // @offset $4A8
    LabelBFountainFXAngleStartMax: TLabel; // @offset $4AC
    EditBFountainFXAngleStartMax: TEdit; // @offset $4B0
    LabelBFountainFXAngleStartMin: TLabel; // @offset $4B4
    EditBFountainFXAngleStartMin: TEdit; // @offset $4B8
    LabelBFountainFXFloor: TLabel; // @offset $4BC
    EditBFountainFXFloor: TEdit; // @offset $4C0
    LabelBFountainFXPositionDispersion: TLabel; // @offset $4C4
    EditBFountainFXPositionDispersion: TEdit; // @offset $4C8
    LabelBFountainFXPositionDispersionRange: TLabel; // @offset $4CC
    EditBFountainFXPositionDispersionRange: TEdit; // @offset $4D0
    LabelBFountainFXOffset: TLabel; // @offset $4D4
    EditBFountainFXOffset: TEdit; // @offset $4D8
    LabelBFountainFXScaleFactor: TLabel; // @offset $4DC
    EditBFountainFXScaleFactor: TEdit; // @offset $4E0
    LabelBFountainFXFountainSizeMin: TLabel; // @offset $4E4
    EditBFountainFXFountainSizeMin: TEdit; // @offset $4E8
    LabelBFountainFXFountainSizeMax: TLabel; // @offset $4EC
    EditBFountainFXFountainSizeMax: TEdit; // @offset $4F0
    LabelBFountainFXParticlesSizeMax: TLabel; // @offset $4F4
    EditBFountainFXParticlesSizeMax: TEdit; // @offset $4F8
    LabelBFountainFXParticlesSizeMin: TLabel; // @offset $4FC
    EditBFountainFXParticlesSizeMin: TEdit; // @offset $500
    LabelBFountainFXBoundingFactorMax: TLabel; // @offset $504
    EditBFountainFXBoundingFactorMax: TEdit; // @offset $508
    LabelBFountainFXBoundingFactorMin: TLabel; // @offset $50C
    EditBFountainFXBoundingFactorMin: TEdit; // @offset $510
    LabelBFountainFXParticleMassMin: TLabel; // @offset $514
    EditBFountainFXParticleMassMin: TEdit; // @offset $518
    LabelBFountainFXParticleMassMax: TLabel; // @offset $51C
    EditBFountainFXParticleMassMax: TEdit; // @offset $520
    LabelBFountainFXTimesFactorMin: TLabel; // @offset $524
    EditBFountainFXTimesFactorMin: TEdit; // @offset $528
    LabelBFountainFXTimesFactorMax: TLabel; // @offset $52C
    EditBFountainFXTimesFactorMax: TEdit; // @offset $530
    LabelBFountainFXLifeFactorMin: TLabel; // @offset $534
    EditBFountainFXLifeFactorMin: TEdit; // @offset $538
    LabelBFountainFXLifeFactorMax: TLabel; // @offset $53C
    EditBFountainFXLifeFactorMax: TEdit; // @offset $540
    CheckBoxBFountainFXBounding: TCheckBox; // @offset $544
    LabelBFountainFXColorStart: TLabel; // @offset $548
    EditBFountainFXColorStart: TEdit; // @offset $54C
    LabelBFountainFXColorEnd: TLabel; // @offset $550
    EditBFountainFXColorEnd: TEdit; // @offset $554
    CheckBoxBFountainFXZWrite: TCheckBox; // @offset $558
    CheckBoxBFountainFXZTest: TCheckBox; // @offset $55C
    LabelBFountainFXBlendingMode: TLabel; // @offset $560
    ComboBoxBFountainFXBlendingMode: TComboBox; // @offset $564
    LabelBFountainFXSpritesPerTexture: TLabel; // @offset $568
    ComboBoxBFountainFXSpritesPerTexture: TComboBox; // @offset $56C
    LabelBFountainFXLibMaterialName: TLabel; // @offset $570
    EditBFountainFXLibMaterialName: TEdit; // @offset $574
    LabelBFountainFXGravity: TLabel; // @offset $578
    EditBFountainFXGravity: TEdit; // @offset $57C
    LabelBFountainFXStartScale: TLabel; // @offset $580
    EditBFountainFXStartScale: TEdit; // @offset $584
    LabelBFountainFXStopScale: TLabel; // @offset $588
    EditBFountainFXStopScale: TEdit; // @offset $58C
    LabelBFountainFXPowerScale: TLabel; // @offset $590
    EditBFountainFXPowerScale: TEdit; // @offset $594
    LabelBFountainFXPowerColor: TLabel; // @offset $598
    EditBFountainFXPowerColor: TEdit; // @offset $59C
    ButtonBFountainFXPositionDispersionRange: TButton; // @offset $5A0
    ButtonBFountainFXOffset: TButton; // @offset $5A4
    ButtonBFountainFXScaleFactor: TButton; // @offset $5A8
    ButtonBFountainFXColorStart: TButton; // @offset $5AC
    ButtonBFountainFXColorEnd: TButton; // @offset $5B0
    GroupBoxBTrailFX: TGroupBox; // @offset $5B4
    LabelBTrailFXVertLimit: TLabel; // @offset $5B8
    EditBTrailFXVertLimit: TEdit; // @offset $5BC
    LabelBTrailFXTimeLimit: TLabel; // @offset $5C0
    EditBTrailFXTimeLimit: TEdit; // @offset $5C4
    LabelBTrailFXMinDistance: TLabel; // @offset $5C8
    EditBTrailFXMinDistance: TEdit; // @offset $5CC
    LabelBTrailFXAlpha: TLabel; // @offset $5D0
    EditBTrailFXAlpha: TEdit; // @offset $5D4
    CheckBoxBTrailFXAlphaFade: TCheckBox; // @offset $5D8
    LabelBTrailFXUVScale: TLabel; // @offset $5DC
    EditBTrailFXUVScale: TEdit; // @offset $5E0
    LabelBTrailFXMarkStyle: TLabel; // @offset $5E4
    ComboBoxBTrailFXMarkStyle: TComboBox; // @offset $5E8
    LabelBTrailFXMarkWidth: TLabel; // @offset $5EC
    EditBTrailFXMarkWidth: TEdit; // @offset $5F0
    CheckBoxBTrailFXEnabled: TCheckBox; // @offset $5F4
    CheckBoxBTrailFXZWrite: TCheckBox; // @offset $5F8
    CheckBoxBTrailFXZTest: TCheckBox; // @offset $5FC
    LabelBTrailFXLibMaterialName: TLabel; // @offset $600
    EditBTrailFXLibMaterialName: TEdit; // @offset $604
    LabelBTrailFXPosition: TLabel; // @offset $608
    EditBTrailFXPosition: TEdit; // @offset $60C
    LabelBTrailFXDirection: TLabel; // @offset $610
    EditBTrailFXDirection: TEdit; // @offset $614
    LabelBTrailFXUp: TLabel; // @offset $618
    EditBTrailFXUp: TEdit; // @offset $61C
    ButtonBTrailFXPosition: TButton; // @offset $620
    ButtonBTrailFXDirection: TButton; // @offset $624
    ButtonBTrailFXUp: TButton; // @offset $628
    GroupBoxBAtmosphereFX: TGroupBox; // @offset $62C
    LabelBAtmosphereFXSlices: TLabel; // @offset $630
    EditBAtmosphereFXSlices: TEdit; // @offset $634
    LabelBAtmosphereFXOpacity: TLabel; // @offset $638
    EditBAtmosphereFXOpacity: TEdit; // @offset $63C
    LabelBAtmosphereFXAtmosphereRadius: TLabel; // @offset $640
    EditBAtmosphereFXAtmosphereRadius: TEdit; // @offset $644
    LabelBAtmosphereFXPlanetRadius: TLabel; // @offset $648
    EditBAtmosphereFXPlanetRadius: TEdit; // @offset $64C
    LabelBAtmosphereFXLowAtmColor: TLabel; // @offset $650
    EditBAtmosphereFXLowAtmColor: TEdit; // @offset $654
    LabelBAtmosphereFXHighAtmColor: TLabel; // @offset $658
    EditBAtmosphereFXHighAtmColor: TEdit; // @offset $65C
    LabelBAtmosphereFXBlendingMode: TLabel; // @offset $660
    ComboBoxBAtmosphereFXBlendingMode: TComboBox; // @offset $664
    LabelBAtmosphereFXPosition: TLabel; // @offset $668
    EditBAtmosphereFXPosition: TEdit; // @offset $66C
    CheckBoxBAtmosphereFXVisible: TCheckBox; // @offset $670
    ButtonBAtmosphereFXLowAtmColor: TButton; // @offset $674
    ButtonBAtmosphereFXHighAtmColor: TButton; // @offset $678
    ButtonBAtmosphereFXPosition: TButton; // @offset $67C
    GroupBoxBSpriteFX: TGroupBox; // @offset $680
    LabelBSpriteFXWidth: TLabel; // @offset $684
    EditBSpriteFXWidth: TEdit; // @offset $688
    LabelBSpriteFXHeight: TLabel; // @offset $68C
    EditBSpriteFXHeight: TEdit; // @offset $690
    LabelBSpriteFXRotation: TLabel; // @offset $694
    EditBSpriteFXRotation: TEdit; // @offset $698
    LabelBSpriteFXAlphaChannel: TLabel; // @offset $69C
    EditBSpriteFXAlphaChannel: TEdit; // @offset $6A0
    CheckBoxBSpriteFXNoZWrite: TCheckBox; // @offset $6A4
    CheckBoxBSpriteFXNoZTest: TCheckBox; // @offset $6A8
    CheckBoxBSpriteFXMirrorU: TCheckBox; // @offset $6AC
    CheckBoxBSpriteFXMirrorV: TCheckBox; // @offset $6B0
    LabelBSpriteFXStartColor: TLabel; // @offset $6B4
    EditBSpriteFXStartColor: TEdit; // @offset $6B8
    LabelBSpriteFXLifeColor: TLabel; // @offset $6BC
    EditBSpriteFXLifeColor: TEdit; // @offset $6C0
    LabelBSpriteFXEndColor: TLabel; // @offset $6C4
    EditBSpriteFXEndColor: TEdit; // @offset $6C8
    CheckBoxBSpriteFXUseLifeColor: TCheckBox; // @offset $6CC
    LabelBSpriteFXLibMaterialName: TLabel; // @offset $6D0
    EditBSpriteFXLibMaterialName: TEdit; // @offset $6D4
    LabelBSpriteFXStartTime: TLabel; // @offset $6D8
    EditBSpriteFXStartTime: TEdit; // @offset $6DC
    LabelBSpriteFXLifeTime: TLabel; // @offset $6E0
    EditBSpriteFXLifeTime: TEdit; // @offset $6E4
    LabelBSpriteFXEndTime: TLabel; // @offset $6E8
    EditBSpriteFXEndTime: TEdit; // @offset $6EC
    LabelBSpriteFXOnEndTimeState: TLabel; // @offset $6F0
    EditBSpriteFXOnEndTimeState: TEdit; // @offset $6F4
    CheckBoxBSpriteFXOnEndTimeFree: TCheckBox; // @offset $6F8
    LabelBSpriteFXPosition: TLabel; // @offset $6FC
    EditBSpriteFXPosition: TEdit; // @offset $700
    LabelBSpriteFXScale: TLabel; // @offset $704
    EditBSpriteFXScale: TEdit; // @offset $708
    LabelBSpriteFXDirection: TLabel; // @offset $70C
    EditBSpriteFXDirection: TEdit; // @offset $710
    LabelBSpriteFXUp: TLabel; // @offset $714
    EditBSpriteFXUp: TEdit; // @offset $718
    CheckBoxBSpriteFXVisible: TCheckBox; // @offset $71C
    CheckBoxBSpriteFXTimeLoop: TCheckBox; // @offset $720
    ButtonBSpriteFXStartColor: TButton; // @offset $724
    ButtonBSpriteFXLifeColor: TButton; // @offset $728
    ButtonBSpriteFXEndColor: TButton; // @offset $72C
    ButtonBSpriteFXPosition: TButton; // @offset $730
    ButtonBSpriteFXScale: TButton; // @offset $734
    ButtonBSpriteFXDirection: TButton; // @offset $738
    ButtonBSpriteFXUp: TButton; // @offset $73C
    GroupBoxBAnimatedSpriteFX: TGroupBox; // @offset $740
    LabelBAnimatedSpriteFXAnimationsCurrentFrame: TLabel; // @offset $744
    EditBAnimatedSpriteFXAnimationsCurrentFrame: TEdit; // @offset $748
    LabelBAnimatedSpriteFXAnimationsStartFrame: TLabel; // @offset $74C
    EditBAnimatedSpriteFXAnimationsStartFrame: TEdit; // @offset $750
    LabelBAnimatedSpriteFXAnimationsEndFrame: TLabel; // @offset $754
    EditBAnimatedSpriteFXAnimationsEndFrame: TEdit; // @offset $758
    LabelBAnimatedSpriteFXAnimationsFrameWidth: TLabel; // @offset $75C
    EditBAnimatedSpriteFXAnimationsFrameWidth: TEdit; // @offset $760
    LabelBAnimatedSpriteFXAnimationsFrameHeight: TLabel; // @offset $764
    EditBAnimatedSpriteFXAnimationsFrameHeight: TEdit; // @offset $768
    LabelBAnimatedSpriteFXAnimationsLibMaterialName: TLabel; // @offset $76C
    EditBAnimatedSpriteFXAnimationsLibMaterialName: TEdit; // @offset $770
    LabelBAnimatedSpriteFXAnimationsFramesOffsetX: TLabel; // @offset $774
    EditBAnimatedSpriteFXAnimationsFramesOffsetX: TEdit; // @offset $778
    LabelBAnimatedSpriteFXAnimationsFramesOffsetY: TLabel; // @offset $77C
    EditBAnimatedSpriteFXAnimationsFramesOffsetY: TEdit; // @offset $780
    LabelBAnimatedSpriteFXAnimationsFramesWidth: TLabel; // @offset $784
    EditBAnimatedSpriteFXAnimationsFramesWidth: TEdit; // @offset $788
    LabelBAnimatedSpriteFXAnimationsFramesHeight: TLabel; // @offset $78C
    EditBAnimatedSpriteFXAnimationsFramesHeight: TEdit; // @offset $790
    LabelBAnimatedSpriteFXAnimationsDimensions: TLabel; // @offset $794
    ComboBoxBAnimatedSpriteFXAnimationsDimensions: TComboBox; // @offset $798
    LabelBAnimatedSpriteFXAnimationsInterval: TLabel; // @offset $79C
    EditBAnimatedSpriteFXAnimationsInterval: TEdit; // @offset $7A0
    LabelBAnimatedSpriteFXAnimationsFrameRate: TLabel; // @offset $7A4
    EditBAnimatedSpriteFXAnimationsFrameRate: TEdit; // @offset $7A8
    LabelBAnimatedSpriteFXAnimationsMarginsLeft: TLabel; // @offset $7AC
    EditBAnimatedSpriteFXAnimationsMarginsLeft: TEdit; // @offset $7B0
    LabelBAnimatedSpriteFXAnimationsMarginsTop: TLabel; // @offset $7B4
    EditBAnimatedSpriteFXAnimationsMarginsTop: TEdit; // @offset $7B8
    LabelBAnimatedSpriteFXAnimationsMarginsRight: TLabel; // @offset $7BC
    EditBAnimatedSpriteFXAnimationsMarginsRight: TEdit; // @offset $7C0
    LabelBAnimatedSpriteFXAnimationsMarginsBottom: TLabel; // @offset $7C4
    EditBAnimatedSpriteFXAnimationsMarginsBottom: TEdit; // @offset $7C8
    LabelBAnimatedSpriteFXAnimationsImageWidth: TLabel; // @offset $7CC
    EditBAnimatedSpriteFXAnimationsImageWidth: TEdit; // @offset $7D0
    LabelBAnimatedSpriteFXAnimationsImageHeight: TLabel; // @offset $7D4
    EditBAnimatedSpriteFXAnimationsImageHeight: TEdit; // @offset $7D8
    LabelBAnimatedSpriteFXInterval: TLabel; // @offset $7DC
    EditBAnimatedSpriteFXInterval: TEdit; // @offset $7E0
    LabelBAnimatedSpriteFXAnimationIndex: TLabel; // @offset $7E4
    EditBAnimatedSpriteFXAnimationIndex: TEdit; // @offset $7E8
    LabelBAnimatedSpriteFXAnimationMode: TLabel; // @offset $7EC
    ComboBoxBAnimatedSpriteFXAnimationMode: TComboBox; // @offset $7F0
    LabelBAnimatedSpriteFXPixelRatio: TLabel; // @offset $7F4
    EditBAnimatedSpriteFXPixelRatio: TEdit; // @offset $7F8
    LabelBAnimatedSpriteFXRotation: TLabel; // @offset $7FC
    EditBAnimatedSpriteFXRotation: TEdit; // @offset $800
    CheckBoxBAnimatedSpriteFXMirrorU: TCheckBox; // @offset $804
    CheckBoxBAnimatedSpriteFXMirrorV: TCheckBox; // @offset $808
    LabelBAnimatedSpriteFXFrameRate: TLabel; // @offset $80C
    EditBAnimatedSpriteFXFrameRate: TEdit; // @offset $810
    LabelBAnimatedSpriteFXPosition: TLabel; // @offset $814
    EditBAnimatedSpriteFXPosition: TEdit; // @offset $818
    LabelBAnimatedSpriteFXScale: TLabel; // @offset $81C
    EditBAnimatedSpriteFXScale: TEdit; // @offset $820
    LabelBAnimatedSpriteFXDirection: TLabel; // @offset $824
    EditBAnimatedSpriteFXDirection: TEdit; // @offset $828
    LabelBAnimatedSpriteFXUp: TLabel; // @offset $82C
    EditBAnimatedSpriteFXUp: TEdit; // @offset $830
    CheckBoxBAnimatedSpriteFXVisible: TCheckBox; // @offset $834
    LabelBAnimatedSpriteFXOnFrameState: TLabel; // @offset $838
    EditBAnimatedSpriteFXOnFrameState: TEdit; // @offset $83C
    LabelBAnimatedSpriteFXOnEndFrameState: TLabel; // @offset $840
    EditBAnimatedSpriteFXOnEndFrameState: TEdit; // @offset $844
    LabelBAnimatedSpriteFXOnStartFrameState: TLabel; // @offset $848
    EditBAnimatedSpriteFXOnStartFrameState: TEdit; // @offset $84C
    CheckBoxBAnimatedSpriteFXNoZWrite: TCheckBox; // @offset $850
    CheckBoxBAnimatedSpriteFXNoZTest: TCheckBox; // @offset $854
    CheckBoxBAnimatedSpriteFXUseLifeColor: TCheckBox; // @offset $858
    LabelBAnimatedSpriteFXStartColor: TLabel; // @offset $85C
    EditBAnimatedSpriteFXStartColor: TEdit; // @offset $860
    LabelBAnimatedSpriteFXStartTime: TLabel; // @offset $864
    EditBAnimatedSpriteFXStartTime: TEdit; // @offset $868
    LabelBAnimatedSpriteFXLifeColor: TLabel; // @offset $86C
    EditBAnimatedSpriteFXLifeColor: TEdit; // @offset $870
    LabelBAnimatedSpriteFXLifeTime: TLabel; // @offset $874
    EditBAnimatedSpriteFXLifeTime: TEdit; // @offset $878
    LabelBAnimatedSpriteFXEndColor: TLabel; // @offset $87C
    EditBAnimatedSpriteFXEndColor: TEdit; // @offset $880
    LabelBAnimatedSpriteFXEndTime: TLabel; // @offset $884
    EditBAnimatedSpriteFXEndTime: TEdit; // @offset $888
    LabelBAnimatedSpriteFXOnEndTimeState: TLabel; // @offset $88C
    EditBAnimatedSpriteFXOnEndTimeState: TEdit; // @offset $890
    CheckBoxBAnimatedSpriteFXTimeLoop: TCheckBox; // @offset $894
    CheckBoxBAnimatedSpriteFXOnEndTimeFree: TCheckBox; // @offset $898
    BevelBAnimatedSpriteFXAnimations: TBevel; // @offset $89C
    ListBoxBAnimatedSpriteFXAnimations: TListBox; // @offset $8A0
    ButtonBAnimatedSpriteFXAnimationsAdd: TButton; // @offset $8A4
    LabelBAnimatedSpriteFXAnimations: TLabel; // @offset $8A8
    ButtonBAnimatedSpriteFXAnimationsDelete: TButton; // @offset $8AC
    ListBoxBAnimatedSpriteFXAnimationsFrames: TListBox; // @offset $8B0
    LabelBAnimatedSpriteFXAnimationsFrames: TLabel; // @offset $8B4
    ButtonBAnimatedSpriteFXAnimationsFramesAdd: TButton; // @offset $8B8
    ButtonBAnimatedSpriteFXAnimationsFramesDelete: TButton; // @offset $8BC
    BevelBAnimatedSpriteFXAnimationsFrames: TBevel; // @offset $8C0
    ButtonBAnimatedSpriteFXPosition: TButton; // @offset $8C4
    ButtonBAnimatedSpriteFXScale: TButton; // @offset $8C8
    ButtonBAnimatedSpriteFXDirection: TButton; // @offset $8CC
    ButtonBAnimatedSpriteFXUp: TButton; // @offset $8D0
    ButtonBAnimatedSpriteFXStartColor: TButton; // @offset $8D4
    ButtonBAnimatedSpriteFXLifeColor: TButton; // @offset $8D8
    ButtonBAnimatedSpriteFXEndColor: TButton; // @offset $8DC
    ComboBoxAbstractEffects: TComboBox; // @offset $8E0
    ButtonCreateAbstractEffect: TButton; // @offset $8E4
    LabelBThorFXCoreSize: TLabel; // @offset $8E8
    EditBThorFXCoreSize: TEdit; // @offset $8EC
    LabelBFountainFXDirection: TLabel; // @offset $8F0
    EditBFountainFXDirection: TEdit; // @offset $8F4
    ButtonBFountainFXDirection: TButton; // @offset $8F8
    LabelBFountainFXUp: TLabel; // @offset $8FC
    EditBFountainFXUp: TEdit; // @offset $900
    ButtonBFountainFXUp: TButton; // @offset $904
    LabelBSpriteFXStartPower: TLabel; // @offset $908
    EditBSpriteFXStartPower: TEdit; // @offset $90C
    LabelBSpriteFXEndPower: TLabel; // @offset $910
    EditBSpriteFXEndPower: TEdit; // @offset $914
    LabelBSpriteFXTurn: TLabel; // @offset $918
    EditBSpriteFXTurn: TEdit; // @offset $91C
    LabelBSpriteFXStartScale: TLabel; // @offset $920
    EditBSpriteFXStartScale: TEdit; // @offset $924
    LabelBSpriteFXEndScale: TLabel; // @offset $928
    EditBSpriteFXEndScale: TEdit; // @offset $92C
    LabelBSpriteFXStartRotation: TLabel; // @offset $930
    EditBSpriteFXStartRotation: TEdit; // @offset $934
    LabelBSpriteFXEndRotation: TLabel; // @offset $938
    EditBSpriteFXEndRotation: TEdit; // @offset $93C
    LabelBSpriteFXSleepTime: TLabel; // @offset $940
    EditBSpriteFXSleepTime: TEdit; // @offset $944
    LabelBSpriteFXBirthTime: TLabel; // @offset $948
    EditBSpriteFXBirthTime: TEdit; // @offset $94C
    CheckBoxBSpriteFXLerpScale: TCheckBox; // @offset $950
    CheckBoxBSpriteFXLerpRotation: TCheckBox; // @offset $954
    LabelBAnimatedSpriteFXStartPower: TLabel; // @offset $958
    EditBAnimatedSpriteFXStartPower: TEdit; // @offset $95C
    LabelBAnimatedSpriteFXEndPower: TLabel; // @offset $960
    EditBAnimatedSpriteFXEndPower: TEdit; // @offset $964
    LabelBAnimatedSpriteFXTurn: TLabel; // @offset $968
    EditBAnimatedSpriteFXTurn: TEdit; // @offset $96C
    LabelBAnimatedSpriteFXStartScale: TLabel; // @offset $970
    EditBAnimatedSpriteFXStartScale: TEdit; // @offset $974
    LabelBAnimatedSpriteFXEndScale: TLabel; // @offset $978
    EditBAnimatedSpriteFXEndScale: TEdit; // @offset $97C
    LabelBAnimatedSpriteFXStartRotation: TLabel; // @offset $980
    EditBAnimatedSpriteFXStartRotation: TEdit; // @offset $984
    LabelBAnimatedSpriteFXEndRotation: TLabel; // @offset $988
    EditBAnimatedSpriteFXEndRotation: TEdit; // @offset $98C
    LabelBAnimatedSpriteFXSleepTime: TLabel; // @offset $990
    EditBAnimatedSpriteFXSleepTime: TEdit; // @offset $994
    LabelBAnimatedSpriteFXBirthTime: TLabel; // @offset $998
    EditBAnimatedSpriteFXBirthTime: TEdit; // @offset $99C
    CheckBoxBAnimatedSpriteFXLerpScale: TCheckBox; // @offset $9A0
    CheckBoxBAnimatedSpriteFXLerpRotation: TCheckBox; // @offset $9A4
    CheckBoxBSpriteFXLerpPosition: TCheckBox; // @offset $9A8
    EditBSpriteFXStartPosition: TEdit; // @offset $9AC
    ButtonBSpriteFXStartPosition: TButton; // @offset $9B0
    EditBSpriteFXEndPosition: TEdit; // @offset $9B4
    ButtonBSpriteFXEndPosition: TButton; // @offset $9B8
    CheckBoxBAnimatedSpriteFXLerpPosition: TCheckBox; // @offset $9BC
    EditBAnimatedSpriteFXStartPosition: TEdit; // @offset $9C0
    ButtonBAnimatedSpriteFXStartPosition: TButton; // @offset $9C4
    EditBAnimatedSpriteFXEndPosition: TEdit; // @offset $9C8
    ButtonBAnimatedSpriteFXEndPosition: TButton; // @offset $9CC
    CheckBoxBSpriteFXLerpAround: TCheckBox; // @offset $9D0
    CheckBoxBSpriteFXTimeLoopBackward: TCheckBox; // @offset $9D4
    CheckBoxBSpriteFXTimeBounceBackward: TCheckBox; // @offset $9D8
    CheckBoxBAnimatedSpriteFXLerpAround: TCheckBox; // @offset $9DC
    CheckBoxBAnimatedSpriteFXTimeLoopBackward: TCheckBox; // @offset $9E0
    CheckBoxBAnimatedSpriteFXTimeBounceBackward: TCheckBox; // @offset $9E4
    LabelBSpriteFXTexScale: TLabel; // @offset $9E8
    EditBSpriteFXTexScale: TEdit; // @offset $9EC
    ButtonBSpriteFXTexScale: TButton; // @offset $9F0
    LabelBSpriteFXTexScroll: TLabel; // @offset $9F4
    EditBSpriteFXTexScroll: TEdit; // @offset $9F8
    ButtonBSpriteFXTexScroll: TButton; // @offset $9FC
    LabelBSpriteFXTexOffset: TLabel; // @offset $A00
    EditBSpriteFXTexOffset: TEdit; // @offset $A04
    ButtonBSpriteFXTexOffset: TButton; // @offset $A08
    LabelBSpriteFXTurnTime: TLabel; // @offset $A0C
    EditBSpriteFXTurnTime: TEdit; // @offset $A10
    LabelBSpriteFXScrollTime: TLabel; // @offset $A14
    EditBSpriteFXScrollTime: TEdit; // @offset $A18
    LabelBAnimatedSpriteFXTurnTime: TLabel; // @offset $A1C
    EditBAnimatedSpriteFXTurnTime: TEdit; // @offset $A20
    LabelBSpriteFXAlphaStartFactor: TLabel; // @offset $A24
    EditBSpriteFXAlphaStartFactor: TEdit; // @offset $A28
    LabelBSpriteFXAlphaEndFactor: TLabel; // @offset $A2C
    EditBSpriteFXAlphaEndFactor: TEdit; // @offset $A30
    LabelBSpriteFXAlphaTime: TLabel; // @offset $A34
    EditBSpriteFXAlphaTime: TEdit; // @offset $A38
    LabelBSpriteFXAlphaDelta: TLabel; // @offset $A3C
    EditBSpriteFXAlphaDelta: TEdit; // @offset $A40
    LabelBSpriteFXAlphaPower: TLabel; // @offset $A44
    EditBSpriteFXAlphaPower: TEdit; // @offset $A48
    CheckBoxBSpriteFXEnabled: TCheckBox; // @offset $A4C
    LabelBAnimatedSpriteFXAlphaStartFactor: TLabel; // @offset $A50
    EditBAnimatedSpriteFXAlphaStartFactor: TEdit; // @offset $A54
    CheckBoxBSpriteFXAlphaReset: TCheckBox; // @offset $A58
    CheckBoxBSpriteFXAlphaDisabled: TCheckBox; // @offset $A5C
    CheckBoxBSpriteFXAlphaInvisible: TCheckBox; // @offset $A60
    LabelBAnimatedSpriteFXAlphaEndFactor: TLabel; // @offset $A64
    EditBAnimatedSpriteFXAlphaEndFactor: TEdit; // @offset $A68
    LabelBAnimatedSpriteFXAlphaTime: TLabel; // @offset $A6C
    EditBAnimatedSpriteFXAlphaTime: TEdit; // @offset $A70
    LabelBAnimatedSpriteFXAlphaDelta: TLabel; // @offset $A74
    EditBAnimatedSpriteFXAlphaDelta: TEdit; // @offset $A78
    LabelBAnimatedSpriteFXAlphaPower: TLabel; // @offset $A7C
    EditBAnimatedSpriteFXAlphaPower: TEdit; // @offset $A80
    CheckBoxBAnimatedSpriteFXEnabled: TCheckBox; // @offset $A84
    CheckBoxBAnimatedSpriteFXAlphaReset: TCheckBox; // @offset $A88
    CheckBoxBAnimatedSpriteFXAlphaDisabled: TCheckBox; // @offset $A8C
    CheckBoxBAnimatedSpriteFXAlphaInvisible: TCheckBox; // @offset $A90
    CheckBoxBTrailFXUVRepeat: TCheckBox; // @offset $A94
    CheckBoxBAnimatedSpriteFXAxisAligned: TCheckBox; // @offset $A98
    LabelBAnimatedSpriteFXAxisAlignedX: TLabel; // @offset $A9C
    EditBAnimatedSpriteFXAxisAlignedX: TEdit; // @offset $AA0
    LabelBAnimatedSpriteFXAxisAlignedY: TLabel; // @offset $AA4
    EditBAnimatedSpriteFXAxisAlignedY: TEdit; // @offset $AA8
    CheckBoxBAnimatedSpriteFXAxisAlignedToCamera: TCheckBox; // @offset $AAC
    LabelBAnimatedSpriteFXAxisAlignedToCamDir: TLabel; // @offset $AB0
    EditBAnimatedSpriteFXAxisAlignedToCamDir: TEdit; // @offset $AB4
    LabelBAnimatedSpriteFXAxisAlignedToCamRot: TLabel; // @offset $AB8
    EditBAnimatedSpriteFXAxisAlignedToCamRot: TEdit; // @offset $ABC
    ButtonBAnimatedSpriteFXAxisAlignedToCamRot: TButton; // @offset $AC0
    ButtonReload: TButton; // @offset $AC4
    procedure ListBoxPFXSourceLibraryClick(Sender: TObject); // @addr $69DABC
    procedure FormCreate(Sender: TObject); // @addr $69DCC8
    procedure ButtonAddPFXLibSourceClick(Sender: TObject); // @addr $69DCF4
    procedure ButtonRemovePFXLibSourceClick(Sender: TObject); // @addr $69DDF0
    procedure ButtonOpenClick(Sender: TObject); // @addr $69DE34
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $69DEAC
    procedure EditLibSourceIDChange(Sender: TObject); // @addr $69DF18
    procedure EditLibSourceNameChange(Sender: TObject); // @addr $69DF8C
    procedure ButtonSrcInitialVelocityClick(Sender: TObject); // @addr $69E074
    procedure EditSrcVelocityDispersionChange(Sender: TObject); // @addr $69E154
    procedure ButtonSrcInitialPositionClick(Sender: TObject); // @addr $69E1CC
    procedure EditSrcPositionDispersionChange(Sender: TObject); // @addr $69E2AC
    procedure ButtonSrcPositionDispersionRangeClick(Sender: TObject); // @addr $69E324
    procedure EditSrcParticleIntervalChange(Sender: TObject); // @addr $69E404
    procedure ComboBoxSrcVelocityModeChange(Sender: TObject); // @addr $69E480
    procedure ComboBoxSrcDispersionModeChange(Sender: TObject); // @addr $69E4AC
    procedure EditSrcRotationDispersionChange(Sender: TObject); // @addr $69E4D8
    procedure CheckBoxSrcEnabledClick(Sender: TObject); // @addr $69E550
    procedure CheckBoxSrcDisabledIfOwnerInvisibleClick(Sender: TObject); // @addr $69E57C
    procedure EditSrcEffectScaleChange(Sender: TObject); // @addr $69E5A8
    procedure EditSrcLifeTimeChange(Sender: TObject); // @addr $69E624
    procedure EditSrcMinExpInitSpeedChange(Sender: TObject); // @addr $69E69C
    procedure EditSrcExpNumbParticlesChange(Sender: TObject); // @addr $69E714
    procedure EditSrcMaxExpInitSpeedChange(Sender: TObject); // @addr $69E788
    procedure ComboBoxSrcProgressModeChange(Sender: TObject); // @addr $69E800
    procedure EditSrcSleepTimeChange(Sender: TObject); // @addr $69E82C
    procedure ButtonLibManagerClick(Sender: TObject); // @addr $69E8A4
    procedure ButtonCreateEffectClick(Sender: TObject); // @addr $69F2F0
    procedure ButtonAssignToEffectClick(Sender: TObject); // @addr $69F374
    procedure ListBoxEffectsClick(Sender: TObject); // @addr $69F414
    procedure ButtonDeleteEffectClick(Sender: TObject); // @addr $69F52C
    procedure ButtonAssignToSourceClick(Sender: TObject); // @addr $69F594
    procedure ButtonSingleParserClick(Sender: TObject); // @addr $69F764
    procedure ButtonFullParserClick(Sender: TObject); // @addr $69F800
    procedure ButtonBThorFXTargetClick(Sender: TObject); // @addr $69F8DC
    procedure ButtonBThorFXOffsetClick(Sender: TObject); // @addr $69F9BC
    procedure EditBThorFXGlowSizeChange(Sender: TObject); // @addr $69FA9C
    procedure EditBThorFXVibrateChange(Sender: TObject); // @addr $69FB14
    procedure ButtonBThorFXInnerColorClick(Sender: TObject); // @addr $69FB8C
    procedure ButtonBThorFXOuterColorClick(Sender: TObject); // @addr $69FC34
    procedure ButtonBThorFXCoreColorClick(Sender: TObject); // @addr $69FCDC
    procedure CheckBoxBThorFXGlowClick(Sender: TObject); // @addr $69FD84
    procedure CheckBoxBThorFXCoreClick(Sender: TObject); // @addr $69FDB0
    procedure EditBThorFXWildnessChange(Sender: TObject); // @addr $69FDDC
    procedure CheckBoxBThorFXZWriteClick(Sender: TObject); // @addr $69FE54
    procedure CheckBoxBThorFXZTestClick(Sender: TObject); // @addr $69FE80
    procedure EditBThorFXOnCalcPointStateChange(Sender: TObject); // @addr $69FEAC
    procedure ComboBoxBThorFXCoreBlendingModeChange(Sender: TObject); // @addr $69FF10
    procedure ComboBoxBThorFXGlowBlendingModeChange(Sender: TObject); // @addr $69FF3C
    procedure ComboBoxLibManagerChange(Sender: TObject); // @addr $69FF68
    procedure ComboBoxSrcPositionModeChange(Sender: TObject); // @addr $69FFA4
    procedure CheckBoxBFountainFXZTestClick(Sender: TObject); // @addr $69FFD0
    procedure CheckBoxBFountainFXActivedClick(Sender: TObject); // @addr $6A0000
    procedure CheckBoxBFountainFXBoundingClick(Sender: TObject); // @addr $6A002C
    procedure CheckBoxBFountainFXZWriteClick(Sender: TObject); // @addr $6A005C
    procedure EditBFountainFXMaxParticlesChange(Sender: TObject); // @addr $6A008C
    procedure EditBFountainFXAddPerTimeChange(Sender: TObject); // @addr $6A0100
    procedure EditBFountainFXDelPerTimeChange(Sender: TObject); // @addr $6A0174
    procedure EditBFountainFXVelocityMaxChange(Sender: TObject); // @addr $6A01E8
    procedure EditBFountainFXVelocityMinChange(Sender: TObject); // @addr $6A025C
    procedure EditBFountainFXAngleStartMaxChange(Sender: TObject); // @addr $6A02D0
    procedure EditBFountainFXAngleStartMinChange(Sender: TObject); // @addr $6A0344
    procedure EditBFountainFXFloorChange(Sender: TObject); // @addr $6A03B8
    procedure EditBFountainFXPositionDispersionChange(Sender: TObject); // @addr $6A0430
    procedure EditBFountainFXFountainSizeMinChange(Sender: TObject); // @addr $6A04A8
    procedure EditBFountainFXFountainSizeMaxChange(Sender: TObject); // @addr $6A0528
    procedure EditBFountainFXParticlesSizeMaxChange(Sender: TObject); // @addr $6A05A8
    procedure EditBFountainFXParticlesSizeMinChange(Sender: TObject); // @addr $6A0620
    procedure EditBFountainFXBoundingFactorMaxChange(Sender: TObject); // @addr $6A0698
    procedure EditBFountainFXBoundingFactorMinChange(Sender: TObject); // @addr $6A0718
    procedure EditBFountainFXParticleMassMinChange(Sender: TObject); // @addr $6A0798
    procedure EditBFountainFXParticleMassMaxChange(Sender: TObject); // @addr $6A0818
    procedure EditBFountainFXTimesFactorMinChange(Sender: TObject); // @addr $6A0898
    procedure EditBFountainFXTimesFactorMaxChange(Sender: TObject); // @addr $6A0918
    procedure EditBFountainFXLifeFactorMinChange(Sender: TObject); // @addr $6A0998
    procedure EditBFountainFXLifeFactorMaxChange(Sender: TObject); // @addr $6A0A18
    procedure ButtonBFountainFXPositionDispersionRangeClick(Sender: TObject); // @addr $6A0A98
    procedure ButtonBFountainFXScaleFactorClick(Sender: TObject); // @addr $6A0BDC
    procedure ButtonBFountainFXColorStartClick(Sender: TObject); // @addr $6A0D20
    procedure ButtonBFountainFXColorEndClick(Sender: TObject); // @addr $6A0E60
    procedure EditBFountainFXPowerScaleChange(Sender: TObject); // @addr $6A0FA0
    procedure EditBFountainFXStopScaleChange(Sender: TObject); // @addr $6A1020
    procedure ButtonBFountainFXOffsetClick(Sender: TObject); // @addr $6A10A0
    procedure ComboBoxBFountainFXBlendingModeChange(Sender: TObject); // @addr $6A1484
    procedure ComboBoxBFountainFXSpritesPerTextureChange(Sender: TObject); // @addr $6A14B4
    procedure EditBFountainFXLibMaterialNameChange(Sender: TObject); // @addr $6A14E4
    procedure EditBFountainFXGravityChange(Sender: TObject); // @addr $6A1548
    procedure EditBFountainFXStartScaleChange(Sender: TObject); // @addr $6A15C8
    procedure EditBFountainFXPowerColorChange(Sender: TObject); // @addr $6A1648
    procedure EditBTrailFXVertLimitChange(Sender: TObject); // @addr $6A16C8
    procedure EditBTrailFXTimeLimitChange(Sender: TObject); // @addr $6A1744
    procedure EditBTrailFXMinDistanceChange(Sender: TObject); // @addr $6A17CC
    procedure EditBTrailFXAlphaChange(Sender: TObject); // @addr $6A1854
    procedure CheckBoxBTrailFXAlphaFadeClick(Sender: TObject); // @addr $6A18DC
    procedure EditBTrailFXUVScaleChange(Sender: TObject); // @addr $6A190C
    procedure ComboBoxBTrailFXMarkStyleChange(Sender: TObject); // @addr $6A1994
    procedure EditBTrailFXMarkWidthChange(Sender: TObject); // @addr $6A19C4
    procedure CheckBoxBTrailFXEnabledClick(Sender: TObject); // @addr $6A1A4C
    procedure CheckBoxBTrailFXZWriteClick(Sender: TObject); // @addr $6A1A7C
    procedure CheckBoxBTrailFXZTestClick(Sender: TObject); // @addr $6A1AAC
    procedure EditBTrailFXLibMaterialNameChange(Sender: TObject); // @addr $6A1ADC
    procedure ButtonBTrailFXPositionClick(Sender: TObject); // @addr $6A1B48
    procedure ButtonBTrailFXDirectionClick(Sender: TObject); // @addr $6A1CB0
    procedure ButtonBTrailFXUpClick(Sender: TObject); // @addr $6A1E18
    procedure EditBAtmosphereFXSlicesChange(Sender: TObject); // @addr $6A1F80
    procedure EditBAtmosphereFXOpacityChange(Sender: TObject); // @addr $6A1FFC
    procedure EditBAtmosphereFXAtmosphereRadiusChange(Sender: TObject); // @addr $6A2080
    procedure EditBAtmosphereFXPlanetRadiusChange(Sender: TObject); // @addr $6A2108
    procedure ButtonBAtmosphereFXLowAtmColorClick(Sender: TObject); // @addr $6A2190
    procedure ButtonBAtmosphereFXHighAtmColorClick(Sender: TObject); // @addr $6A22F0
    procedure ComboBoxBAtmosphereFXBlendingModeChange(Sender: TObject); // @addr $6A2450
    procedure ButtonBAtmosphereFXPositionClick(Sender: TObject); // @addr $6A2480
    procedure CheckBoxBAtmosphereFXVisibleClick(Sender: TObject); // @addr $6A25E8
    procedure EditBSpriteFXWidthChange(Sender: TObject); // @addr $6A2618
    procedure EditBSpriteFXHeightChange(Sender: TObject); // @addr $6A26A0
    procedure EditBSpriteFXRotationChange(Sender: TObject); // @addr $6A2728
    procedure EditBSpriteFXAlphaChannelChange(Sender: TObject); // @addr $6A27B0
    procedure CheckBoxBSpriteFXNoZWriteClick(Sender: TObject); // @addr $6A2838
    procedure CheckBoxBSpriteFXNoZTestClick(Sender: TObject); // @addr $6A2868
    procedure CheckBoxBSpriteFXMirrorUClick(Sender: TObject); // @addr $6A2898
    procedure CheckBoxBSpriteFXMirrorVClick(Sender: TObject); // @addr $6A28C8
    procedure CheckBoxBSpriteFXTimeLoopClick(Sender: TObject); // @addr $6A28F8
    procedure CheckBoxBSpriteFXOnEndTimeFreeClick(Sender: TObject); // @addr $6A2928
    procedure CheckBoxBSpriteFXUseLifeColorClick(Sender: TObject); // @addr $6A2954
    procedure CheckBoxBSpriteFXVisibleClick(Sender: TObject); // @addr $6A2984
    procedure ButtonBSpriteFXStartColorClick(Sender: TObject); // @addr $6A29B4
    procedure ButtonBSpriteFXLifeColorClick(Sender: TObject); // @addr $6A2B14
    procedure ButtonBSpriteFXEndColorClick(Sender: TObject); // @addr $6A2C74
    procedure ButtonBSpriteFXPositionClick(Sender: TObject); // @addr $6A2DD4
    procedure ButtonBSpriteFXScaleClick(Sender: TObject); // @addr $6A2F3C
    procedure ButtonBSpriteFXDirectionClick(Sender: TObject); // @addr $6A30A4
    procedure ButtonBSpriteFXUpClick(Sender: TObject); // @addr $6A320C
    procedure EditBSpriteFXLibMaterialNameChange(Sender: TObject); // @addr $6A3374
    procedure EditBSpriteFXStartTimeChange(Sender: TObject); // @addr $6A33E0
    procedure EditBSpriteFXLifeTimeChange(Sender: TObject); // @addr $6A3464
    procedure EditBSpriteFXEndTimeChange(Sender: TObject); // @addr $6A34E8
    procedure EditBSpriteFXOnEndTimeStateChange(Sender: TObject); // @addr $6A356C
    procedure ListBoxBAnimatedSpriteFXAnimationsClick(Sender: TObject); // @addr $6A35D0
    procedure ButtonBAnimatedSpriteFXAnimationsAddClick(Sender: TObject); // @addr $6A391C
    procedure ButtonBAnimatedSpriteFXAnimationsDeleteClick(Sender: TObject); // @addr $6A3958
    procedure ListBoxBAnimatedSpriteFXAnimationsFramesClick(Sender: TObject); // @addr $6A401C
    procedure ButtonBAnimatedSpriteFXAnimationsFramesAddClick(Sender: TObject); // @addr $6A40D0
    procedure ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick(Sender: TObject); // @addr $6A424C
    procedure EditBAnimatedSpriteFXAnimationsCurrentFrameChange(Sender: TObject); // @addr $6A398C
    procedure EditBAnimatedSpriteFXAnimationsStartFrameChange(Sender: TObject); // @addr $6A3A00
    procedure EditBAnimatedSpriteFXAnimationsEndFrameChange(Sender: TObject); // @addr $6A3A74
    procedure EditBAnimatedSpriteFXAnimationsFrameWidthChange(Sender: TObject); // @addr $6A3AE8
    procedure EditBAnimatedSpriteFXAnimationsFrameHeightChange(Sender: TObject); // @addr $6A3B5C
    procedure EditBAnimatedSpriteFXAnimationsLibMaterialNameChange(Sender: TObject); // @addr $6A3BD0
    procedure ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange(Sender: TObject); // @addr $6A3C34
    procedure EditBAnimatedSpriteFXAnimationsIntervalChange(Sender: TObject); // @addr $6A3C60
    procedure EditBAnimatedSpriteFXAnimationsFrameRateChange(Sender: TObject); // @addr $6A3CD4
    procedure EditBAnimatedSpriteFXAnimationsFramesOffsetXChange(Sender: TObject); // @addr $6A43C8
    procedure EditBAnimatedSpriteFXAnimationsFramesOffsetYChange(Sender: TObject); // @addr $6A443C
    procedure EditBAnimatedSpriteFXAnimationsFramesWidthChange(Sender: TObject); // @addr $6A44B0
    procedure EditBAnimatedSpriteFXAnimationsFramesHeightChange(Sender: TObject); // @addr $6A4524
    procedure EditBAnimatedSpriteFXAnimationsMarginsLeftChange(Sender: TObject); // @addr $6A3D54
    procedure EditBAnimatedSpriteFXAnimationsMarginsTopChange(Sender: TObject); // @addr $6A3DCC
    procedure EditBAnimatedSpriteFXAnimationsMarginsRightChange(Sender: TObject); // @addr $6A3E44
    procedure EditBAnimatedSpriteFXAnimationsMarginsBottomChange(Sender: TObject); // @addr $6A3EBC
    procedure EditBAnimatedSpriteFXAnimationsImageWidthChange(Sender: TObject); // @addr $6A3F34
    procedure EditBAnimatedSpriteFXAnimationsImageHeightChange(Sender: TObject); // @addr $6A3FA8
    procedure EditBAnimatedSpriteFXIntervalChange(Sender: TObject); // @addr $6A4598
    procedure EditBAnimatedSpriteFXAnimationIndexChange(Sender: TObject); // @addr $6A4614
    procedure ComboBoxBAnimatedSpriteFXAnimationModeChange(Sender: TObject); // @addr $6A4690
    procedure EditBAnimatedSpriteFXPixelRatioChange(Sender: TObject); // @addr $6A46C0
    procedure EditBAnimatedSpriteFXRotationChange(Sender: TObject); // @addr $6A473C
    procedure EditBAnimatedSpriteFXFrameRateChange(Sender: TObject); // @addr $6A47C4
    procedure ButtonBAnimatedSpriteFXPositionClick(Sender: TObject); // @addr $6A4848
    procedure ButtonBAnimatedSpriteFXScaleClick(Sender: TObject); // @addr $6A49B0
    procedure ButtonBAnimatedSpriteFXDirectionClick(Sender: TObject); // @addr $6A4B18
    procedure ButtonBAnimatedSpriteFXUpClick(Sender: TObject); // @addr $6A4C80
    procedure EditBAnimatedSpriteFXOnFrameStateChange(Sender: TObject); // @addr $6A4DE8
    procedure EditBAnimatedSpriteFXOnEndFrameStateChange(Sender: TObject); // @addr $6A4E4C
    procedure EditBAnimatedSpriteFXOnStartFrameStateChange(Sender: TObject); // @addr $6A4EB0
    procedure ButtonBAnimatedSpriteFXStartColorClick(Sender: TObject); // @addr $6A4F14
    procedure CheckBoxBAnimatedSpriteFXNoZWriteClick(Sender: TObject); // @addr $6A5074
    procedure CheckBoxBAnimatedSpriteFXNoZTestClick(Sender: TObject); // @addr $6A50A4
    procedure CheckBoxBAnimatedSpriteFXUseLifeColorClick(Sender: TObject); // @addr $6A50D4
    procedure CheckBoxBAnimatedSpriteFXMirrorUClick(Sender: TObject); // @addr $6A5104
    procedure CheckBoxBAnimatedSpriteFXMirrorVClick(Sender: TObject); // @addr $6A5134
    procedure CheckBoxBAnimatedSpriteFXVisibleClick(Sender: TObject); // @addr $6A5164
    procedure CheckBoxBAnimatedSpriteFXTimeLoopClick(Sender: TObject); // @addr $6A5194
    procedure CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick(Sender: TObject); // @addr $6A51C4
    procedure EditBAnimatedSpriteFXStartTimeChange(Sender: TObject); // @addr $6A51F0
    procedure ButtonBAnimatedSpriteFXLifeColorClick(Sender: TObject); // @addr $6A5274
    procedure EditBAnimatedSpriteFXLifeTimeChange(Sender: TObject); // @addr $6A53D4
    procedure ButtonBAnimatedSpriteFXEndColorClick(Sender: TObject); // @addr $6A5458
    procedure EditBAnimatedSpriteFXEndTimeChange(Sender: TObject); // @addr $6A55B8
    procedure EditBAnimatedSpriteFXOnEndTimeStateChange(Sender: TObject); // @addr $6A563C
    procedure ButtonCreateAbstractEffectClick(Sender: TObject); // @addr $6A56A0
    procedure EditBThorFXCoreSizeChange(Sender: TObject); // @addr $6A57FC
    procedure ButtonBFountainFXDirectionClick(Sender: TObject); // @addr $6A11E4
    procedure ButtonBFountainFXUpClick(Sender: TObject); // @addr $6A1330
    procedure EditBSpriteFXStartPowerChange(Sender: TObject); // @addr $6A5874
    procedure EditBSpriteFXEndPowerChange(Sender: TObject); // @addr $6A58F8
    procedure EditBSpriteFXTurnChange(Sender: TObject); // @addr $6A597C
    procedure EditBSpriteFXStartScaleChange(Sender: TObject); // @addr $6A5A00
    procedure EditBSpriteFXStartRotationChange(Sender: TObject); // @addr $6A5A84
    procedure EditBSpriteFXEndRotationChange(Sender: TObject); // @addr $6A5B08
    procedure EditBSpriteFXSleepTimeChange(Sender: TObject); // @addr $6A5B8C
    procedure EditBSpriteFXEndScaleChange(Sender: TObject); // @addr $6A5C10
    procedure EditBSpriteFXBirthTimeChange(Sender: TObject); // @addr $6A5C94
    procedure CheckBoxBSpriteFXLerpScaleClick(Sender: TObject); // @addr $6A5D18
    procedure CheckBoxBSpriteFXLerpRotationClick(Sender: TObject); // @addr $6A5D48
    procedure EditBAnimatedSpriteFXStartPowerChange(Sender: TObject); // @addr $6A5D78
    procedure EditBAnimatedSpriteFXEndPowerChange(Sender: TObject); // @addr $6A5DFC
    procedure EditBAnimatedSpriteFXTurnChange(Sender: TObject); // @addr $6A5E80
    procedure EditBAnimatedSpriteFXStartScaleChange(Sender: TObject); // @addr $6A5F04
    procedure EditBAnimatedSpriteFXStartRotationChange(Sender: TObject); // @addr $6A5F88
    procedure EditBAnimatedSpriteFXEndRotationChange(Sender: TObject); // @addr $6A600C
    procedure EditBAnimatedSpriteFXSleepTimeChange(Sender: TObject); // @addr $6A6090
    procedure EditBAnimatedSpriteFXEndScaleChange(Sender: TObject); // @addr $6A6114
    procedure EditBAnimatedSpriteFXBirthTimeChange(Sender: TObject); // @addr $6A6198
    procedure CheckBoxBAnimatedSpriteFXLerpScaleClick(Sender: TObject); // @addr $6A621C
    procedure CheckBoxBAnimatedSpriteFXLerpRotationClick(Sender: TObject); // @addr $6A624C
    procedure CheckBoxBSpriteFXLerpPositionClick(Sender: TObject); // @addr $6A627C
    procedure ButtonBSpriteFXStartPositionClick(Sender: TObject); // @addr $6A62AC
    procedure ButtonBSpriteFXEndPositionClick(Sender: TObject); // @addr $6A6420
    procedure CheckBoxBAnimatedSpriteFXLerpPositionClick(Sender: TObject); // @addr $6A6594
    procedure ButtonBAnimatedSpriteFXStartPositionClick(Sender: TObject); // @addr $6A65C4
    procedure ButtonBAnimatedSpriteFXEndPositionClick(Sender: TObject); // @addr $6A6738
    procedure CheckBoxBSpriteFXLerpAroundClick(Sender: TObject); // @addr $6A68AC
    procedure CheckBoxBSpriteFXTimeLoopBackwardClick(Sender: TObject); // @addr $6A68DC
    procedure CheckBoxBSpriteFXTimeBounceBackwardClick(Sender: TObject); // @addr $6A690C
    procedure CheckBoxBAnimatedSpriteFXLerpAroundClick(Sender: TObject); // @addr $6A693C
    procedure CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick(Sender: TObject); // @addr $6A696C
    procedure CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick(Sender: TObject); // @addr $6A699C
    procedure ButtonBSpriteFXTexScaleClick(Sender: TObject); // @addr $6A69CC
    procedure ButtonBSpriteFXTexScrollClick(Sender: TObject); // @addr $6A6B40
    procedure ButtonBSpriteFXTexOffsetClick(Sender: TObject); // @addr $6A6CB4
    procedure EditBSpriteFXTurnTimeChange(Sender: TObject); // @addr $6A6E28
    procedure EditBSpriteFXScrollTimeChange(Sender: TObject); // @addr $6A6EAC
    procedure EditBAnimatedSpriteFXTurnTimeChange(Sender: TObject); // @addr $6A6F30
    procedure EditBSpriteFXAlphaStartFactorChange(Sender: TObject); // @addr $6A6FB4
    procedure EditBSpriteFXAlphaEndFactorChange(Sender: TObject); // @addr $6A7038
    procedure EditBSpriteFXAlphaTimeChange(Sender: TObject); // @addr $6A70BC
    procedure EditBSpriteFXAlphaDeltaChange(Sender: TObject); // @addr $6A7140
    procedure EditBSpriteFXAlphaPowerChange(Sender: TObject); // @addr $6A71C4
    procedure CheckBoxBSpriteFXAlphaResetClick(Sender: TObject); // @addr $6A7248
    procedure CheckBoxBSpriteFXAlphaDisabledClick(Sender: TObject); // @addr $6A7278
    procedure CheckBoxBSpriteFXAlphaInvisibleClick(Sender: TObject); // @addr $6A72A8
    procedure CheckBoxBSpriteFXEnabledClick(Sender: TObject); // @addr $6A72D8
    procedure EditBAnimatedSpriteFXAlphaStartFactorChange(Sender: TObject); // @addr $6A7308
    procedure EditBAnimatedSpriteFXAlphaEndFactorChange(Sender: TObject); // @addr $6A738C
    procedure EditBAnimatedSpriteFXAlphaTimeChange(Sender: TObject); // @addr $6A7410
    procedure EditBAnimatedSpriteFXAlphaDeltaChange(Sender: TObject); // @addr $6A7494
    procedure EditBAnimatedSpriteFXAlphaPowerChange(Sender: TObject); // @addr $6A7518
    procedure CheckBoxBAnimatedSpriteFXAlphaResetClick(Sender: TObject); // @addr $6A759C
    procedure CheckBoxBAnimatedSpriteFXAlphaInvisibleClick(Sender: TObject); // @addr $6A75FC
    procedure CheckBoxBAnimatedSpriteFXAlphaDisabledClick(Sender: TObject); // @addr $6A75CC
    procedure CheckBoxBAnimatedSpriteFXEnabledClick(Sender: TObject); // @addr $6A762C
    procedure CheckBoxBTrailFXUVRepeatClick(Sender: TObject); // @addr $6A765C
    procedure CheckBoxBAnimatedSpriteFXAxisAlignedClick(Sender: TObject); // @addr $6A768C
    procedure CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick(Sender: TObject); // @addr $6A76BC
    procedure EditBAnimatedSpriteFXAxisAlignedXChange(Sender: TObject); // @addr $6A76EC
    procedure EditBAnimatedSpriteFXAxisAlignedYChange(Sender: TObject); // @addr $6A776C
    procedure EditBAnimatedSpriteFXAxisAlignedToCamDirChange(Sender: TObject); // @addr $6A77EC
    procedure ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick(Sender: TObject); // @addr $6A786C
    procedure ButtonReloadClick(Sender: TObject); // @addr $6A79E0

  private
    FActiveList: TListBox; // @offset $AC8
    FLibrary: TXPFXSourceLibrary; // @offset $ACC
    FEffects: TOSWObjectEffects; // @offset $AD0
    function IsSource: Boolean; // @addr $69D988
    function IsFire: Boolean; // @addr $69D9A0
    function IsTracer: Boolean; // @addr $69D9B8
    function IsThor: Boolean; // @addr $69D9D0
    function IsFountain: Boolean; // @addr $69D9E8
    function IsTrail: Boolean; // @addr $69DA00
    function IsAtmosphere: Boolean; // @addr $69DA18
    function IsSprite: Boolean; // @addr $69DA30
    function IsAnimatedSprite: Boolean; // @addr $69DA48
    procedure SetSourceLibrary(Value: TXPFXSourceLibrary); // @addr $696728
    procedure SetEffects(Value: TOSWObjectEffects); // @addr $696908
    function EffectOwner: TXGameObject; // @addr $696980
    function SelectedSource: TXPFXLibSource; // @addr $6969B0
    procedure SelectSource(Value: TXPFXLibSource); // @addr $6969E0
    function SelectedEffect: TOSWObjectEffect; // @addr $696A60
    function SelectedPFX: TOSWObjectEffect; // @addr $696AC0
    procedure SelectEffect(Value: TOSWObjectEffect); // @addr $696BD8
    function SelectedAnimation: TSpriteAnimation; // @addr $696C48
    procedure SelectAnimation(Value: TSpriteAnimation); // @addr $696CC0
    function SelectedFrame: TSpriteAnimFrame; // @addr $696D2C
    procedure SelectFrame(Value: TSpriteAnimFrame); // @addr $696D98
    procedure ClearSources; // @addr $696DF8
    procedure FillSources; // @addr $696E08
    procedure EnableSources; // @addr $696E54
    procedure DisableSources; // @addr $696EA4
    procedure ClearEffects; // @addr $69D754
    procedure FillEffects; // @addr $69D764
    procedure EnableEffects; // @addr $69D7AC
    procedure DisableEffects; // @addr $69D8D4
    function SourceActive: Boolean; // @addr $69D934
    function EffectActive: Boolean; // @addr $69D958
    function SelectedData: TOSWObjectEffect; // @addr $69DA60
    procedure ClearControls; // @addr $696F00
    procedure DisableControls; // @addr $69C8C8
    procedure EnableControls; // @addr $69B878
    procedure ApplyEffect(Sender: TObject); // @addr $69F5D4
    procedure CloseEffectList(Sender: TObject); // @addr $69F71C
    procedure FillControls; // @addr $697FF0
  published
    property PFXSourceLibrary: TXPFXSourceLibrary read FLibrary write SetSourceLibrary;
    property ObjectEffects: TOSWObjectEffects read FEffects write SetEffects;
    property GameObjectEffects: TXGameObject read EffectOwner;
    property SelectedPFXLibSource: TXPFXLibSource read SelectedSource write SelectSource;
    property AbstractObjectEffect: TOSWObjectEffect read SelectedEffect;
    property SelectedObjectEffect: TOSWObjectEffect read SelectedPFX write SelectEffect;
    property SpriteAnimation: TSpriteAnimation read SelectedAnimation write SelectAnimation;
    property SpriteAnimFrame: TSpriteAnimFrame read SelectedFrame write SelectFrame;
    property ObjectEffect: TOSWObjectEffect read SelectedData;
  end;

function FormPFXSourceEditor: TFormPFXSourceEditor; // @addr $6966E8
procedure ReleaseFormPFXSourceEditor; // @addr $69670C

var
  vFormPFXSourceEditor: TFormPFXSourceEditor; // @addr $A39AD8

implementation

uses frmPFXPerlin, frmPFXFire, frmPFXTracer, frmPFXThor, frmPFXFountain, frmPFXTrail,
  frmPFXAtmosphere, frmPFXSprite, frmPFXAnimatedSprite, OSWPerlinPFX,
  frmMemoEditor, OSWSerializer, Graphics, SysUtils, frmTools, frmColorEditor, FVectorEditor, XProject, XTracerFX,
  OSWGeometry, OSWTexture, OSWCollection, OSWParticleFX, OSWThorFX, OSWFireFX,
  OSWFountainFX, OSWAtmosphere, OSWTrail, OSWObjects, OSWSpriteFX;

{$R *.dfm}

function FormPFXSourceEditor: TFormPFXSourceEditor;
begin
  if vFormPFXSourceEditor = nil then vFormPFXSourceEditor := TFormPFXSourceEditor.Create(nil);
  Result := vFormPFXSourceEditor;
end;

procedure ReleaseFormPFXSourceEditor;
begin
  if vFormPFXSourceEditor <> nil then
  begin
    vFormPFXSourceEditor.Free;
    vFormPFXSourceEditor := nil;
  end;
end;

procedure TFormPFXSourceEditor.SetSourceLibrary(Value: TXPFXSourceLibrary);
begin
  ComboBoxAbstractEffects.Clear;
  ComboBoxAbstractEffects.Items.Add('TXAlphaFadeAnimationEffect');
  ComboBoxAbstractEffects.Items.Add('TXZBufferEffect');
  ComboBoxAbstractEffects.Items.Add('TXLifeColorEffect');
  ComboBoxAbstractEffects.Items.Add('TXSecMaterialEffect');
  ComboBoxAbstractEffects.Items.Add('TXRenderDeferredEffect');
  ComboBoxAbstractEffects.Items.Add('TXTLFAnimationEffect');
  ComboBoxAbstractEffects.Items.Add('TXAlphaFadeAroundEffect');
  ComboBoxAbstractEffects.ItemIndex := 0;
  FActiveList := nil;
  ClearControls;
  ClearSources;
  DisableControls;
  DisableSources;
  FLibrary := Value;
  SetEffects(nil);
  if FLibrary <> nil then
  begin
    FillSources;
    EnableSources;
  end;
end;

procedure TFormPFXSourceEditor.SetEffects(Value: TOSWObjectEffects);
begin
  ClearEffects;
  DisableEffects;
  FEffects := Value;
  if (FEffects <> nil) and (FEffects <> nil) then
  begin
    FillEffects;
    EnableEffects;
    ButtonCreateAbstractEffect.Enabled := True;
    ComboBoxAbstractEffects.Enabled := True;
  end
  else
  begin
    ButtonCreateAbstractEffect.Enabled := False;
    ComboBoxAbstractEffects.Enabled := False;
  end;
  EnableSources;
end;

function TFormPFXSourceEditor.EffectOwner: TXGameObject;
begin
  if (FEffects <> nil) and (FEffects <> nil) and (FEffects.Owner is TXGameObject) then
    Result := TXGameObject(FEffects.Owner)
  else Result := nil;
end;

function TFormPFXSourceEditor.SelectedSource: TXPFXLibSource;
begin
  if FLibrary <> nil then Result := FLibrary.GetLibSource(ListBoxPFXSourceLibrary.ItemIndex)
  else Result := nil;
end;

procedure TFormPFXSourceEditor.SelectSource(Value: TXPFXLibSource);
var
  I: Integer;
begin
  if FLibrary <> nil then
    for I := 0 to FLibrary.Count - 1 do
      if Value = FLibrary.GetLibSource(I) then
      begin
        ListBoxPFXSourceLibrary.ItemIndex := I;
        ListBoxPFXSourceLibraryClick(Self);
        EnableSources;
        Exit;
      end;
  ListBoxPFXSourceLibrary.ItemIndex := -1;
  ListBoxPFXSourceLibraryClick(Self);
  EnableSources;
end;

function TFormPFXSourceEditor.SelectedEffect: TOSWObjectEffect;
begin
  if (FEffects <> nil) and (FEffects <> nil) and (ListBoxEffects.ItemIndex >= 0) and
     (ListBoxEffects.ItemIndex < FEffects.FCount) then
    Result := FEffects.GetEffect(ListBoxEffects.ItemIndex)
  else Result := nil;
end;

function TFormPFXSourceEditor.SelectedPFX: TOSWObjectEffect;
var
  Effect: TOSWObjectEffect;
begin
  if (FEffects <> nil) and (FEffects <> nil) and (ListBoxEffects.ItemIndex >= 0) and
     (ListBoxEffects.ItemIndex < FEffects.FCount) then
  begin
    Effect := FEffects.GetEffect(ListBoxEffects.ItemIndex);
    if (Effect is TOSWSourcePFXEffect) or
       (Effect is TOSWBFireFX) or
       (Effect is TXTracerFX) or
       (Effect is TOSWBThorFX) or
       (Effect is TOSWBFountainFX) or
       (Effect is TOSWBTrailFX) or
       (Effect is TOSWBAtmosphereFX) or
       (Effect is TOSWBSpriteFX) or
       (Effect is TOSWBAnimatedSpriteFX) then
      Result := Effect
    else Result := nil;
  end
  else Result := nil;
end;

procedure TFormPFXSourceEditor.SelectEffect(Value: TOSWObjectEffect);
var
  I: Integer;
begin
  // The original passes ESI to SetItemIndex before initializing the loop index.
  ListBoxEffects.ItemIndex := I;
  ListBoxEffectsClick(Self);
  if (FEffects <> nil) and (FEffects <> nil) then
    for I := 0 to FEffects.FCount - 1 do
      if Value = FEffects.GetEffect(I) then
      begin
        ListBoxEffects.ItemIndex := I;
        ListBoxEffectsClick(Self);
      end;
end;

function TFormPFXSourceEditor.SelectedAnimation: TSpriteAnimation;
begin
  if IsAnimatedSprite then
  begin
    if (ListBoxBAnimatedSpriteFXAnimations.ItemIndex >= 0) and
       (ListBoxBAnimatedSpriteFXAnimations.ItemIndex < TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.FCount) then
      Result := TSpriteAnimation(TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.GetItems(ListBoxBAnimatedSpriteFXAnimations.ItemIndex))
    else Result := nil;
  end
  else Result := nil;
end;

procedure TFormPFXSourceEditor.SelectAnimation(Value: TSpriteAnimation);
var
  I: Integer;
begin
  if IsAnimatedSprite then
    for I := 0 to TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.FCount - 1 do
      if Value = TSpriteAnimation(TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.GetItems(I)) then
      begin
        ListBoxBAnimatedSpriteFXAnimations.ItemIndex := I;
        ListBoxBAnimatedSpriteFXAnimationsClick(Self);
      end;
end;

function TFormPFXSourceEditor.SelectedFrame: TSpriteAnimFrame;
begin
  if SelectedAnimation <> nil then
  begin
    if (ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex >= 0) and
       (ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex < SelectedAnimation.Frames.FCount) then
      Result := TSpriteAnimFrame(SelectedAnimation.Frames.GetItems(ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex))
    else Result := nil;
  end
  else Result := nil;
end;

procedure TFormPFXSourceEditor.SelectFrame(Value: TSpriteAnimFrame);
var
  I: Integer;
begin
  if SelectedAnimation <> nil then
    for I := 0 to SelectedAnimation.Frames.FCount - 1 do
      if Value = TSpriteAnimFrame(SelectedAnimation.Frames.GetItems(I)) then
      begin
        ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := I;
        ListBoxBAnimatedSpriteFXAnimationsFramesClick(Self);
      end;
end;

procedure TFormPFXSourceEditor.ClearSources;
begin
  ListBoxPFXSourceLibrary.Clear;
end;

procedure TFormPFXSourceEditor.FillSources;
var
  I: Integer;
begin
  if FLibrary <> nil then
    for I := 0 to FLibrary.Count - 1 do
      ListBoxPFXSourceLibrary.Items.Add(FLibrary.GetLibSource(I).LibSourceName);
end;

procedure TFormPFXSourceEditor.EnableSources;
begin
  ListBoxPFXSourceLibrary.Enabled := True;
  ButtonAddPFXLibSource.Enabled := True;
  ButtonOpen.Enabled := True;
  ButtonSaveAs.Enabled := True;
  ButtonReload.Enabled := True;
  EnableEffects;
end;

procedure TFormPFXSourceEditor.DisableSources;
begin
  ListBoxPFXSourceLibrary.Enabled := False;
  ButtonAddPFXLibSource.Enabled := False;
  ButtonRemovePFXLibSource.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSaveAs.Enabled := False;
  ButtonReload.Enabled := False;
  DisableEffects;
end;

procedure TFormPFXSourceEditor.ClearControls;
begin
  TXFrmTools.SetValue(EditLibSourceID, '');
  TXFrmTools.SetValue(EditLibSourceName, '');
  ComboBoxLibManager.Clear;
  TXFrmTools.SetValue(EditSrcInitialVelocity, '');
  TXFrmTools.SetValue(EditSrcVelocityDispersion, '');
  TXFrmTools.SetValue(EditSrcInitialPosition, '');
  TXFrmTools.SetValue(EditSrcPositionDispersion, '');
  TXFrmTools.SetValue(EditSrcPositionDispersionRange, '');
  TXFrmTools.SetValue(EditSrcParticleInterval, '');
  TXFrmTools.SetValue(ComboBoxSrcVelocityMode, -1);
  TXFrmTools.SetValue(ComboBoxSrcDispersionMode, -1);
  TXFrmTools.SetValue(EditSrcRotationDispersion, '');
  TXFrmTools.SetValue(CheckBoxSrcEnabled, False);
  TXFrmTools.SetValue(CheckBoxSrcDisabledIfOwnerInvisible, False);
  TXFrmTools.SetValue(EditSrcEffectScale, 1);
  TXFrmTools.SetValue(EditSrcLifeTime, -1);
  TXFrmTools.SetValue(ComboBoxSrcProgressMode, -1);
  TXFrmTools.SetValue(ComboBoxSrcPositionMode, -1);
  TXFrmTools.SetValue(EditSrcExpNumbParticles, 1);
  TXFrmTools.SetValue(EditSrcMinExpInitSpeed, 0);
  TXFrmTools.SetValue(EditSrcMaxExpInitSpeed, 0);
  TXFrmTools.SetValue(EditSrcSleepTime, 0);
  TXFrmTools.SetValue(EditBThorFXTarget, '');
  TXFrmTools.SetValue(EditBThorFXOffset, '');
  TXFrmTools.SetValue(EditBThorFXGlowSize, 0);
  TXFrmTools.SetValue(EditBThorFXCoreSize, 0);
  TXFrmTools.SetValue(EditBThorFXVibrate, 0);
  TXFrmTools.SetValue(EditBThorFXInnerColor, '');
  TXFrmTools.SetValue(EditBThorFXOuterColor, '');
  TXFrmTools.SetValue(EditBThorFXCoreColor, '');
  TXFrmTools.SetValue(CheckBoxBThorFXCore, False);
  TXFrmTools.SetValue(CheckBoxBThorFXGlow, False);
  TXFrmTools.SetValue(EditBThorFXWildness, 0);
  TXFrmTools.SetValue(CheckBoxBThorFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBThorFXZTest, False);
  TXFrmTools.SetValue(EditBThorFXOnCalcPointState, '');
  TXFrmTools.SetValue(ComboBoxBThorFXCoreBlendingMode, -1);
  TXFrmTools.SetValue(ComboBoxBThorFXGlowBlendingMode, -1);
  TXFrmTools.SetValue(CheckBoxBFountainFXActived, False);
  TXFrmTools.SetValue(EditBFountainFXMaxParticles, 0);
  TXFrmTools.SetValue(EditBFountainFXAddPerTime, 0);
  TXFrmTools.SetValue(EditBFountainFXDelPerTime, 0);
  TXFrmTools.SetValue(EditBFountainFXVelocityMax, 0);
  TXFrmTools.SetValue(EditBFountainFXVelocityMin, 0);
  TXFrmTools.SetValue(EditBFountainFXAngleStartMax, 0);
  TXFrmTools.SetValue(EditBFountainFXAngleStartMin, 0);
  TXFrmTools.SetValue(EditBFountainFXFloor, 0);
  TXFrmTools.SetValue(EditBFountainFXPositionDispersion, 0);
  TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, '');
  TXFrmTools.SetValue(EditBFountainFXOffset, '');
  TXFrmTools.SetValue(EditBFountainFXScaleFactor, '');
  TXFrmTools.SetValue(EditBFountainFXDirection, '');
  TXFrmTools.SetValue(EditBFountainFXUp, '');
  TXFrmTools.SetValue(EditBFountainFXFountainSizeMin, 0);
  TXFrmTools.SetValue(EditBFountainFXFountainSizeMax, 0);
  TXFrmTools.SetValue(EditBFountainFXParticlesSizeMax, 0);
  TXFrmTools.SetValue(EditBFountainFXParticlesSizeMin, 0);
  TXFrmTools.SetValue(EditBFountainFXBoundingFactorMax, 0);
  TXFrmTools.SetValue(EditBFountainFXBoundingFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXParticleMassMin, 0);
  TXFrmTools.SetValue(EditBFountainFXParticleMassMax, 0);
  TXFrmTools.SetValue(EditBFountainFXTimesFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXTimesFactorMax, 0);
  TXFrmTools.SetValue(EditBFountainFXLifeFactorMin, 0);
  TXFrmTools.SetValue(EditBFountainFXLifeFactorMax, 0);
  TXFrmTools.SetValue(CheckBoxBFountainFXBounding, False);
  TXFrmTools.SetValue(EditBFountainFXColorStart, '');
  TXFrmTools.SetValue(EditBFountainFXColorEnd, '');
  TXFrmTools.SetValue(CheckBoxBFountainFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBFountainFXZTest, False);
  TXFrmTools.SetValue(ComboBoxBFountainFXBlendingMode, -1);
  TXFrmTools.SetValue(ComboBoxBFountainFXSpritesPerTexture, -1);
  TXFrmTools.SetValue(EditBFountainFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBFountainFXGravity, 0);
  TXFrmTools.SetValue(EditBFountainFXStartScale, 0);
  TXFrmTools.SetValue(EditBFountainFXStopScale, 0);
  TXFrmTools.SetValue(EditBFountainFXPowerScale, 0);
  TXFrmTools.SetValue(EditBFountainFXPowerColor, 0);
  TXFrmTools.SetValue(EditBTrailFXVertLimit, 0);
  TXFrmTools.SetValue(EditBTrailFXTimeLimit, 0);
  TXFrmTools.SetValue(EditBTrailFXMinDistance, 0);
  TXFrmTools.SetValue(EditBTrailFXAlpha, 0);
  TXFrmTools.SetValue(CheckBoxBTrailFXAlphaFade, False);
  TXFrmTools.SetValue(EditBTrailFXUVScale, 0);
  TXFrmTools.SetValue(ComboBoxBTrailFXMarkStyle, -1);
  TXFrmTools.SetValue(EditBTrailFXMarkWidth, 0);
  TXFrmTools.SetValue(CheckBoxBTrailFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBTrailFXZWrite, False);
  TXFrmTools.SetValue(CheckBoxBTrailFXZTest, False);
  TXFrmTools.SetValue(EditBTrailFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBTrailFXPosition, '');
  TXFrmTools.SetValue(EditBTrailFXDirection, '');
  TXFrmTools.SetValue(EditBTrailFXUp, '');
  TXFrmTools.SetValue(CheckBoxBTrailFXUVRepeat, False);
  TXFrmTools.SetValue(EditBAtmosphereFXSlices, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXOpacity, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXAtmosphereRadius, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXPlanetRadius, 0);
  TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, '');
  TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, '');
  TXFrmTools.SetValue(ComboBoxBAtmosphereFXBlendingMode, -1);
  TXFrmTools.SetValue(EditBAtmosphereFXPosition, '');
  TXFrmTools.SetValue(CheckBoxBAtmosphereFXVisible, False);
  TXFrmTools.SetValue(EditBSpriteFXWidth, 0);
  TXFrmTools.SetValue(EditBSpriteFXHeight, 0);
  TXFrmTools.SetValue(EditBSpriteFXRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaChannel, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXNoZWrite, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXNoZTest, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorU, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorV, False);
  TXFrmTools.SetValue(EditBSpriteFXStartColor, '');
  TXFrmTools.SetValue(EditBSpriteFXLifeColor, '');
  TXFrmTools.SetValue(EditBSpriteFXEndColor, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXUseLifeColor, False);
  TXFrmTools.SetValue(EditBSpriteFXLibMaterialName, '');
  TXFrmTools.SetValue(EditBSpriteFXStartTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXLifeTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXOnEndTimeState, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXOnEndTimeFree, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoop, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoopBackward, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXTimeBounceBackward, False);
  TXFrmTools.SetValue(EditBSpriteFXPosition, '');
  TXFrmTools.SetValue(EditBSpriteFXScale, '');
  TXFrmTools.SetValue(EditBSpriteFXDirection, '');
  TXFrmTools.SetValue(EditBSpriteFXUp, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXVisible, False);
  TXFrmTools.SetValue(EditBSpriteFXStartPower, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndPower, 0);
  TXFrmTools.SetValue(EditBSpriteFXTurn, 0);
  TXFrmTools.SetValue(EditBSpriteFXStartScale, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndScale, 0);
  TXFrmTools.SetValue(EditBSpriteFXStartRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXEndRotation, 0);
  TXFrmTools.SetValue(EditBSpriteFXSleepTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXBirthTime, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpScale, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpRotation, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpPosition, False);
  TXFrmTools.SetValue(EditBSpriteFXStartPosition, '');
  TXFrmTools.SetValue(EditBSpriteFXEndPosition, '');
  TXFrmTools.SetValue(CheckBoxBSpriteFXLerpAround, False);
  TXFrmTools.SetValue(EditBSpriteFXTexScale, '');
  TXFrmTools.SetValue(EditBSpriteFXTexScroll, '');
  TXFrmTools.SetValue(EditBSpriteFXTexOffset, '');
  TXFrmTools.SetValue(EditBSpriteFXTurnTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXScrollTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaStartFactor, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaEndFactor, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaTime, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaDelta, 0);
  TXFrmTools.SetValue(EditBSpriteFXAlphaPower, 0);
  TXFrmTools.SetValue(CheckBoxBSpriteFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaReset, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaDisabled, False);
  TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaInvisible, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
  TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXInterval, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationIndex, 0);
  TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationMode, -1);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXPixelRatio, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXRotation, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorU, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorV, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXFrameRate, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXVisible, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnFrameState, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndFrameState, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnStartFrameState, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZWrite, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZTest, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXUseLifeColor, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndTimeState, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoop, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXOnEndTimeFree, False);
  ListBoxBAnimatedSpriteFXAnimations.Clear;
  ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPower, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPower, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXTurn, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartScale, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndScale, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartRotation, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndRotation, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXSleepTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXBirthTime, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpScale, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpRotation, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpPosition, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, '');
  TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, '');
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpAround, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoopBackward, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeBounceBackward, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXTurnTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaStartFactor, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaEndFactor, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaTime, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaDelta, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaPower, 0);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXEnabled, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaReset, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaDisabled, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaInvisible, False);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAligned, False);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedX, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedY, 1);
  TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAlignedToCamera, True);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamDir, 0);
  TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, '');
end;

procedure TFormPFXSourceEditor.FillControls;
var
  Mode: TBlendingMode;
  I: Integer;
  Animation: TSpriteAnimation;
  Frame: TSpriteAnimFrame;
  ManagerName: string;
begin
  if SelectedData <> nil then
  begin
    ManagerName := '';
    if SourceActive then
    begin
      EditLibSourceID.Enabled := True;
      TXFrmTools.SetValue(EditLibSourceID, SelectedSource.LibSourceID);
      TXFrmTools.SetValue(EditLibSourceName, SelectedSource.LibSourceName);
    end
    else
    begin
      EditLibSourceID.Enabled := False;
      TXFrmTools.SetValue(EditLibSourceID, '');
      TXFrmTools.SetValue(EditLibSourceName, SelectedData.Name);
    end;
    ComboBoxLibManager.Clear;
    if SourceActive then
    begin
      ComboBoxLibManager.Enabled := True;
      for I := 0 to FLibrary.PFXCollection.Count - 1 do
        ComboBoxLibManager.Items.Add(FLibrary.PFXCollection.GetItems(I).Name);
      if SelectedSource.PFXItem <> nil then
        TXFrmTools.SetValue(ComboBoxLibManager, SelectedSource.PFXItem.Index)
      else TXFrmTools.SetValue(ComboBoxLibManager, -1);
    end
    else
    begin
      ComboBoxLibManager.Enabled := False;
      TXFrmTools.SetValue(ComboBoxLibManager, -1);
    end;
    if SelectedData is TOSWSourcePFXEffect then
    begin
      TXFrmTools.SetValue(EditSrcInitialVelocity, TOSWSourcePFXEffect(SelectedData).InitialVelocity.AsString);
      TXFrmTools.SetValue(EditSrcVelocityDispersion, TOSWSourcePFXEffect(SelectedData).VelocityDispersion, '%0.4f');
      TXFrmTools.SetValue(EditSrcInitialPosition, TOSWSourcePFXEffect(SelectedData).InitialPosition.AsString);
      TXFrmTools.SetValue(EditSrcPositionDispersion, TOSWSourcePFXEffect(SelectedData).PositionDispersion, '%0.4f');
      TXFrmTools.SetValue(EditSrcPositionDispersionRange, TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.AsString);
      TXFrmTools.SetValue(EditSrcParticleInterval, TOSWSourcePFXEffect(SelectedData).ParticleInterval, '%0.4f');
      TXFrmTools.SetValue(ComboBoxSrcVelocityMode, Ord(TOSWSourcePFXEffect(SelectedData).VelocityMode));
      TXFrmTools.SetValue(ComboBoxSrcDispersionMode, Ord(TOSWSourcePFXEffect(SelectedData).DispersionMode));
      TXFrmTools.SetValue(EditSrcRotationDispersion, TOSWSourcePFXEffect(SelectedData).RotationDispersion, '%0.4f');
      TXFrmTools.SetValue(CheckBoxSrcEnabled, TOSWSourcePFXEffect(SelectedData).Enabled);
      TXFrmTools.SetValue(CheckBoxSrcDisabledIfOwnerInvisible, TOSWSourcePFXEffect(SelectedData).DisabledIfOwnerInvisible);
      TXFrmTools.SetValue(EditSrcEffectScale, TOSWSourcePFXEffect(SelectedData).EffectScale, '%0.4f');
      TXFrmTools.SetValue(EditSrcLifeTime, TOSWSourcePFXEffect(SelectedData).LifeTime, '%0.4f');
      TXFrmTools.SetValue(ComboBoxSrcProgressMode, Ord(TOSWSourcePFXEffect(SelectedData).ProgressMode));
      TXFrmTools.SetValue(ComboBoxSrcPositionMode, Ord(TOSWSourcePFXEffect(SelectedData).PositionMode));
      TXFrmTools.SetValue(EditSrcExpNumbParticles, TOSWSourcePFXEffect(SelectedData).ExpNumbParticles);
      TXFrmTools.SetValue(EditSrcMinExpInitSpeed, TOSWSourcePFXEffect(SelectedData).MinExpInitSpeed, '%0.4f');
      TXFrmTools.SetValue(EditSrcMaxExpInitSpeed, TOSWSourcePFXEffect(SelectedData).MaxExpInitSpeed, '%0.4f');
      TXFrmTools.SetValue(EditSrcSleepTime, TOSWSourcePFXEffect(SelectedData).SleepTime, '%0.4f');
      if TOSWSourcePFXEffect(SelectedData).FManager <> nil then
        ManagerName := TOSWSourcePFXEffect(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBThorFX then
    begin
      TXFrmTools.SetValue(EditBThorFXTarget, TOSWBThorFX(SelectedData).Target.AsString);
      TXFrmTools.SetValue(EditBThorFXOffset, TOSWBThorFX(SelectedData).Offset.AsString);
      TXFrmTools.SetValue(EditBThorFXGlowSize, TOSWBThorFX(SelectedData).GlowSize, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXCoreSize, TOSWBThorFX(SelectedData).CoreSize, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXVibrate, TOSWBThorFX(SelectedData).Vibrate, '%0.4f');
      TXFrmTools.SetValue(EditBThorFXInnerColor, TOSWBThorFX(SelectedData).InnerColor.AsString);
      TXFrmTools.SetValue(EditBThorFXOuterColor, TOSWBThorFX(SelectedData).OuterColor.AsString);
      TXFrmTools.SetValue(EditBThorFXCoreColor, TOSWBThorFX(SelectedData).CoreColor.AsString);
      TXFrmTools.SetValue(CheckBoxBThorFXCore, TOSWBThorFX(SelectedData).Core);
      TXFrmTools.SetValue(CheckBoxBThorFXGlow, TOSWBThorFX(SelectedData).Glow);
      TXFrmTools.SetValue(EditBThorFXWildness, TOSWBThorFX(SelectedData).Wildness, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBThorFXZWrite, TOSWBThorFX(SelectedData).ZWrite);
      TXFrmTools.SetValue(CheckBoxBThorFXZTest, TOSWBThorFX(SelectedData).ZTest);
      TXFrmTools.SetValue(EditBThorFXOnCalcPointState, TOSWBThorFX(SelectedData).OnCalcPointState);
      ComboBoxBThorFXCoreBlendingMode.Items.Clear;
      ComboBoxBThorFXGlowBlendingMode.Items.Clear;
      for Mode := Low(TBlendingMode) to High(TBlendingMode) do
      begin
        ComboBoxBThorFXCoreBlendingMode.Items.Add(cTBlendingMode[Ord(Mode)]);
        ComboBoxBThorFXGlowBlendingMode.Items.Add(cTBlendingMode[Ord(Mode)]);
      end;
      TXFrmTools.SetValue(ComboBoxBThorFXCoreBlendingMode, Ord(TOSWBThorFX(SelectedData).CoreBlendingMode));
      TXFrmTools.SetValue(ComboBoxBThorFXGlowBlendingMode, Ord(TOSWBThorFX(SelectedData).GlowBlendingMode));
      if TOSWBThorFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBThorFX(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBFountainFX then
    begin
      TXFrmTools.SetValue(CheckBoxBFountainFXActived, TOSWBFountainFX(SelectedData).FActived);
      TXFrmTools.SetValue(EditBFountainFXMaxParticles, TOSWBFountainFX(SelectedData).FMaxParticles);
      TXFrmTools.SetValue(EditBFountainFXAddPerTime, TOSWBFountainFX(SelectedData).FAddPerTime);
      TXFrmTools.SetValue(EditBFountainFXDelPerTime, TOSWBFountainFX(SelectedData).FDelPerTime);
      TXFrmTools.SetValue(EditBFountainFXVelocityMax, TOSWBFountainFX(SelectedData).FVelocityMax);
      TXFrmTools.SetValue(EditBFountainFXVelocityMin, TOSWBFountainFX(SelectedData).FVelocityMin);
      TXFrmTools.SetValue(EditBFountainFXAngleStartMax, TOSWBFountainFX(SelectedData).FAngleStartMax);
      TXFrmTools.SetValue(EditBFountainFXAngleStartMin, TOSWBFountainFX(SelectedData).FAngleStartMin);
      TXFrmTools.SetValue(EditBFountainFXFloor, TOSWBFountainFX(SelectedData).FFloor, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPositionDispersion, TOSWBFountainFX(SelectedData).FPositionDispersion, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FPositionDispersionRange[0],
         TOSWBFountainFX(SelectedData).FPositionDispersionRange[1],
         TOSWBFountainFX(SelectedData).FPositionDispersionRange[2]]));
      TXFrmTools.SetValue(EditBFountainFXOffset, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FOffset[0],
         TOSWBFountainFX(SelectedData).FOffset[1],
         TOSWBFountainFX(SelectedData).FOffset[2]]));
      TXFrmTools.SetValue(EditBFountainFXScaleFactor, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FScaleFactor[0],
         TOSWBFountainFX(SelectedData).FScaleFactor[1],
         TOSWBFountainFX(SelectedData).FScaleFactor[2]]));
      TXFrmTools.SetValue(EditBFountainFXDirection, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FDirection[0],
         TOSWBFountainFX(SelectedData).FDirection[1],
         TOSWBFountainFX(SelectedData).FDirection[2]]));
      TXFrmTools.SetValue(EditBFountainFXUp, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FUp[0],
         TOSWBFountainFX(SelectedData).FUp[1],
         TOSWBFountainFX(SelectedData).FUp[2]]));
      TXFrmTools.SetValue(EditBFountainFXFountainSizeMin, TOSWBFountainFX(SelectedData).FFountainSizeMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXFountainSizeMax, TOSWBFountainFX(SelectedData).FFountainSizeMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticlesSizeMax, TOSWBFountainFX(SelectedData).FParticlesSizeMax);
      TXFrmTools.SetValue(EditBFountainFXParticlesSizeMin, TOSWBFountainFX(SelectedData).FParticlesSizeMin);
      TXFrmTools.SetValue(EditBFountainFXBoundingFactorMax, TOSWBFountainFX(SelectedData).FBoundingFactorMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXBoundingFactorMin, TOSWBFountainFX(SelectedData).FBoundingFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticleMassMin, TOSWBFountainFX(SelectedData).FParticleMassMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXParticleMassMax, TOSWBFountainFX(SelectedData).FParticleMassMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXTimesFactorMin, TOSWBFountainFX(SelectedData).FTimesFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXTimesFactorMax, TOSWBFountainFX(SelectedData).FTimesFactorMax, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXLifeFactorMin, TOSWBFountainFX(SelectedData).FLifeFactorMin, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXLifeFactorMax, TOSWBFountainFX(SelectedData).FLifeFactorMax, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBFountainFXBounding, TOSWBFountainFX(SelectedData).FBounding);
      TXFrmTools.SetValue(EditBFountainFXColorStart, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FColorStart[0],
         TOSWBFountainFX(SelectedData).FColorStart[1],
         TOSWBFountainFX(SelectedData).FColorStart[2],
         TOSWBFountainFX(SelectedData).FColorStart[3]]));
      TXFrmTools.SetValue(EditBFountainFXColorEnd, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FColorEnd[0],
         TOSWBFountainFX(SelectedData).FColorEnd[1],
         TOSWBFountainFX(SelectedData).FColorStart[2],
         TOSWBFountainFX(SelectedData).FColorStart[3]]));
      TXFrmTools.SetValue(CheckBoxBFountainFXZWrite, TOSWBFountainFX(SelectedData).FZWrite);
      TXFrmTools.SetValue(CheckBoxBFountainFXZTest, TOSWBFountainFX(SelectedData).FZTest);
      TXFrmTools.SetValue(ComboBoxBFountainFXBlendingMode, Ord(TOSWBFountainFX(SelectedData).FBlendingMode));
      TXFrmTools.SetValue(ComboBoxBFountainFXSpritesPerTexture, Ord(TOSWBFountainFX(SelectedData).FSpritesPerTexture));
      TXFrmTools.SetValue(EditBFountainFXLibMaterialName, TOSWBFountainFX(SelectedData).FLibMaterialName);
      TXFrmTools.SetValue(EditBFountainFXGravity, TOSWBFountainFX(SelectedData).FGravity, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXStartScale, TOSWBFountainFX(SelectedData).FStartScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXStopScale, TOSWBFountainFX(SelectedData).FStopScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPowerScale, TOSWBFountainFX(SelectedData).FPowerScale, '%0.4f');
      TXFrmTools.SetValue(EditBFountainFXPowerColor, TOSWBFountainFX(SelectedData).FPowerColor, '%0.4f');
      if TOSWBFountainFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBFountainFX(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBTrailFX then
    begin
      TXFrmTools.SetValue(EditBTrailFXVertLimit, TOSWBTrailFX(SelectedData).FTrail.VertLimit);
      TXFrmTools.SetValue(EditBTrailFXTimeLimit, TOSWBTrailFX(SelectedData).FTrail.TimeLimit, '%0.4f');
      TXFrmTools.SetValue(EditBTrailFXMinDistance, TOSWBTrailFX(SelectedData).FTrail.MinDistance, '%0.4f');
      TXFrmTools.SetValue(EditBTrailFXAlpha, TOSWBTrailFX(SelectedData).FTrail.Alpha, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBTrailFXAlphaFade, TOSWBTrailFX(SelectedData).FTrail.AlphaFade);
      TXFrmTools.SetValue(EditBTrailFXUVScale, TOSWBTrailFX(SelectedData).FTrail.UVScale, '%0.4f');
      TXFrmTools.SetValue(ComboBoxBTrailFXMarkStyle, Ord(TOSWBTrailFX(SelectedData).FTrail.MarkStyle));
      TXFrmTools.SetValue(EditBTrailFXMarkWidth, TOSWBTrailFX(SelectedData).FTrail.MarkWidth, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBTrailFXEnabled, TOSWBTrailFX(SelectedData).FTrail.Enabled);
      TXFrmTools.SetValue(CheckBoxBTrailFXZWrite, TOSWBTrailFX(SelectedData).FTrail.ZWrite);
      TXFrmTools.SetValue(CheckBoxBTrailFXZTest, TOSWBTrailFX(SelectedData).FTrail.ZTest);
      TXFrmTools.SetValue(EditBTrailFXLibMaterialName, TOSWBTrailFX(SelectedData).FTrail.Material.LibMaterialName);
      TXFrmTools.SetValue(EditBTrailFXPosition, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Position.X,
         TOSWBTrailFX(SelectedData).FTrail.Position.Y,
         TOSWBTrailFX(SelectedData).FTrail.Position.Z]));
      TXFrmTools.SetValue(EditBTrailFXDirection, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Direction.X,
         TOSWBTrailFX(SelectedData).FTrail.Direction.Y,
         TOSWBTrailFX(SelectedData).FTrail.Direction.Z]));
      TXFrmTools.SetValue(EditBTrailFXUp, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Up.X,
         TOSWBTrailFX(SelectedData).FTrail.Up.Y,
         TOSWBTrailFX(SelectedData).FTrail.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBTrailFXUVRepeat, TOSWBTrailFX(SelectedData).FTrail.UVRepeat);
      if TOSWBTrailFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBTrailFX(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBAtmosphereFX then
    begin
      TXFrmTools.SetValue(EditBAtmosphereFXSlices, TOSWBAtmosphereFX(SelectedData).FAtmosphere.Slices);
      TXFrmTools.SetValue(EditBAtmosphereFXOpacity, TOSWBAtmosphereFX(SelectedData).FAtmosphere.Opacity, '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXAtmosphereRadius, TOSWBAtmosphereFX(SelectedData).FAtmosphere.AtmosphereRadius, '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXPlanetRadius, TOSWBAtmosphereFX(SelectedData).FAtmosphere.PlanetRadius, '%0.4f');
      TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[0],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[1],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[2],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[3]]));
      TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[0],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[1],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[2],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[3]]));
      TXFrmTools.SetValue(ComboBoxBAtmosphereFXBlendingMode, Ord(TOSWBAtmosphereFX(SelectedData).FAtmosphere.BlendingMode));
      TXFrmTools.SetValue(EditBAtmosphereFXPosition, Format('(%g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.X,
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Y,
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Z]));
      TXFrmTools.SetValue(CheckBoxBAtmosphereFXVisible, TOSWBAtmosphereFX(SelectedData).FAtmosphere.Visible);
      if TOSWBAtmosphereFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBAtmosphereFX(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBSpriteFX then
    begin
      TXFrmTools.SetValue(EditBSpriteFXWidth, TOSWBSpriteFX(SelectedData).FSprite.Width, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXHeight, TOSWBSpriteFX(SelectedData).FSprite.Height, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXRotation, TOSWBSpriteFX(SelectedData).FSprite.Rotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaChannel, TOSWBSpriteFX(SelectedData).FSprite.AlphaChannel, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXNoZWrite, TOSWBSpriteFX(SelectedData).FSprite.NoZWrite);
      TXFrmTools.SetValue(CheckBoxBSpriteFXNoZTest, TOSWBSpriteFX(SelectedData).FSprite.NoZTest);
      TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorU, TOSWBSpriteFX(SelectedData).FSprite.MirrorU);
      TXFrmTools.SetValue(CheckBoxBSpriteFXMirrorV, TOSWBSpriteFX(SelectedData).FSprite.MirrorV);
      TXFrmTools.SetValue(EditBSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[3]]));
      TXFrmTools.SetValue(EditBSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[3]]));
      TXFrmTools.SetValue(EditBSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[3]]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXUseLifeColor, TOSWBSpriteFX(SelectedData).FSprite.UseLifeColor);
      TXFrmTools.SetValue(EditBSpriteFXLibMaterialName, TOSWBSpriteFX(SelectedData).FSprite.Material.LibMaterialName);
      TXFrmTools.SetValue(EditBSpriteFXStartTime, TOSWBSpriteFX(SelectedData).FSprite.StartTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXLifeTime, TOSWBSpriteFX(SelectedData).FSprite.LifeTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndTime, TOSWBSpriteFX(SelectedData).FSprite.EndTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXOnEndTimeState, TOSWBSpriteFX(SelectedData).FOnEndTimeState);
      TXFrmTools.SetValue(CheckBoxBSpriteFXOnEndTimeFree, TOSWBSpriteFX(SelectedData).FOnEndTimeFree);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoop, TOSWBSpriteFX(SelectedData).FSprite.TimeLoop);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeLoopBackward, TOSWBSpriteFX(SelectedData).FSprite.TimeLoopBackward);
      TXFrmTools.SetValue(CheckBoxBSpriteFXTimeBounceBackward, TOSWBSpriteFX(SelectedData).FSprite.TimeBounceBackward);
      TXFrmTools.SetValue(EditBSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Position.X,
         TOSWBSpriteFX(SelectedData).FSprite.Position.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Position.Z]));
      TXFrmTools.SetValue(EditBSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Scale.X,
         TOSWBSpriteFX(SelectedData).FSprite.Scale.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Scale.Z]));
      TXFrmTools.SetValue(EditBSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Direction.X,
         TOSWBSpriteFX(SelectedData).FSprite.Direction.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Direction.Z]));
      TXFrmTools.SetValue(EditBSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Up.X,
         TOSWBSpriteFX(SelectedData).FSprite.Up.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXVisible, TOSWBSpriteFX(SelectedData).FSprite.Visible);
      TXFrmTools.SetValue(EditBSpriteFXStartPower, TOSWBSpriteFX(SelectedData).FSprite.StartPower, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndPower, TOSWBSpriteFX(SelectedData).FSprite.EndPower, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXTurn, TOSWBSpriteFX(SelectedData).FSprite.Turn, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXStartScale, TOSWBSpriteFX(SelectedData).FSprite.StartScale, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndScale, TOSWBSpriteFX(SelectedData).FSprite.EndScale, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXStartRotation, TOSWBSpriteFX(SelectedData).FSprite.StartRotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXEndRotation, TOSWBSpriteFX(SelectedData).FSprite.EndRotation, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXSleepTime, TOSWBSpriteFX(SelectedData).FSprite.SleepTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXBirthTime, TOSWBSpriteFX(SelectedData).FSprite.BirthTime, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpScale, TOSWBSpriteFX(SelectedData).FSprite.LerpScale);
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpRotation, TOSWBSpriteFX(SelectedData).FSprite.LerpRotation);
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpPosition, TOSWBSpriteFX(SelectedData).FSprite.FLerpPosition);
      TXFrmTools.SetValue(EditBSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[0],
         TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[1],
         TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[2]]));
      TXFrmTools.SetValue(EditBSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[0],
         TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[1],
         TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[2]]));
      TXFrmTools.SetValue(CheckBoxBSpriteFXLerpAround, TOSWBSpriteFX(SelectedData).FSprite.FLerpAround);
      TXFrmTools.SetValue(EditBSpriteFXTexScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexScale[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScale[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScale[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTexScroll, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTexOffset, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[2]]));
      TXFrmTools.SetValue(EditBSpriteFXTurnTime, TOSWBSpriteFX(SelectedData).FSprite.TurnTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXScrollTime, TOSWBSpriteFX(SelectedData).FSprite.ScrollTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaStartFactor, TOSWBSpriteFX(SelectedData).FSprite.AlphaStartFactor, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaEndFactor, TOSWBSpriteFX(SelectedData).FSprite.AlphaEndFactor, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaTime, TOSWBSpriteFX(SelectedData).FSprite.AlphaTime, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaDelta, TOSWBSpriteFX(SelectedData).FSprite.AlphaDelta, '%0.4f');
      TXFrmTools.SetValue(EditBSpriteFXAlphaPower, TOSWBSpriteFX(SelectedData).FSprite.AlphaPower, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBSpriteFXEnabled, TOSWBSpriteFX(SelectedData).FSprite.Enabled);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaReset, TOSWBSpriteFX(SelectedData).FSprite.AlphaReset);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaDisabled, TOSWBSpriteFX(SelectedData).FSprite.AlphaDisabled);
      TXFrmTools.SetValue(CheckBoxBSpriteFXAlphaInvisible, TOSWBSpriteFX(SelectedData).FSprite.AlphaInvisible);
      if TOSWBSpriteFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBSpriteFX(SelectedData).FManager.LibManagerName;
    end;
    if SelectedData is TOSWBAnimatedSpriteFX then
    begin
      Animation := SelectedAnimation;
      Frame := SelectedFrame;
      ListBoxBAnimatedSpriteFXAnimations.Clear;
      for I := 0 to TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.FCount - 1 do
        ListBoxBAnimatedSpriteFXAnimations.Items.Add(IntToStr(I));
      if Animation <> nil then ListBoxBAnimatedSpriteFXAnimations.ItemIndex := Animation.Index;
      ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
      if Animation <> nil then
      begin
        for I := 0 to Animation.Frames.FCount - 1 do
          ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
        if Frame <> nil then ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := Frame.Index;
      end;
      if SelectedAnimation = nil then
      begin
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
        TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
      end
      else
      begin
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, SelectedAnimation.CurrentFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, SelectedAnimation.StartFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, SelectedAnimation.EndFrame);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, SelectedAnimation.FrameWidth);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, SelectedAnimation.FrameHeight);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, SelectedAnimation.LibMaterialName);
        if SelectedFrame = nil then
        begin
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
        end
        else
        begin
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SelectedFrame.OffsetX);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SelectedFrame.OffsetY);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SelectedFrame.Width);
          TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SelectedFrame.Height);
        end;
        TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, Ord(SelectedAnimation.Dimensions));
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, SelectedAnimation.Interval);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, SelectedAnimation.FrameRate, '%0.4f');
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, SelectedAnimation.Margins.Left);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, SelectedAnimation.Margins.Top);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, SelectedAnimation.Margins.Right);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, SelectedAnimation.Margins.Bottom);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, SelectedAnimation.ImageWidth);
        TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, SelectedAnimation.ImageHeight);
      end;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXInterval, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Interval);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationIndex, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AnimationIndex);
      TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationMode, Ord(TOSWBAnimatedSpriteFX(SelectedData).FSprite.AnimationMode));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPixelRatio, TOSWBAnimatedSpriteFX(SelectedData).FSprite.PixelRatio);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXRotation, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Rotation, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorU, TOSWBAnimatedSpriteFX(SelectedData).FSprite.MirrorU);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXMirrorV, TOSWBAnimatedSpriteFX(SelectedData).FSprite.MirrorV);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXFrameRate, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FrameRate, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Z]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Z]));
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXVisible, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Visible);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnFrameState, TOSWBAnimatedSpriteFX(SelectedData).FOnFrameState);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndFrameState, TOSWBAnimatedSpriteFX(SelectedData).FOnEndFrameState);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnStartFrameState, TOSWBAnimatedSpriteFX(SelectedData).FOnStartFrameState);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZWrite, TOSWBAnimatedSpriteFX(SelectedData).FSprite.NoZWrite);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXNoZTest, TOSWBAnimatedSpriteFX(SelectedData).FSprite.NoZTest);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXUseLifeColor, TOSWBAnimatedSpriteFX(SelectedData).FSprite.UseLifeColor);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[3]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXOnEndTimeState, TOSWBAnimatedSpriteFX(SelectedData).FOnEndTimeState);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoop, TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeLoop);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXOnEndTimeFree, TOSWBAnimatedSpriteFX(SelectedData).FOnEndTimeFree);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPower, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartPower, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPower, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndPower, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXTurn, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Turn, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartScale, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartScale, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndScale, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndScale, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartRotation, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartRotation, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndRotation, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndRotation, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXSleepTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.SleepTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXBirthTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.BirthTime, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpScale, TOSWBAnimatedSpriteFX(SelectedData).FSprite.LerpScale);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpRotation, TOSWBAnimatedSpriteFX(SelectedData).FSprite.LerpRotation);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpPosition, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FLerpPosition);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[2]]));
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[2]]));
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXLerpAround, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FLerpAround);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeLoopBackward, TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeLoopBackward);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXTimeBounceBackward, TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeBounceBackward);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXTurnTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.TurnTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaStartFactor, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaStartFactor, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaEndFactor, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaEndFactor, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaTime, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaTime, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaDelta, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaDelta, '%0.4f');
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAlphaPower, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaPower, '%0.4f');
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXEnabled, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Enabled);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaReset, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaReset);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaDisabled, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaDisabled);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAlphaInvisible, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaInvisible);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAligned, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAligned);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedX, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedY, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedY);
      TXFrmTools.SetValue(CheckBoxBAnimatedSpriteFXAxisAlignedToCamera, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamera);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamDir, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamDir);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[2]]));
      if TOSWBAnimatedSpriteFX(SelectedData).FManager <> nil then
        ManagerName := TOSWBAnimatedSpriteFX(SelectedData).FManager.LibManagerName;
    end;
    if (ManagerName <> '') and EffectActive then
    begin
      ComboBoxLibManager.Enabled := True;
      ComboBoxLibManager.Items.Add(ManagerName);
      TXFrmTools.SetValue(ComboBoxLibManager, 0);
    end;
    EnableControls;
  end
  else
  begin
    DisableControls;
    if SelectedSource <> nil then
    begin
      PanelTop.Enabled := True;
      EditLibSourceID.Enabled := True;
      EditLibSourceName.Enabled := True;
      ComboBoxLibManager.Enabled := True;
      TXFrmTools.SetValue(EditLibSourceID, SelectedSource.LibSourceID);
      TXFrmTools.SetValue(EditLibSourceName, SelectedSource.LibSourceName);
      ComboBoxLibManager.Clear;
      for I := 0 to FLibrary.PFXCollection.Count - 1 do
        ComboBoxLibManager.Items.Add(FLibrary.PFXCollection.GetItems(I).Name);
      if SelectedSource.PFXItem <> nil then
        TXFrmTools.SetValue(ComboBoxLibManager, SelectedSource.PFXItem.Index);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EnableControls;
var
  Active: Boolean;
begin
  PanelTop.Enabled := True;
  GroupBoxSourcePFXEffect.Enabled := True;
  GroupBoxBThorFX.Enabled := True;
  GroupBoxBFountainFX.Enabled := True;
  GroupBoxBTrailFX.Enabled := True;
  GroupBoxBAtmosphereFX.Enabled := True;
  GroupBoxBSpriteFX.Enabled := True;
  GroupBoxBAnimatedSpriteFX.Enabled := True;
  if IsSource then Active := True else Active := False;
  EditSrcInitialVelocity.Enabled := Active;
  EditSrcVelocityDispersion.Enabled := Active;
  EditSrcInitialPosition.Enabled := Active;
  EditSrcPositionDispersion.Enabled := Active;
  EditSrcPositionDispersionRange.Enabled := Active;
  EditSrcParticleInterval.Enabled := Active;
  ComboBoxSrcVelocityMode.Enabled := Active;
  ComboBoxSrcDispersionMode.Enabled := Active;
  EditSrcRotationDispersion.Enabled := Active;
  CheckBoxSrcEnabled.Enabled := Active;
  CheckBoxSrcDisabledIfOwnerInvisible.Enabled := Active;
  EditSrcEffectScale.Enabled := Active;
  EditSrcLifeTime.Enabled := Active;
  ComboBoxSrcProgressMode.Enabled := Active;
  ComboBoxSrcPositionMode.Enabled := Active;
  EditSrcExpNumbParticles.Enabled := Active;
  EditSrcMinExpInitSpeed.Enabled := Active;
  EditSrcMaxExpInitSpeed.Enabled := Active;
  EditSrcSleepTime.Enabled := Active;
  ButtonSrcInitialVelocity.Enabled := Active;
  ButtonSrcInitialPosition.Enabled := Active;
  ButtonSrcPositionDispersionRange.Enabled := Active;
  if IsThor then Active := True else Active := False;
  EditBThorFXTarget.Enabled := Active;
  EditBThorFXOffset.Enabled := Active;
  EditBThorFXGlowSize.Enabled := Active;
  EditBThorFXCoreSize.Enabled := Active;
  EditBThorFXVibrate.Enabled := Active;
  EditBThorFXInnerColor.Enabled := Active;
  EditBThorFXOuterColor.Enabled := Active;
  EditBThorFXCoreColor.Enabled := Active;
  CheckBoxBThorFXCore.Enabled := Active;
  CheckBoxBThorFXGlow.Enabled := Active;
  EditBThorFXWildness.Enabled := Active;
  CheckBoxBThorFXZWrite.Enabled := Active;
  CheckBoxBThorFXZTest.Enabled := Active;
  EditBThorFXOnCalcPointState.Enabled := Active;
  ComboBoxBThorFXCoreBlendingMode.Enabled := Active;
  ComboBoxBThorFXGlowBlendingMode.Enabled := Active;
  ButtonBThorFXTarget.Enabled := Active;
  ButtonBThorFXOffset.Enabled := Active;
  ButtonBThorFXInnerColor.Enabled := Active;
  ButtonBThorFXOuterColor.Enabled := Active;
  ButtonBThorFXCoreColor.Enabled := Active;
  if IsFountain then Active := True else Active := False;
  CheckBoxBFountainFXActived.Enabled := Active;
  EditBFountainFXMaxParticles.Enabled := Active;
  EditBFountainFXAddPerTime.Enabled := Active;
  EditBFountainFXDelPerTime.Enabled := Active;
  EditBFountainFXVelocityMax.Enabled := Active;
  EditBFountainFXVelocityMin.Enabled := Active;
  EditBFountainFXAngleStartMax.Enabled := Active;
  EditBFountainFXAngleStartMin.Enabled := Active;
  EditBFountainFXFloor.Enabled := Active;
  EditBFountainFXPositionDispersion.Enabled := Active;
  EditBFountainFXPositionDispersionRange.Enabled := Active;
  EditBFountainFXOffset.Enabled := Active;
  EditBFountainFXScaleFactor.Enabled := Active;
  EditBFountainFXDirection.Enabled := Active;
  EditBFountainFXUp.Enabled := Active;
  EditBFountainFXFountainSizeMin.Enabled := Active;
  EditBFountainFXFountainSizeMax.Enabled := Active;
  EditBFountainFXParticlesSizeMax.Enabled := Active;
  EditBFountainFXParticlesSizeMin.Enabled := Active;
  EditBFountainFXBoundingFactorMax.Enabled := Active;
  EditBFountainFXBoundingFactorMin.Enabled := Active;
  EditBFountainFXParticleMassMin.Enabled := Active;
  EditBFountainFXParticleMassMax.Enabled := Active;
  EditBFountainFXTimesFactorMin.Enabled := Active;
  EditBFountainFXTimesFactorMax.Enabled := Active;
  EditBFountainFXLifeFactorMin.Enabled := Active;
  EditBFountainFXLifeFactorMax.Enabled := Active;
  CheckBoxBFountainFXBounding.Enabled := Active;
  EditBFountainFXColorStart.Enabled := Active;
  EditBFountainFXColorEnd.Enabled := Active;
  CheckBoxBFountainFXZWrite.Enabled := Active;
  CheckBoxBFountainFXZTest.Enabled := Active;
  ComboBoxBFountainFXBlendingMode.Enabled := Active;
  ComboBoxBFountainFXSpritesPerTexture.Enabled := Active;
  EditBFountainFXLibMaterialName.Enabled := Active;
  EditBFountainFXGravity.Enabled := Active;
  EditBFountainFXStartScale.Enabled := Active;
  EditBFountainFXStopScale.Enabled := Active;
  EditBFountainFXPowerScale.Enabled := Active;
  EditBFountainFXPowerColor.Enabled := Active;
  ButtonBFountainFXPositionDispersionRange.Enabled := Active;
  ButtonBFountainFXOffset.Enabled := Active;
  ButtonBFountainFXScaleFactor.Enabled := Active;
  ButtonBFountainFXDirection.Enabled := Active;
  ButtonBFountainFXUp.Enabled := Active;
  if IsTrail then Active := True else Active := False;
  EditBTrailFXVertLimit.Enabled := Active;
  EditBTrailFXTimeLimit.Enabled := Active;
  EditBTrailFXMinDistance.Enabled := Active;
  EditBTrailFXAlpha.Enabled := Active;
  CheckBoxBTrailFXAlphaFade.Enabled := Active;
  EditBTrailFXUVScale.Enabled := Active;
  ComboBoxBTrailFXMarkStyle.Enabled := Active;
  EditBTrailFXMarkWidth.Enabled := Active;
  CheckBoxBTrailFXEnabled.Enabled := Active;
  CheckBoxBTrailFXZWrite.Enabled := Active;
  CheckBoxBTrailFXZTest.Enabled := Active;
  EditBTrailFXLibMaterialName.Enabled := Active;
  EditBTrailFXPosition.Enabled := Active;
  EditBTrailFXDirection.Enabled := Active;
  EditBTrailFXUp.Enabled := Active;
  ButtonBTrailFXPosition.Enabled := Active;
  ButtonBTrailFXDirection.Enabled := Active;
  ButtonBTrailFXUp.Enabled := Active;
  CheckBoxBTrailFXUVRepeat.Enabled := Active;
  if IsAtmosphere then Active := True else Active := False;
  EditBAtmosphereFXSlices.Enabled := Active;
  EditBAtmosphereFXOpacity.Enabled := Active;
  EditBAtmosphereFXAtmosphereRadius.Enabled := Active;
  EditBAtmosphereFXPlanetRadius.Enabled := Active;
  EditBAtmosphereFXLowAtmColor.Enabled := Active;
  EditBAtmosphereFXHighAtmColor.Enabled := Active;
  ComboBoxBAtmosphereFXBlendingMode.Enabled := Active;
  EditBAtmosphereFXPosition.Enabled := Active;
  CheckBoxBAtmosphereFXVisible.Enabled := Active;
  ButtonBAtmosphereFXLowAtmColor.Enabled := Active;
  ButtonBAtmosphereFXHighAtmColor.Enabled := Active;
  if IsSprite then Active := True else Active := False;
  EditBSpriteFXWidth.Enabled := Active;
  EditBSpriteFXHeight.Enabled := Active;
  EditBSpriteFXRotation.Enabled := Active;
  EditBSpriteFXAlphaChannel.Enabled := Active;
  CheckBoxBSpriteFXNoZWrite.Enabled := Active;
  CheckBoxBSpriteFXNoZTest.Enabled := Active;
  CheckBoxBSpriteFXMirrorU.Enabled := Active;
  CheckBoxBSpriteFXMirrorV.Enabled := Active;
  EditBSpriteFXStartColor.Enabled := Active;
  EditBSpriteFXLifeColor.Enabled := Active;
  EditBSpriteFXEndColor.Enabled := Active;
  CheckBoxBSpriteFXUseLifeColor.Enabled := Active;
  EditBSpriteFXLibMaterialName.Enabled := Active;
  EditBSpriteFXStartTime.Enabled := Active;
  EditBSpriteFXLifeTime.Enabled := Active;
  EditBSpriteFXEndTime.Enabled := Active;
  EditBSpriteFXOnEndTimeState.Enabled := Active;
  CheckBoxBSpriteFXOnEndTimeFree.Enabled := Active;
  CheckBoxBSpriteFXTimeLoop.Enabled := Active;
  CheckBoxBSpriteFXTimeLoopBackward.Enabled := Active;
  CheckBoxBSpriteFXTimeBounceBackward.Enabled := Active;
  EditBSpriteFXPosition.Enabled := Active;
  EditBSpriteFXScale.Enabled := Active;
  EditBSpriteFXDirection.Enabled := Active;
  EditBSpriteFXUp.Enabled := Active;
  CheckBoxBSpriteFXVisible.Enabled := Active;
  ButtonBSpriteFXStartColor.Enabled := Active;
  ButtonBSpriteFXLifeColor.Enabled := Active;
  ButtonBSpriteFXEndColor.Enabled := Active;
  ButtonBSpriteFXPosition.Enabled := Active;
  ButtonBSpriteFXScale.Enabled := Active;
  ButtonBSpriteFXDirection.Enabled := Active;
  ButtonBSpriteFXUp.Enabled := Active;
  EditBSpriteFXStartPower.Enabled := Active;
  EditBSpriteFXEndPower.Enabled := Active;
  EditBSpriteFXTurn.Enabled := Active;
  EditBSpriteFXStartScale.Enabled := Active;
  EditBSpriteFXEndScale.Enabled := Active;
  EditBSpriteFXStartRotation.Enabled := Active;
  EditBSpriteFXEndRotation.Enabled := Active;
  EditBSpriteFXSleepTime.Enabled := Active;
  EditBSpriteFXBirthTime.Enabled := Active;
  CheckBoxBSpriteFXLerpScale.Enabled := Active;
  CheckBoxBSpriteFXLerpRotation.Enabled := Active;
  CheckBoxBSpriteFXLerpPosition.Enabled := Active;
  EditBSpriteFXStartPosition.Enabled := Active;
  ButtonBSpriteFXStartPosition.Enabled := Active;
  EditBSpriteFXEndPosition.Enabled := Active;
  ButtonBSpriteFXEndPosition.Enabled := Active;
  CheckBoxBSpriteFXLerpAround.Enabled := Active;
  EditBSpriteFXTexScale.Enabled := Active;
  EditBSpriteFXTexScroll.Enabled := Active;
  EditBSpriteFXTexOffset.Enabled := Active;
  EditBSpriteFXTurnTime.Enabled := Active;
  EditBSpriteFXScrollTime.Enabled := Active;
  EditBSpriteFXAlphaStartFactor.Enabled := Active;
  EditBSpriteFXAlphaEndFactor.Enabled := Active;
  EditBSpriteFXAlphaTime.Enabled := Active;
  EditBSpriteFXAlphaDelta.Enabled := Active;
  EditBSpriteFXAlphaPower.Enabled := Active;
  CheckBoxBSpriteFXEnabled.Enabled := Active;
  CheckBoxBSpriteFXAlphaReset.Enabled := Active;
  CheckBoxBSpriteFXAlphaDisabled.Enabled := Active;
  CheckBoxBSpriteFXAlphaInvisible.Enabled := Active;
  if IsAnimatedSprite then Active := True else Active := False;
  ListBoxBAnimatedSpriteFXAnimations.Enabled := Active;
  EditBAnimatedSpriteFXInterval.Enabled := Active;
  EditBAnimatedSpriteFXAnimationIndex.Enabled := Active;
  ComboBoxBAnimatedSpriteFXAnimationMode.Enabled := Active;
  EditBAnimatedSpriteFXPixelRatio.Enabled := Active;
  EditBAnimatedSpriteFXRotation.Enabled := Active;
  CheckBoxBAnimatedSpriteFXMirrorU.Enabled := Active;
  CheckBoxBAnimatedSpriteFXMirrorV.Enabled := Active;
  EditBAnimatedSpriteFXFrameRate.Enabled := Active;
  EditBAnimatedSpriteFXPosition.Enabled := Active;
  EditBAnimatedSpriteFXScale.Enabled := Active;
  EditBAnimatedSpriteFXDirection.Enabled := Active;
  EditBAnimatedSpriteFXUp.Enabled := Active;
  CheckBoxBAnimatedSpriteFXVisible.Enabled := Active;
  EditBAnimatedSpriteFXOnFrameState.Enabled := Active;
  EditBAnimatedSpriteFXOnEndFrameState.Enabled := Active;
  EditBAnimatedSpriteFXOnStartFrameState.Enabled := Active;
  CheckBoxBAnimatedSpriteFXNoZWrite.Enabled := Active;
  CheckBoxBAnimatedSpriteFXNoZTest.Enabled := Active;
  CheckBoxBAnimatedSpriteFXUseLifeColor.Enabled := Active;
  EditBAnimatedSpriteFXStartColor.Enabled := Active;
  EditBAnimatedSpriteFXStartTime.Enabled := Active;
  EditBAnimatedSpriteFXLifeColor.Enabled := Active;
  EditBAnimatedSpriteFXLifeTime.Enabled := Active;
  EditBAnimatedSpriteFXEndColor.Enabled := Active;
  EditBAnimatedSpriteFXEndTime.Enabled := Active;
  EditBAnimatedSpriteFXOnEndTimeState.Enabled := Active;
  CheckBoxBAnimatedSpriteFXTimeLoop.Enabled := Active;
  CheckBoxBAnimatedSpriteFXOnEndTimeFree.Enabled := Active;
  ButtonBAnimatedSpriteFXAnimationsAdd.Enabled := Active;
  if SelectedAnimation <> nil then
  begin
    ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := Active;
    ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsInterval.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := Active;
    ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := Active;
    ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := Active;
  end
  else
  begin
    ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := False;
    EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := False;
    EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := False;
    ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := False;
    EditBAnimatedSpriteFXAnimationsInterval.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := False;
    EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := False;
    EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := False;
  end;
  if SelectedFrame <> nil then
  begin
    EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := Active;
    EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := Active;
    ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := Active;
  end
  else
  begin
    EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := False;
    EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := False;
    ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := False;
  end;
  ButtonBAnimatedSpriteFXPosition.Enabled := Active;
  ButtonBAnimatedSpriteFXScale.Enabled := Active;
  ButtonBAnimatedSpriteFXDirection.Enabled := Active;
  ButtonBAnimatedSpriteFXUp.Enabled := Active;
  ButtonBAnimatedSpriteFXStartColor.Enabled := Active;
  ButtonBAnimatedSpriteFXLifeColor.Enabled := Active;
  ButtonBAnimatedSpriteFXEndColor.Enabled := Active;
  EditBAnimatedSpriteFXStartPower.Enabled := Active;
  EditBAnimatedSpriteFXEndPower.Enabled := Active;
  EditBAnimatedSpriteFXTurn.Enabled := Active;
  EditBAnimatedSpriteFXStartScale.Enabled := Active;
  EditBAnimatedSpriteFXEndScale.Enabled := Active;
  EditBAnimatedSpriteFXStartRotation.Enabled := Active;
  EditBAnimatedSpriteFXEndRotation.Enabled := Active;
  EditBAnimatedSpriteFXSleepTime.Enabled := Active;
  EditBAnimatedSpriteFXBirthTime.Enabled := Active;
  CheckBoxBAnimatedSpriteFXLerpScale.Enabled := Active;
  CheckBoxBAnimatedSpriteFXLerpRotation.Enabled := Active;
  CheckBoxBAnimatedSpriteFXLerpPosition.Enabled := Active;
  EditBAnimatedSpriteFXStartPosition.Enabled := Active;
  ButtonBAnimatedSpriteFXStartPosition.Enabled := Active;
  EditBAnimatedSpriteFXEndPosition.Enabled := Active;
  ButtonBAnimatedSpriteFXEndPosition.Enabled := Active;
  CheckBoxBAnimatedSpriteFXLerpAround.Enabled := Active;
  CheckBoxBAnimatedSpriteFXTimeLoopBackward.Enabled := Active;
  CheckBoxBAnimatedSpriteFXTimeBounceBackward.Enabled := Active;
  EditBAnimatedSpriteFXTurnTime.Enabled := Active;
  EditBAnimatedSpriteFXAlphaStartFactor.Enabled := Active;
  EditBAnimatedSpriteFXAlphaEndFactor.Enabled := Active;
  EditBAnimatedSpriteFXAlphaTime.Enabled := Active;
  EditBAnimatedSpriteFXAlphaDelta.Enabled := Active;
  EditBAnimatedSpriteFXAlphaPower.Enabled := Active;
  CheckBoxBAnimatedSpriteFXEnabled.Enabled := Active;
  CheckBoxBAnimatedSpriteFXAlphaReset.Enabled := Active;
  CheckBoxBAnimatedSpriteFXAlphaDisabled.Enabled := Active;
  CheckBoxBAnimatedSpriteFXAlphaInvisible.Enabled := Active;
  CheckBoxBAnimatedSpriteFXAxisAligned.Enabled := Active;
  EditBAnimatedSpriteFXAxisAlignedX.Enabled := Active;
  EditBAnimatedSpriteFXAxisAlignedY.Enabled := Active;
  CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Enabled := Active;
  EditBAnimatedSpriteFXAxisAlignedToCamDir.Enabled := Active;
  EditBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := Active;
  ButtonBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := Active;
end;

procedure TFormPFXSourceEditor.DisableControls;
begin
  PanelTop.Enabled := False;
  GroupBoxSourcePFXEffect.Enabled := False;
  GroupBoxBThorFX.Enabled := False;
  GroupBoxBFountainFX.Enabled := False;
  GroupBoxBTrailFX.Enabled := False;
  GroupBoxBAtmosphereFX.Enabled := False;
  GroupBoxBSpriteFX.Enabled := False;
  GroupBoxBAnimatedSpriteFX.Enabled := False;
  EditSrcInitialVelocity.Enabled := False;
  EditSrcVelocityDispersion.Enabled := False;
  EditSrcInitialPosition.Enabled := False;
  EditSrcPositionDispersion.Enabled := False;
  EditSrcPositionDispersionRange.Enabled := False;
  EditSrcParticleInterval.Enabled := False;
  ComboBoxSrcVelocityMode.Enabled := False;
  ComboBoxSrcDispersionMode.Enabled := False;
  EditSrcRotationDispersion.Enabled := False;
  CheckBoxSrcEnabled.Enabled := False;
  CheckBoxSrcDisabledIfOwnerInvisible.Enabled := False;
  EditSrcEffectScale.Enabled := False;
  EditSrcLifeTime.Enabled := False;
  ComboBoxSrcProgressMode.Enabled := False;
  ComboBoxSrcPositionMode.Enabled := False;
  EditSrcExpNumbParticles.Enabled := False;
  EditSrcMinExpInitSpeed.Enabled := False;
  EditSrcMaxExpInitSpeed.Enabled := False;
  EditSrcSleepTime.Enabled := False;
  ButtonSrcInitialVelocity.Enabled := False;
  ButtonSrcInitialPosition.Enabled := False;
  ButtonSrcPositionDispersionRange.Enabled := False;
  EditBThorFXTarget.Enabled := False;
  EditBThorFXOffset.Enabled := False;
  EditBThorFXGlowSize.Enabled := False;
  EditBThorFXCoreSize.Enabled := False;
  EditBThorFXVibrate.Enabled := False;
  EditBThorFXInnerColor.Enabled := False;
  EditBThorFXOuterColor.Enabled := False;
  EditBThorFXCoreColor.Enabled := False;
  CheckBoxBThorFXCore.Enabled := False;
  CheckBoxBThorFXGlow.Enabled := False;
  EditBThorFXWildness.Enabled := False;
  CheckBoxBThorFXZWrite.Enabled := False;
  CheckBoxBThorFXZTest.Enabled := False;
  EditBThorFXOnCalcPointState.Enabled := False;
  ComboBoxBThorFXCoreBlendingMode.Enabled := False;
  ComboBoxBThorFXGlowBlendingMode.Enabled := False;
  ButtonBThorFXTarget.Enabled := False;
  ButtonBThorFXOffset.Enabled := False;
  ButtonBThorFXInnerColor.Enabled := False;
  ButtonBThorFXOuterColor.Enabled := False;
  ButtonBThorFXCoreColor.Enabled := False;
  CheckBoxBFountainFXActived.Enabled := False;
  EditBFountainFXMaxParticles.Enabled := False;
  EditBFountainFXAddPerTime.Enabled := False;
  EditBFountainFXDelPerTime.Enabled := False;
  EditBFountainFXVelocityMax.Enabled := False;
  EditBFountainFXVelocityMin.Enabled := False;
  EditBFountainFXAngleStartMax.Enabled := False;
  EditBFountainFXAngleStartMin.Enabled := False;
  EditBFountainFXFloor.Enabled := False;
  EditBFountainFXPositionDispersion.Enabled := False;
  EditBFountainFXPositionDispersionRange.Enabled := False;
  EditBFountainFXOffset.Enabled := False;
  EditBFountainFXScaleFactor.Enabled := False;
  EditBFountainFXDirection.Enabled := False;
  EditBFountainFXUp.Enabled := False;
  EditBFountainFXFountainSizeMin.Enabled := False;
  EditBFountainFXFountainSizeMax.Enabled := False;
  EditBFountainFXParticlesSizeMax.Enabled := False;
  EditBFountainFXParticlesSizeMin.Enabled := False;
  EditBFountainFXBoundingFactorMax.Enabled := False;
  EditBFountainFXBoundingFactorMin.Enabled := False;
  EditBFountainFXParticleMassMin.Enabled := False;
  EditBFountainFXParticleMassMax.Enabled := False;
  EditBFountainFXTimesFactorMin.Enabled := False;
  EditBFountainFXTimesFactorMax.Enabled := False;
  EditBFountainFXLifeFactorMin.Enabled := False;
  EditBFountainFXLifeFactorMax.Enabled := False;
  CheckBoxBFountainFXBounding.Enabled := False;
  EditBFountainFXColorStart.Enabled := False;
  EditBFountainFXColorEnd.Enabled := False;
  CheckBoxBFountainFXZWrite.Enabled := False;
  CheckBoxBFountainFXZTest.Enabled := False;
  ComboBoxBFountainFXBlendingMode.Enabled := False;
  ComboBoxBFountainFXSpritesPerTexture.Enabled := False;
  EditBFountainFXLibMaterialName.Enabled := False;
  EditBFountainFXGravity.Enabled := False;
  EditBFountainFXStartScale.Enabled := False;
  EditBFountainFXStopScale.Enabled := False;
  EditBFountainFXPowerScale.Enabled := False;
  EditBFountainFXPowerColor.Enabled := False;
  ButtonBFountainFXPositionDispersionRange.Enabled := False;
  ButtonBFountainFXOffset.Enabled := False;
  ButtonBFountainFXScaleFactor.Enabled := False;
  ButtonBFountainFXDirection.Enabled := False;
  ButtonBFountainFXUp.Enabled := False;
  EditBTrailFXVertLimit.Enabled := False;
  EditBTrailFXTimeLimit.Enabled := False;
  EditBTrailFXMinDistance.Enabled := False;
  EditBTrailFXAlpha.Enabled := False;
  CheckBoxBTrailFXAlphaFade.Enabled := False;
  EditBTrailFXUVScale.Enabled := False;
  ComboBoxBTrailFXMarkStyle.Enabled := False;
  EditBTrailFXMarkWidth.Enabled := False;
  CheckBoxBTrailFXEnabled.Enabled := False;
  CheckBoxBTrailFXZWrite.Enabled := False;
  CheckBoxBTrailFXZTest.Enabled := False;
  EditBTrailFXLibMaterialName.Enabled := False;
  EditBTrailFXPosition.Enabled := False;
  EditBTrailFXDirection.Enabled := False;
  EditBTrailFXUp.Enabled := False;
  ButtonBTrailFXPosition.Enabled := False;
  ButtonBTrailFXDirection.Enabled := False;
  ButtonBTrailFXUp.Enabled := False;
  CheckBoxBTrailFXUVRepeat.Enabled := False;
  EditBAtmosphereFXSlices.Enabled := False;
  EditBAtmosphereFXOpacity.Enabled := False;
  EditBAtmosphereFXAtmosphereRadius.Enabled := False;
  EditBAtmosphereFXPlanetRadius.Enabled := False;
  EditBAtmosphereFXLowAtmColor.Enabled := False;
  EditBAtmosphereFXHighAtmColor.Enabled := False;
  ComboBoxBAtmosphereFXBlendingMode.Enabled := False;
  EditBAtmosphereFXPosition.Enabled := False;
  CheckBoxBAtmosphereFXVisible.Enabled := False;
  ButtonBAtmosphereFXLowAtmColor.Enabled := False;
  ButtonBAtmosphereFXHighAtmColor.Enabled := False;
  EditBSpriteFXWidth.Enabled := False;
  EditBSpriteFXHeight.Enabled := False;
  EditBSpriteFXRotation.Enabled := False;
  EditBSpriteFXAlphaChannel.Enabled := False;
  CheckBoxBSpriteFXNoZWrite.Enabled := False;
  CheckBoxBSpriteFXNoZTest.Enabled := False;
  CheckBoxBSpriteFXMirrorU.Enabled := False;
  CheckBoxBSpriteFXMirrorV.Enabled := False;
  EditBSpriteFXStartColor.Enabled := False;
  EditBSpriteFXLifeColor.Enabled := False;
  EditBSpriteFXEndColor.Enabled := False;
  CheckBoxBSpriteFXUseLifeColor.Enabled := False;
  EditBSpriteFXLibMaterialName.Enabled := False;
  EditBSpriteFXStartTime.Enabled := False;
  EditBSpriteFXLifeTime.Enabled := False;
  EditBSpriteFXEndTime.Enabled := False;
  EditBSpriteFXOnEndTimeState.Enabled := False;
  CheckBoxBSpriteFXOnEndTimeFree.Enabled := False;
  CheckBoxBSpriteFXTimeLoop.Enabled := False;
  CheckBoxBSpriteFXTimeLoopBackward.Enabled := False;
  CheckBoxBSpriteFXTimeBounceBackward.Enabled := False;
  EditBSpriteFXPosition.Enabled := False;
  EditBSpriteFXScale.Enabled := False;
  EditBSpriteFXDirection.Enabled := False;
  EditBSpriteFXUp.Enabled := False;
  CheckBoxBSpriteFXVisible.Enabled := False;
  ButtonBSpriteFXStartColor.Enabled := False;
  ButtonBSpriteFXLifeColor.Enabled := False;
  ButtonBSpriteFXEndColor.Enabled := False;
  ButtonBSpriteFXPosition.Enabled := False;
  ButtonBSpriteFXScale.Enabled := False;
  ButtonBSpriteFXDirection.Enabled := False;
  ButtonBSpriteFXUp.Enabled := False;
  EditBSpriteFXStartPower.Enabled := False;
  EditBSpriteFXEndPower.Enabled := False;
  EditBSpriteFXTurn.Enabled := False;
  EditBSpriteFXStartScale.Enabled := False;
  EditBSpriteFXEndScale.Enabled := False;
  EditBSpriteFXStartRotation.Enabled := False;
  EditBSpriteFXEndRotation.Enabled := False;
  EditBSpriteFXSleepTime.Enabled := False;
  EditBSpriteFXBirthTime.Enabled := False;
  CheckBoxBSpriteFXLerpScale.Enabled := False;
  CheckBoxBSpriteFXLerpRotation.Enabled := False;
  CheckBoxBSpriteFXLerpPosition.Enabled := False;
  EditBSpriteFXStartPosition.Enabled := False;
  ButtonBSpriteFXStartPosition.Enabled := False;
  EditBSpriteFXEndPosition.Enabled := False;
  ButtonBSpriteFXEndPosition.Enabled := False;
  CheckBoxBSpriteFXLerpAround.Enabled := False;
  EditBSpriteFXTexScale.Enabled := False;
  EditBSpriteFXTexScroll.Enabled := False;
  EditBSpriteFXTexOffset.Enabled := False;
  EditBSpriteFXTurnTime.Enabled := False;
  EditBSpriteFXScrollTime.Enabled := False;
  EditBSpriteFXAlphaStartFactor.Enabled := False;
  EditBSpriteFXAlphaEndFactor.Enabled := False;
  EditBSpriteFXAlphaTime.Enabled := False;
  EditBSpriteFXAlphaDelta.Enabled := False;
  EditBSpriteFXAlphaPower.Enabled := False;
  CheckBoxBSpriteFXEnabled.Enabled := False;
  CheckBoxBSpriteFXAlphaReset.Enabled := False;
  CheckBoxBSpriteFXAlphaDisabled.Enabled := False;
  CheckBoxBSpriteFXAlphaInvisible.Enabled := False;
  ListBoxBAnimatedSpriteFXAnimations.Enabled := False;
  ListBoxBAnimatedSpriteFXAnimationsFrames.Enabled := False;
  EditBAnimatedSpriteFXAnimationsCurrentFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsStartFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsEndFrame.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameHeight.Enabled := False;
  EditBAnimatedSpriteFXAnimationsLibMaterialName.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesOffsetX.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesOffsetY.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFramesHeight.Enabled := False;
  ComboBoxBAnimatedSpriteFXAnimationsDimensions.Enabled := False;
  EditBAnimatedSpriteFXAnimationsInterval.Enabled := False;
  EditBAnimatedSpriteFXAnimationsFrameRate.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsLeft.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsTop.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsRight.Enabled := False;
  EditBAnimatedSpriteFXAnimationsMarginsBottom.Enabled := False;
  EditBAnimatedSpriteFXAnimationsImageWidth.Enabled := False;
  EditBAnimatedSpriteFXAnimationsImageHeight.Enabled := False;
  EditBAnimatedSpriteFXInterval.Enabled := False;
  EditBAnimatedSpriteFXAnimationIndex.Enabled := False;
  ComboBoxBAnimatedSpriteFXAnimationMode.Enabled := False;
  EditBAnimatedSpriteFXPixelRatio.Enabled := False;
  EditBAnimatedSpriteFXRotation.Enabled := False;
  CheckBoxBAnimatedSpriteFXMirrorU.Enabled := False;
  CheckBoxBAnimatedSpriteFXMirrorV.Enabled := False;
  EditBAnimatedSpriteFXFrameRate.Enabled := False;
  EditBAnimatedSpriteFXPosition.Enabled := False;
  EditBAnimatedSpriteFXScale.Enabled := False;
  EditBAnimatedSpriteFXDirection.Enabled := False;
  EditBAnimatedSpriteFXUp.Enabled := False;
  CheckBoxBAnimatedSpriteFXVisible.Enabled := False;
  EditBAnimatedSpriteFXOnFrameState.Enabled := False;
  EditBAnimatedSpriteFXOnEndFrameState.Enabled := False;
  EditBAnimatedSpriteFXOnStartFrameState.Enabled := False;
  CheckBoxBAnimatedSpriteFXNoZWrite.Enabled := False;
  CheckBoxBAnimatedSpriteFXNoZTest.Enabled := False;
  CheckBoxBAnimatedSpriteFXUseLifeColor.Enabled := False;
  EditBAnimatedSpriteFXStartColor.Enabled := False;
  EditBAnimatedSpriteFXStartTime.Enabled := False;
  EditBAnimatedSpriteFXLifeColor.Enabled := False;
  EditBAnimatedSpriteFXLifeTime.Enabled := False;
  EditBAnimatedSpriteFXEndColor.Enabled := False;
  EditBAnimatedSpriteFXEndTime.Enabled := False;
  EditBAnimatedSpriteFXOnEndTimeState.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeLoop.Enabled := False;
  CheckBoxBAnimatedSpriteFXOnEndTimeFree.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsAdd.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsDelete.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsFramesAdd.Enabled := False;
  ButtonBAnimatedSpriteFXAnimationsFramesDelete.Enabled := False;
  ButtonBAnimatedSpriteFXPosition.Enabled := False;
  ButtonBAnimatedSpriteFXScale.Enabled := False;
  ButtonBAnimatedSpriteFXDirection.Enabled := False;
  ButtonBAnimatedSpriteFXUp.Enabled := False;
  ButtonBAnimatedSpriteFXStartColor.Enabled := False;
  ButtonBAnimatedSpriteFXLifeColor.Enabled := False;
  ButtonBAnimatedSpriteFXEndColor.Enabled := False;
  EditBAnimatedSpriteFXStartPower.Enabled := False;
  EditBAnimatedSpriteFXEndPower.Enabled := False;
  EditBAnimatedSpriteFXTurn.Enabled := False;
  EditBAnimatedSpriteFXStartScale.Enabled := False;
  EditBAnimatedSpriteFXEndScale.Enabled := False;
  EditBAnimatedSpriteFXStartRotation.Enabled := False;
  EditBAnimatedSpriteFXEndRotation.Enabled := False;
  EditBAnimatedSpriteFXSleepTime.Enabled := False;
  EditBAnimatedSpriteFXBirthTime.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpScale.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpRotation.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpPosition.Enabled := False;
  EditBAnimatedSpriteFXStartPosition.Enabled := False;
  ButtonBAnimatedSpriteFXStartPosition.Enabled := False;
  EditBAnimatedSpriteFXEndPosition.Enabled := False;
  ButtonBAnimatedSpriteFXEndPosition.Enabled := False;
  CheckBoxBAnimatedSpriteFXLerpAround.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeLoopBackward.Enabled := False;
  CheckBoxBAnimatedSpriteFXTimeBounceBackward.Enabled := False;
  EditBAnimatedSpriteFXTurnTime.Enabled := False;
  EditBAnimatedSpriteFXAlphaStartFactor.Enabled := False;
  EditBAnimatedSpriteFXAlphaEndFactor.Enabled := False;
  EditBAnimatedSpriteFXAlphaTime.Enabled := False;
  EditBAnimatedSpriteFXAlphaDelta.Enabled := False;
  EditBAnimatedSpriteFXAlphaPower.Enabled := False;
  CheckBoxBAnimatedSpriteFXEnabled.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaReset.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaDisabled.Enabled := False;
  CheckBoxBAnimatedSpriteFXAlphaInvisible.Enabled := False;
  CheckBoxBAnimatedSpriteFXAxisAligned.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedX.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedY.Enabled := False;
  CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedToCamDir.Enabled := False;
  EditBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := False;
  ButtonBAnimatedSpriteFXAxisAlignedToCamRot.Enabled := False;
end;

procedure TFormPFXSourceEditor.ClearEffects;
begin
  ListBoxEffects.Clear;
end;

procedure TFormPFXSourceEditor.FillEffects;
var
  I: Integer;
begin
  if (FEffects <> nil) and (FEffects <> nil) then
    for I := 0 to FEffects.FCount - 1 do
      ListBoxEffects.Items.Add(FEffects.GetEffect(I).Name);
end;

procedure TFormPFXSourceEditor.EnableEffects;
begin
  ListBoxEffects.Enabled := True;
  ButtonRemovePFXLibSource.Enabled := SelectedSource <> nil;
  ButtonDeleteEffect.Enabled := (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonAssignToSource.Enabled := (SelectedSource <> nil) and (SelectedPFX <> nil);
  ButtonAssignToEffect.Enabled := (SelectedSource <> nil) and (SelectedPFX <> nil);
  ButtonFullParser.Enabled := (SelectedSource <> nil) or (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonSingleParser.Enabled := (SelectedSource <> nil) or (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonCreateEffect.Enabled := (SelectedSource <> nil) and (FEffects <> nil);
end;

procedure TFormPFXSourceEditor.DisableEffects;
begin
  ListBoxEffects.Enabled := False;
  ButtonDeleteEffect.Enabled := False;
  ButtonAssignToSource.Enabled := False;
  ButtonAssignToEffect.Enabled := False;
  ButtonFullParser.Enabled := False;
  ButtonSingleParser.Enabled := False;
  ButtonCreateEffect.Enabled := False;
end;

function TFormPFXSourceEditor.SourceActive: Boolean;
begin
  Result := (FActiveList = ListBoxPFXSourceLibrary) and (SelectedSource <> nil);
end;

function TFormPFXSourceEditor.EffectActive: Boolean;
begin
  Result := (FActiveList = ListBoxEffects) and ((SelectedPFX <> nil) or (SelectedEffect <> nil));
end;

function TFormPFXSourceEditor.IsSource: Boolean;
begin
  Result := SelectedData is TOSWSourcePFXEffect;
end;

function TFormPFXSourceEditor.IsFire: Boolean;
begin
  Result := SelectedData is TOSWBFireFX;
end;

function TFormPFXSourceEditor.IsTracer: Boolean;
begin
  Result := SelectedData is TXTracerFX;
end;

function TFormPFXSourceEditor.IsThor: Boolean;
begin
  Result := SelectedData is TOSWBThorFX;
end;

function TFormPFXSourceEditor.IsFountain: Boolean;
begin
  Result := SelectedData is TOSWBFountainFX;
end;

function TFormPFXSourceEditor.IsTrail: Boolean;
begin
  Result := SelectedData is TOSWBTrailFX;
end;

function TFormPFXSourceEditor.IsAtmosphere: Boolean;
begin
  Result := SelectedData is TOSWBAtmosphereFX;
end;

function TFormPFXSourceEditor.IsSprite: Boolean;
begin
  Result := SelectedData is TOSWBSpriteFX;
end;

function TFormPFXSourceEditor.IsAnimatedSprite: Boolean;
begin
  Result := SelectedData is TOSWBAnimatedSpriteFX;
end;

function TFormPFXSourceEditor.SelectedData: TOSWObjectEffect;
begin
  if SourceActive then Result := SelectedSource.GetEffectData
  else if EffectActive then
  begin
    if (SelectedPFX = nil) and (SelectedEffect <> nil) then Result := SelectedEffect
    else Result := SelectedPFX;
  end;
end;

procedure TFormPFXSourceEditor.ListBoxPFXSourceLibraryClick(Sender: TObject);
begin
  if SelectedSource <> nil then FActiveList := ListBoxPFXSourceLibrary
  else if SelectedPFX <> nil then FActiveList := ListBoxEffects
  else FActiveList := nil;
  if SelectedSource <> nil then
  begin
    ClearControls;
    EnableControls;
    FillControls;
  end
  else
  begin
    ClearControls;
    DisableControls;
  end;
  ButtonRemovePFXLibSource.Enabled := SelectedSource <> nil;
  ButtonDeleteEffect.Enabled := (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonAssignToSource.Enabled := (SelectedSource <> nil) and (SelectedPFX <> nil);
  ButtonAssignToEffect.Enabled := (SelectedSource <> nil) and (SelectedPFX <> nil);
  ButtonFullParser.Enabled := (SelectedSource <> nil) or (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonSingleParser.Enabled := (SelectedSource <> nil) or (SelectedPFX <> nil) or (SelectedEffect <> nil);
  ButtonCreateEffect.Enabled := (SelectedSource <> nil) and (FEffects <> nil);
  if SourceActive then ListBoxPFXSourceLibrary.Color := clWindow
  else ListBoxPFXSourceLibrary.Color := clSilver;
  if EffectActive then ListBoxEffects.Color := clWindow
  else ListBoxEffects.Color := clSilver;
  ListBoxPFXSourceLibrary.Hide;
  ListBoxPFXSourceLibrary.Show;
  ListBoxEffects.Hide;
  ListBoxEffects.Show;
end;

procedure TFormPFXSourceEditor.FormCreate(Sender: TObject);
begin
  FLibrary := nil;
  ClearControls;
  ClearSources;
  DisableControls;
  DisableSources;
end;

procedure TFormPFXSourceEditor.ButtonAddPFXLibSourceClick(Sender: TObject);
var
  S: string;
begin
  if FLibrary <> nil then
  begin
    S := 'PFXSource' + IntToStr(FLibrary.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FLibrary.Add;
      FLibrary.GetLibSource(FLibrary.Count - 1).LibSourceName := S;
      ClearSources;
      FillSources;
      SelectSource(nil);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonRemovePFXLibSourceClick(Sender: TObject);
begin
  if SelectedSource <> nil then
  begin
    SelectedSource.Destroy;
    ClearControls;
    DisableControls;
    ClearSources;
    FillSources;
    SelectSource(nil);
  end;
end;

procedure TFormPFXSourceEditor.ButtonOpenClick(Sender: TObject);
begin
  if (FLibrary <> nil) and OpenDialog.Execute then
  begin
    FLibrary.LoadFromFile(OpenDialog.FileName);
    SetSourceLibrary(FLibrary);
  end;
end;

procedure TFormPFXSourceEditor.ButtonSaveAsClick(Sender: TObject);
begin
  if (FLibrary <> nil) and SaveDialog.Execute then FLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormPFXSourceEditor.EditLibSourceIDChange(Sender: TObject);
begin
  if SourceActive then SelectedSource.LibSourceID := StrToIntDef(EditLibSourceID.Text, SelectedSource.LibSourceID);
end;

procedure TFormPFXSourceEditor.EditLibSourceNameChange(Sender: TObject);
begin
  if SourceActive then
  begin
    SelectedSource.LibSourceName := EditLibSourceName.Text;
    with ListBoxPFXSourceLibrary do Items[ItemIndex] := SelectedSource.LibSourceName;
  end
  else if EffectActive then
  begin
    SelectedData.Name := EditLibSourceName.Text;
    with ListBoxEffects do Items[ItemIndex] := SelectedData.Name;
  end;
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialVelocityClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSource then
  begin
    X := TOSWSourcePFXEffect(SelectedData).InitialVelocity.X;
    Y := TOSWSourcePFXEffect(SelectedData).InitialVelocity.Y;
    Z := TOSWSourcePFXEffect(SelectedData).InitialVelocity.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(SelectedData).InitialVelocity.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcInitialVelocity, TOSWSourcePFXEffect(SelectedData).InitialVelocity.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcVelocityDispersionChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).VelocityDispersion := StrToFloatDef(EditSrcVelocityDispersion.Text, TOSWSourcePFXEffect(SelectedData).VelocityDispersion);
end;

procedure TFormPFXSourceEditor.ButtonSrcInitialPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSource then
  begin
    X := TOSWSourcePFXEffect(SelectedData).InitialPosition.X;
    Y := TOSWSourcePFXEffect(SelectedData).InitialPosition.Y;
    Z := TOSWSourcePFXEffect(SelectedData).InitialPosition.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(SelectedData).InitialPosition.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcInitialPosition, TOSWSourcePFXEffect(SelectedData).InitialPosition.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcPositionDispersionChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).PositionDispersion := StrToFloatDef(EditSrcPositionDispersion.Text, TOSWSourcePFXEffect(SelectedData).PositionDispersion);
end;

procedure TFormPFXSourceEditor.ButtonSrcPositionDispersionRangeClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSource then
  begin
    X := TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.X;
    Y := TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.Y;
    Z := TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditSrcPositionDispersionRange, TOSWSourcePFXEffect(SelectedData).PositionDispersionRange.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditSrcParticleIntervalChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).ParticleInterval := StrToFloatDef(EditSrcParticleInterval.Text, TOSWSourcePFXEffect(SelectedData).ParticleInterval);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcVelocityModeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).VelocityMode := TOSWSourcePFXVelocityMode(ComboBoxSrcVelocityMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcDispersionModeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).DispersionMode := TOSWSourcePFXDispersionMode(ComboBoxSrcDispersionMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditSrcRotationDispersionChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).RotationDispersion := StrToFloatDef(EditSrcRotationDispersion.Text, TOSWSourcePFXEffect(SelectedData).RotationDispersion);
end;

procedure TFormPFXSourceEditor.CheckBoxSrcEnabledClick(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).Enabled := CheckBoxSrcEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxSrcDisabledIfOwnerInvisibleClick(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).DisabledIfOwnerInvisible := CheckBoxSrcDisabledIfOwnerInvisible.Checked;
end;

procedure TFormPFXSourceEditor.EditSrcEffectScaleChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).EffectScale := StrToFloatDef(EditSrcEffectScale.Text, TOSWSourcePFXEffect(SelectedData).EffectScale);
end;

procedure TFormPFXSourceEditor.EditSrcLifeTimeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).LifeTime := StrToFloatDef(EditSrcLifeTime.Text, TOSWSourcePFXEffect(SelectedData).LifeTime);
end;

procedure TFormPFXSourceEditor.EditSrcMinExpInitSpeedChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).MinExpInitSpeed := StrToFloatDef(EditSrcMinExpInitSpeed.Text, TOSWSourcePFXEffect(SelectedData).MinExpInitSpeed);
end;

procedure TFormPFXSourceEditor.EditSrcExpNumbParticlesChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).ExpNumbParticles := StrToIntDef(EditSrcExpNumbParticles.Text, TOSWSourcePFXEffect(SelectedData).ExpNumbParticles);
end;

procedure TFormPFXSourceEditor.EditSrcMaxExpInitSpeedChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).MaxExpInitSpeed := StrToFloatDef(EditSrcMaxExpInitSpeed.Text, TOSWSourcePFXEffect(SelectedData).MaxExpInitSpeed);
end;

procedure TFormPFXSourceEditor.ComboBoxSrcProgressModeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).ProgressMode := TOSWSourcePFXProgressMode(ComboBoxSrcProgressMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditSrcSleepTimeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).SleepTime := StrToFloatDef(EditSrcSleepTime.Text, TOSWSourcePFXEffect(SelectedData).SleepTime);
end;

procedure TFormPFXSourceEditor.ButtonLibManagerClick(Sender: TObject);
var
  I: Integer;
  Manager: TObject;
begin
  if SelectedData <> nil then
  begin
    if SourceActive and (SelectedSource.PFXItem <> nil) and
       (SelectedSource.PFXItem.Manager <> nil) then
    begin
      if IsSource then
      begin
        FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(SelectedSource.PFXItem.Manager);
        FormPFXPerlin.Caption := 'PFXPerlin editor [' + TOSWPerlinPFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXPerlin.Show;
      end
      else if IsFire then
      begin
        FormPFXFire.FireFXManager := TOSWFireFXManager(SelectedSource.PFXItem.Manager);
        FormPFXFire.Caption := 'PFXFire editor [' + TOSWFireFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXFire.Show;
      end
      else if IsTracer then
      begin
        FormPFXTracer.Manager := TXTracerFXManager(SelectedSource.PFXItem.Manager);
        FormPFXTracer.Caption := 'PFXTracer editor [' + TXTracerFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXTracer.Show;
      end
      else if IsThor then
      begin
        FormPFXThor.ThorFXManager := TOSWThorFXManager(SelectedSource.PFXItem.Manager);
        FormPFXThor.Caption := 'PFXThor editor [' + TOSWBThorFX(SelectedData).FManager.LibManagerName + ']';
        FormPFXThor.Show;
      end
      else if IsFountain then
      begin
        FormPFXFountain.FountainFXManager := TOSWFountainFXManager(SelectedSource.PFXItem.Manager);
        FormPFXFountain.Caption := 'PFXFountain editor [' + TOSWFountainFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXFountain.Show;
      end
      else if IsTrail then
      begin
        FormPFXTrail.TrailFXManager := TOSWTrailFXManager(SelectedSource.PFXItem.Manager);
        FormPFXTrail.Caption := 'PFXTrail editor [' + TOSWTrailFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXTrail.Show;
      end
      else if IsAtmosphere then
      begin
        FormPFXAtmosphere.AtmosphereFXManager := TOSWAtmosphereFXManager(SelectedSource.PFXItem.Manager);
        FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' + TOSWAtmosphereFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXAtmosphere.Show;
      end
      else if IsSprite then
      begin
        FormPFXSprite.SpriteFXManager := TOSWSpriteFXManager(SelectedSource.PFXItem.Manager);
        FormPFXSprite.Caption := 'PFXSprite editor [' + TOSWSpriteFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXSprite.Show;
      end
      else if IsAnimatedSprite then
      begin
        FormPFXAnimatedSprite.AnimatedSpriteFXManager := TOSWAnimatedSpriteFXManager(SelectedSource.PFXItem.Manager);
        FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' + TOSWAnimatedSpriteFXManager(SelectedSource.PFXItem.Manager).LibManagerName + ']';
        FormPFXAnimatedSprite.Show;
      end;
    end
    else if EffectActive then
    begin
      if IsSource then Manager := TOSWSourcePFXEffect(SelectedData).FManager
      else if IsFire then Manager := TOSWBFireFX(SelectedData).FManager
      else if IsTracer then Manager := TXTracerFX(SelectedData).GetManager
      else if IsThor then Manager := TOSWBThorFX(SelectedData).FManager
      else if IsFountain then Manager := TOSWBFountainFX(SelectedData).FManager
      else if IsTrail then Manager := TOSWBTrailFX(SelectedData).FManager
      else if IsAtmosphere then Manager := TOSWBAtmosphereFX(SelectedData).FManager
      else if IsSprite then Manager := TOSWBSpriteFX(SelectedData).FManager
      else if IsAnimatedSprite then Manager := TOSWBAnimatedSpriteFX(SelectedData).FManager;
      for I := 0 to FLibrary.PFXCollection.Count - 1 do
        if FLibrary.PFXCollection.GetItems(I).Manager = Manager then
        begin
          if IsSource then
          begin
            FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(TOSWSourcePFXEffect(SelectedData).FManager);
            FormPFXPerlin.Caption := 'PFXPerlin editor [' + TOSWPerlinPFXManager(TOSWSourcePFXEffect(SelectedData).FManager).LibManagerName + ']';
            FormPFXPerlin.Show;
          end
          else if IsFire then
          begin
            FormPFXFire.FireFXManager := TOSWBFireFX(SelectedData).FManager;
            FormPFXFire.Caption := 'PFXFire editor [' + TOSWBFireFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXFire.Show;
          end
          else if IsTracer then
          begin
            FormPFXTracer.Manager := TXTracerFX(SelectedData).GetManager;
            FormPFXTracer.Caption := 'PFXTracer editor [' + TXTracerFX(SelectedData).GetManager.LibManagerName + ']';
            FormPFXTracer.Show;
          end
          else if IsThor then
          begin
            FormPFXThor.ThorFXManager := TOSWBThorFX(SelectedData).FManager;
            FormPFXThor.Caption := 'PFXThor editor [' + TOSWBThorFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXThor.Show;
          end
          else if IsFountain then
          begin
            FormPFXFountain.FountainFXManager := TOSWBFountainFX(SelectedData).FManager;
            FormPFXFountain.Caption := 'PFXFountain editor [' + TOSWBFountainFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXFountain.Show;
          end
          else if IsTrail then
          begin
            FormPFXTrail.TrailFXManager := TOSWBTrailFX(SelectedData).FManager;
            FormPFXTrail.Caption := 'PFXTrail editor [' + TOSWBTrailFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXTrail.Show;
          end
          else if IsAtmosphere then
          begin
            FormPFXAtmosphere.AtmosphereFXManager := TOSWBAtmosphereFX(SelectedData).FManager;
            FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' + TOSWBAtmosphereFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXAtmosphere.Show;
          end
          else if IsSprite then
          begin
            FormPFXSprite.SpriteFXManager := TOSWBSpriteFX(SelectedData).FManager;
            FormPFXSprite.Caption := 'PFXSprite editor [' + TOSWBSpriteFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXSprite.Show;
          end
          else if IsAnimatedSprite then
          begin
            FormPFXAnimatedSprite.AnimatedSpriteFXManager := TOSWBAnimatedSpriteFX(SelectedData).FManager;
            FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' + TOSWBAnimatedSpriteFX(SelectedData).FManager.LibManagerName + ']';
            FormPFXAnimatedSprite.Show;
          end;
          Break;
        end;
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonCreateEffectClick(Sender: TObject);
var
  Effect: TOSWObjectEffect;
begin
  if (SelectedSource <> nil) and (EffectOwner <> nil) then
  begin
    Effect := SelectedSource.GetEffect(EffectOwner, SelectedSource.LibSourceName);
    if Effect = nil then SelectedSource.GetOrCreateEffect(EffectOwner, SelectedSource.LibSourceName)
    else SelectedSource.SetupEffect(Effect);
    SetEffects(FEffects);
  end;
end;

procedure TFormPFXSourceEditor.ButtonAssignToEffectClick(Sender: TObject);
begin
  if (SelectedSource <> nil) and (EffectOwner <> nil) and (SelectedPFX <> nil) then
  begin
    if SelectedSource.GetEffectClass = SelectedPFX.ClassType then SelectedSource.SetupEffect(SelectedPFX)
    else
    begin
      SelectedPFX.Destroy;
      SelectedSource.GetOrCreateEffect(EffectOwner, SelectedSource.LibSourceName);
    end;
    SetEffects(FEffects);
  end;
end;

procedure TFormPFXSourceEditor.ListBoxEffectsClick(Sender: TObject);
begin
  if SelectedPFX <> nil then FActiveList := ListBoxEffects
  else if SelectedSource <> nil then FActiveList := ListBoxPFXSourceLibrary
  else if SelectedEffect <> nil then FActiveList := ListBoxEffects
  else FActiveList := nil;
  if SelectedPFX <> nil then
  begin
    ClearControls;
    EnableControls;
    FillControls;
  end
  else
  begin
    ClearControls;
    DisableControls;
  end;
  EnableEffects;
  if SourceActive then ListBoxPFXSourceLibrary.Color := clWindow
  else ListBoxPFXSourceLibrary.Color := clSilver;
  if EffectActive then ListBoxEffects.Color := clWindow
  else ListBoxEffects.Color := clSilver;
  ListBoxPFXSourceLibrary.Hide;
  ListBoxPFXSourceLibrary.Show;
  ListBoxEffects.Hide;
  ListBoxEffects.Show;
end;

procedure TFormPFXSourceEditor.ButtonDeleteEffectClick(Sender: TObject);
begin
  if SelectedPFX <> nil then
  begin
    SelectedPFX.Destroy;
    SetEffects(FEffects);
    SelectSource(nil);
  end
  else if SelectedEffect <> nil then
  begin
    SelectedEffect.Destroy;
    SetEffects(FEffects);
    SelectSource(nil);
  end;
end;

procedure TFormPFXSourceEditor.ButtonAssignToSourceClick(Sender: TObject);
begin
  if (SelectedSource <> nil) and (SelectedPFX <> nil) then
  begin
    SelectedSource.AssignData(SelectedPFX);
    SetEffects(FEffects);
  end;
end;

procedure TFormPFXSourceEditor.ApplyEffect(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if SelectedData <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    if Parser.GetCount > 0 then
    begin
      Section := Parser.GetSection(0);
      SelectedData.LoadFromStruct(Section);
      if SourceActive then ListBoxPFXSourceLibraryClick(Sender)
      else if EffectActive then ListBoxEffectsClick(Sender);
    end;
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormPFXSourceEditor.CloseEffectList(Sender: TObject);
begin
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormPFXSourceEditor.ButtonSingleParserClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if SelectedData <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    SelectedData.SaveToStruct(Section);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyEffect;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormPFXSourceEditor.ButtonFullParserClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  I: Integer;
  Effect: TOSWObjectEffect;
begin
  if (FEffects <> nil) and (FEffects <> nil) then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    for I := 0 to FEffects.FCount - 1 do
    begin
      Effect := FEffects.GetEffect(I);
      Effect.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    end;
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := CloseEffectList;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end
  else ButtonSingleParserClick(Sender);
end;

procedure TFormPFXSourceEditor.ButtonBThorFXTargetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsThor then
  begin
    X := TOSWBThorFX(SelectedData).Target.X;
    Y := TOSWBThorFX(SelectedData).Target.Y;
    Z := TOSWBThorFX(SelectedData).Target.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBThorFX(SelectedData).Target.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBThorFXTarget, TOSWBThorFX(SelectedData).Target.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsThor then
  begin
    X := TOSWBThorFX(SelectedData).Offset.X;
    Y := TOSWBThorFX(SelectedData).Offset.Y;
    Z := TOSWBThorFX(SelectedData).Offset.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBThorFX(SelectedData).Offset.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBThorFXOffset, TOSWBThorFX(SelectedData).Offset.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBThorFXGlowSizeChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).GlowSize := StrToFloatDef(EditBThorFXGlowSize.Text, TOSWBThorFX(SelectedData).GlowSize);
end;

procedure TFormPFXSourceEditor.EditBThorFXVibrateChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).Vibrate := StrToFloatDef(EditBThorFXVibrate.Text, TOSWBThorFX(SelectedData).Vibrate);
end;

procedure TFormPFXSourceEditor.ButtonBThorFXInnerColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsThor then
  begin
    SetVector(C, TOSWBThorFX(SelectedData).InnerColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBThorFX(SelectedData).InnerColor.Color := C;
      TXFrmTools.SetValue(EditBThorFXInnerColor, TOSWBThorFX(SelectedData).InnerColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXOuterColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsThor then
  begin
    SetVector(C, TOSWBThorFX(SelectedData).OuterColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBThorFX(SelectedData).OuterColor.Color := C;
      TXFrmTools.SetValue(EditBThorFXOuterColor, TOSWBThorFX(SelectedData).OuterColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBThorFXCoreColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsThor then
  begin
    SetVector(C, TOSWBThorFX(SelectedData).CoreColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBThorFX(SelectedData).CoreColor.Color := C;
      TXFrmTools.SetValue(EditBThorFXCoreColor, TOSWBThorFX(SelectedData).CoreColor.AsString);
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXGlowClick(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).Glow := CheckBoxBThorFXGlow.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXCoreClick(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).Core := CheckBoxBThorFXCore.Checked;
end;

procedure TFormPFXSourceEditor.EditBThorFXWildnessChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).Wildness := StrToFloatDef(EditBThorFXWildness.Text, TOSWBThorFX(SelectedData).Wildness);
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZWriteClick(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).ZWrite := CheckBoxBThorFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBThorFXZTestClick(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).ZTest := CheckBoxBThorFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.EditBThorFXOnCalcPointStateChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).OnCalcPointState := EditBThorFXOnCalcPointState.Text;
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXCoreBlendingModeChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).CoreBlendingMode := TBlendingMode(ComboBoxBThorFXCoreBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBThorFXGlowBlendingModeChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).GlowBlendingMode := TBlendingMode(ComboBoxBThorFXGlowBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxLibManagerChange(Sender: TObject);
begin
  if SourceActive then
  begin
    SelectedSource.LibManagerIndex := ComboBoxLibManager.ItemIndex;
    ListBoxPFXSourceLibraryClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxSrcPositionModeChange(Sender: TObject);
begin
  if IsSource then
    TOSWSourcePFXEffect(SelectedData).PositionMode := TOSWSourcePFXPositionMode(ComboBoxSrcPositionMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZTestClick(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FZTest := CheckBoxBFountainFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXActivedClick(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FActived := CheckBoxBFountainFXActived.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXBoundingClick(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FBounding := CheckBoxBFountainFXBounding.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBFountainFXZWriteClick(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FZWrite := CheckBoxBFountainFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.EditBFountainFXMaxParticlesChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FMaxParticles := StrToIntDef(EditBFountainFXMaxParticles.Text, TOSWBFountainFX(SelectedData).FMaxParticles);
end;

procedure TFormPFXSourceEditor.EditBFountainFXAddPerTimeChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FAddPerTime := StrToIntDef(EditBFountainFXAddPerTime.Text, TOSWBFountainFX(SelectedData).FAddPerTime);
end;

procedure TFormPFXSourceEditor.EditBFountainFXDelPerTimeChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FDelPerTime := StrToIntDef(EditBFountainFXDelPerTime.Text, TOSWBFountainFX(SelectedData).FDelPerTime);
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FVelocityMax := StrToIntDef(EditBFountainFXVelocityMax.Text, TOSWBFountainFX(SelectedData).FVelocityMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXVelocityMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FVelocityMin := StrToIntDef(EditBFountainFXVelocityMin.Text, TOSWBFountainFX(SelectedData).FVelocityMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).SetAngleStartMax(StrToIntDef(EditBFountainFXAngleStartMax.Text, TOSWBFountainFX(SelectedData).FAngleStartMax));
end;

procedure TFormPFXSourceEditor.EditBFountainFXAngleStartMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).SetAngleStartMin(StrToIntDef(EditBFountainFXAngleStartMin.Text, TOSWBFountainFX(SelectedData).FAngleStartMin));
end;

procedure TFormPFXSourceEditor.EditBFountainFXFloorChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FFloor := StrToFloatDef(EditBFountainFXFloor.Text, TOSWBFountainFX(SelectedData).FFloor);
end;

procedure TFormPFXSourceEditor.EditBFountainFXPositionDispersionChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FPositionDispersion := StrToFloatDef(EditBFountainFXPositionDispersion.Text, TOSWBFountainFX(SelectedData).FPositionDispersion);
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FFountainSizeMin := StrToFloatDef(EditBFountainFXFountainSizeMin.Text, TOSWBFountainFX(SelectedData).FFountainSizeMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXFountainSizeMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FFountainSizeMax := StrToFloatDef(EditBFountainFXFountainSizeMax.Text, TOSWBFountainFX(SelectedData).FFountainSizeMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FParticlesSizeMax := StrToIntDef(EditBFountainFXParticlesSizeMax.Text, TOSWBFountainFX(SelectedData).FParticlesSizeMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticlesSizeMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FParticlesSizeMin := StrToIntDef(EditBFountainFXParticlesSizeMin.Text, TOSWBFountainFX(SelectedData).FParticlesSizeMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FBoundingFactorMax := StrToFloatDef(EditBFountainFXBoundingFactorMax.Text, TOSWBFountainFX(SelectedData).FBoundingFactorMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXBoundingFactorMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FBoundingFactorMin := StrToFloatDef(EditBFountainFXBoundingFactorMin.Text, TOSWBFountainFX(SelectedData).FBoundingFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FParticleMassMin := StrToFloatDef(EditBFountainFXParticleMassMin.Text, TOSWBFountainFX(SelectedData).FParticleMassMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXParticleMassMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FParticleMassMax := StrToFloatDef(EditBFountainFXParticleMassMax.Text, TOSWBFountainFX(SelectedData).FParticleMassMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FTimesFactorMin := StrToFloatDef(EditBFountainFXTimesFactorMin.Text, TOSWBFountainFX(SelectedData).FTimesFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXTimesFactorMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FTimesFactorMax := StrToFloatDef(EditBFountainFXTimesFactorMax.Text, TOSWBFountainFX(SelectedData).FTimesFactorMax);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMinChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FLifeFactorMin := StrToFloatDef(EditBFountainFXLifeFactorMin.Text, TOSWBFountainFX(SelectedData).FLifeFactorMin);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLifeFactorMaxChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FLifeFactorMax := StrToFloatDef(EditBFountainFXLifeFactorMax.Text, TOSWBFountainFX(SelectedData).FLifeFactorMax);
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXPositionDispersionRangeClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsFountain then
  begin
    X := TOSWBFountainFX(SelectedData).FPositionDispersionRange[0];
    Y := TOSWBFountainFX(SelectedData).FPositionDispersionRange[1];
    Z := TOSWBFountainFX(SelectedData).FPositionDispersionRange[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(SelectedData).FPositionDispersionRange := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXPositionDispersionRange, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FPositionDispersionRange[0],
         TOSWBFountainFX(SelectedData).FPositionDispersionRange[1],
         TOSWBFountainFX(SelectedData).FPositionDispersionRange[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXScaleFactorClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsFountain then
  begin
    X := TOSWBFountainFX(SelectedData).FScaleFactor[0];
    Y := TOSWBFountainFX(SelectedData).FScaleFactor[1];
    Z := TOSWBFountainFX(SelectedData).FScaleFactor[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(SelectedData).FScaleFactor := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXScaleFactor, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FScaleFactor[0],
         TOSWBFountainFX(SelectedData).FScaleFactor[1],
         TOSWBFountainFX(SelectedData).FScaleFactor[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorStartClick(Sender: TObject);
var
  C: TVector;
begin
  if IsFountain then
  begin
    SetVector(C, TOSWBFountainFX(SelectedData).FColorStart);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBFountainFX(SelectedData).FColorStart := C;
      TXFrmTools.SetValue(EditBFountainFXColorStart, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FColorStart[0],
         TOSWBFountainFX(SelectedData).FColorStart[1],
         TOSWBFountainFX(SelectedData).FColorStart[2],
         TOSWBFountainFX(SelectedData).FColorStart[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXColorEndClick(Sender: TObject);
var
  C: TVector;
begin
  if IsFountain then
  begin
    SetVector(C, TOSWBFountainFX(SelectedData).FColorEnd);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBFountainFX(SelectedData).FColorEnd := C;
      TXFrmTools.SetValue(EditBFountainFXColorEnd, Format('(%g; %g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FColorEnd[0],
         TOSWBFountainFX(SelectedData).FColorEnd[1],
         TOSWBFountainFX(SelectedData).FColorEnd[2],
         TOSWBFountainFX(SelectedData).FColorEnd[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerScaleChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FPowerScale := StrToFloatDef(EditBFountainFXPowerScale.Text, TOSWBFountainFX(SelectedData).FPowerScale);
end;

procedure TFormPFXSourceEditor.EditBFountainFXStopScaleChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FStopScale := StrToFloatDef(EditBFountainFXStopScale.Text, TOSWBFountainFX(SelectedData).FStopScale);
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsFountain then
  begin
    X := TOSWBFountainFX(SelectedData).FOffset[0];
    Y := TOSWBFountainFX(SelectedData).FOffset[1];
    Z := TOSWBFountainFX(SelectedData).FOffset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(SelectedData).FOffset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBFountainFXOffset, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FOffset[0],
         TOSWBFountainFX(SelectedData).FOffset[1],
         TOSWBFountainFX(SelectedData).FOffset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsFountain then
  begin
    X := TOSWBFountainFX(SelectedData).FDirection[0];
    Y := TOSWBFountainFX(SelectedData).FDirection[1];
    Z := TOSWBFountainFX(SelectedData).FDirection[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(SelectedData).FDirection := VectorMake(X, Y, Z, TOSWBFountainFX(SelectedData).FDirection[3]);
      TXFrmTools.SetValue(EditBFountainFXDirection, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FDirection[0],
         TOSWBFountainFX(SelectedData).FDirection[1],
         TOSWBFountainFX(SelectedData).FDirection[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBFountainFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsFountain then
  begin
    X := TOSWBFountainFX(SelectedData).FUp[0];
    Y := TOSWBFountainFX(SelectedData).FUp[1];
    Z := TOSWBFountainFX(SelectedData).FUp[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBFountainFX(SelectedData).FUp := VectorMake(X, Y, Z, TOSWBFountainFX(SelectedData).FUp[3]);
      TXFrmTools.SetValue(EditBFountainFXUp, Format('(%g; %g; %g)',
        [TOSWBFountainFX(SelectedData).FUp[0],
         TOSWBFountainFX(SelectedData).FUp[1],
         TOSWBFountainFX(SelectedData).FUp[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXBlendingModeChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FBlendingMode := TBlendingMode(ComboBoxBFountainFXBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBFountainFXSpritesPerTextureChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FSpritesPerTexture := TSpritesPerTexture(ComboBoxBFountainFXSpritesPerTexture.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBFountainFXLibMaterialNameChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).SetLibMaterialName(EditBFountainFXLibMaterialName.Text);
end;

procedure TFormPFXSourceEditor.EditBFountainFXGravityChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FGravity := StrToFloatDef(EditBFountainFXGravity.Text, TOSWBFountainFX(SelectedData).FGravity);
end;

procedure TFormPFXSourceEditor.EditBFountainFXStartScaleChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FStartScale := StrToFloatDef(EditBFountainFXStartScale.Text, TOSWBFountainFX(SelectedData).FStartScale);
end;

procedure TFormPFXSourceEditor.EditBFountainFXPowerColorChange(Sender: TObject);
begin
  if IsFountain then
    TOSWBFountainFX(SelectedData).FPowerColor := StrToFloatDef(EditBFountainFXPowerColor.Text, TOSWBFountainFX(SelectedData).FPowerColor);
end;

procedure TFormPFXSourceEditor.EditBTrailFXVertLimitChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.VertLimit := StrToIntDef(EditBTrailFXVertLimit.Text, TOSWBTrailFX(SelectedData).FTrail.VertLimit);
end;

procedure TFormPFXSourceEditor.EditBTrailFXTimeLimitChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.TimeLimit := StrToFloatDef(EditBTrailFXTimeLimit.Text, TOSWBTrailFX(SelectedData).FTrail.TimeLimit);
end;

procedure TFormPFXSourceEditor.EditBTrailFXMinDistanceChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.MinDistance := StrToFloatDef(EditBTrailFXMinDistance.Text, TOSWBTrailFX(SelectedData).FTrail.MinDistance);
end;

procedure TFormPFXSourceEditor.EditBTrailFXAlphaChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.Alpha := StrToFloatDef(EditBTrailFXAlpha.Text, TOSWBTrailFX(SelectedData).FTrail.Alpha);
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXAlphaFadeClick(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.AlphaFade := CheckBoxBTrailFXAlphaFade.Checked;
end;

procedure TFormPFXSourceEditor.EditBTrailFXUVScaleChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.UVScale := StrToFloatDef(EditBTrailFXUVScale.Text, TOSWBTrailFX(SelectedData).FTrail.UVScale);
end;

procedure TFormPFXSourceEditor.ComboBoxBTrailFXMarkStyleChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.MarkStyle := TMarkStyle(ComboBoxBTrailFXMarkStyle.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBTrailFXMarkWidthChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.MarkWidth := StrToFloatDef(EditBTrailFXMarkWidth.Text, TOSWBTrailFX(SelectedData).FTrail.MarkWidth);
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXEnabledClick(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.Enabled := CheckBoxBTrailFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZWriteClick(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.ZWrite := CheckBoxBTrailFXZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXZTestClick(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.ZTest := CheckBoxBTrailFXZTest.Checked;
end;

procedure TFormPFXSourceEditor.EditBTrailFXLibMaterialNameChange(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.Material.LibMaterialName := EditBTrailFXLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsTrail then
  begin
    X := TOSWBTrailFX(SelectedData).FTrail.Position.X;
    Y := TOSWBTrailFX(SelectedData).FTrail.Position.Y;
    Z := TOSWBTrailFX(SelectedData).FTrail.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(SelectedData).FTrail.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXPosition, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Position.X,
         TOSWBTrailFX(SelectedData).FTrail.Position.Y,
         TOSWBTrailFX(SelectedData).FTrail.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsTrail then
  begin
    X := TOSWBTrailFX(SelectedData).FTrail.Direction.X;
    Y := TOSWBTrailFX(SelectedData).FTrail.Direction.Y;
    Z := TOSWBTrailFX(SelectedData).FTrail.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(SelectedData).FTrail.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXDirection, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Direction.X,
         TOSWBTrailFX(SelectedData).FTrail.Direction.Y,
         TOSWBTrailFX(SelectedData).FTrail.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBTrailFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsTrail then
  begin
    X := TOSWBTrailFX(SelectedData).FTrail.Up.X;
    Y := TOSWBTrailFX(SelectedData).FTrail.Up.Y;
    Z := TOSWBTrailFX(SelectedData).FTrail.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBTrailFX(SelectedData).FTrail.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBTrailFXUp, Format('(%g; %g; %g)',
        [TOSWBTrailFX(SelectedData).FTrail.Up.X,
         TOSWBTrailFX(SelectedData).FTrail.Up.Y,
         TOSWBTrailFX(SelectedData).FTrail.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXSlicesChange(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.Slices := StrToIntDef(EditBAtmosphereFXSlices.Text, TOSWBAtmosphereFX(SelectedData).FAtmosphere.Slices);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXOpacityChange(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.Opacity := StrToFloatDef(EditBAtmosphereFXOpacity.Text, TOSWBAtmosphereFX(SelectedData).FAtmosphere.Opacity);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXAtmosphereRadiusChange(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.AtmosphereRadius := StrToFloatDef(EditBAtmosphereFXAtmosphereRadius.Text, TOSWBAtmosphereFX(SelectedData).FAtmosphere.AtmosphereRadius);
end;

procedure TFormPFXSourceEditor.EditBAtmosphereFXPlanetRadiusChange(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.PlanetRadius := StrToFloatDef(EditBAtmosphereFXPlanetRadius.Text, TOSWBAtmosphereFX(SelectedData).FAtmosphere.PlanetRadius);
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXLowAtmColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsAtmosphere then
  begin
    SetVector(C, TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color := C;
      TXFrmTools.SetValue(EditBAtmosphereFXLowAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[0],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[1],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[2],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.LowAtmColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXHighAtmColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsAtmosphere then
  begin
    SetVector(C, TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color := C;
      TXFrmTools.SetValue(EditBAtmosphereFXHighAtmColor, Format('(%g; %g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[0],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[1],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[2],
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.HighAtmColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ComboBoxBAtmosphereFXBlendingModeChange(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.BlendingMode := TOSWAtmosphereBlendingMode(ComboBoxBAtmosphereFXBlendingMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.ButtonBAtmosphereFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAtmosphere then
  begin
    X := TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.X;
    Y := TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Y;
    Z := TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAtmosphereFXPosition, Format('(%g; %g; %g)',
        [TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.X,
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Y,
         TOSWBAtmosphereFX(SelectedData).FAtmosphere.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAtmosphereFXVisibleClick(Sender: TObject);
begin
  if IsAtmosphere then
    TOSWBAtmosphereFX(SelectedData).FAtmosphere.Visible := CheckBoxBAtmosphereFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXWidthChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Width := StrToFloatDef(EditBSpriteFXWidth.Text, TOSWBSpriteFX(SelectedData).FSprite.Width);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXHeightChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Height := StrToFloatDef(EditBSpriteFXHeight.Text, TOSWBSpriteFX(SelectedData).FSprite.Height);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXRotationChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Rotation := StrToFloatDef(EditBSpriteFXRotation.Text, TOSWBSpriteFX(SelectedData).FSprite.Rotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaChannelChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaChannel := StrToFloatDef(EditBSpriteFXAlphaChannel.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaChannel);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZWriteClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.NoZWrite := CheckBoxBSpriteFXNoZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXNoZTestClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.NoZTest := CheckBoxBSpriteFXNoZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorUClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.MirrorU := CheckBoxBSpriteFXMirrorU.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXMirrorVClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.MirrorV := CheckBoxBSpriteFXMirrorV.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.TimeLoop := CheckBoxBSpriteFXTimeLoop.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXOnEndTimeFreeClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FOnEndTimeFree := CheckBoxBSpriteFXOnEndTimeFree.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXUseLifeColorClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.UseLifeColor := CheckBoxBSpriteFXUseLifeColor.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXVisibleClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Visible := CheckBoxBSpriteFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsSprite then
  begin
    SetVector(C, TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color := C;
      TXFrmTools.SetValue(EditBSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.StartColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXLifeColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsSprite then
  begin
    SetVector(C, TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color := C;
      TXFrmTools.SetValue(EditBSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.LifeColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsSprite then
  begin
    SetVector(C, TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color := C;
      TXFrmTools.SetValue(EditBSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[0],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[1],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[2],
         TOSWBSpriteFX(SelectedData).FSprite.EndColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.Position.X;
    Y := TOSWBSpriteFX(SelectedData).FSprite.Position.Y;
    Z := TOSWBSpriteFX(SelectedData).FSprite.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Position.X,
         TOSWBSpriteFX(SelectedData).FSprite.Position.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.Scale.X;
    Y := TOSWBSpriteFX(SelectedData).FSprite.Scale.Y;
    Z := TOSWBSpriteFX(SelectedData).FSprite.Scale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.Scale.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Scale.X,
         TOSWBSpriteFX(SelectedData).FSprite.Scale.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Scale.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.Direction.X;
    Y := TOSWBSpriteFX(SelectedData).FSprite.Direction.Y;
    Z := TOSWBSpriteFX(SelectedData).FSprite.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Direction.X,
         TOSWBSpriteFX(SelectedData).FSprite.Direction.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.Up.X;
    Y := TOSWBSpriteFX(SelectedData).FSprite.Up.Y;
    Z := TOSWBSpriteFX(SelectedData).FSprite.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.Up.X,
         TOSWBSpriteFX(SelectedData).FSprite.Up.Y,
         TOSWBSpriteFX(SelectedData).FSprite.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLibMaterialNameChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Material.LibMaterialName := EditBSpriteFXLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.StartTime := StrToFloatDef(EditBSpriteFXStartTime.Text, TOSWBSpriteFX(SelectedData).FSprite.StartTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXLifeTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.LifeTime := StrToFloatDef(EditBSpriteFXLifeTime.Text, TOSWBSpriteFX(SelectedData).FSprite.LifeTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.EndTime := StrToFloatDef(EditBSpriteFXEndTime.Text, TOSWBSpriteFX(SelectedData).FSprite.EndTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXOnEndTimeStateChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FOnEndTimeState := EditBSpriteFXOnEndTimeState.Text;
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsClick(Sender: TObject);
var
  Animation: TSpriteAnimation;
  I: Integer;
begin
  Animation := SelectedAnimation;
  if Animation <> nil then
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, Animation.CurrentFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, Animation.StartFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, Animation.EndFrame);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, Animation.FrameWidth);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, Animation.FrameHeight);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, Animation.LibMaterialName);
    TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, Ord(Animation.Dimensions));
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, Animation.Interval);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, Animation.FrameRate, '%0.4f');
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, Animation.Margins.Left);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, Animation.Margins.Top);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, Animation.Margins.Right);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, Animation.Margins.Bottom);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, Animation.ImageWidth);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, Animation.ImageHeight);
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to Animation.Frames.FCount - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
  end
  else
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsCurrentFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsStartFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsEndFrame, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameHeight, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsLibMaterialName, '');
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    TXFrmTools.SetValue(ComboBoxBAnimatedSpriteFXAnimationsDimensions, -1);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsInterval, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFrameRate, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsLeft, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsTop, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsRight, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsMarginsBottom, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsImageHeight, 0);
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
  end;
  EnableControls;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsAddClick(Sender: TObject);
begin
  if IsAnimatedSprite then
  begin
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Animations.Add;
    ListBoxPFXSourceLibraryClick(Sender);
    ListBoxBAnimatedSpriteFXAnimationsClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsDeleteClick(Sender: TObject);
begin
  if SelectedAnimation <> nil then
  begin
    SelectedAnimation.Destroy;
    ListBoxPFXSourceLibraryClick(Sender);
    ListBoxBAnimatedSpriteFXAnimationsClick(Sender);
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsCurrentFrameChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.CurrentFrame := StrToIntDef(EditBAnimatedSpriteFXAnimationsCurrentFrame.Text, SelectedAnimation.CurrentFrame);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsStartFrameChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.StartFrame := StrToIntDef(EditBAnimatedSpriteFXAnimationsStartFrame.Text, SelectedAnimation.StartFrame);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsEndFrameChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.EndFrame := StrToIntDef(EditBAnimatedSpriteFXAnimationsEndFrame.Text, SelectedAnimation.EndFrame);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameWidthChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.FrameWidth := StrToIntDef(EditBAnimatedSpriteFXAnimationsFrameWidth.Text, SelectedAnimation.FrameWidth);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameHeightChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.FrameHeight := StrToIntDef(EditBAnimatedSpriteFXAnimationsFrameHeight.Text, SelectedAnimation.FrameHeight);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsLibMaterialNameChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.LibMaterialName := EditBAnimatedSpriteFXAnimationsLibMaterialName.Text;
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationsDimensionsChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Dimensions := TSpriteFrameDimensions(ComboBoxBAnimatedSpriteFXAnimationsDimensions.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsIntervalChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Interval := StrToIntDef(EditBAnimatedSpriteFXAnimationsInterval.Text, SelectedAnimation.Interval);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFrameRateChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.FrameRate := StrToFloatDef(EditBAnimatedSpriteFXAnimationsFrameRate.Text, SelectedAnimation.FrameRate);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsLeftChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Margins.Left := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsLeft.Text, SelectedAnimation.Margins.Left);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsTopChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Margins.Top := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsTop.Text, SelectedAnimation.Margins.Top);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsRightChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Margins.Right := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsRight.Text, SelectedAnimation.Margins.Right);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsMarginsBottomChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.Margins.Bottom := StrToIntDef(EditBAnimatedSpriteFXAnimationsMarginsBottom.Text, SelectedAnimation.Margins.Bottom);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageWidthChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.ImageWidth := StrToIntDef(EditBAnimatedSpriteFXAnimationsImageWidth.Text, SelectedAnimation.ImageWidth);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsImageHeightChange(Sender: TObject);
begin
  if SelectedAnimation <> nil then
    SelectedAnimation.ImageHeight := StrToIntDef(EditBAnimatedSpriteFXAnimationsImageHeight.Text, SelectedAnimation.ImageHeight);
end;

procedure TFormPFXSourceEditor.ListBoxBAnimatedSpriteFXAnimationsFramesClick(Sender: TObject);
var
  Frame: TSpriteAnimFrame;
begin
  Frame := SelectedFrame;
  if Frame <> nil then
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, Frame.OffsetX);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, Frame.OffsetY);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, Frame.Width);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, Frame.Height);
  end
  else
  begin
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
    TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
  end;
  EnableControls;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesAddClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedAnimation <> nil then
  begin
    SelectedAnimation.Frames.Add;
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to SelectedAnimation.Frames.FCount - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
    if SelectedFrame <> nil then
    begin
      ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := SelectedFrame.Index;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SelectedFrame.OffsetX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SelectedFrame.OffsetY);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SelectedFrame.Width);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SelectedFrame.Height);
    end
    else
    begin
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAnimationsFramesDeleteClick(Sender: TObject);
var
  I: Integer;
begin
  if SelectedFrame <> nil then
  begin
    SelectedFrame.Destroy;
    ListBoxBAnimatedSpriteFXAnimationsFrames.Clear;
    for I := 0 to SelectedAnimation.Frames.FCount - 1 do
      ListBoxBAnimatedSpriteFXAnimationsFrames.Items.Add(IntToStr(I));
    if SelectedFrame <> nil then
    begin
      ListBoxBAnimatedSpriteFXAnimationsFrames.ItemIndex := SelectedFrame.Index;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, SelectedFrame.OffsetX);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, SelectedFrame.OffsetY);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, SelectedFrame.Width);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, SelectedFrame.Height);
    end
    else
    begin
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetX, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesOffsetY, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesWidth, 0);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAnimationsFramesHeight, 0);
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetXChange(Sender: TObject);
begin
  if SelectedFrame <> nil then
    SelectedFrame.OffsetX := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesOffsetX.Text, SelectedFrame.OffsetX);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesOffsetYChange(Sender: TObject);
begin
  if SelectedFrame <> nil then
    SelectedFrame.OffsetY := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesOffsetY.Text, SelectedFrame.OffsetY);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesWidthChange(Sender: TObject);
begin
  if SelectedFrame <> nil then
    SelectedFrame.Width := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesWidth.Text, SelectedFrame.Width);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationsFramesHeightChange(Sender: TObject);
begin
  if SelectedFrame <> nil then
    SelectedFrame.Height := StrToIntDef(EditBAnimatedSpriteFXAnimationsFramesHeight.Text, SelectedFrame.Height);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXIntervalChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Interval := StrToIntDef(EditBAnimatedSpriteFXInterval.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Interval);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAnimationIndexChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AnimationIndex := StrToIntDef(EditBAnimatedSpriteFXAnimationIndex.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AnimationIndex);
end;

procedure TFormPFXSourceEditor.ComboBoxBAnimatedSpriteFXAnimationModeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AnimationMode := TSpriteAnimationMode(ComboBoxBAnimatedSpriteFXAnimationMode.ItemIndex);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXPixelRatioChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.PixelRatio := StrToIntDef(EditBAnimatedSpriteFXPixelRatio.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.PixelRatio);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXRotationChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Rotation := StrToFloatDef(EditBAnimatedSpriteFXRotation.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Rotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXFrameRateChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FrameRate := StrToFloatDef(EditBAnimatedSpriteFXFrameRate.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FrameRate);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.X;
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Y;
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Position.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.X;
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Y;
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXScale, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Scale.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.X;
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Y;
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXDirection, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Direction.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXUpClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.X;
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Y;
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.AsAffineVector := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXUp, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.X,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Y,
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.Up.Z]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnFrameStateChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FOnFrameState := EditBAnimatedSpriteFXOnFrameState.Text;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndFrameStateChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FOnEndFrameState := EditBAnimatedSpriteFXOnEndFrameState.Text;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnStartFrameStateChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FOnStartFrameState := EditBAnimatedSpriteFXOnStartFrameState.Text;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsAnimatedSprite then
  begin
    SetVector(C, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color := C;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZWriteClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.NoZWrite := CheckBoxBAnimatedSpriteFXNoZWrite.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXNoZTestClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.NoZTest := CheckBoxBAnimatedSpriteFXNoZTest.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXUseLifeColorClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.UseLifeColor := CheckBoxBAnimatedSpriteFXUseLifeColor.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorUClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.MirrorU := CheckBoxBAnimatedSpriteFXMirrorU.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXMirrorVClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.MirrorV := CheckBoxBAnimatedSpriteFXMirrorV.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXVisibleClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Visible := CheckBoxBAnimatedSpriteFXVisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeLoop := CheckBoxBAnimatedSpriteFXTimeLoop.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXOnEndTimeFreeClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FOnEndTimeFree := CheckBoxBAnimatedSpriteFXOnEndTimeFree.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartTime := StrToFloatDef(EditBAnimatedSpriteFXStartTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartTime);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXLifeColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsAnimatedSprite then
  begin
    SetVector(C, TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color := C;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXLifeColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXLifeTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeTime := StrToFloatDef(EditBAnimatedSpriteFXLifeTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.LifeTime);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndColorClick(Sender: TObject);
var
  C: TVector;
begin
  if IsAnimatedSprite then
  begin
    SetVector(C, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color);
    if ColorEditorForm.Execute(C) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color := C;
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndColor, Format('(%g; %g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[2],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndColor.Color[3]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndTime := StrToFloatDef(EditBAnimatedSpriteFXEndTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXOnEndTimeStateChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FOnEndTimeState := EditBAnimatedSpriteFXOnEndTimeState.Text;
end;

procedure TFormPFXSourceEditor.ButtonCreateAbstractEffectClick(Sender: TObject);
var
  S, TypeName: string;
  Kind: TOSWCollectionItemClass;
begin
  if (FEffects <> nil) and (ComboBoxAbstractEffects.ItemIndex >= 0) and
     (ComboBoxAbstractEffects.ItemIndex < ComboBoxAbstractEffects.Items.Count) then
  begin
    with ComboBoxAbstractEffects do TypeName := Items[ItemIndex];
    S := TypeName + IntToStr(FEffects.FCount);
    if InputQuery('Create effect', 'uniq name of effect', S) then
    begin
      Kind := FindOSWCollectionItemClass(TypeName);
      if (Kind <> nil) and Kind.InheritsFrom(TOSWBaseBehaviour) then
      begin
        FEffects.AddNew(Kind).Name := S;
        SetEffects(FEffects);
      end;
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBThorFXCoreSizeChange(Sender: TObject);
begin
  if IsThor then
    TOSWBThorFX(SelectedData).CoreSize := StrToFloatDef(EditBThorFXCoreSize.Text, TOSWBThorFX(SelectedData).CoreSize);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartPowerChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.StartPower := StrToFloatDef(EditBSpriteFXStartPower.Text, TOSWBSpriteFX(SelectedData).FSprite.StartPower);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndPowerChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.EndPower := StrToFloatDef(EditBSpriteFXEndPower.Text, TOSWBSpriteFX(SelectedData).FSprite.EndPower);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Turn := StrToFloatDef(EditBSpriteFXTurn.Text, TOSWBSpriteFX(SelectedData).FSprite.Turn);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartScaleChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.StartScale := StrToFloatDef(EditBSpriteFXStartScale.Text, TOSWBSpriteFX(SelectedData).FSprite.StartScale);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXStartRotationChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.StartRotation := StrToFloatDef(EditBSpriteFXStartRotation.Text, TOSWBSpriteFX(SelectedData).FSprite.StartRotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndRotationChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.EndRotation := StrToFloatDef(EditBSpriteFXEndRotation.Text, TOSWBSpriteFX(SelectedData).FSprite.EndRotation);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXSleepTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.SleepTime := StrToFloatDef(EditBSpriteFXSleepTime.Text, TOSWBSpriteFX(SelectedData).FSprite.SleepTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXEndScaleChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.EndScale := StrToFloatDef(EditBSpriteFXEndScale.Text, TOSWBSpriteFX(SelectedData).FSprite.EndScale);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXBirthTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.BirthTime := StrToFloatDef(EditBSpriteFXBirthTime.Text, TOSWBSpriteFX(SelectedData).FSprite.BirthTime);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpScaleClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.LerpScale := CheckBoxBSpriteFXLerpScale.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpRotationClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.LerpRotation := CheckBoxBSpriteFXLerpRotation.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartPowerChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartPower := StrToFloatDef(EditBAnimatedSpriteFXStartPower.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartPower);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndPowerChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndPower := StrToFloatDef(EditBAnimatedSpriteFXEndPower.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndPower);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Turn := StrToFloatDef(EditBAnimatedSpriteFXTurn.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.Turn);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartScaleChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartScale := StrToFloatDef(EditBAnimatedSpriteFXStartScale.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartScale);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXStartRotationChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartRotation := StrToFloatDef(EditBAnimatedSpriteFXStartRotation.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.StartRotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndRotationChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndRotation := StrToFloatDef(EditBAnimatedSpriteFXEndRotation.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndRotation);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXSleepTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.SleepTime := StrToFloatDef(EditBAnimatedSpriteFXSleepTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.SleepTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXEndScaleChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndScale := StrToFloatDef(EditBAnimatedSpriteFXEndScale.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.EndScale);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXBirthTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.BirthTime := StrToFloatDef(EditBAnimatedSpriteFXBirthTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.BirthTime);
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpScaleClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.LerpScale := CheckBoxBAnimatedSpriteFXLerpScale.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpRotationClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.LerpRotation := CheckBoxBAnimatedSpriteFXLerpRotation.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpPositionClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.FLerpPosition := CheckBoxBSpriteFXLerpPosition.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXStartPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[0];
    Y := TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[1];
    Z := TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.FStartPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[0],
         TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[1],
         TOSWBSpriteFX(SelectedData).FSprite.FStartPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXEndPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[0];
    Y := TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[1];
    Z := TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.FEndPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[0],
         TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[1],
         TOSWBSpriteFX(SelectedData).FSprite.FEndPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpPositionClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FLerpPosition := CheckBoxBAnimatedSpriteFXLerpPosition.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXStartPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[0];
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[1];
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXStartPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FStartPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXEndPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[0];
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[1];
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXEndPosition, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FEndPosition[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXLerpAroundClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.FLerpAround := CheckBoxBSpriteFXLerpAround.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeLoopBackwardClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.TimeLoopBackward := CheckBoxBSpriteFXTimeLoopBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXTimeBounceBackwardClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.TimeBounceBackward := CheckBoxBSpriteFXTimeBounceBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXLerpAroundClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FLerpAround := CheckBoxBAnimatedSpriteFXLerpAround.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeLoopBackwardClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeLoopBackward := CheckBoxBAnimatedSpriteFXTimeLoopBackward.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXTimeBounceBackwardClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.TimeBounceBackward := CheckBoxBAnimatedSpriteFXTimeBounceBackward.Checked;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScaleClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.FTexScale[0];
    Y := TOSWBSpriteFX(SelectedData).FSprite.FTexScale[1];
    Z := TOSWBSpriteFX(SelectedData).FSprite.FTexScale[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.FTexScale := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexScale, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexScale[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScale[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScale[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexScrollClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[0];
    Y := TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[1];
    Z := TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.FTexScroll := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexScroll, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexScroll[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonBSpriteFXTexOffsetClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsSprite then
  begin
    X := TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[0];
    Y := TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[1];
    Z := TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBSpriteFX(SelectedData).FSprite.FTexOffset := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBSpriteFXTexOffset, Format('(%g; %g; %g)',
        [TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[0],
         TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[1],
         TOSWBSpriteFX(SelectedData).FSprite.FTexOffset[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.EditBSpriteFXTurnTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.TurnTime := StrToFloatDef(EditBSpriteFXTurnTime.Text, TOSWBSpriteFX(SelectedData).FSprite.TurnTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXScrollTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.ScrollTime := StrToFloatDef(EditBSpriteFXScrollTime.Text, TOSWBSpriteFX(SelectedData).FSprite.ScrollTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXTurnTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.TurnTime := StrToFloatDef(EditBAnimatedSpriteFXTurnTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.TurnTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaStartFactorChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaStartFactor := StrToFloatDef(EditBSpriteFXAlphaStartFactor.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaStartFactor);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaEndFactorChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaEndFactor := StrToFloatDef(EditBSpriteFXAlphaEndFactor.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaEndFactor);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaTimeChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaTime := StrToFloatDef(EditBSpriteFXAlphaTime.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaTime);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaDeltaChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaDelta := StrToFloatDef(EditBSpriteFXAlphaDelta.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaDelta);
end;

procedure TFormPFXSourceEditor.EditBSpriteFXAlphaPowerChange(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaPower := StrToFloatDef(EditBSpriteFXAlphaPower.Text, TOSWBSpriteFX(SelectedData).FSprite.AlphaPower);
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaResetClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaReset := CheckBoxBSpriteFXAlphaReset.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaDisabledClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaDisabled := CheckBoxBSpriteFXAlphaDisabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXAlphaInvisibleClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.AlphaInvisible := CheckBoxBSpriteFXAlphaInvisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBSpriteFXEnabledClick(Sender: TObject);
begin
  if IsSprite then
    TOSWBSpriteFX(SelectedData).FSprite.Enabled := CheckBoxBSpriteFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaStartFactorChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaStartFactor := StrToFloatDef(EditBAnimatedSpriteFXAlphaStartFactor.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaStartFactor);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaEndFactorChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaEndFactor := StrToFloatDef(EditBAnimatedSpriteFXAlphaEndFactor.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaEndFactor);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaTimeChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaTime := StrToFloatDef(EditBAnimatedSpriteFXAlphaTime.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaTime);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaDeltaChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaDelta := StrToFloatDef(EditBAnimatedSpriteFXAlphaDelta.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaDelta);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAlphaPowerChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaPower := StrToFloatDef(EditBAnimatedSpriteFXAlphaPower.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaPower);
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaResetClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaReset := CheckBoxBAnimatedSpriteFXAlphaReset.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaDisabledClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaDisabled := CheckBoxBAnimatedSpriteFXAlphaDisabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAlphaInvisibleClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.AlphaInvisible := CheckBoxBAnimatedSpriteFXAlphaInvisible.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXEnabledClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.Enabled := CheckBoxBAnimatedSpriteFXEnabled.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBTrailFXUVRepeatClick(Sender: TObject);
begin
  if IsTrail then
    TOSWBTrailFX(SelectedData).FTrail.UVRepeat := CheckBoxBTrailFXUVRepeat.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAligned := CheckBoxBAnimatedSpriteFXAxisAligned.Checked;
end;

procedure TFormPFXSourceEditor.CheckBoxBAnimatedSpriteFXAxisAlignedToCameraClick(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamera := CheckBoxBAnimatedSpriteFXAxisAlignedToCamera.Checked;
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedXChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedX := StrToIntDef(EditBAnimatedSpriteFXAxisAlignedX.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedX);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedYChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedY := StrToIntDef(EditBAnimatedSpriteFXAxisAlignedY.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedY);
end;

procedure TFormPFXSourceEditor.EditBAnimatedSpriteFXAxisAlignedToCamDirChange(Sender: TObject);
begin
  if IsAnimatedSprite then
    TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamDir := StrToIntDef(EditBAnimatedSpriteFXAxisAlignedToCamDir.Text, TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamDir);
end;

procedure TFormPFXSourceEditor.ButtonBAnimatedSpriteFXAxisAlignedToCamRotClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if IsAnimatedSprite then
  begin
    X := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[0];
    Y := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[1];
    Z := TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot := AffineVectorMake(X, Y, Z);
      TXFrmTools.SetValue(EditBAnimatedSpriteFXAxisAlignedToCamRot, Format('(%g; %g; %g)',
        [TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[0],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[1],
         TOSWBAnimatedSpriteFX(SelectedData).FSprite.FAxisAlignedToCamRot[2]]));
    end;
  end;
end;

procedure TFormPFXSourceEditor.ButtonReloadClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (gProject <> nil) then
  begin
    gProject.Resources.PFXSourceLibraryFileName := gProject.Resources.PFXSourceLibraryFileName;
    SetSourceLibrary(FLibrary);
  end;
end;

initialization
finalization
  ReleaseFormPFXSourceEditor;
end.
