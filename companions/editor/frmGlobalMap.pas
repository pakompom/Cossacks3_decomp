unit frmGlobalMap;

interface

uses Classes, Controls, Dialogs, ExtDlgs, Forms, StdCtrls;

type
  TGlobalMapForm = class(TForm) // @size $530
  published
    EditTileCoverFileName: TEdit; // @offset $2F8
    LabelTileCoverFileName: TLabel; // @offset $2FC
    ButtonOpenTileCoverFile: TButton; // @offset $300
    OpenDialog: TOpenDialog; // @offset $304
    EditHeightDataFileName: TEdit; // @offset $308
    LabelHeightDataFileName: TLabel; // @offset $30C
    ButtonOpenHeightDataFile: TButton; // @offset $310
    OpenPictureDialog: TOpenPictureDialog; // @offset $314
    EditMinHeight: TEdit; // @offset $318
    LabelMinHeight: TLabel; // @offset $31C
    EditMaxHeight: TEdit; // @offset $320
    LabelMaxHeight: TLabel; // @offset $324
    ButtonSave: TButton; // @offset $328
    SaveDialog: TSaveDialog; // @offset $32C
    ButtonLoad: TButton; // @offset $330
    EditSurfaceFileName: TEdit; // @offset $334
    LabelSurfaceFileName: TLabel; // @offset $338
    ButtonOpenSurfaceFileName: TButton; // @offset $33C
    ButtonGenerate: TButton; // @offset $340
    EditWidth: TEdit; // @offset $344
    LabelWidth: TLabel; // @offset $348
    EditHeight: TEdit; // @offset $34C
    LabelHeight: TLabel; // @offset $350
    ButtonApply: TButton; // @offset $354
    EditSharpFactor: TEdit; // @offset $358
    LabelSharpFactor: TLabel; // @offset $35C
    EditSmoothPasses: TEdit; // @offset $360
    LabelSmoothPasses: TLabel; // @offset $364
    EditTileSmoothPasses: TEdit; // @offset $368
    LabelTileSmoothPasses: TLabel; // @offset $36C
    EditTileSmoothListFileName: TEdit; // @offset $370
    LabelTileSmoothListFileName: TLabel; // @offset $374
    ButtonTileSmoothListFileName: TButton; // @offset $378
    EditMaxDepth: TEdit; // @offset $37C
    LabelMaxDepth: TLabel; // @offset $380
    CheckBoxAddWater: TCheckBox; // @offset $384
    EditTownFailCount: TEdit; // @offset $388
    LabelTownFailCount: TLabel; // @offset $38C
    EditTownTypesFileName: TEdit; // @offset $390
    LabelTownTypesFileName: TLabel; // @offset $394
    ButtonTownTypesFileName: TButton; // @offset $398
    EditTownListFileName: TEdit; // @offset $39C
    LabelTownListFileName: TLabel; // @offset $3A0
    ButtonTownListFileName: TButton; // @offset $3A4
    CheckBoxIsGenerateTerrain: TCheckBox; // @offset $3A8
    EditTownRoadName: TEdit; // @offset $3AC
    LabelTownRoadName: TLabel; // @offset $3B0
    CheckBoxIsAddPatterns: TCheckBox; // @offset $3B4
    CheckBoxIsAddTowns: TCheckBox; // @offset $3B8
    CheckBoxIsAddRoads: TCheckBox; // @offset $3BC
    EditVillageRoadName: TEdit; // @offset $3C0
    LabelVillageRoadName: TLabel; // @offset $3C4
    EditRandomKey: TEdit; // @offset $3C8
    LabelRandomKey: TLabel; // @offset $3CC
    CheckBoxNoIntersect: TCheckBox; // @offset $3D0
    EditRoadFactor: TEdit; // @offset $3D4
    LabelRoadFactor: TLabel; // @offset $3D8
    CheckBoxUpdateTerrain: TCheckBox; // @offset $3DC
    EditDepthDataFileName: TEdit; // @offset $3E0
    LabelDepthDataFileName: TLabel; // @offset $3E4
    ButtonOpenDepthDataFile: TButton; // @offset $3E8
    EditWaterBlocks: TEdit; // @offset $3EC
    LabelWaterBlocks: TLabel; // @offset $3F0
    EditWaterOffset: TEdit; // @offset $3F4
    LabelWaterOffset: TLabel; // @offset $3F8
    EditWaterSmoothPasses: TEdit; // @offset $3FC
    LabelWaterSmoothPasses: TLabel; // @offset $400
    EditWaterSmoothFactor: TEdit; // @offset $404
    LabelWaterSmoothFactor: TLabel; // @offset $408
    EditWaterSmoothRadius: TEdit; // @offset $40C
    LabelWaterSmoothRadius: TLabel; // @offset $410
    ButtonPrepareRivers: TButton; // @offset $414
    CheckBoxIsAddRivers: TCheckBox; // @offset $418
    EditRiverPointsDistance: TEdit; // @offset $41C
    LabelRiverPointsDistance: TLabel; // @offset $420
    EditWaterCollisionTag: TEdit; // @offset $424
    LabelWaterCollisionTag: TLabel; // @offset $428
    EditRiverPlateauFactor: TEdit; // @offset $42C
    LabelRiverPlateauFactor: TLabel; // @offset $430
    LabelRiverDepthFactor: TLabel; // @offset $434
    EditRiverDepthFactor: TEdit; // @offset $438
    EditRiverSmRadiusFactor: TEdit; // @offset $43C
    LabelRiverSmRadiusFactor: TLabel; // @offset $440
    EditRiverSmPassesFactor: TEdit; // @offset $444
    LabelRiverSmPassesFactor: TLabel; // @offset $448
    CheckBoxIsResetHeightField: TCheckBox; // @offset $44C
    EditRiverMinPlateauRadius: TEdit; // @offset $450
    LabelRiverMinPlateauRadius: TLabel; // @offset $454
    LabelGlobalCoverFileName: TLabel; // @offset $458
    EditGlobalCoverFileName: TEdit; // @offset $45C
    ButtonGlobalCoverFileName: TButton; // @offset $460
    LabelRiverMapFileName: TLabel; // @offset $464
    EditRiverMapFileName: TEdit; // @offset $468
    ButtonRiversFileName: TButton; // @offset $46C
    LabelForestPatternsFileName: TLabel; // @offset $470
    EditForestPatternsFileName: TEdit; // @offset $474
    ButtonForestPatternsFileName: TButton; // @offset $478
    CheckBoxIsAddForest: TCheckBox; // @offset $47C
    ButtonSaveAngleMap: TButton; // @offset $480
    EditTileChallengeFactor: TEdit; // @offset $484
    LabelTileChallengeFactor: TLabel; // @offset $488
    ButtonSaveRiverKeyPoints: TButton; // @offset $48C
    CheckBoxGetRiverPoints: TCheckBox; // @offset $490
    CheckBoxLoadRivers: TCheckBox; // @offset $494
    EditForestMapFileName: TEdit; // @offset $498
    LabelForestMapFileName: TLabel; // @offset $49C
    ButtonForestMapFileName: TButton; // @offset $4A0
    EditTileChallengeFileName: TEdit; // @offset $4A4
    LabelTileChallengeFileName: TLabel; // @offset $4A8
    ButtonTileChallengeFileName: TButton; // @offset $4AC
    LabelForestTileChallengeFileName: TLabel; // @offset $4B0
    EditForestTileChallengeFileName: TEdit; // @offset $4B4
    ButtonForestTileChallengeFileName: TButton; // @offset $4B8
    EditRiverKeyPointsFileName: TEdit; // @offset $4BC
    LabelRiverKeyPointsFileName: TLabel; // @offset $4C0
    ButtonRiverKeyPointsFileName: TButton; // @offset $4C4
    ButtonLoadPatterns: TButton; // @offset $4C8
    LabelTownSmoothFactor: TLabel; // @offset $4CC
    EditTownSmoothFactor: TEdit; // @offset $4D0
    LabelTownSmoothPasses: TLabel; // @offset $4D4
    EditTownSmoothPasses: TEdit; // @offset $4D8
    LabelTownSmoothRadiusFactor: TLabel; // @offset $4DC
    EditTownSmoothRadiusFactor: TEdit; // @offset $4E0
    ButtonSmoothTiles: TButton; // @offset $4E4
    EditStraightRoadDistance: TEdit; // @offset $4E8
    LabelStraightRoadDistance: TLabel; // @offset $4EC
    ButtonTipRiverKeyPoints: TButton; // @offset $4F0
    EditMinBridgeDistance: TEdit; // @offset $4F4
    LabelMinBridgeDistance: TLabel; // @offset $4F8
    EditRoadFailCount: TEdit; // @offset $4FC
    LabelRoadFailCount: TLabel; // @offset $500
    EditBridgeCollapseDist: TEdit; // @offset $504
    LabelBridgeCollapseDist: TLabel; // @offset $508
    EditMinBridgeAngle: TEdit; // @offset $50C
    LabelMinBridgeAngle: TLabel; // @offset $510
    EditRiverDecalCurve: TEdit; // @offset $514
    LabelRiverDecalCurve: TLabel; // @offset $518
    EditRoadWaterFactor: TEdit; // @offset $51C
    LabelRoadWaterFactor: TLabel; // @offset $520
    ButtonLoadData: TButton; // @offset $524
    ButtonClearBridgeCollision: TButton; // @offset $528
    procedure ButtonOpenTileCoverFileClick(Sender: TObject); // @addr $745E58
    procedure ButtonOpenHeightDataFileClick(Sender: TObject); // @addr $7465B0
    procedure ButtonSaveClick(Sender: TObject); // @addr $746660
    procedure ButtonLoadClick(Sender: TObject); // @addr $74667C
    procedure ButtonOpenSurfaceFileNameClick(Sender: TObject); // @addr $7466A4
    procedure ButtonGenerateClick(Sender: TObject); // @addr $746754
    procedure ButtonApplyClick(Sender: TObject); // @addr $7467DC
    procedure EditChange(Sender: TObject); // @addr $746D60
    procedure ButtonTileSmoothListFileNameClick(Sender: TObject); // @addr $746D70
    procedure ButtonTownTypesFileNameClick(Sender: TObject); // @addr $746E20
    procedure ButtonTownListFileNameClick(Sender: TObject); // @addr $746ED0
    procedure ButtonOpenDepthDataFileClick(Sender: TObject); // @addr $746F80
    procedure ButtonWaterSmoothClick(Sender: TObject); // @addr $747030
    procedure ButtonPrepareRiversClick(Sender: TObject); // @addr $747088
    procedure ButtonGlobalCoverFileNameClick(Sender: TObject); // @addr $74709C
    procedure ButtonRiversFileNameClick(Sender: TObject); // @addr $74714C
    procedure ButtonForestPatternsFileNameClick(Sender: TObject); // @addr $7471FC
    procedure ButtonSaveAngleMapClick(Sender: TObject); // @addr $7472AC
    procedure ButtonLoadRiverKeyPointsClick(Sender: TObject); // @addr $747314
    procedure ButtonSaveRiverKeyPointsClick(Sender: TObject); // @addr $747330
    procedure ButtonForestMapFileNameClick(Sender: TObject); // @addr $74734C
    procedure ButtonTileChallengeFileNameClick(Sender: TObject); // @addr $7473FC
    procedure ButtonForestTileChallengeFileNameClick(Sender: TObject); // @addr $7474AC
    procedure ButtonRiverKeyPointsFileNameClick(Sender: TObject); // @addr $74755C
    procedure ButtonLoadPatternsClick(Sender: TObject); // @addr $74760C
    procedure ButtonSmoothTilesClick(Sender: TObject); // @addr $747628
    procedure ButtonTipRiverKeyPointsClick(Sender: TObject); // @addr $747684
    procedure ButtonSmoothCollisionClick(Sender: TObject); // @addr $747698
    procedure ButtonLoadDataClick(Sender: TObject); // @addr $7476AC
    procedure ButtonClearBridgeCollisionClick(Sender: TObject); // @addr $7476C0
  private
    FProject: TObject; // @offset $52C
    procedure RestoreEditBackground; // @addr $746D14
  public
    procedure SetProject(Value: TObject); // @addr $745F08
    procedure Update; reintroduce; // @addr $745F14
  published
    property Project: TObject read FProject write SetProject;
  end;

