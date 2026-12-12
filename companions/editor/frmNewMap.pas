unit frmNewMap;

interface

uses Classes, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XMap, XSeason,
  XTerrain, XTerrainData;

type
  TNewMapDlg = class(TForm) // @size $36C
  published
    OKBtn: TButton; // @offset $2F8
    CancelBtn: TButton; // @offset $2FC
    Bevel: TBevel; // @offset $300
    LabelTiles: TLabel; // @offset $304
    ComboBoxSeasonLib: TComboBox; // @offset $308
    LabelInitialSeason: TLabel; // @offset $30C
    ComboBoxInitialSeason: TComboBox; // @offset $310
    CheckBoxRandomHeightField: TCheckBox; // @offset $314
    ComboBoxMapWidth: TComboBox; // @offset $318
    ComboBoxMapHeight: TComboBox; // @offset $31C
    LabelWidth: TLabel; // @offset $320
    LabelHeight: TLabel; // @offset $324
    LabelInitialTerrainSet: TLabel; // @offset $328
    ComboBoxInitialTerrainSet: TComboBox; // @offset $32C
    ComboBoxInitialTerrainBlock: TComboBox; // @offset $330
    LabelInitialTerrainBlock: TLabel; // @offset $334
    Bevel1: TBevel; // @offset $338
    CheckBoxChooseTerrainBlock: TCheckBox; // @offset $33C
    ButtonExport: TButton; // @offset $340
    ButtonImport: TButton; // @offset $344
    OpenDialog: TOpenDialog; // @offset $348
    SaveDialog: TSaveDialog; // @offset $34C
    procedure FormShow(Sender: TObject); // @addr $6FEDE0
    procedure ComboBoxSeasonLibSelect(Sender: TObject); // @addr $6FF218
    procedure CheckBoxRandomHeightFieldClick(Sender: TObject); // @addr $6FF3F8
    procedure ComboBoxMapWidthSelect(Sender: TObject); // @addr $6FF414
    procedure ComboBoxMapHeightSelect(Sender: TObject); // @addr $6FF438
    procedure ComboBoxInitialSeasonSelect(Sender: TObject); // @addr $6FF294
    procedure ComboBoxInitialTerrainSetSelect(Sender: TObject); // @addr $6FF370
    procedure ComboBoxInitialTerrainBlockSelect(Sender: TObject); // @addr $6FF3B0
    procedure FormCreate(Sender: TObject); // @addr $6FF45C
    procedure FormHide(Sender: TObject); // @addr $6FF464
    procedure CheckBoxChooseTerrainBlockClick(Sender: TObject); // @addr $6FF468
    procedure ButtonExportClick(Sender: TObject); // @addr $6FF524
    procedure ButtonImportClick(Sender: TObject); // @addr $6FF5F4
  private
    FEditAllowed: Boolean; // @offset $350
    procedure FillComboBoxDim(Index: Integer); // @addr $6FEA04
    procedure FillComboBoxSeasonLib(Index: Integer); // @addr $6FEB38
    procedure FillComboBoxInitialSeason(Index: Integer); // @addr $6FEB9C
    procedure FillComboBoxInitialTerrainSet(Index: Integer); // @addr $6FEC58
    procedure FillComboBoxInitialTerrainBlock(Index: Integer); // @addr $6FECA0
  public
    Terrain: TXTerrain; // @offset $354
    FSeasonSet: TXSeasonSet; // @offset $358
    SeasonSetLibrary: TXSeasonSetLibrary; // @offset $35C
    FMap: TXMap; // @offset $360
    FReserved: Byte; // @offset $364
    MapWidthIndex: TXMapSize; // @offset $365
    MapHeightIndex: TXMapSize; // @offset $366
    TerrainBlockIndex: Byte; // @offset $367
    RandomHeightField: Boolean; // @offset $368
    ChooseTerrainBlock: Boolean; // @offset $369
    procedure SetSeasonSet(Value: TXSeasonSet); // @addr $6FE9FC
    procedure SetEditAllowed(Value: Boolean); // @addr $6FF0EC
    procedure SetMap(Value: TXMap); // @addr $6FF4F0
    property Map: TXMap read FMap write SetMap;
    property SeasonSet: TXSeasonSet read FSeasonSet write SetSeasonSet;
    property EditAllowed: Boolean read FEditAllowed write SetEditAllowed;
  end;

