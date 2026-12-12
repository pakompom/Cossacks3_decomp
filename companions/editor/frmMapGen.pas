unit frmMapGen;

interface

uses Buttons, Classes, ComCtrls, Controls, Dialogs, Forms, Grids, StdCtrls, XProject;

type
  TFormMapGen = class(TForm) // @size $48C
  published
    OpenDialog: TOpenDialog; // @offset $2F8
    SaveDialog: TSaveDialog; // @offset $2FC
    ButtonGenerate: TButton; // @offset $300
    GroupBoxGlobalTerrainParams: TGroupBox; // @offset $304
    LabelSharpness: TLabel; // @offset $308
    LabelRandomKey: TLabel; // @offset $30C
    EditSharpness: TEdit; // @offset $310
    EditRandomKey: TEdit; // @offset $314
    GroupBoxLocalTerrainParams: TGroupBox; // @offset $318
    ListBoxParamsCollection: TListBox; // @offset $31C
    ButtonApplyLocalParams: TButton; // @offset $320
    ButtonAddLocalParamsItem: TButton; // @offset $324
    ButtonDeleteLocalParamsItem: TButton; // @offset $328
    ButtonSaveLocalParams: TButton; // @offset $32C
    EditHillPointsDensity: TEdit; // @offset $330
    EditHillsHeightFactor: TEdit; // @offset $334
    EditMaxHillsHeight: TEdit; // @offset $338
    LabelHillPointsDensity: TLabel; // @offset $33C
    LabelMaxHillsHeight: TLabel; // @offset $340
    LabelHillsHeightFactor: TLabel; // @offset $344
    ButtonLoadGlobalParams: TButton; // @offset $348
    ButtonSaveGlobalParams: TButton; // @offset $34C
    ButtonApplyGlobalParams: TButton; // @offset $350
    EditCellsResolution: TEdit; // @offset $354
    LabelCellsResolution: TLabel; // @offset $358
    GroupBoxMapCovers: TGroupBox; // @offset $35C
    ButtonLoadTileCoversParameters: TButton; // @offset $360
    ButtonSaveTileCoversParameters: TButton; // @offset $364
    ButtonLoadLocalParams: TButton; // @offset $368
    GroupBoxMapCells: TGroupBox; // @offset $36C
    StringGridParams: TStringGrid; // @offset $370
    LabelPartOfMap: TLabel; // @offset $374
    ButtonSaveAll: TButton; // @offset $378
    EditTileChangeFactor: TEdit; // @offset $37C
    LabelTileChangeFactor: TLabel; // @offset $380
    SpeedButtonLT: TSpeedButton; // @offset $384
    SpeedButtonMT: TSpeedButton; // @offset $388
    SpeedButtonRT: TSpeedButton; // @offset $38C
    SpeedButtonLM: TSpeedButton; // @offset $390
    SpeedButtonRM: TSpeedButton; // @offset $394
    SpeedButtonLB: TSpeedButton; // @offset $398
    SpeedButtonMB: TSpeedButton; // @offset $39C
    SpeedButtonRB: TSpeedButton; // @offset $3A0
    SpeedButtonMap: TSpeedButton; // @offset $3A4
    LabelMapCellsInfo: TLabel; // @offset $3A8
    TreeViewClimaticZones: TTreeView; // @offset $3AC
    ButtonAddMapCover: TButton; // @offset $3B0
    LabelClimaticZones: TLabel; // @offset $3B4
    ButtonDeleteMapCover: TButton; // @offset $3B8
    EditClimaticZoneName: TEdit; // @offset $3BC
    LabelClimaticZoneName: TLabel; // @offset $3C0
    ButtonLoadAll: TButton; // @offset $3C4
    ButtonSetClimaticZone: TButton; // @offset $3C8
    LabelFrequencyFactor: TLabel; // @offset $3CC
    EditFrequencyFactor: TEdit; // @offset $3D0
    LabelCurrentClimaticZone: TLabel; // @offset $3D4
    EditCurrentClimaticZone: TEdit; // @offset $3D8
    EditLocalMixFactor: TEdit; // @offset $3DC
    LabelLocalMixFactor: TLabel; // @offset $3E0
    EditGlobalMixFactor: TEdit; // @offset $3E4
    LabelGlobalMixFactor: TLabel; // @offset $3E8
    EditOffsetRadius: TEdit; // @offset $3EC
    LabelOffsetRadius: TLabel; // @offset $3F0
    EditLocalParamsItemName: TEdit; // @offset $3F4
    LabelLocalParamsItemName: TLabel; // @offset $3F8
    LabelSmoothLevel: TLabel; // @offset $3FC
    EditSmoothLevel: TEdit; // @offset $400
    EditMinHeight: TEdit; // @offset $404
    LabelMinHeight: TLabel; // @offset $408
    LabelMaxHeight: TLabel; // @offset $40C
    EditMaxHeight: TEdit; // @offset $410
    ButtonGenerateCellsInfo: TButton; // @offset $414
    EditFailStandCount: TEdit; // @offset $418
    LabelFailStandCount: TLabel; // @offset $41C
    LabelSmoothPasses: TLabel; // @offset $420
    EditSmoothPasses: TEdit; // @offset $424
    EditTerrainLocalPresetName: TEdit; // @offset $428
    LabelTerrainLocalPresetName: TLabel; // @offset $42C
    EditCurrentTerrainLocalPreset: TEdit; // @offset $430
    LabelCurrentTerrainLocalPreset: TLabel; // @offset $434
    ButtonSetTerrainLocalPreset: TButton; // @offset $438
    EditDefaultMapSize: TEdit; // @offset $43C
    LabelDefaultMapSize: TLabel; // @offset $440
    LabelPatternCount: TLabel; // @offset $444
    EditSmoothFactor: TEdit; // @offset $448
    LabelSmoothFactor: TLabel; // @offset $44C
    EditCriticalPointsDist: TEdit; // @offset $450
    LabelCriticalPointsDist: TLabel; // @offset $454
    EditTileSmoothPasses: TEdit; // @offset $458
    LabelTileSmoothPasses: TLabel; // @offset $45C
    LabelTileSmoothListFileName: TLabel; // @offset $460
    EditTileSmoothListFileName: TEdit; // @offset $464
    ButtonTileSmoothListFileName: TButton; // @offset $468
    CheckBoxIsAddCastles: TCheckBox; // @offset $46C
    EditCastlePlateauFactor: TEdit; // @offset $470
    LabelCastlePlateauFactor: TLabel; // @offset $474
    EditCastleTypeName: TEdit; // @offset $478
    LabelCastleTypeName: TLabel; // @offset $47C
    procedure ButtonLoadGlobalParamsClick(Sender: TObject); // @addr $73FD40
    procedure ButtonSaveGlobalParamsClick(Sender: TObject); // @addr $73FDD4
    procedure ButtonApplyGlobalParamsClick(Sender: TObject); // @addr $73FE50
    procedure ButtonGenerateClick(Sender: TObject); // @addr $7400D0
    procedure FormActivate(Sender: TObject); // @addr $7401E0
    procedure FormCreate(Sender: TObject); // @addr $74022C
    procedure ListBoxParamsCollectionClick(Sender: TObject); // @addr $740230
    procedure ButtonAddLocalParamsItemClick(Sender: TObject); // @addr $74053C
    procedure ButtonApplyLocalParamsClick(Sender: TObject); // @addr $7408E0
    procedure ButtonDeleteLocalParamsItemClick(Sender: TObject); // @addr $740D1C
    procedure ButtonSaveLocalParamsClick(Sender: TObject); // @addr $740FD4
    procedure StringGridParamsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean); // @addr $741040
    procedure ButtonLoadTileCoversParametersClick(Sender: TObject); // @addr $741104
    procedure ButtonSaveTileCoversParametersClick(Sender: TObject); // @addr $74118C
    procedure EditTextChange(Sender: TObject); // @addr $7411F8
    procedure ButtonLoadLocalParamsClick(Sender: TObject); // @addr $741F14
    procedure ButtonSaveAllClick(Sender: TObject); // @addr $741F88
    procedure ComboBoxMapCellsChange(Sender: TObject); // @addr $742060
    procedure SpeedButtonLTClick(Sender: TObject); // @addr $743450
    procedure SpeedButtonMTClick(Sender: TObject); // @addr $743468
    procedure SpeedButtonRTClick(Sender: TObject); // @addr $743490
    procedure SpeedButtonLMClick(Sender: TObject); // @addr $7434B8
    procedure SpeedButtonMapClick(Sender: TObject); // @addr $7434E0
    procedure SpeedButtonRMClick(Sender: TObject); // @addr $743504
    procedure SpeedButtonLBClick(Sender: TObject); // @addr $74352C
    procedure SpeedButtonMBClick(Sender: TObject); // @addr $743554
    procedure SpeedButtonRBClick(Sender: TObject); // @addr $74357C
    procedure FormShow(Sender: TObject); // @addr $7435A4
    procedure TreeViewClimaticZonesDblClick(Sender: TObject); // @addr $74362C
    procedure TreeViewClimaticZonesClick(Sender: TObject); // @addr $743714
    procedure ButtonAddMapCoverClick(Sender: TObject); // @addr $743A30
    procedure EditClimaticZoneNameChange(Sender: TObject); // @addr $744084
    procedure ButtonDeleteMapCoverClick(Sender: TObject); // @addr $744178
    procedure ButtonLoadAllClick(Sender: TObject); // @addr $744508
    procedure ButtonSetClimaticZoneClick(Sender: TObject); // @addr $74462C
    procedure ButtonGenerateCellsInfoClick(Sender: TObject); // @addr $7446EC
    procedure EditTerrainLocalPresetNameChange(Sender: TObject); // @addr $74470C
    procedure ButtonSetTerrainLocalPresetClick(Sender: TObject); // @addr $744820
    procedure ButtonTileSmoothListFileNameClick(Sender: TObject); // @addr $7448C0
  private
    FProject: TXProject; // @offset $480
    FStringGridShiftI: Integer; // @offset $484
    FStringGridShiftJ: Integer; // @offset $488
    procedure SetProject(Value: TXProject); // @addr $73FC60
    procedure ReadGlobalTerrainParams; // @addr $741208
    procedure RestoreGlobalParamsEditBackground; // @addr $741464
    procedure RestoreLocalParamsEditBackground; // @addr $741508
    procedure DisableLocalParamsEdit; // @addr $7415AC
    procedure EnableLocalParamsEdit; // @addr $741704
    function LocalToGlobalIndices(I, J: Integer; var GI, GJ: Integer): Boolean; // @addr $74185C
    function GlobalToLocalIndices(I, J: Integer; var LI, LJ: Integer): Boolean; // @addr $7419B4
    procedure InitializeStringGridMapCells; // @addr $742148
    procedure RefreshStringGridMapCells; // @addr $7421CC
    procedure RefreshGroupBoxLocalTerrainParams; // @addr $7422B4
    procedure RefreshTreeViewClimaticZones; // @addr $7423E0
    procedure RefreshGroupBoxMapCovers; // @addr $742868
    function IsTreeViewClimaticZonesSelected: Boolean; // @addr $742968
    function IsTreeViewClimaticZoneSelected: Boolean; // @addr $7429B0
    function IsTreeViewHeightZonesSelected: Boolean; // @addr $742A08
    function IsTreeViewHeightZoneSelected: Boolean; // @addr $742A54
    function IsTreeViewAngleZonesSelected: Boolean; // @addr $742AB0
    function IsTreeViewAngleZoneSelected: Boolean; // @addr $742AFC
    function IsTreeViewPatternCoversSelected: Boolean; // @addr $742B58
    function IsTreeViewPatternCoverSelected: Boolean; // @addr $742BA0
    function IsTreeViewTileCoverSelected: Boolean; // @addr $742BF8
    function IsTreeViewTerrainLocalPresetsSelected: Boolean; // @addr $742C68
    function IsTreeViewTerrainLocalPresetSelected: Boolean; // @addr $742CAC
    function IsTreeViewLocalParamsItemSelected: Boolean; // @addr $742D04
    function IsTreeViewLightPatternsSelected: Boolean; // @addr $742D70
    function IsTreeViewSeasonLightPatternsSelected: Boolean; // @addr $742DB4
    function IsTreeViewLightPatternItemSelected: Boolean; // @addr $742E0C
    procedure TreeViewClimaticZoneAction; // @addr $742E78
    procedure TreeViewTerrainLocalPresetAction; // @addr $7431F8
    procedure TreeViewHeightZoneAction; // @addr $742F0C
    procedure TreeViewAngleZoneAction; // @addr $742FB8
    procedure TreeViewPatternCoverAction; // @addr $74306C
    procedure TreeViewTileCoverAction; // @addr $743128
    procedure TreeViewLocalParamsItemAction; // @addr $743234
    procedure TreeViewLightPatternItemAction; // @addr $743300
    procedure TreeViewReplaceIndices(Node: TTreeNode); // @addr $7433E0
  published
    property Project: TXProject read FProject write SetProject;
    property StringGridShiftI: Integer read FStringGridShiftI write FStringGridShiftI;
    property StringGridShiftJ: Integer read FStringGridShiftJ write FStringGridShiftJ;
  end;