function GlobalMapForm: TGlobalMapForm; // @addr $745E34

var
  vGlobalMapForm: TGlobalMapForm; // @addr $A3A774

implementation

uses Graphics, SysUtils, XMisc, XProject, XGlobalMap;

{$R *.dfm}

{ @routine $745E34 GlobalMapForm }
function GlobalMapForm: TGlobalMapForm;
begin
  if vGlobalMapForm = nil then vGlobalMapForm := TGlobalMapForm.Create(nil);
  Result := vGlobalMapForm;
end;
{ @end $745E34 }

{ @routine $745E58 TGlobalMapForm_ButtonOpenTileCoverFileClick }
procedure TGlobalMapForm.ButtonOpenTileCoverFileClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileCoverFileName := FileName;
    EditTileCoverFileName.Text := FileName;
  end;
end;
{ @end $745E58 }

{ @routine $745F08 TGlobalMapForm_SetProject }
procedure TGlobalMapForm.SetProject(Value: TObject);
begin
  FProject := Value;
  Update;
end;
{ @end $745F08 }

{ @routine $745F14 TGlobalMapForm_Update }
procedure TGlobalMapForm.Update;
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    EditTileCoverFileName.Text := TileCoverFileName;
    EditHeightDataFileName.Text := HeightDataFileName;
    EditDepthDataFileName.Text := DepthDataFileName;
    EditSurfaceFileName.Text := SurfaceFileName;
    EditTileSmoothListFileName.Text := TileSmoothListFileName;
    EditTownTypesFileName.Text := TownTypesFileName;
    EditTownListFileName.Text := FractionsFileName;
    EditGlobalCoverFileName.Text := GlobalCoverFileName;
    EditRiverMapFileName.Text := RiverMapFileName;
    EditForestPatternsFileName.Text := ForestPatternsFileName;
    EditForestMapFileName.Text := ForestMapFileName;
    EditTileChallengeFileName.Text := TileChallengeFileName;
    EditForestTileChallengeFileName.Text := ForestTileChallengeFileName;
    EditRiverKeyPointsFileName.Text := RiverKeyPointsFileName;
    EditRandomKey.Text := IntToStr(RandKey);
    EditMinHeight.Text := FloatToStr(MinHeight);
    EditMaxHeight.Text := FloatToStr(MaxHeight);
    EditMaxDepth.Text := FloatToStr(MaxDepth);
    EditWidth.Text := IntToStr(MapWidth);
    EditHeight.Text := IntToStr(MapHeight);
    EditSharpFactor.Text := FloatToStr(SharpFactor);
    EditSmoothPasses.Text := FloatToStr(SmoothPasses);
    EditTileSmoothPasses.Text := FloatToStr(TileSmoothPasses);
    EditTownFailCount.Text := FloatToStr(TownFailCount);
    EditTownRoadName.Text := TownRoadName;
    EditVillageRoadName.Text := VillageRoadName;
    EditRoadFactor.Text := FloatToStr(RoadFactor);
    EditWaterBlocks.Text := IntToStr(WaterBlocks);
    EditWaterOffset.Text := FloatToStr(WaterOffset);
    EditWaterSmoothPasses.Text := IntToStr(WaterSmoothPasses);
    EditWaterSmoothFactor.Text := FloatToStr(WaterSmoothFactor);
    EditWaterSmoothRadius.Text := FloatToStr(WaterSmoothRadius);
    EditRiverPointsDistance.Text := FloatToStr(RiverPointsDistance);
    EditWaterCollisionTag.Text := IntToStr(WaterCollisionTag);
    EditRiverMinPlateauRadius.Text := FloatToStr(RiverMinPlateauRadius);
    EditRiverPlateauFactor.Text := FloatToStr(RiverPlateauFactor);
    EditRiverDepthFactor.Text := FloatToStr(RiverDepthFactor);
    EditRiverSmRadiusFactor.Text := FloatToStr(RiverSmRadiusFactor);
    EditRiverSmPassesFactor.Text := FloatToStr(RiverSmPassesFactor);
    EditTileChallengeFactor.Text := FloatToStr(TileChallengeFactor);
    EditTownSmoothRadiusFactor.Text := FloatToStr(TownSmoothRadiusFactor);
    EditTownSmoothFactor.Text := FloatToStr(TownSmoothFactor);
    EditTownSmoothPasses.Text := IntToStr(TownSmoothPasses);
    EditStraightRoadDistance.Text := FloatToStr(StraightRoadDistance);
    EditMinBridgeDistance.Text := FloatToStr(MinBridgeDistance);
    EditRoadFailCount.Text := IntToStr(RoadFailCount);
    EditBridgeCollapseDist.Text := FloatToStr(BridgeCollapseDist);
    EditMinBridgeAngle.Text := FloatToStr(MinBridgeAngle);
    EditRiverDecalCurve.Text := FloatToStr(RiverDecalCurve);
    EditRoadWaterFactor.Text := FloatToStr(RoadWaterFactor);
    CheckBoxAddWater.Checked := IsAddWater;
    CheckBoxIsGenerateTerrain.Checked := IsGenerateTerrain;
    CheckBoxIsAddPatterns.Checked := IsAddPatterns;
    CheckBoxIsAddTowns.Checked := IsAddTowns;
    CheckBoxIsAddRoads.Checked := IsAddRoads;
    CheckBoxIsAddRivers.Checked := IsAddRivers;
    CheckBoxIsAddForest.Checked := IsAddForest;
    CheckBoxIsResetHeightField.Checked := IsResetHeightField;
    CheckBoxNoIntersect.Checked := NoIntersect;
    CheckBoxUpdateTerrain.Checked := UpdateTerrain;
    CheckBoxLoadRivers.Checked := LoadRivers;
    CheckBoxGetRiverPoints.Checked := GetRiverPoints;
  end;
  RestoreEditBackground;