procedure ReleaseNewMapDlg; // @addr $6FE9BC
function FormNewMapDlg: TNewMapDlg; // @addr $6FE9D8

var
  vNewMapDlg: TNewMapDlg; // @addr $A3A0F4

implementation

uses SysUtils, OSWApplicationFileIO, XMisc, XSeasonType, WinMain;

{$R *.dfm}

resourcestring
  NewMapStr = 'Create New Map';
  EditMapStr = 'Edit Map';

procedure ReleaseNewMapDlg;
begin
  if Assigned(vNewMapDlg) then
  begin
    vNewMapDlg.Free;
    vNewMapDlg := nil;
  end;
end;

function FormNewMapDlg: TNewMapDlg;
begin
  if not Assigned(vNewMapDlg) then vNewMapDlg := TNewMapDlg.Create(nil);
  Result := vNewMapDlg;
end;

procedure TNewMapDlg.SetSeasonSet(Value: TXSeasonSet);
begin
  FSeasonSet := Value;
end;

procedure TNewMapDlg.FillComboBoxDim(Index: Integer);
type
  TDimensions = array[Low(cMapSizeS)..High(cMapSizeS)] of Integer;
var
  I: Integer;
begin
  ComboBoxMapWidth.Clear;
  ComboBoxMapHeight.Clear;
  for I := Low(cMapSizeS) to High(cMapSizeS) do
  begin
    ComboBoxMapWidth.Items.Add(cMapSizeS[I] + ' (' + IntToStr(TDimensions(cMapSizeN)[I]) + ')');
    ComboBoxMapHeight.Items.Add(cMapSizeS[I] + ' (' + IntToStr(TDimensions(cMapSizeN)[I]) + ')');
  end;
  ComboBoxMapWidth.ItemIndex := Index;
  ComboBoxMapHeight.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxSeasonLib(Index: Integer);
var
  I: Integer;
begin
  ComboBoxSeasonLib.Clear;
  for I := 0 to SeasonSetLibrary.Count - 1 do
    ComboBoxSeasonLib.Items.Add(SeasonSetLibrary.GetSet(I).SetName);
  ComboBoxSeasonLib.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxInitialSeason(Index: Integer);
var
  I: TXSeasonType;
begin
  ComboBoxInitialSeason.Clear;
  for I := Low(TXSeasonType) to High(TXSeasonType) do
    if Assigned(SeasonSetLibrary.DefaultSet.GetSeason(I)) then
      ComboBoxInitialSeason.Items.Add(SeasonTypesAsString(I));
  ComboBoxInitialSeason.ItemIndex := ComboBoxInitialSeason.Items.IndexOf(SeasonTypeToStr(TXSeasonType(Index)));
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainSet(Index: Integer);
begin
  ComboBoxInitialTerrainSet.Clear;
  ComboBoxInitialTerrainSet.Items.Add(SeasonSet.DefaultSeason.SetName);
  ComboBoxInitialTerrainSet.ItemIndex := Index;
end;

procedure TNewMapDlg.FillComboBoxInitialTerrainBlock(Index: Integer);
var
  I: Integer;
begin
  ComboBoxInitialTerrainBlock.Clear;
  for I := 0 to SeasonSet.DefaultSeason.Count - 1 do
    with SeasonSet.DefaultSeason do
      ComboBoxInitialTerrainBlock.Items.Add('Tile  block: ' + GetTileBlock(I).FTileBlockName +
        ' ' + 'Cliff block set: ' + GetCliffBlockSet(I).Name);
  ComboBoxInitialTerrainBlock.ItemIndex := Index;
  if not CheckBoxChooseTerrainBlock.Checked then ComboBoxInitialTerrainBlock.ItemIndex := -1;
end;

