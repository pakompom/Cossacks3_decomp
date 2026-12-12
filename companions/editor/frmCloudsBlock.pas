unit frmCloudsBlock;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XClouds;

type
  TCloudsBlockForm = class(TForm) // @size $444
  published
    GroupBox1: TGroupBox; // @offset $2F8
    LabelWeather09: TLabel; // @offset $2FC
    LabelWeather19: TLabel; // @offset $300
    LabelWeather29: TLabel; // @offset $304
    LabelWeather39: TLabel; // @offset $308
    LabelWeather49: TLabel; // @offset $30C
    LabelWeather59: TLabel; // @offset $310
    LabelWeather69: TLabel; // @offset $314
    LabelWeather79: TLabel; // @offset $318
    LabelWeather89: TLabel; // @offset $31C
    LabelWeather99: TLabel; // @offset $320
    EditWeather09: TEdit; // @offset $324
    UpDownWeather09: TUpDown; // @offset $328
    EditWeather19: TEdit; // @offset $32C
    EditWeather29: TEdit; // @offset $330
    EditWeather39: TEdit; // @offset $334
    UpDownWeather19: TUpDown; // @offset $338
    UpDownWeather29: TUpDown; // @offset $33C
    UpDownWeather39: TUpDown; // @offset $340
    EditWeather49: TEdit; // @offset $344
    EditWeather59: TEdit; // @offset $348
    EditWeather69: TEdit; // @offset $34C
    EditWeather79: TEdit; // @offset $350
    UpDownWeather49: TUpDown; // @offset $354
    UpDownWeather59: TUpDown; // @offset $358
    UpDownWeather69: TUpDown; // @offset $35C
    UpDownWeather79: TUpDown; // @offset $360
    EditWeather89: TEdit; // @offset $364
    EditWeather99: TEdit; // @offset $368
    UpDownWeather89: TUpDown; // @offset $36C
    UpDownWeather99: TUpDown; // @offset $370
    GroupBox2: TGroupBox; // @offset $374
    LabelCount09: TLabel; // @offset $378
    LabelCount59: TLabel; // @offset $37C
    LabelCount69: TLabel; // @offset $380
    LabelCount19: TLabel; // @offset $384
    LabelCount29: TLabel; // @offset $388
    LabelCount79: TLabel; // @offset $38C
    LabelCount89: TLabel; // @offset $390
    LabelCount99: TLabel; // @offset $394
    LabelCount39: TLabel; // @offset $398
    LabelCount49: TLabel; // @offset $39C
    EditCount09: TEdit; // @offset $3A0
    UpDownCount09: TUpDown; // @offset $3A4
    EditCount59: TEdit; // @offset $3A8
    UpDownCount59: TUpDown; // @offset $3AC
    UpDownCount69: TUpDown; // @offset $3B0
    EditCount69: TEdit; // @offset $3B4
    EditCount19: TEdit; // @offset $3B8
    UpDownCount19: TUpDown; // @offset $3BC
    UpDownCount29: TUpDown; // @offset $3C0
    EditCount79: TEdit; // @offset $3C4
    UpDownCount79: TUpDown; // @offset $3C8
    UpDownCount89: TUpDown; // @offset $3CC
    UpDownCount99: TUpDown; // @offset $3D0
    EditCount89: TEdit; // @offset $3D4
    EditCount99: TEdit; // @offset $3D8
    EditCount29: TEdit; // @offset $3DC
    UpDownCount39: TUpDown; // @offset $3E0
    UpDownCount49: TUpDown; // @offset $3E4
    EditCount49: TEdit; // @offset $3E8
    EditCount39: TEdit; // @offset $3EC
    LabelHorizon: TLabel; // @offset $3F0
    EditHorizon: TEdit; // @offset $3F4
    UpDownHorizon: TUpDown; // @offset $3F8
    UpDownHeight: TUpDown; // @offset $3FC
    UpDownSpeedFactor: TUpDown; // @offset $400
    EditHeight: TEdit; // @offset $404
    EditSpeedFactor: TEdit; // @offset $408
    LabelHeight: TLabel; // @offset $40C
    LabelSpeedFactor: TLabel; // @offset $410
    TrackBarFogDensity: TTrackBar; // @offset $414
    LabelFogDensity: TLabel; // @offset $418
    CheckBoxVisible: TCheckBox; // @offset $41C
    CheckBoxActive: TCheckBox; // @offset $420
    ButtonSave: TButton; // @offset $424
    OpenDialog1: TOpenDialog; // @offset $428
    ButtonOpen: TButton; // @offset $42C
    SaveDialog1: TSaveDialog; // @offset $430
    ButtonSaveAs: TButton; // @offset $434
    ButtonCloudsCollectionEdit: TButton; // @offset $438
    ButtonMaterialLibraryEditor: TButton; // @offset $43C
    procedure EditHorizonChange(Sender: TObject); // @addr $6EB344
    procedure EditHeightChange(Sender: TObject); // @addr $6EB374
    procedure EditSpeedFactorChange(Sender: TObject); // @addr $6EB3A4
    procedure TrackBarFogDensityChange(Sender: TObject); // @addr $6EB3D4
    procedure EditWeather09Change(Sender: TObject); // @addr $6EB45C
    procedure EditWeather19Change(Sender: TObject); // @addr $6EB48C
    procedure EditWeather29Change(Sender: TObject); // @addr $6EB4BC
    procedure EditWeather39Change(Sender: TObject); // @addr $6EB4EC
    procedure EditWeather49Change(Sender: TObject); // @addr $6EB51C
    procedure EditWeather59Change(Sender: TObject); // @addr $6EB54C
    procedure EditWeather69Change(Sender: TObject); // @addr $6EB57C
    procedure EditWeather79Change(Sender: TObject); // @addr $6EB5AC
    procedure EditWeather89Change(Sender: TObject); // @addr $6EB5DC
    procedure EditWeather99Change(Sender: TObject); // @addr $6EB60C
    procedure EditCount09Change(Sender: TObject); // @addr $6EB63C
    procedure EditCount19Change(Sender: TObject); // @addr $6EB664
    procedure EditCount29Change(Sender: TObject); // @addr $6EB68C
    procedure EditCount39Change(Sender: TObject); // @addr $6EB6B4
    procedure EditCount49Change(Sender: TObject); // @addr $6EB6DC
    procedure EditCount59Change(Sender: TObject); // @addr $6EB704
    procedure EditCount69Change(Sender: TObject); // @addr $6EB72C
    procedure EditCount79Change(Sender: TObject); // @addr $6EB754
    procedure EditCount89Change(Sender: TObject); // @addr $6EB77C
    procedure EditCount99Change(Sender: TObject); // @addr $6EB7A4
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6EB7CC
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6EB7F4
    procedure ButtonSaveClick(Sender: TObject); // @addr $6EB890
    procedure ButtonOpenClick(Sender: TObject); // @addr $6EB81C
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6EB8AC
    procedure ButtonCloudsCollectionEditClick(Sender: TObject); // @addr $6EB918
    procedure ButtonMaterialLibraryEditorClick(Sender: TObject); // @addr $6EB96C
  private
    FCloudsBlock: TXCloudsBlock; // @offset $440
    procedure SetCloudsBlock(Value: TXCloudsBlock); // @addr $6EB000
    procedure UpdateData; // @addr $6EB00C
  public
    property CloudsBlock: TXCloudsBlock read FCloudsBlock write SetCloudsBlock;
  end;

