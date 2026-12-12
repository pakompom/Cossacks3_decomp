unit frmPatternCover;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  TPatternCoverForm = class(TForm) // @size $3A8
  published
    LabelPatternName: TLabel; // @offset $2F8
    EditMinHeight: TEdit; // @offset $2FC
    LabelMinHeight: TLabel; // @offset $300
    LabelMaxHeight: TLabel; // @offset $304
    EditMaxHeight: TEdit; // @offset $308
    EditFrequency: TEdit; // @offset $30C
    LabelFrequency: TLabel; // @offset $310
    EditMaxMapCount: TEdit; // @offset $314
    LabelMaxMapCount: TLabel; // @offset $318
    EditMaxAngle: TEdit; // @offset $31C
    LabelMaxAngle: TLabel; // @offset $320
    CheckBoxOnMap: TCheckBox; // @offset $324
    CheckBoxOnBorder: TCheckBox; // @offset $328
    ButtonApply: TButton; // @offset $32C
    ComboBoxPatternName: TComboBox; // @offset $330
    CheckBoxNoIntersect: TCheckBox; // @offset $334
    GroupBoxLocalZones: TGroupBox; // @offset $338
    ListBoxLocalZones: TListBox; // @offset $33C
    LabelLocalZones: TLabel; // @offset $340
    LabelLocalZoneFrequency: TLabel; // @offset $344
    EditLocalZoneFrequency: TEdit; // @offset $348
    ComboBoxLocalZones: TComboBox; // @offset $34C
    ButtonAddLocalZone: TButton; // @offset $350
    ButtonDeleteLocalZone: TButton; // @offset $354
    CheckBoxNoObjectsOnBorder: TCheckBox; // @offset $358
    EditMaxBorderCount: TEdit; // @offset $35C
    LabelMaxBorderCount: TLabel; // @offset $360
    EditMinDeltaHeight: TEdit; // @offset $364
    LabelMinDeltaHeight: TLabel; // @offset $368
    CheckBoxBorderIntersect: TCheckBox; // @offset $36C
    CheckBoxObjectAngleEnabled: TCheckBox; // @offset $370
    EditMaxObjectAngle: TEdit; // @offset $374
    LabelMaxObjectAngle: TLabel; // @offset $378
    EditMaxDeltaHeight: TEdit; // @offset $37C
    LabelMaxDeltaHeight: TLabel; // @offset $380
    CheckBoxLastStand: TCheckBox; // @offset $384
    EditMinObjectAngle: TEdit; // @offset $388
    LabelMinObjectAngle: TLabel; // @offset $38C
    EditMinAngle: TEdit; // @offset $390
    LabelMinAngle: TLabel; // @offset $394
    CheckBoxRandomAngle: TCheckBox; // @offset $398
    procedure ButtonApplyClick(Sender: TObject); // @addr $73D884
    procedure FormDeactivate(Sender: TObject); // @addr $73DB74
    procedure EditChange(Sender: TObject); // @addr $73DBC8
    procedure ComboBoxPatternNameChange(Sender: TObject); // @addr $73DBD8
    procedure ButtonAddLocalZoneClick(Sender: TObject); // @addr $73DBEC
    procedure ComboBoxLocalZonesChange(Sender: TObject); // @addr $73DD5C
    procedure ListBoxLocalZonesClick(Sender: TObject); // @addr $73DD90
    procedure ButtonDeleteLocalZoneClick(Sender: TObject); // @addr $73DE84
  private
    FPatternCover: TXPatternCover; // @offset $39C
    FTreeNode: TTreeNode; // @offset $3A0
    FProject: TObject; // @offset $3A4
    procedure SetPatternCover(Value: TXPatternCover); // @addr $73D410
    procedure UpdateData; // @addr $73D41C
    procedure SetProject(Value: TObject); // @addr $73D814
    procedure RestoreEditBackground; // @addr $73DB7C
  public
    property Project: TObject read FProject write SetProject;
    property PatternCover: TXPatternCover read FPatternCover write SetPatternCover;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

function PatternCoverForm: TPatternCoverForm; // @addr $73D3EC

var
  vPatternCoverForm: TPatternCoverForm; // @addr $A3A754

implementation

uses Graphics, SysUtils, XProject;

{$R *.dfm}

function PatternCoverForm: TPatternCoverForm;
begin
  if vPatternCoverForm = nil then vPatternCoverForm := TPatternCoverForm.Create(nil);
  Result := vPatternCoverForm;