function FormMapGen: TFormMapGen; // @addr $73FC3C

var
  vFormMapGen: TFormMapGen; // @addr $A3A76C

implementation

uses Graphics, SysUtils, OSWGeometry, XMapCover, XMapGenerator, XMisc, XSeasonType,
  frmHeightTileZone, frmAngleTileZone, frmTileCover, frmLocalParamsItem, frmLightPatternItem,
  frmPatternCover;

{$R *.dfm}

function FormMapGen: TFormMapGen;
begin
  if vFormMapGen = nil then vFormMapGen := TFormMapGen.Create(nil);
  Result := vFormMapGen;
end;

procedure TFormMapGen.SetProject(Value: TXProject);
begin
  if (Value = FProject) or (Value = nil) then Exit;
  FProject := Value;
  ListBoxParamsCollection.Clear;
  EditLocalParamsItemName.Text := '';
  EditHillPointsDensity.Text := '';
  EditMaxHillsHeight.Text := '';
  EditHillsHeightFactor.Text := '';
  EditGlobalMixFactor.Text := '';
  EditLocalMixFactor.Text := '';
  EditOffsetRadius.Text := '';
  EditSmoothPasses.Text := '';
  EditSmoothLevel.Text := '';
  EditSmoothFactor.Text := '';
  EditMinHeight.Text := '';
  EditMaxHeight.Text := '';
  EditCriticalPointsDist.Text := '';
  ReadGlobalTerrainParams;
end;

procedure TFormMapGen.ButtonLoadGlobalParamsClick(Sender: TObject);
begin
  if Project.MapGen <> nil then
  begin
    if OpenDialog.Execute then Project.MapGen.GlobalParams.LoadFromFile(OpenDialog.FileName);
    Project.MapGen.InitializeArrays;
    ReadGlobalTerrainParams;
  end;