function CloudsBlockForm: TCloudsBlockForm; // @addr $6EAFDC
procedure ReleaseCloudsBlockForm; // @addr $6EAFC0

var
  VCloudsBlockForm: TCloudsBlockForm; // @addr $A3A088

implementation

uses SysUtils, frmCloudsCollection, frmMaterialLibrary;

{$R *.dfm}

procedure ReleaseCloudsBlockForm;
begin
  if VCloudsBlockForm <> nil then
  begin
    VCloudsBlockForm.Free;
    VCloudsBlockForm := nil;
  end;
end;

function CloudsBlockForm: TCloudsBlockForm;
begin
  if VCloudsBlockForm = nil then VCloudsBlockForm := TCloudsBlockForm.Create(nil);
  Result := VCloudsBlockForm;
end;

procedure TCloudsBlockForm.SetCloudsBlock(Value: TXCloudsBlock);
begin
  FCloudsBlock := Value;
  UpdateData;
end;

procedure TCloudsBlockForm.UpdateData;
begin
  if Assigned(CloudsBlock) then
  begin
    CheckBoxVisible.Checked := CloudsBlock.Visible;
    CheckBoxActive.Checked := CloudsBlock.Active;
    UpDownHorizon.Position := Round(CloudsBlock.Horizon);
    UpDownHeight.Position := Round(CloudsBlock.Height);
    UpDownSpeedFactor.Position := Round(CloudsBlock.SpeedFactor);
    TrackBarFogDensity.Position := Round(CloudsBlock.FogDensity * 50000);
    TrackBarFogDensity.Hint := IntToStr(TrackBarFogDensity.Position);
    UpDownWeather09.Position := Round(CloudsBlock.SpawnIntervals[0]);
    UpDownWeather19.Position := Round(CloudsBlock.SpawnIntervals[1]);
    UpDownWeather29.Position := Round(CloudsBlock.SpawnIntervals[2]);
    UpDownWeather39.Position := Round(CloudsBlock.SpawnIntervals[3]);
    UpDownWeather49.Position := Round(CloudsBlock.SpawnIntervals[4]);
    UpDownWeather59.Position := Round(CloudsBlock.SpawnIntervals[5]);
    UpDownWeather69.Position := Round(CloudsBlock.SpawnIntervals[6]);
    UpDownWeather79.Position := Round(CloudsBlock.SpawnIntervals[7]);
    UpDownWeather89.Position := Round(CloudsBlock.SpawnIntervals[8]);
    UpDownWeather99.Position := Round(CloudsBlock.SpawnIntervals[9]);
    UpDownCount09.Position := CloudsBlock.CloudCounts[0];
    UpDownCount19.Position := CloudsBlock.CloudCounts[1];
    UpDownCount29.Position := CloudsBlock.CloudCounts[2];
    UpDownCount39.Position := CloudsBlock.CloudCounts[3];
    UpDownCount49.Position := CloudsBlock.CloudCounts[4];
    UpDownCount59.Position := CloudsBlock.CloudCounts[5];
    UpDownCount69.Position := CloudsBlock.CloudCounts[6];
    UpDownCount79.Position := CloudsBlock.CloudCounts[7];
    UpDownCount89.Position := CloudsBlock.CloudCounts[8];
    UpDownCount99.Position := CloudsBlock.CloudCounts[9];
  end;