end;
{ @end $745F14 }

{ @routine $7465B0 TGlobalMapForm_ButtonOpenHeightDataFileClick }
procedure TGlobalMapForm.ButtonOpenHeightDataFileClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.HeightDataFileName := FileName;
    EditHeightDataFileName.Text := FileName;
  end;
end;
{ @end $7465B0 }

{ @routine $746660 TGlobalMapForm_ButtonSaveClick }
procedure TGlobalMapForm.ButtonSaveClick(Sender: TObject);
begin
  with TXProject(FProject) do
    GlobalMapGen.SaveToFile(Resource.GlobalMapSettingsFileName);
end;
{ @end $746660 }

{ @routine $74667C TGlobalMapForm_ButtonLoadClick }
procedure TGlobalMapForm.ButtonLoadClick(Sender: TObject);
begin
  with TXProject(FProject) do
    GlobalMapGen.LoadFromFile(Resource.GlobalMapSettingsFileName);
  Update;
end;
{ @end $74667C }

{ @routine $7466A4 TGlobalMapForm_ButtonOpenSurfaceFileNameClick }
procedure TGlobalMapForm.ButtonOpenSurfaceFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.SurfaceFileName := FileName;
    EditSurfaceFileName.Text := FileName;
  end;
end;
{ @end $7466A4 }