end;

procedure TFormMapGen.ButtonSaveGlobalParamsClick(Sender: TObject);
begin
  if (Project.MapGen <> nil) and SaveDialog.Execute then
    Project.MapGen.GlobalParams.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.ButtonApplyGlobalParamsClick(Sender: TObject);
var
  Resolution: Integer;
begin
  if Project.MapGen <> nil then
    with Project.MapGen.GlobalParams do
    begin
      Sharpness := StrToFloat(EditSharpness.Text);
      Project.MapGen.RandKey := StrToInt64(EditRandomKey.Text);
      TileChangeFactor := StrToFloat(EditTileChangeFactor.Text);
      FrequencyFactor := StrToFloat(EditFrequencyFactor.Text);
      FailStandCount := StrToInt(EditFailStandCount.Text);
      DefaultMapSize := StrToInt(EditDefaultMapSize.Text);
      TileSmoothPasses := StrToInt(EditTileSmoothPasses.Text);
      TileSmoothListFileName := EditTileSmoothListFileName.Text;
      CastlePlateauFactor := StrToFloat(EditCastlePlateauFactor.Text);
      CastleTypeName := EditCastleTypeName.Text;
      IsAddCastles := CheckBoxIsAddCastles.Checked;
      Project.MapGen.TileSmoothList.LoadFromFile(ExtractFilePath(Application.ExeName) + TileSmoothListFileName);
      if StrToInt(EditCellsResolution.Text) <> CellsResolution then
      begin
        Resolution := StrToInt(EditCellsResolution.Text);
        StringGridShiftI := StringGridShiftI div CellsResolution * Resolution;
        StringGridShiftJ := StringGridShiftJ div CellsResolution * Resolution;
        StringGridParams.ColCount := Resolution;
        StringGridParams.RowCount := Resolution;
        CellsResolution := Resolution;
        Project.MapGen.InitializeArrays;
        Project.MapGen.InitializeAllCellsInfo;
        RefreshStringGridMapCells;
      end;
    end;
  RestoreGlobalParamsEditBackground;
end;

procedure TFormMapGen.ButtonGenerateClick(Sender: TObject);
begin
  with Project.MapGen do
  begin
    EditRandomKey.Text := IntToStr(RandKey);
    EditRandomKey.Color := clSilver;
    GenerateMapWithBorders('', True);
    LabelPatternCount.Caption := 'PatternCount: ' + IntToStr(MPatternCount + BPatternCount) +
      ' = ' + IntToStr(MPatternCount) + ' + ' + IntToStr(BPatternCount);
  end;
end;

procedure TFormMapGen.FormActivate(Sender: TObject);
begin
  if Project.MapGen.TerrainParamsCollection.Count < 1 then ButtonGenerate.Enabled := False;
  EditCurrentClimaticZone.Text := Project.MapGen.ClimaticZonesCollection.CurrentClimaticZone.Name;
end;

procedure TFormMapGen.FormCreate(Sender: TObject);
begin
end;

procedure TFormMapGen.ListBoxParamsCollectionClick(Sender: TObject);
var
  Index: Integer;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  EditLocalParamsItemName.Text := Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).Name;
  EditHillPointsDensity.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).HillPointsDensity);
  EditMaxHillsHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MaxHillsHeight);
  EditHillsHeightFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).HillsHeightFactor);
  EditGlobalMixFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).GlobalMixFactor);
  EditLocalMixFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).LocalMixFactor);
  EditOffsetRadius.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).OffsetRadius);
  EditSmoothPasses.Text := IntToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothPasses);
  EditSmoothLevel.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothLevel);
  EditSmoothFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothFactor);
  EditMinHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MinHeight);
  EditMaxHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MaxHeight);
  EditCriticalPointsDist.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).CriticalPointsDist);
  RestoreLocalParamsEditBackground;
  EnableLocalParamsEdit;
end;

procedure TFormMapGen.ButtonAddLocalParamsItemClick(Sender: TObject);
var
  Index: Integer;
begin
  Project.MapGen.TerrainParamsCollection.AddTerrainParamsItem;
  with ListBoxParamsCollection do
  begin
    Index := Project.MapGen.TerrainParamsCollection.Count - 1;
    AddItem(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).Name, nil);
    ItemIndex := Index;
  end;
  EditLocalParamsItemName.Text := Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).Name;
  EditHillPointsDensity.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).HillPointsDensity);
  EditMaxHillsHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MaxHillsHeight);
  EditHillsHeightFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).HillsHeightFactor);
  EditGlobalMixFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).GlobalMixFactor);
  EditLocalMixFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).LocalMixFactor);
  EditOffsetRadius.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).OffsetRadius);
  EditSmoothPasses.Text := IntToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothPasses);
  EditSmoothLevel.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothLevel);
  EditSmoothFactor.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).SmoothFactor);
  EditMinHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MinHeight);
  EditMaxHeight.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).MaxHeight);
  EditCriticalPointsDist.Text := FloatToStr(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).CriticalPointsDist);
  if Project.MapGen.TerrainParamsCollection.Count = 1 then
    Project.MapGen.InitializeAllCellsInfo;
  ButtonGenerate.Enabled := True;
  RestoreLocalParamsEditBackground;
  EnableLocalParamsEdit;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.ButtonApplyLocalParamsClick(Sender: TObject);
var
  LocalZone: TXPatternLocalZone;
  Params: TXTerrainLocalParams;
  I, Index, J: Integer;
begin
  with Project.MapGen.TerrainParamsCollection do
  begin
    Index := ListBoxParamsCollection.ItemIndex;
    if Index > -1 then
    begin
      for I := 0 to Project.MapGen.ClimaticZonesCollection.Count - 1 do
        for J := 0 to Project.MapGen.ClimaticZonesCollection.GetClimaticZoneItem(I).PatternCoverList.Count - 1 do
        begin
          LocalZone := Project.MapGen.ClimaticZonesCollection.GetClimaticZoneItem(I).PatternCoverList.GetPatternCover(J).
            PatternLocalZonesList.PatternLocalZoneByName(GetTerrainParamsItem(Index).Name);
          if Assigned(LocalZone) then LocalZone.LocalItemName := EditLocalParamsItemName.Text;
        end;
      for I := 0 to Project.MapGen.ClimaticZonesCollection.Count - 1 do
        for J := 0 to Project.MapGen.ClimaticZonesCollection.GetClimaticZoneItem(I).TerrainLocalPresetList.Count - 1 do
        begin
          Params := Project.MapGen.ClimaticZonesCollection.GetClimaticZoneItem(I).TerrainLocalPresetList.
            GetTerrainLocalPreset(J).GetTerrainLocalParamsByName(GetTerrainParamsItem(Index).Name);
          if Assigned(Params) then Params.ItemName := EditLocalParamsItemName.Text;
        end;
      GetTerrainParamsItem(Index).Name := EditLocalParamsItemName.Text;
      GetTerrainParamsItem(Index).HillPointsDensity := StrToFloat(EditHillPointsDensity.Text);
      GetTerrainParamsItem(Index).MaxHillsHeight := StrToFloat(EditMaxHillsHeight.Text);
      GetTerrainParamsItem(Index).HillsHeightFactor := StrToFloat(EditHillsHeightFactor.Text);
      GetTerrainParamsItem(Index).GlobalMixFactor := StrToFloat(EditGlobalMixFactor.Text);
      GetTerrainParamsItem(Index).LocalMixFactor := StrToFloat(EditLocalMixFactor.Text);
      GetTerrainParamsItem(Index).OffsetRadius := StrToFloat(EditOffsetRadius.Text);
      GetTerrainParamsItem(Index).SmoothPasses := StrToInt(EditSmoothPasses.Text);
      GetTerrainParamsItem(Index).SmoothLevel := StrToFloat(EditSmoothLevel.Text);
      GetTerrainParamsItem(Index).SmoothFactor := StrToFloat(EditSmoothFactor.Text);
      GetTerrainParamsItem(Index).MinHeight := StrToFloat(EditMinHeight.Text);
      GetTerrainParamsItem(Index).MaxHeight := StrToFloat(EditMaxHeight.Text);
      GetTerrainParamsItem(Index).CriticalPointsDist := StrToFloat(EditCriticalPointsDist.Text);
    end;
    ListBoxParamsCollection.Items[Index] := EditLocalParamsItemName.Text;
    Project.MapGen.ClimaticZonesCollection.Initialize;
    RestoreLocalParamsEditBackground;
  end;
