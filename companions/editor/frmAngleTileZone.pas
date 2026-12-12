unit frmAngleTileZone;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  TAngleTileZoneForm = class(TForm) // @size $33C
  published
    ComboBoxSummerTileName: TComboBox; // @offset $2F8
    LabelSummerTileName: TLabel; // @offset $2FC
    LabelAutumnTileName: TLabel; // @offset $300
    ComboBoxAutumnTileName: TComboBox; // @offset $304
    ComboBoxWinterTileName: TComboBox; // @offset $308
    LabelWinterTileName: TLabel; // @offset $30C
    LabelSpringTileName: TLabel; // @offset $310
    ComboBoxSpringTileName: TComboBox; // @offset $314
    ButtonApply: TButton; // @offset $318
    LabelMinAngle: TLabel; // @offset $31C
    EditMinAngle: TEdit; // @offset $320
    EditMaxAngle: TEdit; // @offset $324
    LabelMaxAngle: TLabel; // @offset $328
    EditProbability: TEdit; // @offset $32C
    LabelProbability: TLabel; // @offset $330
    procedure ButtonApplyClick(Sender: TObject); // @addr $73CB08
    procedure FormDeactivate(Sender: TObject); // @addr $73CC90
    procedure EditChange(Sender: TObject); // @addr $73CC98
    procedure ComboBoxChange(Sender: TObject); // @addr $73CCF4
  private
    FAngleTileZoneItem: TXAngleTileZoneItem; // @offset $334
    FProject: TObject; // @offset $338
    procedure SetAngleTileZoneItem(Value: TXAngleTileZoneItem); // @addr $73C764
    procedure SetProject(Value: TObject); // @addr $73C770
    procedure UpdateData; // @addr $73C954
    procedure RestoreEditBackground; // @addr $73CCA8
    procedure RestoreComboBoxBackground; // @addr $73CD04
  public
    property Project: TObject read FProject write SetProject;
    property AngleTileZoneItem: TXAngleTileZoneItem read FAngleTileZoneItem write SetAngleTileZoneItem;
  end;

function AngleTileZoneForm: TAngleTileZoneForm; // @addr $73C740

var
  vAngleTileZoneForm: TAngleTileZoneForm; // @addr $A3A74C

implementation

uses Graphics, SysUtils, XProject, XSeasonType;

{$R *.dfm}

function AngleTileZoneForm: TAngleTileZoneForm;
begin
  if vAngleTileZoneForm = nil then vAngleTileZoneForm := TAngleTileZoneForm.Create(nil);
  Result := vAngleTileZoneForm;
end;

procedure TAngleTileZoneForm.SetAngleTileZoneItem(Value: TXAngleTileZoneItem);
begin
  FAngleTileZoneItem := Value;
  UpdateData;
end;

procedure TAngleTileZoneForm.SetProject(Value: TObject);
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

procedure TAngleTileZoneForm.UpdateData;
var
  TileName: string;
begin
  EditMinAngle.Text := FloatToStr(AngleTileZoneItem.MinAngle);
  EditMaxAngle.Text := FloatToStr(AngleTileZoneItem.MaxAngle);
  EditProbability.Text := FloatToStr(AngleTileZoneItem.Probability);
  TileName := AngleTileZoneItem.Tiles[stSummer].Name;
  ComboBoxSummerTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stSummer).FindTileBlock(TileName);
  TileName := AngleTileZoneItem.Tiles[stAutumn].Name;
  ComboBoxAutumnTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stAutumn).FindTileBlock(TileName);
  TileName := AngleTileZoneItem.Tiles[stWinter].Name;
  ComboBoxWinterTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stWinter).FindTileBlock(TileName);
  TileName := AngleTileZoneItem.Tiles[stSpring].Name;
  ComboBoxSpringTileName.ItemIndex := TXProject(Project).Map.SeasonSet.GetSeason(stSpring).FindTileBlock(TileName);
  RestoreEditBackground;
  RestoreComboBoxBackground;
end;

procedure TAngleTileZoneForm.ButtonApplyClick(Sender: TObject);
begin
  AngleTileZoneItem.MinAngle := StrToFloat(EditMinAngle.Text);
  AngleTileZoneItem.MaxAngle := StrToFloat(EditMaxAngle.Text);
  AngleTileZoneItem.Probability := StrToFloat(EditProbability.Text);
  with ComboBoxSummerTileName do AngleTileZoneItem.Tiles[stSummer].Name := Items[ItemIndex];
  with ComboBoxAutumnTileName do AngleTileZoneItem.Tiles[stAutumn].Name := Items[ItemIndex];
  with ComboBoxWinterTileName do AngleTileZoneItem.Tiles[stWinter].Name := Items[ItemIndex];
  with ComboBoxSpringTileName do AngleTileZoneItem.Tiles[stSpring].Name := Items[ItemIndex];
  RestoreEditBackground;
  RestoreComboBoxBackground;
end;

procedure TAngleTileZoneForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TAngleTileZoneForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TAngleTileZoneForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then TEdit(Components[I]).Color := clWindow;
end;

procedure TAngleTileZoneForm.ComboBoxChange(Sender: TObject);
begin
  TComboBox(Sender).Color := clSilver;
end;

procedure TAngleTileZoneForm.RestoreComboBoxBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TComboBox then TComboBox(Components[I]).Color := clWindow;
end;

end.