{ @routine $746754 TGlobalMapForm_ButtonGenerateClick }
procedure TGlobalMapForm.ButtonGenerateClick(Sender: TObject);
begin
  EditRandomKey.Text := IntToStr(TXProject(FProject).GlobalMapGen.RandKey);
  EditRandomKey.Color := clSilver;
  TXProject(FProject).GlobalMapGen.GenerateMap;
end;
{ @end $746754 }

{ @routine $7467DC TGlobalMapForm_ButtonApplyClick }
procedure TGlobalMapForm.ButtonApplyClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    RandKey := StrToInt64(EditRandomKey.Text);
    MinHeight := StrToFloat(EditMinHeight.Text);
    MaxHeight := StrToFloat(EditMaxHeight.Text);
    MaxDepth := StrToFloat(EditMaxDepth.Text);
    MapWidth := StrToInt(EditWidth.Text);
    MapHeight := StrToInt(EditHeight.Text);
    SharpFactor := StrToFloat(EditSharpFactor.Text);
    SmoothPasses := StrToInt(EditSmoothPasses.Text);
    TileSmoothPasses := StrToInt(EditTileSmoothPasses.Text);
    TownFailCount := StrToInt(EditTownFailCount.Text);
    TownRoadName := EditTownRoadName.Text;
    VillageRoadName := EditVillageRoadName.Text;
    RoadFactor := StrToFloat(EditRoadFactor.Text);
    WaterBlocks := StrToInt(EditWaterBlocks.Text);
    WaterOffset := StrToFloat(EditWaterOffset.Text);
    WaterSmoothPasses := StrToInt(EditWaterSmoothPasses.Text);
    WaterSmoothFactor := StrToFloat(EditWaterSmoothFactor.Text);
    WaterSmoothRadius := StrToFloat(EditWaterSmoothRadius.Text);
    RiverPointsDistance := StrToFloat(EditRiverPointsDistance.Text);
    WaterCollisionTag := StrToInt(EditWaterCollisionTag.Text);
    RiverMinPlateauRadius := StrToFloat(EditRiverMinPlateauRadius.Text);
    RiverPlateauFactor := StrToFloat(EditRiverPlateauFactor.Text);
    RiverDepthFactor := StrToFloat(EditRiverDepthFactor.Text);
    RiverSmRadiusFactor := StrToFloat(EditRiverSmRadiusFactor.Text);
    TileChallengeFactor := StrToFloat(EditTileChallengeFactor.Text);
    TownSmoothRadiusFactor := StrToFloat(EditTownSmoothRadiusFactor.Text);
    TownSmoothFactor := StrToFloat(EditTownSmoothFactor.Text);
    TownSmoothPasses := StrToInt(EditTownSmoothPasses.Text);
    StraightRoadDistance := StrToFloat(EditStraightRoadDistance.Text);
    MinBridgeDistance := StrToFloat(EditMinBridgeDistance.Text);
    RoadFailCount := StrToInt(EditRoadFailCount.Text);
    BridgeCollapseDist := StrToFloat(EditBridgeCollapseDist.Text);
    MinBridgeAngle := StrToFloat(EditMinBridgeAngle.Text);
    RiverDecalCurve := StrToFloat(EditRiverDecalCurve.Text);
    RoadWaterFactor := StrToFloat(EditRoadWaterFactor.Text);
    IsAddWater := CheckBoxAddWater.Checked;
    IsGenerateTerrain := CheckBoxIsGenerateTerrain.Checked;
    IsAddPatterns := CheckBoxIsAddPatterns.Checked;
    IsAddTowns := CheckBoxIsAddTowns.Checked;
    IsAddRoads := CheckBoxIsAddRoads.Checked;
    IsAddRivers := CheckBoxIsAddRivers.Checked;
    IsAddForest := CheckBoxIsAddForest.Checked;
    IsResetHeightField := CheckBoxIsResetHeightField.Checked;
    NoIntersect := CheckBoxNoIntersect.Checked;
    UpdateTerrain := CheckBoxUpdateTerrain.Checked;
    LoadRivers := CheckBoxLoadRivers.Checked;
    GetRiverPoints := CheckBoxGetRiverPoints.Checked;
  end;
  RestoreEditBackground;