procedure TNewMapDlg.FormShow(Sender: TObject);
begin
  ComboBoxInitialTerrainSet.Enabled := False;
  if EditAllowed then
  begin
    SeasonSetLibrary := MainForm.Project.Resource.SeasonSetLibrary;
    SeasonSet := MainForm.Project.Map.SeasonSet;
    ComboBoxMapHeight.Clear;
    ComboBoxMapHeight.Items.Add(IntToStr(MainForm.Project.Terrain.Height));
    ComboBoxMapHeight.ItemIndex := 0;
    ComboBoxMapWidth.Clear;
    ComboBoxMapWidth.Items.Add(IntToStr(MainForm.Project.Terrain.Width));
    ComboBoxMapWidth.ItemIndex := 0;
    RandomHeightField := CheckBoxRandomHeightField.Checked;
    ComboBoxSeasonLib.Clear;
    ComboBoxSeasonLib.Items.Add(SeasonSet.SetName);
    ComboBoxSeasonLib.ItemIndex := 0;
    FillComboBoxInitialSeason(Ord(SeasonSet.DefaultIndex));
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(SeasonSet.DefaultSeason.DefaultIndex);
    CheckBoxChooseTerrainBlock.Checked := False;
    CheckBoxChooseTerrainBlock.Enabled := True;
    ComboBoxInitialTerrainBlock.ItemIndex := -1;
    ComboBoxInitialTerrainBlock.Enabled := False;
    LabelInitialTerrainBlock.Enabled := False;
  end
  else
  begin
    SeasonSetLibrary := MainForm.Project.Resource.SeasonSetLibrary;
    SeasonSet := SeasonSetLibrary.DefaultSet;
    FillComboBoxDim(Ord(ms256));
    FillComboBoxSeasonLib(SeasonSetLibrary.DefaultIndex);
    FillComboBoxInitialSeason(Ord(SeasonSet.DefaultIndex));
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(SeasonSet.DefaultSeason.DefaultIndex);
    RandomHeightField := CheckBoxRandomHeightField.Checked;
    MapWidthIndex := cMapSizeT[ComboBoxMapWidth.ItemIndex];
    MapHeightIndex := cMapSizeT[ComboBoxMapHeight.ItemIndex];
    CheckBoxChooseTerrainBlock.Checked := True;
    CheckBoxChooseTerrainBlock.Enabled := False;
    ComboBoxInitialTerrainBlock.Enabled := True;
    LabelInitialTerrainBlock.Enabled := True;
  end;
  ChooseTerrainBlock := CheckBoxChooseTerrainBlock.Checked;
end;

procedure TNewMapDlg.SetEditAllowed(Value: Boolean);
begin
  FEditAllowed := Value;
  CheckBoxRandomHeightField.Checked := False;
  if EditAllowed then
  begin
    Caption := EditMapStr;
    ComboBoxMapWidth.Enabled := False;
    ComboBoxMapHeight.Enabled := False;
    ComboBoxSeasonLib.Enabled := False;
    ComboBoxInitialSeason.Enabled := True;
    ComboBoxInitialTerrainSet.Enabled := True;
    ComboBoxInitialTerrainBlock.Enabled := True;
  end
  else
  begin
    Caption := NewMapStr;
    ComboBoxMapWidth.Enabled := True;
    ComboBoxMapHeight.Enabled := True;
    ComboBoxSeasonLib.Enabled := True;
    ComboBoxInitialSeason.Enabled := True;
    ComboBoxInitialTerrainSet.Enabled := True;
    ComboBoxInitialTerrainBlock.Enabled := True;
  end;
end;

procedure TNewMapDlg.ComboBoxSeasonLibSelect(Sender: TObject);
begin
  SeasonSetLibrary.DefaultIndex := ComboBoxSeasonLib.ItemIndex;
  SeasonSet := SeasonSetLibrary.DefaultSet;
  FillComboBoxInitialSeason(Ord(SeasonSetLibrary.DefaultSet.DefaultIndex));
  FillComboBoxInitialTerrainSet(0);
  FillComboBoxInitialTerrainBlock(SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex);
  ComboBoxInitialSeasonSelect(Sender);