end;

procedure TFormMapGen.ButtonDeleteLocalParamsItemClick(Sender: TObject);
var
  Resolution, Index, NewIndex, I, J, K, Col, Row: Integer;
  VisibleCell: Boolean;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  if (Index > -1) and (Project.MapGen.TerrainParamsCollection.Count > 1) then
  begin
    Project.MapGen.TerrainParamsCollection.Delete(Index);
    ListBoxParamsCollection.DeleteSelected;
    Resolution := Project.MapGen.GlobalParams.CellsResolution;
    for I := 0 to Resolution * 3 - 1 do
      for J := 0 to Resolution * 3 - 1 do
        with Project.MapGen do
        begin
          NewIndex := TerrainParamsCollection.IndexOf(TerrainCells[I, J]);
          VisibleCell := GlobalToLocalIndices(I, J, Col, Row);
          if NewIndex > -1 then
          begin
            if VisibleCell then StringGridParams.Cells[Col, Row] := IntToStr(NewIndex);
          end
          else
          begin
            TerrainCells[I, J] := TerrainParamsCollection.GetTerrainParamsItem(0);
            if VisibleCell then StringGridParams.Cells[Col, Row] := '0';
          end;
        end;
    for K := Index to ListBoxParamsCollection.Count - 1 do
      ListBoxParamsCollection.Items[K] := Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(K).Name;
    ListBoxParamsCollection.ItemIndex := -1;
    EditLocalParamsItemName.Text := '';
    EditHillPointsDensity.Text := '';
    EditMaxHillsHeight.Text := '';
    EditHillsHeightFactor.Text := '';
    EditGlobalMixFactor.Text := '';
    EditLocalMixFactor.Text := '';
    EditOffsetRadius.Text := '';
    EditSmoothPasses.Text := '';
    EditSmoothLevel.Text := '';
    EditSmoothFactor.Text := '';
    EditMinHeight.Text := '';
    EditMaxHeight.Text := '';
    EditCriticalPointsDist.Text := '';
  end;
  RestoreLocalParamsEditBackground;
  DisableLocalParamsEdit;
end;

procedure TFormMapGen.ButtonSaveLocalParamsClick(Sender: TObject);
begin
  if SaveDialog.Execute then Project.MapGen.TerrainParamsCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.StringGridParamsSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
var
  GI, GJ, Index: Integer;
begin
  Index := ListBoxParamsCollection.ItemIndex;
  if Index > -1 then
  begin
    StringGridParams.Cells[ACol, ARow] := IntToStr(Index);
    LocalToGlobalIndices(ARow, ACol, GI, GJ);
    Project.MapGen.TerrainCells[GJ, GI] := Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index);
  end;
end;

procedure TFormMapGen.ButtonLoadTileCoversParametersClick(Sender: TObject);
begin
  if OpenDialog.Execute then Project.MapGen.ClimaticZonesCollection.LoadFromFile(OpenDialog.FileName);
  Project.MapGen.ClimaticZonesCollection.Initialize;
  RefreshTreeViewClimaticZones;
end;

procedure TFormMapGen.ButtonSaveTileCoversParametersClick(Sender: TObject);
begin
  if SaveDialog.Execute then Project.MapGen.ClimaticZonesCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormMapGen.EditTextChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TFormMapGen.ReadGlobalTerrainParams;
begin
  EditSharpness.Text := FloatToStr(Project.MapGen.GlobalParams.Sharpness);
  EditRandomKey.Text := IntToStr(Project.MapGen.RandKey);
  EditTileChangeFactor.Text := FloatToStr(Project.MapGen.GlobalParams.TileChangeFactor);
  EditCellsResolution.Text := IntToStr(Project.MapGen.GlobalParams.CellsResolution);
  EditFrequencyFactor.Text := Format('%0.9f', [Project.MapGen.GlobalParams.FrequencyFactor]);
  EditFailStandCount.Text := IntToStr(Project.MapGen.GlobalParams.FailStandCount);
  EditDefaultMapSize.Text := IntToStr(Project.MapGen.GlobalParams.DefaultMapSize);
  EditTileSmoothPasses.Text := IntToStr(Project.MapGen.GlobalParams.TileSmoothPasses);
  EditTileSmoothListFileName.Text := Project.MapGen.GlobalParams.TileSmoothListFileName;
  EditCastlePlateauFactor.Text := FloatToStr(Project.MapGen.GlobalParams.CastlePlateauFactor);
  EditCastleTypeName.Text := Project.MapGen.GlobalParams.CastleTypeName;
  CheckBoxIsAddCastles.Checked := Project.MapGen.GlobalParams.IsAddCastles;
  RestoreGlobalParamsEditBackground;
end;

procedure TFormMapGen.RestoreGlobalParamsEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TEdit) and (TEdit(Components[I]).Parent is TGroupBox) and
       (TEdit(Components[I]).Parent.Name = 'GroupBoxGlobalTerrainParams') then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TFormMapGen.RestoreLocalParamsEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if (Components[I] is TEdit) and (TEdit(Components[I]).Parent is TGroupBox) and
       (TEdit(Components[I]).Parent.Name = 'GroupBoxLocalTerrainParams') then
      TEdit(Components[I]).Color := clWindow;
end;

procedure TFormMapGen.DisableLocalParamsEdit;
begin
  EditLocalParamsItemName.Enabled := False;
  EditHillPointsDensity.Enabled := False;
  EditMaxHillsHeight.Enabled := False;
  EditHillsHeightFactor.Enabled := False;
  EditGlobalMixFactor.Enabled := False;
  EditLocalMixFactor.Enabled := False;
  EditOffsetRadius.Enabled := False;
  EditSmoothPasses.Enabled := False;
  EditSmoothLevel.Enabled := False;
  EditSmoothFactor.Enabled := False;
  EditMinHeight.Enabled := False;
  EditMaxHeight.Enabled := False;
  EditCriticalPointsDist.Enabled := False;
  LabelLocalParamsItemName.Enabled := False;
  LabelHillPointsDensity.Enabled := False;
  LabelMaxHillsHeight.Enabled := False;
  LabelHillsHeightFactor.Enabled := False;
  LabelGlobalMixFactor.Enabled := False;
  LabelLocalMixFactor.Enabled := False;
  LabelOffsetRadius.Enabled := False;
  LabelSmoothPasses.Enabled := False;
  LabelSmoothLevel.Enabled := False;
  LabelSmoothFactor.Enabled := False;
  LabelMinHeight.Enabled := False;
  LabelMaxHeight.Enabled := False;
  LabelCriticalPointsDist.Enabled := False;
end;