end;

procedure TCloudsBlockForm.EditHorizonChange(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.Horizon := UpDownHorizon.Position;
end;

procedure TCloudsBlockForm.EditHeightChange(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.Height := UpDownHeight.Position;
end;

procedure TCloudsBlockForm.EditSpeedFactorChange(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpeedFactor := UpDownSpeedFactor.Position;
end;

procedure TCloudsBlockForm.TrackBarFogDensityChange(Sender: TObject);
begin
  if Assigned(CloudsBlock) then
  begin
    CloudsBlock.FogDensity := TrackBarFogDensity.Position / 50000;
    TrackBarFogDensity.Hint := IntToStr(TrackBarFogDensity.Position);
  end;
end;

procedure TCloudsBlockForm.EditWeather09Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[0] := UpDownWeather09.Position;
end;

procedure TCloudsBlockForm.EditWeather19Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[1] := UpDownWeather19.Position;
end;

procedure TCloudsBlockForm.EditWeather29Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[2] := UpDownWeather29.Position;
end;

procedure TCloudsBlockForm.EditWeather39Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[3] := UpDownWeather39.Position;
end;

procedure TCloudsBlockForm.EditWeather49Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[4] := UpDownWeather49.Position;
end;

procedure TCloudsBlockForm.EditWeather59Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[5] := UpDownWeather59.Position;
end;

procedure TCloudsBlockForm.EditWeather69Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[6] := UpDownWeather69.Position;
end;

procedure TCloudsBlockForm.EditWeather79Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[7] := UpDownWeather79.Position;
end;

procedure TCloudsBlockForm.EditWeather89Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[8] := UpDownWeather89.Position;
end;

procedure TCloudsBlockForm.EditWeather99Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SpawnIntervals[9] := UpDownWeather99.Position;
end;

procedure TCloudsBlockForm.EditCount09Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[0] := UpDownCount09.Position;
end;

procedure TCloudsBlockForm.EditCount19Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[1] := UpDownCount19.Position;
end;

procedure TCloudsBlockForm.EditCount29Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[2] := UpDownCount29.Position;
end;

procedure TCloudsBlockForm.EditCount39Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[3] := UpDownCount39.Position;
end;

procedure TCloudsBlockForm.EditCount49Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[4] := UpDownCount49.Position;
end;

procedure TCloudsBlockForm.EditCount59Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[5] := UpDownCount59.Position;
end;

procedure TCloudsBlockForm.EditCount69Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[6] := UpDownCount69.Position;
end;

procedure TCloudsBlockForm.EditCount79Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[7] := UpDownCount79.Position;
end;

procedure TCloudsBlockForm.EditCount89Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[8] := UpDownCount89.Position;
end;

procedure TCloudsBlockForm.EditCount99Change(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.CloudCounts[9] := UpDownCount99.Position;
end;

procedure TCloudsBlockForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.Visible := CheckBoxVisible.Checked;
end;

procedure TCloudsBlockForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.Active := CheckBoxActive.Checked;
end;

procedure TCloudsBlockForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) and OpenDialog1.Execute then
  begin
    CloudsBlock.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TCloudsBlockForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) then CloudsBlock.SaveToFile(CloudsBlock.FileName);
end;

procedure TCloudsBlockForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) and SaveDialog1.Execute then CloudsBlock.SaveToFile(SaveDialog1.FileName);
end;

procedure TCloudsBlockForm.ButtonCloudsCollectionEditClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) then
  begin
    CloudsCollectionForm.CloudsCollection := CloudsBlock.CloudsCollection;
    CloudsCollectionForm.MaterialLibraryInterface := CloudsBlock.MaterialLibraryInterface;
    CloudsCollectionForm.CloudsBlock := CloudsBlock;
  end;
  CloudsCollectionForm.Show;
end;

procedure TCloudsBlockForm.ButtonMaterialLibraryEditorClick(Sender: TObject);
begin
  if Assigned(CloudsBlock) then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := CloudsBlock.MaterialLibraryInterface;
  end;
  FormMaterialLibrary.Show;
end;

initialization
finalization
  ReleaseCloudsBlockForm;

end.