end;

procedure TPatternCoverForm.SetPatternCover(Value: TXPatternCover);
begin
  FPatternCover := Value;
  UpdateData;
end;

procedure TPatternCoverForm.UpdateData;
var
  PatternName: string;
  I: Integer;
begin
  PatternName := PatternCover.PatternName;
  ComboBoxPatternName.ItemIndex := TXProject(Project).Resources.PatternCollection.GetIndexByName(PatternName);
  EditMinHeight.Text := FloatToStr(PatternCover.MinHeight);
  EditMaxHeight.Text := FloatToStr(PatternCover.MaxHeight);
  EditFrequency.Text := FloatToStr(PatternCover.Frequency);
  EditMaxMapCount.Text := IntToStr(PatternCover.MaxMapCount);
  EditMaxBorderCount.Text := IntToStr(PatternCover.MaxBorderCount);
  EditMinAngle.Text := FloatToStr(PatternCover.MinAngle);
  EditMaxAngle.Text := FloatToStr(PatternCover.MaxAngle);
  EditMinDeltaHeight.Text := FloatToStr(PatternCover.MinDeltaHeight);
  EditMaxDeltaHeight.Text := FloatToStr(PatternCover.MaxDeltaHeight);
  EditMinObjectAngle.Text := FloatToStr(PatternCover.MinObjectAngle);
  EditMaxObjectAngle.Text := FloatToStr(PatternCover.MaxObjectAngle);
  CheckBoxOnMap.Checked := PatternCover.OnMap;
  CheckBoxOnBorder.Checked := PatternCover.OnBorder;
  CheckBoxNoIntersect.Checked := PatternCover.NoIntersect;
  CheckBoxNoObjectsOnBorder.Checked := PatternCover.NoObjectsOnBorder;
  CheckBoxBorderIntersect.Checked := PatternCover.BorderIntersect;
  CheckBoxObjectAngleEnabled.Checked := PatternCover.ObjectAngleEnabled;
  CheckBoxLastStand.Checked := PatternCover.LastStand;
  CheckBoxRandomAngle.Checked := PatternCover.RandomAngle;
  RestoreEditBackground;
  ComboBoxPatternName.Color := clWindow;
  ComboBoxLocalZones.Clear;
  for I := 0 to TXProject(Project).MapGen.TerrainParamsCollection.Count - 1 do
    ComboBoxLocalZones.AddItem(TXProject(Project).MapGen.TerrainParamsCollection.GetTerrainParamsItem(I).Name, nil);
  ListBoxLocalZones.Clear;
  for I := 0 to PatternCover.PatternLocalZones.Count - 1 do
    ListBoxLocalZones.AddItem(PatternCover.PatternLocalZones.GetPatternLocalZone(I).LocalItemName, nil);
  ListBoxLocalZones.ItemIndex := -1;
  EditLocalZoneFrequency.Enabled := False;
  EditLocalZoneFrequency.Text := '';
  EditLocalZoneFrequency.Color := clWindow;
  ButtonAddLocalZone.Enabled := False;
  ButtonDeleteLocalZone.Enabled := False;
end;

procedure TPatternCoverForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  if FProject <> nil then
  begin
    ComboBoxPatternName.Clear;
    for I := 0 to TXProject(Project).Resources.PatternCollection.GetCount - 1 do
      ComboBoxPatternName.AddItem(TXProject(Project).Resources.PatternCollection.GetPattern(I).FName, nil);
  end;
end;