end;
{ @end $7467DC }

{ @routine $746D14 TGlobalMapForm_RestoreEditBackground }
procedure TGlobalMapForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then
      TEdit(Components[I]).Color := clWindow;
end;
{ @end $746D14 }

{ @routine $746D60 TGlobalMapForm_EditChange }
procedure TGlobalMapForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;
{ @end $746D60 }

{ @routine $746D70 TGlobalMapForm_ButtonTileSmoothListFileNameClick }
procedure TGlobalMapForm.ButtonTileSmoothListFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileSmoothListFileName := FileName;
    EditTileSmoothListFileName.Text := FileName;
  end;
end;
{ @end $746D70 }

{ @routine $746E20 TGlobalMapForm_ButtonTownTypesFileNameClick }
procedure TGlobalMapForm.ButtonTownTypesFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TownTypesFileName := FileName;
    EditTownTypesFileName.Text := FileName;
  end;
end;
{ @end $746E20 }

{ @routine $746ED0 TGlobalMapForm_ButtonTownListFileNameClick }
procedure TGlobalMapForm.ButtonTownListFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.FractionsFileName := FileName;
    EditTownListFileName.Text := FileName;
  end;
end;
{ @end $746ED0 }

{ @routine $746F80 TGlobalMapForm_ButtonOpenDepthDataFileClick }
procedure TGlobalMapForm.ButtonOpenDepthDataFileClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenPictureDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenPictureDialog.FileName);
    TXProject(FProject).GlobalMapGen.DepthDataFileName := FileName;
    EditDepthDataFileName.Text := FileName;
  end;
