unit frmSkyDome;

interface

uses Classes, Controls, Dialogs, Forms, StdCtrls, XSkyDome;

type
  TSkyDomeForm = class(TForm) // @size $3A0
  published
    CheckBoxVisible: TCheckBox; // @offset $2F8
    CheckBoxActive: TCheckBox; // @offset $2FC
    OpenDialog1: TOpenDialog; // @offset $300
    SaveDialog1: TSaveDialog; // @offset $304
    ButtonOpen: TButton; // @offset $308
    ButtonSave: TButton; // @offset $30C
    ButtonSaveAs: TButton; // @offset $310
    GroupBoxUpSkyDomeBand: TGroupBox; // @offset $314
    EditStartAngleUp: TEdit; // @offset $318
    EditStopAngleUp: TEdit; // @offset $31C
    EditSlicesUp: TEdit; // @offset $320
    EditStacksUp: TEdit; // @offset $324
    LabelStartAngleUp: TLabel; // @offset $328
    LabelStopAngleUp: TLabel; // @offset $32C
    LabelSlicesUp: TLabel; // @offset $330
    LabelStacksUp: TLabel; // @offset $334
    GroupBoxDownSkyDomeBand: TGroupBox; // @offset $338
    LabelStartAngleDown: TLabel; // @offset $33C
    LabelStopAngleDown: TLabel; // @offset $340
    LabelSlicesDown: TLabel; // @offset $344
    LabelStacksDown: TLabel; // @offset $348
    EditStartAngleDown: TEdit; // @offset $34C
    EditStopAngleDown: TEdit; // @offset $350
    EditSlicesDown: TEdit; // @offset $354
    EditStacksDown: TEdit; // @offset $358
    ButtonStars: TButton; // @offset $35C
    ButtonMaterialLibrary: TButton; // @offset $360
    LabelStartAngleUVUp: TLabel; // @offset $364
    EditStartAngleUVUp: TEdit; // @offset $368
    LabelStopAngleUVUp: TLabel; // @offset $36C
    EditStopAngleUVUp: TEdit; // @offset $370
    LabelStartAngleUVDown: TLabel; // @offset $374
    EditStartAngleUVDown: TEdit; // @offset $378
    LabelStopAngleUVDown: TLabel; // @offset $37C
    EditStopAngleUVDown: TEdit; // @offset $380
    ComboBoxLibMaterial: TComboBox; // @offset $384
    EditScaleFactor: TEdit; // @offset $388
    ComboBoxCamInvarianceMode: TComboBox; // @offset $38C
    EditFocalLength: TEdit; // @offset $390
    EditSceneScaleX: TEdit; // @offset $394
    EditSceneScaleY: TEdit; // @offset $398
    procedure ButtonOpenClick(Sender: TObject); // @addr $6E331C
    procedure ButtonSaveClick(Sender: TObject); // @addr $6E3390
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6E33AC
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6E3418
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6E3440
    procedure EditStartAngleUpChange(Sender: TObject); // @addr $6E3468
    procedure EditStopAngleUpChange(Sender: TObject); // @addr $6E34DC
    procedure EditSlicesUpChange(Sender: TObject); // @addr $6E3554
    procedure EditStacksUpChange(Sender: TObject); // @addr $6E35C0
    procedure ButtonStarsClick(Sender: TObject); // @addr $6E362C
    procedure EditStartAngleDownChange(Sender: TObject); // @addr $6E365C
    procedure EditStopAngleDownChange(Sender: TObject); // @addr $6E36D0
    procedure EditSlicesDownChange(Sender: TObject); // @addr $6E3744
    procedure EditStacksDownChange(Sender: TObject); // @addr $6E37B0
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $6E381C
    procedure EditStartAngleUVUpChange(Sender: TObject); // @addr $6E3850
    procedure EditStopAngleUVUpChange(Sender: TObject); // @addr $6E38C4
    procedure EditStartAngleUVDownChange(Sender: TObject); // @addr $6E3938
    procedure EditStopAngleUVDownChange(Sender: TObject); // @addr $6E39AC
    procedure ComboBoxLibMaterialChange(Sender: TObject); // @addr $6E3A20
    procedure EditScaleFactorDblClick(Sender: TObject); // @addr $6E3A80
    procedure ComboBoxCamInvarianceModeChange(Sender: TObject); // @addr $6E3B80
    procedure EditFocalLengthChange(Sender: TObject); // @addr $6E3BA8
    procedure EditSceneScaleXChange(Sender: TObject); // @addr $6E3C14
    procedure EditSceneScaleYChange(Sender: TObject); // @addr $6E3C80
  private
    FSkyDome: TXSkyDome; // @offset $39C
    procedure SetSkyDome(Value: TXSkyDome); // @addr $6E2EFC
    procedure UpdateData; // @addr $6E2F10
  public
    property SkyDome: TXSkyDome read FSkyDome write SetSkyDome;
  end;