procedure TPatternCoverForm.ButtonApplyClick(Sender: TObject);
begin
  with PatternCover do
  begin
    PatternName := ComboBoxPatternName.Items[ComboBoxPatternName.ItemIndex];
    Pattern := TXProject(Project).Resources.PatternCollection.GetPatternByName(PatternName);
    MinHeight := StrToFloat(EditMinHeight.Text);
    MaxHeight := StrToFloat(EditMaxHeight.Text);
    Frequency := StrToFloat(EditFrequency.Text);
    MaxMapCount := StrToInt(EditMaxMapCount.Text);
    MaxBorderCount := StrToInt(EditMaxBorderCount.Text);
    MinAngle := StrToFloat(EditMinAngle.Text);
    MaxAngle := StrToFloat(EditMaxAngle.Text);
    MinDeltaHeight := StrToFloat(EditMinDeltaHeight.Text);
    MaxDeltaHeight := StrToFloat(EditMaxDeltaHeight.Text);
    MinObjectAngle := StrToFloat(EditMinObjectAngle.Text);
    MaxObjectAngle := StrToFloat(EditMaxObjectAngle.Text);
    OnMap := CheckBoxOnMap.Checked;
    OnBorder := CheckBoxOnBorder.Checked;
    NoIntersect := CheckBoxNoIntersect.Checked;
    NoObjectsOnBorder := CheckBoxNoObjectsOnBorder.Checked;
    BorderIntersect := CheckBoxBorderIntersect.Checked;
    ObjectAngleEnabled := CheckBoxObjectAngleEnabled.Checked;
    LastStand := CheckBoxLastStand.Checked;
    RandomAngle := CheckBoxRandomAngle.Checked;
    if ListBoxLocalZones.ItemIndex > -1 then
    begin
      Name := ListBoxLocalZones.Items[ListBoxLocalZones.ItemIndex];
      PatternCover.PatternLocalZones.PatternLocalZoneByName(Name).Frequency := StrToFloat(EditLocalZoneFrequency.Text);
    end;
  end;
  RestoreEditBackground;
  ComboBoxPatternName.Color := clWindow;
  TreeNode.Text := PatternCover.PatternName;
end;

procedure TPatternCoverForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TPatternCoverForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then TEdit(Components[I]).Color := clWindow;
end;

procedure TPatternCoverForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure TPatternCoverForm.ComboBoxPatternNameChange(Sender: TObject);
begin
  ComboBoxPatternName.Color := clSilver;
end;

procedure TPatternCoverForm.ButtonAddLocalZoneClick(Sender: TObject);
var
  Index: Integer;
  Zone: TXPatternLocalZone;
begin
  Index := ComboBoxLocalZones.ItemIndex;
  if Index = -1 then Exit;
  if PatternCover.PatternLocalZones.PatternLocalZoneByName(ComboBoxLocalZones.Items[Index]) <> nil then Exit;
  Zone := PatternCover.PatternLocalZones.AddPatternLocalZone;
  Zone.LocalItem := TXProject(Project).MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index);
  Zone.LocalItemName := TXProject(Project).MapGen.TerrainParamsCollection.GetTerrainParamsItem(Index).Name;
  ListBoxLocalZones.AddItem(Zone.LocalItemName, nil);
  with ListBoxLocalZones do ItemIndex := Count - 1;
  EditLocalZoneFrequency.Text := FloatToStr(Zone.Frequency);
  EditLocalZoneFrequency.Color := clWindow;
  EditLocalZoneFrequency.Enabled := True;
  ComboBoxLocalZones.ItemIndex := -1;
  ButtonAddLocalZone.Enabled := False;
end;

procedure TPatternCoverForm.ComboBoxLocalZonesChange(Sender: TObject);
begin
  if ComboBoxLocalZones.ItemIndex = -1 then ButtonAddLocalZone.Enabled := False
  else ButtonAddLocalZone.Enabled := True;
end;

procedure TPatternCoverForm.ListBoxLocalZonesClick(Sender: TObject);
var
  ZoneName: string;
  Zone: TXPatternLocalZone;
begin
  if ListBoxLocalZones.ItemIndex <> -1 then
  begin
    with ListBoxLocalZones do ZoneName := Items[ItemIndex];
    Zone := PatternCover.PatternLocalZones.PatternLocalZoneByName(ZoneName);
    EditLocalZoneFrequency.Text := FloatToStr(Zone.Frequency);
    EditLocalZoneFrequency.Color := clWindow;
    EditLocalZoneFrequency.Enabled := True;
    if ListBoxLocalZones.ItemIndex = -1 then ButtonDeleteLocalZone.Enabled := False
    else ButtonDeleteLocalZone.Enabled := True;
  end;
end;

procedure TPatternCoverForm.ButtonDeleteLocalZoneClick(Sender: TObject);
var
  ZoneName: string;
begin
  with ListBoxLocalZones do ZoneName := Items[ItemIndex];
  PatternCover.PatternLocalZones.PatternLocalZoneByName(ZoneName);
  PatternCover.PatternLocalZones.Delete(ListBoxLocalZones.ItemIndex);
  ListBoxLocalZones.DeleteSelected;
  EditLocalZoneFrequency.Text := '';
  EditLocalZoneFrequency.Enabled := False;
  EditLocalZoneFrequency.Color := clWindow;
  ButtonDeleteLocalZone.Enabled := False;
end;

end.