end;
{ @end $746F80 }

{ @routine $747030 TGlobalMapForm_ButtonWaterSmoothClick }
procedure TGlobalMapForm.ButtonWaterSmoothClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.SmoothWaterLine;
  TXProject(FProject).Terrain.Update;
  if TXProject(FProject).RenderTree.HorizonRender.Enabled then
    TXProject(FProject).RenderTree.HorizonRender.UpdateHorizonTexture;
end;
{ @end $747030 }

{ @routine $747088 TGlobalMapForm_ButtonPrepareRiversClick }
procedure TGlobalMapForm.ButtonPrepareRiversClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.PrepareRiversTexture;
end;
{ @end $747088 }

{ @routine $74709C TGlobalMapForm_ButtonGlobalCoverFileNameClick }
procedure TGlobalMapForm.ButtonGlobalCoverFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.GlobalCoverFileName := FileName;
    EditGlobalCoverFileName.Text := FileName;
  end;
end;
{ @end $74709C }

{ @routine $74714C TGlobalMapForm_ButtonRiversFileNameClick }
procedure TGlobalMapForm.ButtonRiversFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.RiverMapFileName := FileName;
    EditRiverMapFileName.Text := FileName;
  end;
end;
{ @end $74714C }

{ @routine $7471FC TGlobalMapForm_ButtonForestPatternsFileNameClick }
procedure TGlobalMapForm.ButtonForestPatternsFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestPatternsFileName := FileName;
    EditForestPatternsFileName.Text := FileName;
  end;