procedure TFormMapGen.EnableLocalParamsEdit;
begin
  EditLocalParamsItemName.Enabled := True;
  EditHillPointsDensity.Enabled := True;
  EditMaxHillsHeight.Enabled := True;
  EditHillsHeightFactor.Enabled := True;
  EditGlobalMixFactor.Enabled := True;
  EditLocalMixFactor.Enabled := True;
  EditOffsetRadius.Enabled := True;
  EditSmoothPasses.Enabled := True;
  EditSmoothLevel.Enabled := True;
  EditSmoothFactor.Enabled := True;
  EditMinHeight.Enabled := True;
  EditMaxHeight.Enabled := True;
  EditCriticalPointsDist.Enabled := True;
  LabelLocalParamsItemName.Enabled := True;
  LabelHillPointsDensity.Enabled := True;
  LabelMaxHillsHeight.Enabled := True;
  LabelHillsHeightFactor.Enabled := True;
  LabelGlobalMixFactor.Enabled := True;
  LabelLocalMixFactor.Enabled := True;
  LabelOffsetRadius.Enabled := True;
  LabelSmoothPasses.Enabled := True;
  LabelSmoothLevel.Enabled := True;
  LabelSmoothFactor.Enabled := True;
  LabelMinHeight.Enabled := True;
  LabelMaxHeight.Enabled := True;
  LabelCriticalPointsDist.Enabled := True;
end;

function TFormMapGen.LocalToGlobalIndices(I, J: Integer; var GI, GJ: Integer): Boolean;
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  Result := True;
  if SpeedButtonMap.Down then
  begin
    GI := N + I;
    GJ := N + J;
  end
  else
  if SpeedButtonLT.Down then
  begin
    GI := I;
    GJ := J;
  end
  else
  if SpeedButtonMT.Down then
  begin
    GI := I;
    GJ := N + J;
  end
  else
  if SpeedButtonRT.Down then
  begin
    GI := I;
    GJ := J + 2 * N;
  end
  else
  if SpeedButtonLM.Down then
  begin
    GI := N + I;
    GJ := J;
  end
  else
  if SpeedButtonRM.Down then
  begin
    GI := N + I;
    GJ := J + 2 * N;
  end
  else
  if SpeedButtonLB.Down then
  begin
    GI := I + 2 * N;
    GJ := J;
  end
  else
  if SpeedButtonMB.Down then
  begin
    GI := I + 2 * N;
    GJ := N + J;
  end
  else
  if SpeedButtonRB.Down then
  begin
    GI := I + 2 * N;
    GJ := J + 2 * N;
  end
  else Result := False;
end;