function SkyDomeForm: TSkyDomeForm; // @addr $6E2ED8
procedure ReleaseSkyDomeForm; // @addr $6E2EBC

var
  VSkyDomeForm: TSkyDomeForm; // @addr $A3A058

implementation

uses SysUtils, OSWScene, FVectorEditor, frmStars, frmOSWMaterialLibrary;

{$R *.dfm}

type
  TSkyDomeAccess = class(TXSkyDome);

procedure ReleaseSkyDomeForm;
begin
  if VSkyDomeForm <> nil then
  begin
    VSkyDomeForm.Free;
    VSkyDomeForm := nil;
  end;
end;

function SkyDomeForm: TSkyDomeForm;
begin
  if VSkyDomeForm = nil then VSkyDomeForm := TSkyDomeForm.Create(nil);
  Result := VSkyDomeForm;
end;

procedure TSkyDomeForm.SetSkyDome(Value: TXSkyDome);
begin
  FSkyDome := Value;
  if Assigned(FSkyDome) then UpdateData;
end;

procedure TSkyDomeForm.UpdateData;
var
  I, Index: Integer;
begin
  if Assigned(SkyDome) then
  begin
    CheckBoxVisible.Checked := SkyDome.Visible;
    CheckBoxActive.Checked := SkyDome.Active;
    EditStartAngleUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.StartAngle);
    EditStopAngleUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.StopAngle);
    EditSlicesUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.Slices);
    EditStacksUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.Stacks);
    EditStartAngleUVUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.StartAngleUV);
    EditStopAngleUVUp.Text := FloatToStr(SkyDome.UpSkyDomeBand.StopAngleUV);
    EditStartAngleDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.StartAngle);
    EditStopAngleDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.StopAngle);
    EditSlicesDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.Slices);
    EditStacksDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.Stacks);
    EditStartAngleUVDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.StartAngleUV);
    EditStopAngleUVDown.Text := FloatToStr(SkyDome.DownSkyDomeBand.StopAngleUV);
    EditScaleFactor.Text := SkyDome.ScaleFactor.AsString;
    Index := -1;
    ComboBoxLibMaterial.Clear;
    ComboBoxLibMaterial.Items.Add('');
    for I := 0 to SkyDome.Material.MaterialLibrary.Materials.Count - 1 do
    begin
      ComboBoxLibMaterial.Items.Add(SkyDome.Material.MaterialLibrary.Materials.GetItems(I).Name);
      if SkyDome.Material.MaterialLibrary.Materials.GetItems(I) = SkyDome.Material.LibMaterial then
      begin
        Index := I;
        Break;
      end;
    end;
    ComboBoxLibMaterial.ItemIndex := Index + 1;
    ComboBoxCamInvarianceMode.ItemIndex := Ord(TSkyDomeAccess(SkyDome).CamInvarianceMode);
    EditFocalLength.Text := FloatToStr(SkyDome.FocalLength);
    EditSceneScaleX.Text := FloatToStr(SkyDome.SceneScaleX);
    EditSceneScaleY.Text := FloatToStr(SkyDome.SceneScaleY);
  end;
end;

procedure TSkyDomeForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(SkyDome) and OpenDialog1.Execute then
  begin
    SkyDome.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TSkyDomeForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.SaveToFile(SkyDome.FileName);
end;