end;
{ @end $7471FC }

{ @routine $7472AC TGlobalMapForm_ButtonSaveAngleMapClick }
procedure TGlobalMapForm.ButtonSaveAngleMapClick(Sender: TObject);
begin
  if SaveDialog.Execute then
    TXProject(FProject).GlobalMapGen.SaveAngleMapToBMP(SaveDialog.FileName);
end;
{ @end $7472AC }

{ @routine $747314 TGlobalMapForm_ButtonLoadRiverKeyPointsClick }
procedure TGlobalMapForm.ButtonLoadRiverKeyPointsClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
    RiverKeyPoints.LoadFromFile(RiverKeyPointsFileName);
end;
{ @end $747314 }

{ @routine $747330 TGlobalMapForm_ButtonSaveRiverKeyPointsClick }
procedure TGlobalMapForm.ButtonSaveRiverKeyPointsClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
    RiverKeyPoints.SaveToFile(RiverKeyPointsFileName);
end;
{ @end $747330 }

{ @routine $74734C TGlobalMapForm_ButtonForestMapFileNameClick }
procedure TGlobalMapForm.ButtonForestMapFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestMapFileName := FileName;
    EditForestMapFileName.Text := FileName;
  end;
end;
{ @end $74734C }

{ @routine $7473FC TGlobalMapForm_ButtonTileChallengeFileNameClick }
procedure TGlobalMapForm.ButtonTileChallengeFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.TileChallengeFileName := FileName;
    EditTileChallengeFileName.Text := FileName;
  end;
