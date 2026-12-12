unit frmLocalParamsItem;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  TLocalParamsItemForm = class(TForm) // @size $324
  published
    ComboBoxLocalParamsItem: TComboBox; // @offset $2F8
    LabelLocalParamsItem: TLabel; // @offset $2FC
    EditMapFrequency: TEdit; // @offset $300
    LabelMapFrequency: TLabel; // @offset $304
    ButtonApply: TButton; // @offset $308
    CheckBoxOnMap: TCheckBox; // @offset $30C
    CheckBoxOnBorder: TCheckBox; // @offset $310
    LabelBorderFrequency: TLabel; // @offset $314
    EditBorderFrequency: TEdit; // @offset $318
    procedure ButtonApplyClick(Sender: TObject); // @addr $73E460
    procedure ComboBoxLocalParamsItemChange(Sender: TObject); // @addr $73E57C
    procedure EditMapFrequencyChange(Sender: TObject); // @addr $73E590
    procedure FormDeactivate(Sender: TObject); // @addr $73E5A4
    procedure EditBorderFrequencyChange(Sender: TObject); // @addr $73E5AC
  private
    FTerrainLocalParams: TXTerrainLocalParams; // @offset $31C
    FProject: TObject; // @offset $320
    procedure SetTerrainLocalParams(Value: TXTerrainLocalParams); // @addr $73E2C8
    procedure SetProject(Value: TObject); // @addr $73E2D4
    procedure UpdateData; // @addr $73E33C
  public
    property Project: TObject read FProject write SetProject;
    property TerrainLocalParams: TXTerrainLocalParams read FTerrainLocalParams write SetTerrainLocalParams;
  end;

function LocalParamsItemForm: TLocalParamsItemForm; // @addr $73E2A4

var
  vLocalParamsItemForm: TLocalParamsItemForm; // @addr $A3A75C

implementation

uses Graphics, SysUtils, XProject;

{$R *.dfm}

function LocalParamsItemForm: TLocalParamsItemForm;
begin
  if vLocalParamsItemForm = nil then vLocalParamsItemForm := TLocalParamsItemForm.Create(nil);
  Result := vLocalParamsItemForm;
end;

procedure TLocalParamsItemForm.SetTerrainLocalParams(Value: TXTerrainLocalParams);
begin
  FTerrainLocalParams := Value;
  UpdateData;
end;

procedure TLocalParamsItemForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  ComboBoxLocalParamsItem.Clear;
  with TXProject(Project).MapGen.TerrainParamsCollection do
    for I := 0 to Count - 1 do
      ComboBoxLocalParamsItem.AddItem(GetTerrainParamsItem(I).Name, nil);
end;

procedure TLocalParamsItemForm.UpdateData;
var
  LocalName: string;
begin
  LocalName := TerrainLocalParams.ItemName;
  ComboBoxLocalParamsItem.ItemIndex := TXProject(Project).MapGen.TerrainParamsCollection.GetIndexByName(LocalName);
  EditMapFrequency.Text := FloatToStr(TerrainLocalParams.MapFrequency);
  EditBorderFrequency.Text := FloatToStr(TerrainLocalParams.BorderFrequency);
  CheckBoxOnMap.Checked := TerrainLocalParams.OnMap;
  CheckBoxOnBorder.Checked := TerrainLocalParams.OnBorder;
  ComboBoxLocalParamsItem.Color := clWindow;
  EditMapFrequency.Color := clWindow;
  EditBorderFrequency.Color := clWindow;
end;

procedure TLocalParamsItemForm.ButtonApplyClick(Sender: TObject);
var
  LocalName: string;
begin
  with ComboBoxLocalParamsItem do LocalName := Items[ItemIndex];
  with TerrainLocalParams do
  begin
    ItemName := LocalName;
    LocalItem := TXProject(Project).MapGen.TerrainParamsCollection.GetItemByName(LocalName);
    MapFrequency := StrToFloat(EditMapFrequency.Text);
    BorderFrequency := StrToFloat(EditBorderFrequency.Text);
    OnMap := CheckBoxOnMap.Checked;
    OnBorder := CheckBoxOnBorder.Checked;
  end;
  ComboBoxLocalParamsItem.Color := clWindow;
  EditMapFrequency.Color := clWindow;
  EditBorderFrequency.Color := clWindow;
end;

procedure TLocalParamsItemForm.ComboBoxLocalParamsItemChange(Sender: TObject);
begin
  ComboBoxLocalParamsItem.Color := clSilver;
end;

procedure TLocalParamsItemForm.EditMapFrequencyChange(Sender: TObject);
begin
  EditMapFrequency.Color := clSilver;
end;

procedure TLocalParamsItemForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure TLocalParamsItemForm.EditBorderFrequencyChange(Sender: TObject);
begin
  EditBorderFrequency.Color := clSilver;
end;

end.