function TFormMapGen.GlobalToLocalIndices(I, J: Integer; var LI, LJ: Integer): Boolean;
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  Result := False;
  if SpeedButtonMap.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I - N;
      LJ := J - N;
      Result := True;
    end;
  end
  else
  if SpeedButtonLT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I;
      LJ := J;
      Result := True;
    end;
  end
  else
  if SpeedButtonMT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I;
      LJ := J - N;
      Result := True;
    end;
  end
  else
  if SpeedButtonRT.Down then
  begin
    if IsInRange(I, 0, N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I;
      LJ := J - 2 * N;
      Result := True;
    end;
  end
  else
  if SpeedButtonLM.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I - N;
      LJ := J;
      Result := True;
    end;
  end
  else
  if SpeedButtonRM.Down then
  begin
    if IsInRange(I, N, 2 * N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I - N;
      LJ := J - 2 * N;
      Result := True;
    end;
  end
  else
  if SpeedButtonLB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, 0, N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J;
      Result := True;
    end;
  end
  else
  if SpeedButtonMB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, N, 2 * N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J - N;
      Result := True;
    end;
  end
  else
  if SpeedButtonRB.Down then
  begin
    if IsInRange(I, 2 * N, 3 * N - 1) and IsInRange(J, 2 * N, 3 * N - 1) then
    begin
      LI := I - 2 * N;
      LJ := J - 2 * N;
      Result := True;
    end;
  end;
end;

procedure TFormMapGen.ButtonLoadLocalParamsClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    Project.MapGen.TerrainParamsCollection.LoadFromFile(OpenDialog.FileName);
    RefreshGroupBoxLocalTerrainParams;
  end;
end;

procedure TFormMapGen.ButtonSaveAllClick(Sender: TObject);
begin
  Project.MapGen.GlobalParams.SaveToFile(Project.Resources.DirPath + Project.Resources.GenTerrainGlobalParamsFileName);
  Project.MapGen.TerrainParamsCollection.SaveToFile(Project.Resources.DirPath + Project.Resources.GenTerrainLocalParamsFileName);
  Project.MapGen.ClimaticZonesCollection.SaveToFile(Project.Resources.DirPath + Project.Resources.MapCoverCollectionFileName);
end;

procedure TFormMapGen.ComboBoxMapCellsChange(Sender: TObject);
var
  I, J, GI, GJ: Integer;
begin
  for I := 0 to StringGridParams.ColCount - 1 do
    for J := 0 to StringGridParams.RowCount - 1 do
    begin
      LocalToGlobalIndices(I, J, GI, GJ);
      StringGridParams.Cells[I, J] := IntToStr(Project.MapGen.TerrainParamsCollection.IndexOf(
        Project.MapGen.TerrainCells[GI, GJ]));
    end;
end;

procedure TFormMapGen.InitializeStringGridMapCells;
begin
  StringGridParams.RowCount := Project.MapGen.GlobalParams.CellsResolution;
  StringGridParams.ColCount := Project.MapGen.GlobalParams.CellsResolution;
  SpeedButtonMap.Down := True;
  StringGridShiftI := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftJ := Project.MapGen.GlobalParams.CellsResolution;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.RefreshStringGridMapCells;
var
  ShiftI, ShiftJ, I, J, N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  ShiftI := StringGridShiftI;
  ShiftJ := StringGridShiftJ;
  for I := 0 to N - 1 do
    for J := 0 to N - 1 do
      StringGridParams.Cells[I, J] := IntToStr(Project.MapGen.TerrainParamsCollection.IndexOf(
        Project.MapGen.TerrainCells[I + ShiftI, ShiftJ + J]));
end;

procedure TFormMapGen.RefreshGroupBoxLocalTerrainParams;
var
  I: Integer;
begin
  ListBoxParamsCollection.Clear;
  for I := 0 to Project.MapGen.TerrainParamsCollection.Count - 1 do
    ListBoxParamsCollection.AddItem(Project.MapGen.TerrainParamsCollection.GetTerrainParamsItem(I).Name, nil);
  ListBoxParamsCollection.ItemIndex := -1;
  EditLocalParamsItemName.Text := '';
  EditHillPointsDensity.Text := '';
  EditMaxHillsHeight.Text := '';
  EditHillsHeightFactor.Text := '';
  EditGlobalMixFactor.Text := '';
  EditLocalMixFactor.Text := '';
  EditOffsetRadius.Text := '';
  EditSmoothPasses.Text := '';
  EditSmoothLevel.Text := '';
  EditSmoothFactor.Text := '';
  EditMinHeight.Text := '';
  EditMaxHeight.Text := '';
  EditCriticalPointsDist.Text := '';
  RestoreLocalParamsEditBackground;
  DisableLocalParamsEdit;
end;

procedure TFormMapGen.RefreshTreeViewClimaticZones;
var
  Root, Zone, Heights, HeightItem, PresetItem, GroupNode, Category: TTreeNode;
  I, J, K: Integer;
  Season: TXSeasonType;
begin
  TreeViewClimaticZones.Items.Clear;
  Root := TreeViewClimaticZones.Items.Add(nil, 'Climatic zones');
  with Project.MapGen.ClimaticZonesCollection do
    for I := 0 to Count - 1 do
    begin
      Zone := TreeViewClimaticZones.Items.AddChild(Root, GetClimaticZoneItem(I).Name);
      Heights := TreeViewClimaticZones.Items.AddChild(Zone, 'Height tile zones');
      for J := 0 to GetClimaticZoneItem(I).HeightTileZones.Count - 1 do
      begin
        HeightItem := TreeViewClimaticZones.Items.AddChild(Heights,
          GetClimaticZoneItem(I).HeightTileZones.GetHeightTileZoneItem(J).Name);
        for K := 0 to GetClimaticZoneItem(I).HeightTileZones.GetHeightTileZoneItem(J).Tiles.Count - 1 do
          TreeViewClimaticZones.Items.AddChild(HeightItem, IntToStr(K));
      end;
      Category := TreeViewClimaticZones.Items.AddChild(Zone, 'Angle tile zones');
      for J := 0 to GetClimaticZoneItem(I).AngleTileZones.Count - 1 do
        TreeViewClimaticZones.Items.AddChild(Category, IntToStr(J));
      Category := TreeViewClimaticZones.Items.AddChild(Zone, 'Pattern covers');
      for J := 0 to GetClimaticZoneItem(I).PatternCovers.Count - 1 do
        TreeViewClimaticZones.Items.AddChild(Category, GetClimaticZoneItem(I).PatternCovers.GetPatternCover(J).PatternName);
      GroupNode := TreeViewClimaticZones.Items.AddChild(Zone, 'Local presets');
      for J := 0 to GetClimaticZoneItem(I).LocalPresets.Count - 1 do
      begin
        PresetItem := TreeViewClimaticZones.Items.AddChild(GroupNode,
          GetClimaticZoneItem(I).LocalPresets.GetTerrainLocalPreset(J).Name);
        for K := 0 to GetClimaticZoneItem(I).LocalPresets.GetTerrainLocalPreset(J).Count - 1 do
          TreeViewClimaticZones.Items.AddChild(PresetItem, IntToStr(K));
      end;
      Category := TreeViewClimaticZones.Items.AddChild(Zone, 'Light patterns');
      for Season := Low(TXSeasonType) to High(TXSeasonType) do
      begin
        GroupNode := TreeViewClimaticZones.Items.AddChild(Category, SeasonTypeToStr(Season));
        for J := 0 to GetClimaticZoneItem(I).LightPatterns[Season].Count - 1 do
          TreeViewClimaticZones.Items.AddChild(GroupNode, GetClimaticZoneItem(I).LightPatterns[Season].GetLightPattern(J).ID);
      end;
    end;
end;

procedure TFormMapGen.RefreshGroupBoxMapCovers;
begin
  RefreshTreeViewClimaticZones;
  with Project.MapGen.ClimaticZonesCollection do
  begin
    if (CurrentClimaticZone <> nil) then EditCurrentClimaticZone.Text := CurrentClimaticZone.Name
    else EditCurrentClimaticZone.Text := '';
    ButtonSetClimaticZone.Enabled := False;
    if (CurrentClimaticZone <> nil) and (CurrentClimaticZone.LocalPresets.CurrentPreset <> nil) then
      EditCurrentTerrainLocalPreset.Text := CurrentClimaticZone.LocalPresets.CurrentPreset.Name
    else EditCurrentTerrainLocalPreset.Text := '';
    ButtonSetTerrainLocalPreset.Enabled := False;
    EditClimaticZoneName.Text := '';
    EditClimaticZoneName.Enabled := False;
    LabelClimaticZoneName.Enabled := False;
    EditTerrainLocalPresetName.Text := '';
    EditTerrainLocalPresetName.Enabled := False;
    LabelTerrainLocalPresetName.Enabled := False;
  end;
end;

function TFormMapGen.IsTreeViewClimaticZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Climatic zones' then Result := True
    else Result := False;
end;

function TFormMapGen.IsTreeViewClimaticZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Climatic zones') then Result := True;
end;

function TFormMapGen.IsTreeViewHeightZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Height tile zones' then Result := True
    else Result := False;
end;

function TFormMapGen.IsTreeViewHeightZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Height tile zones') then Result := True;
end;

function TFormMapGen.IsTreeViewAngleZonesSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Angle tile zones' then Result := True
    else Result := False;
end;

function TFormMapGen.IsTreeViewAngleZoneSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Angle tile zones') then Result := True;
end;

function TFormMapGen.IsTreeViewPatternCoversSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  if Node <> nil then
    if Node.Text = 'Pattern covers' then Result := True
    else Result := False;
end;

function TFormMapGen.IsTreeViewPatternCoverSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Pattern covers') then Result := True;
end;

function TFormMapGen.IsTreeViewTileCoverSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
     (Node.Parent.Parent.Text = 'Height tile zones') then Result := True;
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and
     (Node.Text = 'Local presets') then Result := True;
end;

function TFormMapGen.IsTreeViewTerrainLocalPresetSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Local presets') then Result := True;
end;

function TFormMapGen.IsTreeViewLocalParamsItemSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
     (Node.Parent.Parent.Text = 'Local presets') then Result := True;
end;

function TFormMapGen.IsTreeViewLightPatternsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and
     (Node.Text = 'Light patterns') then Result := True;
end;

function TFormMapGen.IsTreeViewSeasonLightPatternsSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and
     (Node.Parent.Text = 'Light patterns') then Result := True;
end;

function TFormMapGen.IsTreeViewLightPatternItemSelected: Boolean;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  Result := False;
  if (Node <> nil) and (Node.Parent <> nil) and (Node.Parent.Parent <> nil) and
     (Node.Parent.Parent.Text = 'Light patterns') then Result := True;
end;

procedure TFormMapGen.TreeViewClimaticZoneAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  EditClimaticZoneName.Enabled := True;
  LabelClimaticZoneName.Enabled := True;
  EditClimaticZoneName.Text := Zone.Name;
end;

procedure TFormMapGen.TreeViewHeightZoneAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  Item: TXHeightTileZoneItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  Item := Zone.HeightTileZones.GetHeightTileZoneItem(Node.Index);
  HeightTileZoneForm.HeightTileZoneItem := Item;
  HeightTileZoneForm.TreeNode := Node;
  HeightTileZoneForm.Show;
end;

procedure TFormMapGen.TreeViewAngleZoneAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  Item: TXAngleTileZoneItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  Item := Zone.AngleTileZones.GetAngleTileZoneItem(StrToInt(Node.Text));
  AngleTileZoneForm.Project := Project;
  AngleTileZoneForm.AngleTileZoneItem := Item;
  AngleTileZoneForm.Show;
end;

procedure TFormMapGen.TreeViewPatternCoverAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  Item: TXPatternCover;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  Item := Zone.PatternCovers.GetPatternCover(Node.Index);
  PatternCoverForm.Project := Project;
  PatternCoverForm.PatternCover := Item;
  PatternCoverForm.TreeNode := Node;
  PatternCoverForm.Show;
end;

procedure TFormMapGen.TreeViewTileCoverAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  HeightZone: TXHeightTileZoneItem;
  Item: TXTileCoverItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  HeightZone := Zone.HeightTileZones.GetHeightTileZoneItem(Node.Parent.Index);
  Item := HeightZone.Tiles.GetTileCoverItem(StrToInt(Node.Text));
  TileCoverForm.Project := Project;
  TileCoverForm.TileCoverItem := Item;
  TileCoverForm.Show;
end;

procedure TFormMapGen.TreeViewTerrainLocalPresetAction;
var
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  LabelTerrainLocalPresetName.Enabled := True;
  EditTerrainLocalPresetName.Enabled := True;
  EditTerrainLocalPresetName.Text := Node.Text;
end;

procedure TFormMapGen.TreeViewLocalParamsItemAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  Preset: TXTerrainLocalPreset;
  Item: TXTerrainLocalParams;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  Preset := Zone.LocalPresets.GetPresetByName(Node.Parent.Text);
  Item := Preset.GetTerrainLocalParams(StrToInt(Node.Text));
  LocalParamsItemForm.Project := Project;
  LocalParamsItemForm.TerrainLocalParams := Item;
  LocalParamsItemForm.Show;
end;

procedure TFormMapGen.TreeViewLightPatternItemAction;
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
  Season: TXSeasonType;
  Item: TXLightPatternItem;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Parent.Parent.Parent.Text;
  Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
  Season := StrToSeasonType(Node.Parent.Text);
  Item := Zone.LightPatterns[Season].GetLightPattern(Node.Index);
  LightPatternItemForm.Project := Project;
  LightPatternItemForm.LightPattern := Item;
  LightPatternItemForm.TreeNode := Node;
  LightPatternItemForm.Show;
end;

procedure TFormMapGen.TreeViewReplaceIndices(Node: TTreeNode);
var
  I: Integer;
begin
  for I := 0 to Node.Count - 1 do Node.Item[I].Text := IntToStr(I);
end;

procedure TFormMapGen.SpeedButtonLTClick(Sender: TObject);
begin
  StringGridShiftI := 0;
  StringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMTClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := N;
  StringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRTClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := 2 * N;
  StringGridShiftJ := 0;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonLMClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := 0;
  StringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMapClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := N;
  StringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRMClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := 2 * N;
  StringGridShiftJ := N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonLBClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := 0;
  StringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonMBClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := N;
  StringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.SpeedButtonRBClick(Sender: TObject);
var
  N: Integer;
begin
  N := Project.MapGen.GlobalParams.CellsResolution;
  StringGridShiftI := 2 * N;
  StringGridShiftJ := 2 * N;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.FormShow(Sender: TObject);
var
  N: Integer;
begin
  RefreshGroupBoxLocalTerrainParams;
  N := Project.MapGen.GlobalParams.CellsResolution;
  SpeedButtonMap.Down := True;
  StringGridShiftI := N;
  StringGridShiftJ := N;
  RefreshStringGridMapCells;
  StringGridParams.ColCount := Project.MapGen.GlobalParams.CellsResolution;
  StringGridParams.RowCount := Project.MapGen.GlobalParams.CellsResolution;
  DisableLocalParamsEdit;
  RefreshGroupBoxMapCovers;
end;

procedure TFormMapGen.TreeViewClimaticZonesDblClick(Sender: TObject);
begin
  if IsTreeViewClimaticZoneSelected then TreeViewClimaticZoneAction
  else
  begin
    EditClimaticZoneName.Text := '';
    EditClimaticZoneName.Enabled := False;
    LabelClimaticZoneName.Enabled := False;
  end;
  if IsTreeViewTerrainLocalPresetSelected then TreeViewTerrainLocalPresetAction
  else
  begin
    EditTerrainLocalPresetName.Text := '';
    EditTerrainLocalPresetName.Enabled := False;
    LabelTerrainLocalPresetName.Enabled := False;
  end;
  if IsTreeViewHeightZoneSelected then TreeViewHeightZoneAction;
  if IsTreeViewAngleZoneSelected then TreeViewAngleZoneAction;
  if IsTreeViewTileCoverSelected then TreeViewTileCoverAction;
  if IsTreeViewPatternCoverSelected then TreeViewPatternCoverAction;
  if IsTreeViewLocalParamsItemSelected then TreeViewLocalParamsItemAction;
  if IsTreeViewLightPatternItemSelected then TreeViewLightPatternItemAction;
end;

procedure TFormMapGen.TreeViewClimaticZonesClick(Sender: TObject);
var
  Node: TTreeNode;
begin
  if IsTreeViewClimaticZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewClimaticZoneSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
    TreeViewClimaticZoneAction;
  end
  else
  begin
    EditClimaticZoneName.Text := '';
    EditClimaticZoneName.Enabled := False;
    LabelClimaticZoneName.Enabled := False;
  end;
  if IsTreeViewHeightZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewHeightZoneSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewAngleZonesSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewAngleZoneSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewPatternCoversSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewPatternCoverSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewTileCoverSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewTerrainLocalPresetsSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := True;
    TreeViewTerrainLocalPresetAction;
  end
  else
  begin
    EditTerrainLocalPresetName.Text := '';
    EditTerrainLocalPresetName.Enabled := False;
    LabelTerrainLocalPresetName.Enabled := False;
  end;
  if IsTreeViewLocalParamsItemSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewLightPatternsSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewSeasonLightPatternsSelected then
  begin
    ButtonAddMapCover.Enabled := True;
    ButtonDeleteMapCover.Enabled := False;
  end;
  if IsTreeViewLightPatternItemSelected then
  begin
    ButtonAddMapCover.Enabled := False;
    ButtonDeleteMapCover.Enabled := True;
  end;
  if IsTreeViewClimaticZoneSelected then ButtonSetClimaticZone.Enabled := True
  else ButtonSetClimaticZone.Enabled := False;
  ButtonSetTerrainLocalPreset.Enabled := False;
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    if Node.Parent.Parent.Text = Project.MapGen.ClimaticZonesCollection.CurrentClimaticZone.Name then
      ButtonSetTerrainLocalPreset.Enabled := True;
  end;
end;

procedure TFormMapGen.ButtonAddMapCoverClick(Sender: TObject);
var
  ZoneName, ItemName: string;
  Node, Child: TTreeNode;
  Zone: TCollectionItem;
  Preset: TXTerrainLocalPreset;
  Cover: TXPatternCover;
  Light: TXLightPatternItem;
begin
  if IsTreeViewClimaticZonesSelected then
  begin
    if InputQuery('Climatic Zone Name', 'Enter climatic zone name', ItemName) then
    begin
      Zone := Project.MapGen.ClimaticZonesCollection.AddClimaticZoneItem;
      TXClimaticZoneItem(Zone).Name := ItemName;
      Node := TreeViewClimaticZones.Items[0];
      with Project.MapGen.ClimaticZonesCollection do
        Node := TreeViewClimaticZones.Items.AddChild(Node, GetClimaticZoneItem(Count - 1).Name);
      TreeViewClimaticZones.Items.AddChild(Node, 'Height tile zones');
      TreeViewClimaticZones.Items.AddChild(Node, 'Angle tile zones');
      TreeViewClimaticZones.Items.AddChild(Node, 'Pattern covers');
      TreeViewClimaticZones.Items.AddChild(Node, 'Local presets');
      TreeViewClimaticZones.Items.AddChild(Node, 'Light patterns');
    end;
  end
  else if IsTreeViewHeightZonesSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone := TXClimaticZoneItem(Zone).HeightTileZones.AddHeightTileZoneItem;
    TreeViewClimaticZones.Items.AddChild(Node, TXHeightTileZoneItem(Zone).Name);
  end
  else if IsTreeViewHeightZoneSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone := TXClimaticZoneItem(Zone).HeightTileZones.GetHeightTileZoneItem(Node.Index);
    TXHeightTileZoneItem(Zone).Tiles.AddTileCoverItem;
    TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewAngleZonesSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    TXClimaticZoneItem(Zone).AngleTileZones.AddAngleTileZoneItem;
    TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewPatternCoversSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Cover := TXClimaticZoneItem(Zone).PatternCovers.AddPatternCover;
    Child := TreeViewClimaticZones.Items.AddChild(Node, Cover.PatternName);
    PatternCoverForm.Project := Project;
    PatternCoverForm.PatternCover := Cover;
    PatternCoverForm.TreeNode := Child;
    PatternCoverForm.Show;
  end
  else if IsTreeViewTerrainLocalPresetsSelected then
  begin
    if InputQuery('Terrain Local Preset Name', 'Enter preset name', ItemName) then
    begin
      Node := TreeViewClimaticZones.Selected;
      ZoneName := Node.Parent.Text;
      Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
      Preset := TXClimaticZoneItem(Zone).LocalPresets.AddTerrainLocalPreset;
      Preset.Name := ItemName;
      TreeViewClimaticZones.Items.AddChild(Node, ItemName);
    end;
  end
  else if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Preset := TXClimaticZoneItem(Zone).LocalPresets.GetPresetByName(Node.Text);
    Preset.AddTerrainLocalParams;
    TreeViewClimaticZones.Items.AddChild(Node, IntToStr(Node.Count));
  end
  else if IsTreeViewSeasonLightPatternsSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Light := TXClimaticZoneItem(Zone).LightPatterns[StrToSeasonType(Node.Text)].AddLightPattern;
    Child := TreeViewClimaticZones.Items.AddChild(Node, Light.ID);
    Child.Selected := True;
    Node.Expanded := True;
    LightPatternItemForm.Project := Project;
    LightPatternItemForm.LightPattern := Light;
    LightPatternItemForm.TreeNode := Child;
    LightPatternItemForm.Show;
  end;
end;

procedure TFormMapGen.EditClimaticZoneNameChange(Sender: TObject);
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
begin
  if IsTreeViewClimaticZoneSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.Name := EditClimaticZoneName.Text;
    Node.Text := EditClimaticZoneName.Text;
    if Zone = Project.MapGen.ClimaticZonesCollection.CurrentClimaticZone then
      EditCurrentClimaticZone.Text := EditClimaticZoneName.Text;
  end;
end;

procedure TFormMapGen.ButtonDeleteMapCoverClick(Sender: TObject);
var
  Node, ParentNode: TTreeNode;
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  HeightZone: TXHeightTileZoneItem;
  Preset: TXTerrainLocalPreset;
  Season: TXSeasonType;
  Index: Integer;
begin
  Node := TreeViewClimaticZones.Selected;
  ParentNode := Node.Parent;
  if IsTreeViewClimaticZoneSelected then
  begin
    ZoneName := Node.Text;
    Index := Project.MapGen.ClimaticZonesCollection.ClimaticZoneIndexByName(ZoneName);
    Project.MapGen.ClimaticZonesCollection.Delete(Index);
    Node.Delete;
  end
  else if IsTreeViewHeightZoneSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.HeightTileZones.Delete(Node.Index);
    Node.Delete;
  end
  else if IsTreeViewAngleZoneSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.AngleTileZones.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewPatternCoverSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.PatternCovers.Delete(Node.Index);
    Node.Delete;
  end
  else if IsTreeViewTileCoverSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    HeightZone := Zone.HeightTileZones.GetHeightTileZoneItem(Node.Parent.Index);
    HeightZone.Tiles.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewTerrainLocalPresetSelected then
  begin
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.LocalPresets.DeleteTerrainLocalPresetByName(Node.Text);
    Node.Delete;
  end
  else if IsTreeViewLocalParamsItemSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Preset := Zone.LocalPresets.GetPresetByName(Node.Parent.Text);
    Preset.Delete(Node.Index);
    Node.Delete;
    TreeViewReplaceIndices(ParentNode);
  end
  else if IsTreeViewLightPatternItemSelected then
  begin
    ZoneName := Node.Parent.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Season := StrToSeasonType(Node.Parent.Text);
    Zone.LightPatterns[Season].Delete(Node.Index);
    Node.Delete;
  end;
end;

procedure TFormMapGen.ButtonLoadAllClick(Sender: TObject);
begin
  with Project.MapGen do
  begin
    GlobalParams.LoadFromFile(Self.Project.Resources.DirPath + Self.Project.Resources.GenTerrainGlobalParamsFileName);
    TerrainParamsCollection.LoadFromFile(Self.Project.Resources.DirPath + Self.Project.Resources.GenTerrainLocalParamsFileName);
    ClimaticZonesCollection.LoadFromFile(Self.Project.Resources.DirPath + Self.Project.Resources.MapCoverCollectionFileName);
    CastleGenerator.LoadFromFile(GlobalParams.CastlesFileName);
  end;
  Project.DecalSetManager.DecalSetList.LoadFromFile(Project.Resources.DecalSetListFileName);
  Project.MapGen.Initialize;
  ReadGlobalTerrainParams;
  RefreshGroupBoxLocalTerrainParams;
  RefreshGroupBoxMapCovers;
  InitializeStringGridMapCells;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.ButtonSetClimaticZoneClick(Sender: TObject);
var
  ZoneName: string;
  Node: TTreeNode;
begin
  Node := TreeViewClimaticZones.Selected;
  ZoneName := Node.Text;
  with Project.MapGen.ClimaticZonesCollection do
  begin
    CurrentIndex := ClimaticZoneIndexByName(ZoneName);
    EditCurrentClimaticZone.Text := ZoneName;
    if (CurrentClimaticZone.LocalPresets.CurrentPreset <> nil) then
      EditCurrentTerrainLocalPreset.Text := CurrentClimaticZone.LocalPresets.CurrentPreset.Name
    else EditCurrentTerrainLocalPreset.Text := '';
  end;
end;

procedure TFormMapGen.ButtonGenerateCellsInfoClick(Sender: TObject);
begin
  Project.MapGen.GenerateCellsInfo;
  RefreshStringGridMapCells;
end;

procedure TFormMapGen.EditTerrainLocalPresetNameChange(Sender: TObject);
var
  ZoneName: string;
  Preset: TXTerrainLocalPreset;
  Node: TTreeNode;
begin
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Preset := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName).LocalPresets.GetPresetByName(Node.Text);
    Preset.Name := EditTerrainLocalPresetName.Text;
    Node.Text := EditTerrainLocalPresetName.Text;
    if Preset = Project.MapGen.ClimaticZonesCollection.CurrentClimaticZone.LocalPresets.CurrentPreset then
      EditCurrentTerrainLocalPreset.Text := EditTerrainLocalPresetName.Text;
  end;
end;

procedure TFormMapGen.ButtonSetTerrainLocalPresetClick(Sender: TObject);
var
  ZoneName: string;
  Zone: TXClimaticZoneItem;
  Node: TTreeNode;
begin
  if IsTreeViewTerrainLocalPresetSelected then
  begin
    Node := TreeViewClimaticZones.Selected;
    ZoneName := Node.Parent.Parent.Text;
    Zone := Project.MapGen.ClimaticZonesCollection.ClimaticZoneByName(ZoneName);
    Zone.LocalPresets.CurrentIndex := Node.Index;
    EditCurrentTerrainLocalPreset.Text := Node.Text;
  end;
end;

procedure TFormMapGen.ButtonTileSmoothListFileNameClick(Sender: TObject);
begin
  if OpenDialog.Execute then
    EditTileSmoothListFileName.Text := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
end;

end.