procedure TSkyDomeForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(SkyDome) and SaveDialog1.Execute then SkyDome.SaveToFile(SaveDialog1.FileName);
end;

procedure TSkyDomeForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.Visible := CheckBoxVisible.Checked;
end;

procedure TSkyDomeForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.Active := CheckBoxActive.Checked;
end;

procedure TSkyDomeForm.EditStartAngleUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.StartAngle := StrToFloatDef(EditStartAngleUp.Text, 0);
end;

procedure TSkyDomeForm.EditStopAngleUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.StopAngle := StrToFloatDef(EditStopAngleUp.Text, 90);
end;

procedure TSkyDomeForm.EditSlicesUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.Slices := StrToIntDef(EditSlicesUp.Text, 20);
end;

procedure TSkyDomeForm.EditStacksUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.Stacks := StrToIntDef(EditStacksUp.Text, 5);
end;

procedure TSkyDomeForm.ButtonStarsClick(Sender: TObject);
begin
  if Assigned(SkyDome) then
  begin
    StarsForm.Stars := SkyDome.Stars;
    StarsForm.Show;
  end;
end;

procedure TSkyDomeForm.EditStartAngleDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.StartAngle := StrToFloatDef(EditStartAngleDown.Text, 0);
end;

procedure TSkyDomeForm.EditStopAngleDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.StopAngle := StrToFloatDef(EditStopAngleDown.Text, 0);
end;

procedure TSkyDomeForm.EditSlicesDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.Slices := StrToIntDef(EditSlicesDown.Text, 20);
end;

procedure TSkyDomeForm.EditStacksDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.Stacks := StrToIntDef(EditStacksDown.Text, 5);
end;

procedure TSkyDomeForm.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(SkyDome) then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := SkyDome.Material.MaterialLibrary;
    FormOSWMaterialLibrary.Show;
  end;
end;

procedure TSkyDomeForm.EditStartAngleUVUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.StartAngleUV := StrToFloatDef(EditStartAngleUVUp.Text, 270);
end;

procedure TSkyDomeForm.EditStopAngleUVUpChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.UpSkyDomeBand.StopAngleUV := StrToFloatDef(EditStopAngleUVUp.Text, 90);
end;

procedure TSkyDomeForm.EditStartAngleUVDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.StartAngleUV := StrToFloatDef(EditStartAngleUVDown.Text, 270);
end;

procedure TSkyDomeForm.EditStopAngleUVDownChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.DownSkyDomeBand.StopAngleUV := StrToFloatDef(EditStopAngleUVDown.Text, 90);
end;

procedure TSkyDomeForm.ComboBoxLibMaterialChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.Material.LibMaterialName := ComboBoxLibMaterial.Text;
end;

procedure TSkyDomeForm.EditScaleFactorDblClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(SkyDome) then
  begin
    X := SkyDome.ScaleFactor.X;
    Y := SkyDome.ScaleFactor.Y;
    Z := SkyDome.ScaleFactor.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SkyDome.ScaleFactor.X := X;
      SkyDome.ScaleFactor.Y := Y;
      SkyDome.ScaleFactor.Z := Z;
      EditScaleFactor.Text := SkyDome.ScaleFactor.AsString;
    end;
  end;
end;

procedure TSkyDomeForm.ComboBoxCamInvarianceModeChange(Sender: TObject);
begin
  if Assigned(SkyDome) then TSkyDomeAccess(SkyDome).CamInvarianceMode := TOSWCameraInvarianceMode(ComboBoxCamInvarianceMode.ItemIndex);
end;

procedure TSkyDomeForm.EditFocalLengthChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.FocalLength := StrToFloatDef(EditFocalLength.Text, 0);
end;

procedure TSkyDomeForm.EditSceneScaleXChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.SceneScaleX := StrToFloatDef(EditSceneScaleX.Text, 0);
end;

procedure TSkyDomeForm.EditSceneScaleYChange(Sender: TObject);
begin
  if Assigned(SkyDome) then SkyDome.SceneScaleY := StrToFloatDef(EditSceneScaleY.Text, 0);
end;

initialization
finalization
  ReleaseSkyDomeForm;

end.
