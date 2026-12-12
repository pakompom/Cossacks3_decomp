unit frmTileCover;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  TTileCoverForm = class(TForm) // @size $32C
  published
    EditFrequency: TEdit; // @offset $2F8
    LabelFrequency: TLabel; // @offset $2FC
    ComboBoxSummerTileName: TComboBox; // @offset $300
    LabelSummerTileName: TLabel; // @offset $304
    ComboBoxAutumnTileName: TComboBox; // @offset $308
    LabelAutumnTileName: TLabel; // @offset $30C
    ComboBoxWinterTileName: TComboBox; // @offset $310
    LabelWinterTileName: TLabel; // @offset $314
    ComboBoxSpringTileName: TComboBox; // @offset $318
    LabelSpringTileName: TLabel; // @offset $31C
    ButtonApply: TButton; // @offset $320
    procedure ButtonApplyClick(Sender: TObject); // @addr $73C1E8
    procedure FormDeactivate(Sender: TObject); // @addr $73C330
    procedure EditFrequencyChange(Sender: TObject); // @addr $73C338
    procedure ComboBoxChange(Sender: TObject); // @addr $73C34C
  private
    FTileCoverItem: TXTileCoverItem; // @offset $324
    FProject: TObject; // @offset $328
    procedure SetTileCoverItem(Value: TXTileCoverItem); // @addr $73BE8C
    procedure SetProject(Value: TObject); // @addr $73BE98
    procedure UpdateData; // @addr $73C07C
    procedure RestoreComboBoxBackground; // @addr $73C35C
  public
    property Project: TObject read FProject write SetProject;
    property TileCoverItem: TXTileCoverItem read FTileCoverItem write SetTileCoverItem;
  end;

function TileCoverForm: TTileCoverForm; // @addr $73BE68

var
  vTileCoverForm: TTileCoverForm; // @addr $A3A744

implementation

uses Graphics, SysUtils, XProject, XSeasonType;

{$R *.dfm}

function TileCoverForm: TTileCoverForm;
begin
  if vTileCoverForm = nil then vTileCoverForm := TTileCoverForm.Create(nil);
  Result := vTileCoverForm;
end;

procedure TTileCoverForm.SetTileCoverItem(Value: TXTileCoverItem);
begin
  FTileCoverItem := Value;
  UpdateData;
end;

procedure TTileCoverForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  if FProject <> nil then
  begin
    ComboBoxSummerTileName.Clear;
    for I := 0 to TXProject(Project).Map.SeasonSet.GetSeason(stSummer).Count - 1 do
      ComboBoxSummerTileName.AddItem(TXProject(Project).Map.SeasonSet.GetSeason(stSummer).GetTileBlock(I).TileBlockName, nil);
    ComboBoxSummerTileName.ItemIndex := -1;
    ComboBoxAutumnTileName.Clear;
    for I := 0 to TXProject(Project).Map.SeasonSet.GetSeason(stAutumn).Count - 1 do
      ComboBoxAutumnTileName.AddItem(TXProject(Project).Map.SeasonSet.GetSeason(stAutumn).GetTileBlock(I).TileBlockName, nil);
    ComboBoxAutumnTileName.ItemIndex := -1;
    ComboBoxWinterTileName.Clear;
    for I := 0 to TXProject(Project).Map.SeasonSet.GetSeason(stWinter).Count - 1 do
      ComboBoxWinterTileName.AddItem(TXProject(Project).Map.SeasonSet.GetSeason(stWinter).GetTileBlock(I).TileBlockName, nil);
    ComboBoxWinterTileName.ItemIndex := -1;
    ComboBoxSpringTileName.Clear;
    for I := 0 to TXProject(Project).Map.SeasonSet.GetSeason(stSpring).Count - 1 do
      ComboBoxSpringTileName.AddItem(TXProject(Project).Map.SeasonSet.GetSeason(stSpring).GetTileBlock(I).TileBlockName, nil);
    ComboBoxSpringTileName.ItemIndex := -1;
  end;
end;

procedure TTileCoverForm.UpdateData;
var
  TileName: string;
begin
  EditFrequency.Text := FloatToStr(TileCoverItem.Frequency);
  TileName := TileCoverItem.Tiles[stSummer].Name;
  ComboBoxSummerTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stSummer).FindTileBlock(TileName);
  TileName := TileCoverItem.Tiles[stAutumn].Name;
  ComboBoxAutumnTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stAutumn).FindTileBlock(TileName);
  TileName := TileCoverItem.Tiles[stWinter].Name;
  ComboBoxWinterTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stWinter).FindTileBlock(TileName);
  TileName := TileCoverItem.Tiles[stSpring].Name;
  ComboBoxSpringTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stSpring).FindTileBlock(TileName);
  EditFrequency.Color := clWindow;
  RestoreComboBoxBackground;
end;

procedure TTileCoverForm.ButtonApplyClick(Sender: TObject);
begin
  TileCoverItem.Frequency := StrToFloat(EditFrequency.Text);
  with ComboBoxSummerTileName do TileCoverItem.Tiles[stSummer].Name := Items[ItemIndex];
  with ComboBoxAutumnTileName do TileCoverItem.Tiles[stAutumn].Name := Items[ItemIndex];
  with ComboBoxWinterTileName do TileCoverItem.Tiles[stWinter].Name := Items[ItemIndex];
  with ComboBoxSpringTileName do TileCoverItem.Tiles[stSpring].Name := Items[ItemIndex];
  EditFrequency.Color := clWindow;
  RestoreComboBoxBackground;
end;

procedure TTileCoverForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TTileCoverForm.EditFrequencyChange(Sender: TObject);
begin
  EditFrequency.Color := clSilver;
end;

procedure TTileCoverForm.ComboBoxChange(Sender: TObject);
begin
  TComboBox(Sender).Color := clSilver;
end;

procedure TTileCoverForm.RestoreComboBoxBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TComboBox then TComboBox(Components[I]).Color := clWindow;
end;

end.