end;

procedure TNewMapDlg.ComboBoxInitialSeasonSelect(Sender: TObject);
begin
  with ComboBoxInitialSeason do
    SeasonSet.DefaultIndex := StrToSeasonType(Items[ItemIndex]);
  Terrain.Update;
  ComboBoxInitialTerrainSet.Clear;
  ComboBoxInitialTerrainBlock.Clear;
  if Assigned(SeasonSet.DefaultSeason) then
  begin
    FillComboBoxInitialTerrainSet(0);
    FillComboBoxInitialTerrainBlock(SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex);
  end;
  ComboBoxInitialTerrainBlockSelect(Sender);
end;

procedure TNewMapDlg.ComboBoxInitialTerrainSetSelect(Sender: TObject);
begin
  SeasonSet.DefaultSeason.DefaultIndex := ComboBoxInitialTerrainBlock.ItemIndex;
  FillComboBoxInitialTerrainBlock(SeasonSetLibrary.DefaultSet.DefaultSeason.DefaultIndex);
end;

procedure TNewMapDlg.ComboBoxInitialTerrainBlockSelect(Sender: TObject);
begin
  if ComboBoxInitialTerrainBlock.Enabled then
    TerrainBlockIndex := ComboBoxInitialTerrainBlock.ItemIndex;
  SeasonSet.DefaultSeason.DefaultIndex := ComboBoxInitialTerrainBlock.ItemIndex;
end;

procedure TNewMapDlg.CheckBoxRandomHeightFieldClick(Sender: TObject);
begin
  RandomHeightField := CheckBoxRandomHeightField.Checked;
end;

procedure TNewMapDlg.ComboBoxMapWidthSelect(Sender: TObject);
begin
  MapWidthIndex := cMapSizeT[ComboBoxMapWidth.ItemIndex];
end;

procedure TNewMapDlg.ComboBoxMapHeightSelect(Sender: TObject);
begin
  MapHeightIndex := cMapSizeT[ComboBoxMapHeight.ItemIndex];
end;

procedure TNewMapDlg.FormCreate(Sender: TObject);
begin
  FEditAllowed := False;
end;

procedure TNewMapDlg.FormHide(Sender: TObject);
begin
end;

procedure TNewMapDlg.CheckBoxChooseTerrainBlockClick(Sender: TObject);
begin
  if CheckBoxChooseTerrainBlock.Checked then
    with ComboBoxInitialTerrainBlock do
    begin
      Enabled := True;
      LabelInitialTerrainBlock.Enabled := True;
      ItemIndex := SeasonSet.DefaultSeason.DefaultIndex;
      ChooseTerrainBlock := True;
    end
  else
    with ComboBoxInitialTerrainBlock do
    begin
      Enabled := False;
      LabelInitialTerrainBlock.Enabled := False;
      ItemIndex := -1;
      ChooseTerrainBlock := False;
    end;
end;

procedure TNewMapDlg.SetMap(Value: TXMap);
begin
  FMap := Value;
  ButtonExport.Enabled := Assigned(FMap);
  ButtonImport.Enabled := Assigned(FMap);
end;

procedure TNewMapDlg.ButtonExportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if Assigned(Map) and SaveDialog.Execute and FileCreateValid(SaveDialog.FileName) then
  begin
    Stream := CreateFileStream(SaveDialog.FileName, fmCreate, False);
    try
      Map.ExportToBinStream(Stream);
    finally
      Stream.Free;
    end;
  end;
end;

procedure TNewMapDlg.ButtonImportClick(Sender: TObject);
var
  Stream: TStream;
begin
  if Assigned(Map) and OpenDialog.Execute and FileStreamExists(OpenDialog.FileName) then
  begin
    Stream := CreateFileStream(OpenDialog.FileName, fmOpenRead or fmShareDenyWrite, False);
    try
      Map.ImportFromBinStream(Stream);
      Close;
    finally
      Stream.Free;
    end;
  end;
end;

initialization
finalization
  ReleaseNewMapDlg;
end.