end;
{ @end $7473FC }

{ @routine $7474AC TGlobalMapForm_ButtonForestTileChallengeFileNameClick }
procedure TGlobalMapForm.ButtonForestTileChallengeFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.ForestTileChallengeFileName := FileName;
    EditForestTileChallengeFileName.Text := FileName;
  end;
end;
{ @end $7474AC }

{ @routine $74755C TGlobalMapForm_ButtonRiverKeyPointsFileNameClick }
procedure TGlobalMapForm.ButtonRiverKeyPointsFileNameClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if OpenDialog.Execute then
  begin
    FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXProject(FProject).GlobalMapGen.RiverKeyPointsFileName := FileName;
    EditRiverKeyPointsFileName.Text := FileName;
  end;
end;
{ @end $74755C }

{ @routine $74760C TGlobalMapForm_ButtonLoadPatternsClick }
procedure TGlobalMapForm.ButtonLoadPatternsClick(Sender: TObject);
begin
  TXProject(FProject).Resource.PatternCollection.LoadPatterns(True, True);
end;
{ @end $74760C }

{ @routine $747628 TGlobalMapForm_ButtonSmoothTilesClick }
procedure TGlobalMapForm.ButtonSmoothTilesClick(Sender: TObject);
begin
  with TXProject(FProject).GlobalMapGen do
  begin
    TileSmoothList.LoadFromFile(TileSmoothListFileName);
    GetTileDataFromTerrain;
    SmoothTiles;
    CopyTileDataToTerrain;
    if TXProject(Project).RenderTree.HorizonRender.Enabled then
      TXProject(Project).RenderTree.HorizonRender.UpdateHorizonTexture;
  end;
end;
{ @end $747628 }

{ @routine $747684 TGlobalMapForm_ButtonTipRiverKeyPointsClick }
procedure TGlobalMapForm.ButtonTipRiverKeyPointsClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.TipRiverKeyPoints;
end;
{ @end $747684 }

{ @routine $747698 TGlobalMapForm_ButtonSmoothCollisionClick }
procedure TGlobalMapForm.ButtonSmoothCollisionClick(Sender: TObject);
begin
  TXProject(FProject).Map.World.SmoothCollisionData(TXProject(FProject).Map);
end;
{ @end $747698 }

{ @routine $7476AC TGlobalMapForm_ButtonLoadDataClick }
procedure TGlobalMapForm.ButtonLoadDataClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.LoadData;
end;
{ @end $7476AC }

{ @routine $7476C0 TGlobalMapForm_ButtonClearBridgeCollisionClick }
procedure TGlobalMapForm.ButtonClearBridgeCollisionClick(Sender: TObject);
begin
  TXProject(FProject).GlobalMapGen.ClearBridgesCollision;
end;
{ @end $7476C0 }

initialization
finalization
end.
