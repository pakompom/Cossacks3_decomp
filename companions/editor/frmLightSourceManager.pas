unit frmLightSourceManager;

interface

uses Classes, ComCtrls, Controls, Dialogs, Forms, StdCtrls, XLightSourceManager;

type
  TLightSourceManagerForm = class(TForm) // @size $454
  published
    OpenDialog: TOpenDialog; // @offset $2F8
    ButtonOpen: TButton; // @offset $2FC
    ButtonSave: TButton; // @offset $300
    ButtonSaveAs: TButton; // @offset $304
    SaveDialog: TSaveDialog; // @offset $308
    LabelLightStyle: TLabel; // @offset $30C
    LabelConstAttenuation: TLabel; // @offset $310
    LabelQuadraticAttenuation: TLabel; // @offset $314
    LabelSpotCutOff: TLabel; // @offset $318
    LabelSpotExponent: TLabel; // @offset $31C
    ListBoxLights: TListBox; // @offset $320
    ComboBoxLightStyle: TComboBox; // @offset $324
    GroupBoxAmbient: TGroupBox; // @offset $328
    LabelRAmbient: TLabel; // @offset $32C
    LabelGAmbient: TLabel; // @offset $330
    LabelBAmbient: TLabel; // @offset $334
    LabelAAmbient: TLabel; // @offset $338
    EditRAmbient: TEdit; // @offset $33C
    UpDownRAmbient: TUpDown; // @offset $340
    EditGAmbient: TEdit; // @offset $344
    UpDownGAmbient: TUpDown; // @offset $348
    EditBAmbient: TEdit; // @offset $34C
    UpDownBAmbient: TUpDown; // @offset $350
    EditAAmbient: TEdit; // @offset $354
    UpDownAAmbient: TUpDown; // @offset $358
    GroupBoxDiffuse: TGroupBox; // @offset $35C
    LabelRDiffuse: TLabel; // @offset $360
    LabelGDiffuse: TLabel; // @offset $364
    LabelBDiffuse: TLabel; // @offset $368
    LabelADiffuse: TLabel; // @offset $36C
    EditRDiffuse: TEdit; // @offset $370
    UpDownRDiffuse: TUpDown; // @offset $374
    EditGDiffuse: TEdit; // @offset $378
    UpDownGDiffuse: TUpDown; // @offset $37C
    EditBDiffuse: TEdit; // @offset $380
    UpDownBDiffuse: TUpDown; // @offset $384
    EditADiffuse: TEdit; // @offset $388
    UpDownADiffuse: TUpDown; // @offset $38C
    GroupBoxSpecular: TGroupBox; // @offset $390
    LabelRSpecular: TLabel; // @offset $394
    LabelGSpecular: TLabel; // @offset $398
    LabelBSpecular: TLabel; // @offset $39C
    LabelASpecular: TLabel; // @offset $3A0
    EditRSpecular: TEdit; // @offset $3A4
    UpDownRSpecular: TUpDown; // @offset $3A8
    EditGSpecular: TEdit; // @offset $3AC
    UpDownGSpecular: TUpDown; // @offset $3B0
    EditBSpecular: TEdit; // @offset $3B4
    UpDownBSpecular: TUpDown; // @offset $3B8
    EditASpecular: TEdit; // @offset $3BC
    UpDownASpecular: TUpDown; // @offset $3C0
    CheckBoxShining: TCheckBox; // @offset $3C4
    GroupBoxPosition: TGroupBox; // @offset $3C8
    LabelPositionX: TLabel; // @offset $3CC
    LabelPositionY: TLabel; // @offset $3D0
    LabelPositionZ: TLabel; // @offset $3D4
    LabelPositionW: TLabel; // @offset $3D8
    EditPositionX: TEdit; // @offset $3DC
    EditPositionY: TEdit; // @offset $3E0
    EditPositionZ: TEdit; // @offset $3E4
    EditPositionW: TEdit; // @offset $3E8
    GroupBoxDirection: TGroupBox; // @offset $3EC
    LabelSpotDirectionX: TLabel; // @offset $3F0
    LabelSpotDirectionY: TLabel; // @offset $3F4
    LabelSpotDirectionZ: TLabel; // @offset $3F8
    LabelSpotDirectionW: TLabel; // @offset $3FC
    EditSpotDirectionX: TEdit; // @offset $400
    EditSpotDirectionY: TEdit; // @offset $404
    EditSpotDirectionZ: TEdit; // @offset $408
    EditSpotDirectionW: TEdit; // @offset $40C
    EditConstAttenuation: TEdit; // @offset $410
    EditQuadraticAttenuation: TEdit; // @offset $414
    EditSpotCutOff: TEdit; // @offset $418
    EditSpotExponent: TEdit; // @offset $41C
    ButtonAdd: TButton; // @offset $420
    ButtonDelete: TButton; // @offset $424
    CheckBoxAttached: TCheckBox; // @offset $428
    CheckBoxMainLight: TCheckBox; // @offset $42C
    CheckBoxShadowLight: TCheckBox; // @offset $430
    CheckBoxLensFlareLight: TCheckBox; // @offset $434
    CheckBoxMoonLight: TCheckBox; // @offset $438
    ButtonPositionCamera: TButton; // @offset $43C
    ButtonPositionShadow: TButton; // @offset $440
    ButtonPostionLensFlare: TButton; // @offset $444
    ButtonPositionMoon: TButton; // @offset $448
    ButtonSpotDirectionCamera: TButton; // @offset $44C
    procedure ButtonOpenClick(Sender: TObject); // @addr $6EDD44
    procedure ButtonSaveClick(Sender: TObject); // @addr $6EDDB8
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6EDDD0
    procedure ButtonAddClick(Sender: TObject); // @addr $6EDE3C
    procedure ButtonDeleteClick(Sender: TObject); // @addr $6EDE58
    procedure ListBoxLightsClick(Sender: TObject); // @addr $6EDE88
    procedure EditRAmbientChange(Sender: TObject); // @addr $6EDE90
    procedure EditGAmbientChange(Sender: TObject); // @addr $6EDF20
    procedure EditBAmbientChange(Sender: TObject); // @addr $6EDFB4
    procedure EditAAmbientChange(Sender: TObject); // @addr $6EE048
    procedure EditRDiffuseChange(Sender: TObject); // @addr $6EE0DC
    procedure EditGDiffuseChange(Sender: TObject); // @addr $6EE16C
    procedure EditBDiffuseChange(Sender: TObject); // @addr $6EE200
    procedure EditADiffuseChange(Sender: TObject); // @addr $6EE294
    procedure EditRSpecularChange(Sender: TObject); // @addr $6EE328
    procedure EditGSpecularChange(Sender: TObject); // @addr $6EE3B8
    procedure EditBSpecularChange(Sender: TObject); // @addr $6EE44C
    procedure EditASpecularChange(Sender: TObject); // @addr $6EE4E0
    procedure EditPositionXChange(Sender: TObject); // @addr $6EE574
    procedure EditPositionYChange(Sender: TObject); // @addr $6EE630
    procedure EditPositionZChange(Sender: TObject); // @addr $6EE6F0
    procedure EditPositionWChange(Sender: TObject); // @addr $6EE7B0
    procedure EditSpotDirectionXChange(Sender: TObject); // @addr $6EE878
    procedure EditSpotDirectionYChange(Sender: TObject); // @addr $6EE938
    procedure EditSpotDirectionZChange(Sender: TObject); // @addr $6EE9FC
    procedure EditSpotDirectionWChange(Sender: TObject); // @addr $6EEAC0
    procedure CheckBoxShiningClick(Sender: TObject); // @addr $6EEB84
    procedure EditConstAttenuationChange(Sender: TObject); // @addr $6EEBF8
    procedure EditQuadraticAttenuationChange(Sender: TObject); // @addr $6EECB0
    procedure EditSpotCutOffChange(Sender: TObject); // @addr $6EED68
    procedure EditSpotExponentChange(Sender: TObject); // @addr $6EEE20
    procedure ComboBoxLightStyleChange(Sender: TObject); // @addr $6EEED8
    procedure CheckBoxAttachedClick(Sender: TObject); // @addr $6EEFAC
    procedure CheckBoxMainLightClick(Sender: TObject); // @addr $6EEFD0
    procedure CheckBoxShadowLightClick(Sender: TObject); // @addr $6EF04C
    procedure CheckBoxLensFlareLightClick(Sender: TObject); // @addr $6EF0C8
    procedure CheckBoxMoonLightClick(Sender: TObject); // @addr $6EF16C
    procedure ButtonPositionCameraClick(Sender: TObject); // @addr $6EF210
    procedure ButtonPositionShadowClick(Sender: TObject); // @addr $6EF2A0
    procedure ButtonPostionLensFlareClick(Sender: TObject); // @addr $6EF32C
    procedure ButtonPositionMoonClick(Sender: TObject); // @addr $6EF3C0
    procedure ButtonSpotDirectionCameraClick(Sender: TObject); // @addr $6EF454
  private
    FLightSourceManager: TXLightSourceManager; // @offset $450
    procedure SetLightSourceManager(Value: TXLightSourceManager); // @addr $6EC7E4
    procedure UpdateItem; // @addr $6EC7F0
    procedure UpdateData; // @addr $6EDCAC
  public
    property LightSourceManager: TXLightSourceManager read FLightSourceManager write SetLightSourceManager;
  end;

function LightSourceManagerForm: TLightSourceManagerForm; // @addr $6EC7C0
procedure ReleaseLightSourceManagerForm; // @addr $6EC7A4

var
  VLightSourceManagerForm: TLightSourceManagerForm; // @addr $A3A090

implementation

uses SysUtils, OSWScene, OSWUtils, XProject;

{$R *.dfm}

procedure ReleaseLightSourceManagerForm;
begin
  if VLightSourceManagerForm <> nil then
  begin
    VLightSourceManagerForm.Free;
    VLightSourceManagerForm := nil;
  end;
end;

function LightSourceManagerForm: TLightSourceManagerForm;
begin
  if VLightSourceManagerForm = nil then VLightSourceManagerForm := TLightSourceManagerForm.Create(nil);
  Result := VLightSourceManagerForm;
end;

procedure TLightSourceManagerForm.SetLightSourceManager(Value: TXLightSourceManager);
begin
  FLightSourceManager := Value;
  UpdateData;
end;

procedure TLightSourceManagerForm.UpdateItem;
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    ComboBoxLightStyle.OnChange := nil;
    case LightSourceManager.Get(ListBoxLights.ItemIndex).LightStyle of
      lsSpot: ComboBoxLightStyle.ItemIndex := 0;
      lsOmni: ComboBoxLightStyle.ItemIndex := 1;
      lsParallel: ComboBoxLightStyle.ItemIndex := 2;
    end;
    ComboBoxLightStyle.OnChange := ComboBoxLightStyleChange;
    ComboBoxLightStyle.Enabled := True;
    EditRAmbient.OnChange := nil;
    UpDownRAmbient.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Red * 255);
    EditRAmbient.OnChange := EditRAmbientChange;
    EditRAmbient.Enabled := True;
    UpDownRAmbient.Enabled := True;
    EditGAmbient.OnChange := nil;
    UpDownGAmbient.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Green * 255);
    EditGAmbient.OnChange := EditGAmbientChange;
    EditGAmbient.Enabled := True;
    UpDownGAmbient.Enabled := True;
    EditBAmbient.OnChange := nil;
    UpDownBAmbient.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Blue * 255);
    EditBAmbient.OnChange := EditBAmbientChange;
    EditBAmbient.Enabled := True;
    UpDownBAmbient.Enabled := True;
    EditAAmbient.OnChange := nil;
    UpDownAAmbient.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Alpha * 255);
    EditAAmbient.OnChange := EditAAmbientChange;
    EditAAmbient.Enabled := True;
    UpDownAAmbient.Enabled := True;
    EditRDiffuse.OnChange := nil;
    UpDownRDiffuse.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Red * 255);
    EditRDiffuse.OnChange := EditRDiffuseChange;
    EditRDiffuse.Enabled := True;
    UpDownRDiffuse.Enabled := True;
    EditGDiffuse.OnChange := nil;
    UpDownGDiffuse.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Green * 255);
    EditGDiffuse.OnChange := EditGDiffuseChange;
    EditGDiffuse.Enabled := True;
    UpDownGDiffuse.Enabled := True;
    EditBDiffuse.OnChange := nil;
    UpDownBDiffuse.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Blue * 255);
    EditBDiffuse.OnChange := EditBDiffuseChange;
    EditBDiffuse.Enabled := True;
    UpDownBDiffuse.Enabled := True;
    EditADiffuse.OnChange := nil;
    UpDownADiffuse.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Alpha * 255);
    EditADiffuse.OnChange := EditADiffuseChange;
    EditADiffuse.Enabled := True;
    UpDownADiffuse.Enabled := True;
    EditRSpecular.OnChange := nil;
    UpDownRSpecular.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Red * 255);
    EditRSpecular.OnChange := EditRSpecularChange;
    EditRSpecular.Enabled := True;
    UpDownRSpecular.Enabled := True;
    EditGSpecular.OnChange := nil;
    UpDownGSpecular.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Green * 255);
    EditGSpecular.OnChange := EditGSpecularChange;
    EditGSpecular.Enabled := True;
    UpDownGSpecular.Enabled := True;
    EditBSpecular.OnChange := nil;
    UpDownBSpecular.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Blue * 255);
    EditBSpecular.OnChange := EditBSpecularChange;
    EditBSpecular.Enabled := True;
    UpDownBSpecular.Enabled := True;
    EditASpecular.OnChange := nil;
    UpDownASpecular.Position := Round(LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Alpha * 255);
    EditASpecular.OnChange := EditASpecularChange;
    EditASpecular.Enabled := True;
    UpDownASpecular.Enabled := True;
    EditPositionX.OnChange := nil;
    EditPositionX.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).Position.X);
    EditPositionX.OnChange := EditPositionXChange;
    EditPositionX.Enabled := True;
    EditPositionY.OnChange := nil;
    EditPositionY.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).Position.Y);
    EditPositionY.OnChange := EditPositionYChange;
    EditPositionY.Enabled := True;
    EditPositionZ.OnChange := nil;
    EditPositionZ.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).Position.Z);
    EditPositionZ.OnChange := EditPositionZChange;
    EditPositionZ.Enabled := True;
    EditPositionW.OnChange := nil;
    EditPositionW.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).Position.W);
    EditPositionW.OnChange := EditPositionWChange;
    EditPositionW.Enabled := True;
    EditSpotDirectionX.OnChange := nil;
    EditSpotDirectionX.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.X);
    EditSpotDirectionX.OnChange := EditSpotDirectionXChange;
    EditSpotDirectionX.Enabled := True;
    EditSpotDirectionY.OnChange := nil;
    EditSpotDirectionY.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.Y);
    EditSpotDirectionY.OnChange := EditSpotDirectionYChange;
    EditSpotDirectionY.Enabled := True;
    EditSpotDirectionZ.OnChange := nil;
    EditSpotDirectionZ.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.Z);
    EditSpotDirectionZ.OnChange := EditSpotDirectionZChange;
    EditSpotDirectionZ.Enabled := True;
    EditSpotDirectionW.OnChange := nil;
    EditSpotDirectionW.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.W);
    EditSpotDirectionW.OnChange := EditSpotDirectionWChange;
    EditSpotDirectionW.Enabled := True;
    EditConstAttenuation.OnChange := nil;
    EditConstAttenuation.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).ConstAttenuation);
    EditConstAttenuation.OnChange := EditConstAttenuationChange;
    EditConstAttenuation.Enabled := True;
    EditQuadraticAttenuation.OnChange := nil;
    EditQuadraticAttenuation.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).QuadraticAttenuation);
    EditQuadraticAttenuation.OnChange := EditQuadraticAttenuationChange;
    EditQuadraticAttenuation.Enabled := True;
    EditSpotCutOff.OnChange := nil;
    EditSpotCutOff.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotCutOff);
    EditSpotCutOff.OnChange := EditSpotCutOffChange;
    EditSpotCutOff.Enabled := True;
    EditSpotExponent.OnChange := nil;
    EditSpotExponent.Text := FloatToStrDot(LightSourceManager.Get(ListBoxLights.ItemIndex).SpotExponent);
    EditSpotExponent.OnChange := EditSpotExponentChange;
    EditSpotExponent.Enabled := True;
    CheckBoxShining.OnClick := nil;
    CheckBoxShining.Checked := LightSourceManager.Get(ListBoxLights.ItemIndex).Shining;
    CheckBoxShining.OnClick := CheckBoxShiningClick;
    CheckBoxShining.Enabled := True;
    CheckBoxMainLight.OnClick := nil;
    CheckBoxMainLight.Checked := LightSourceManager.MainIndex = ListBoxLights.ItemIndex;
    CheckBoxMainLight.OnClick := CheckBoxMainLightClick;
    CheckBoxMainLight.Enabled := True;
    CheckBoxShadowLight.OnClick := nil;
    CheckBoxShadowLight.Checked := LightSourceManager.ShadowIndex = ListBoxLights.ItemIndex;
    CheckBoxShadowLight.OnClick := CheckBoxShadowLightClick;
    CheckBoxShadowLight.Enabled := True;
    CheckBoxLensFlareLight.OnClick := nil;
    CheckBoxLensFlareLight.Checked := LightSourceManager.LensFlareIndex = ListBoxLights.ItemIndex;
    CheckBoxLensFlareLight.OnClick := CheckBoxLensFlareLightClick;
    CheckBoxLensFlareLight.Enabled := True;
    CheckBoxMoonLight.OnClick := nil;
    CheckBoxMoonLight.Checked := LightSourceManager.MoonIndex = ListBoxLights.ItemIndex;
    CheckBoxMoonLight.OnClick := CheckBoxMoonLightClick;
    CheckBoxMoonLight.Enabled := True;
    CheckBoxAttached.OnClick := nil;
    CheckBoxAttached.Checked := LightSourceManager.Attached;
    CheckBoxAttached.OnClick := CheckBoxAttachedClick;
    CheckBoxAttached.Enabled := True;
  end
  else
  begin
    EditRAmbient.OnChange := nil;
    UpDownRAmbient.Position := 0;
    EditRAmbient.Enabled := False;
    UpDownRAmbient.Enabled := False;
    EditGAmbient.OnChange := nil;
    UpDownGAmbient.Position := 0;
    EditGAmbient.Enabled := False;
    UpDownGAmbient.Enabled := False;
    EditBAmbient.OnChange := nil;
    UpDownBAmbient.Position := 0;
    EditBAmbient.Enabled := False;
    UpDownBAmbient.Enabled := False;
    EditAAmbient.OnChange := nil;
    UpDownAAmbient.Position := 0;
    EditAAmbient.Enabled := False;
    UpDownAAmbient.Enabled := False;
    EditRDiffuse.OnChange := nil;
    UpDownRDiffuse.Position := 0;
    EditRDiffuse.Enabled := False;
    UpDownRDiffuse.Enabled := False;
    EditGDiffuse.OnChange := nil;
    UpDownGDiffuse.Position := 0;
    EditGDiffuse.Enabled := False;
    UpDownGDiffuse.Enabled := False;
    EditBDiffuse.OnChange := nil;
    UpDownBDiffuse.Position := 0;
    EditBDiffuse.Enabled := False;
    UpDownBDiffuse.Enabled := False;
    EditADiffuse.OnChange := nil;
    UpDownADiffuse.Position := 0;
    EditADiffuse.Enabled := False;
    UpDownADiffuse.Enabled := False;
    EditRSpecular.OnChange := nil;
    UpDownRSpecular.Position := 0;
    EditRSpecular.Enabled := False;
    UpDownRSpecular.Enabled := False;
    EditGSpecular.OnChange := nil;
    UpDownGSpecular.Position := 0;
    EditGSpecular.Enabled := False;
    UpDownGSpecular.Enabled := False;
    EditBSpecular.OnChange := nil;
    UpDownBSpecular.Position := 0;
    EditBSpecular.Enabled := False;
    UpDownBSpecular.Enabled := False;
    EditASpecular.OnChange := nil;
    UpDownASpecular.Position := 0;
    EditASpecular.Enabled := False;
    UpDownASpecular.Enabled := False;
    EditPositionX.OnChange := nil;
    EditPositionX.Text := '';
    EditPositionX.Enabled := False;
    EditPositionY.OnChange := nil;
    EditPositionY.Text := '';
    EditPositionY.Enabled := False;
    EditPositionZ.OnChange := nil;
    EditPositionZ.Text := '';
    EditPositionZ.Enabled := False;
    EditPositionW.OnChange := nil;
    EditPositionW.Text := '';
    EditPositionW.Enabled := False;
    EditSpotDirectionX.OnChange := nil;
    EditSpotDirectionX.Text := '';
    EditSpotDirectionX.Enabled := False;
    EditSpotDirectionY.OnChange := nil;
    EditSpotDirectionY.Text := '';
    EditSpotDirectionY.Enabled := False;
    EditSpotDirectionZ.OnChange := nil;
    EditSpotDirectionZ.Text := '';
    EditSpotDirectionZ.Enabled := False;
    EditSpotDirectionW.OnChange := nil;
    EditSpotDirectionW.Text := '';
    EditSpotDirectionW.Enabled := False;
    EditConstAttenuation.OnChange := nil;
    EditConstAttenuation.Text := '';
    EditConstAttenuation.Enabled := False;
    EditQuadraticAttenuation.OnChange := nil;
    EditQuadraticAttenuation.Text := '';
    EditQuadraticAttenuation.Enabled := False;
    EditSpotCutOff.OnChange := nil;
    EditSpotCutOff.Text := '';
    EditSpotCutOff.Enabled := False;
    EditSpotExponent.OnChange := nil;
    EditSpotExponent.Text := '';
    EditSpotExponent.Enabled := False;
    CheckBoxShining.OnClick := nil;
    CheckBoxShining.Checked := False;
    CheckBoxShining.Enabled := False;
    ComboBoxLightStyle.OnChange := nil;
    ComboBoxLightStyle.ItemIndex := 0;
    ComboBoxLightStyle.Enabled := False;
    CheckBoxMainLight.OnClick := nil;
    CheckBoxMainLight.Checked := False;
    CheckBoxMainLight.Enabled := False;
    CheckBoxShadowLight.OnClick := nil;
    CheckBoxShadowLight.Checked := False;
    CheckBoxShadowLight.Enabled := False;
    CheckBoxLensFlareLight.OnClick := nil;
    CheckBoxLensFlareLight.Checked := False;
    CheckBoxLensFlareLight.Enabled := False;
    CheckBoxMoonLight.OnClick := nil;
    CheckBoxMoonLight.Checked := False;
    CheckBoxMoonLight.Enabled := False;
    CheckBoxAttached.OnClick := nil;
    CheckBoxAttached.Checked := False;
    CheckBoxAttached.Enabled := False;
  end;
end;

procedure TLightSourceManagerForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(LightSourceManager) then
  begin
    LightSourceManager.Defragmentation;
    ListBoxLights.Clear;
    for I := 0 to LightSourceManager.Count - 1 do ListBoxLights.Items.Add(IntToStr(I));
  end;
  UpdateItem;
end;

procedure TLightSourceManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and OpenDialog.Execute then
  begin
    LightSourceManager.LoadFromFile(OpenDialog.FileName);
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) then LightSourceManager.SaveToFile(LightSourceManager.FileName);
end;

procedure TLightSourceManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and SaveDialog.Execute then LightSourceManager.SaveToFile(SaveDialog.FileName);
end;

procedure TLightSourceManagerForm.ButtonAddClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) then
  begin
    LightSourceManager.Add;
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ButtonDeleteClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) then
  begin
    LightSourceManager.Delete(ListBoxLights.ItemIndex);
    UpdateData;
  end;
end;

procedure TLightSourceManagerForm.ListBoxLightsClick(Sender: TObject);
begin
  UpdateItem;
end;

procedure TLightSourceManagerForm.EditRAmbientChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Red := UpDownRAmbient.Position / 255;
end;

procedure TLightSourceManagerForm.EditGAmbientChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Green := UpDownAAmbient.Position / 255;
end;

procedure TLightSourceManagerForm.EditBAmbientChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Blue := UpDownBAmbient.Position / 255;
end;

procedure TLightSourceManagerForm.EditAAmbientChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Ambient.Alpha := UpDownAAmbient.Position / 255;
end;

procedure TLightSourceManagerForm.EditRDiffuseChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Red := UpDownRDiffuse.Position / 255;
end;

procedure TLightSourceManagerForm.EditGDiffuseChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Green := UpDownGDiffuse.Position / 255;
end;

procedure TLightSourceManagerForm.EditBDiffuseChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Blue := UpDownBDiffuse.Position / 255;
end;

procedure TLightSourceManagerForm.EditADiffuseChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Diffuse.Alpha := UpDownADiffuse.Position / 255;
end;

procedure TLightSourceManagerForm.EditRSpecularChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Red := UpDownRSpecular.Position / 255;
end;

procedure TLightSourceManagerForm.EditGSpecularChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Green := UpDownGSpecular.Position / 255;
end;

procedure TLightSourceManagerForm.EditBSpecularChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Blue := UpDownBSpecular.Position / 255;
end;

procedure TLightSourceManagerForm.EditASpecularChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Specular.Alpha := UpDownASpecular.Position / 255;
end;

procedure TLightSourceManagerForm.EditPositionXChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Position.X := OSWUtils.StrToFloatDef(EditPositionX.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionYChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Position.Y := OSWUtils.StrToFloatDef(EditPositionY.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionZChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Position.Z := OSWUtils.StrToFloatDef(EditPositionZ.Text, 0);
end;

procedure TLightSourceManagerForm.EditPositionWChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Position.W := OSWUtils.StrToFloatDef(EditPositionW.Text, 1);
end;

procedure TLightSourceManagerForm.EditSpotDirectionXChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.X := OSWUtils.StrToFloatDef(EditSpotDirectionX.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionYChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.Y := OSWUtils.StrToFloatDef(EditSpotDirectionY.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionZChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.Z := OSWUtils.StrToFloatDef(EditSpotDirectionZ.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotDirectionWChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.W := OSWUtils.StrToFloatDef(EditSpotDirectionW.Text, 0);
end;

procedure TLightSourceManagerForm.CheckBoxShiningClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).Shining := CheckBoxShining.Checked;
end;

procedure TLightSourceManagerForm.EditConstAttenuationChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).ConstAttenuation := OSWUtils.StrToFloatDef(EditConstAttenuation.Text, 0);
end;

procedure TLightSourceManagerForm.EditQuadraticAttenuationChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).QuadraticAttenuation := OSWUtils.StrToFloatDef(EditQuadraticAttenuation.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotCutOffChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotCutOff := OSWUtils.StrToFloatDef(EditSpotCutOff.Text, 0);
end;

procedure TLightSourceManagerForm.EditSpotExponentChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotExponent := OSWUtils.StrToFloatDef(EditSpotExponent.Text, 0);
end;

procedure TLightSourceManagerForm.ComboBoxLightStyleChange(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    case ComboBoxLightStyle.ItemIndex of
      0: LightSourceManager.Get(ListBoxLights.ItemIndex).LightStyle := lsSpot;
      1: LightSourceManager.Get(ListBoxLights.ItemIndex).LightStyle := lsOmni;
      2: LightSourceManager.Get(ListBoxLights.ItemIndex).LightStyle := lsParallel;
    end;
end;

procedure TLightSourceManagerForm.CheckBoxAttachedClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) then
  begin
    LightSourceManager.Attached := not LightSourceManager.Attached;
    CheckBoxAttached.Checked := LightSourceManager.Attached;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxMainLightClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.MainIndex := ListBoxLights.ItemIndex;
    CheckBoxMainLight.Checked := LightSourceManager.MainIndex = ListBoxLights.ItemIndex;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxShadowLightClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.ShadowIndex := ListBoxLights.ItemIndex;
    CheckBoxShadowLight.Checked := LightSourceManager.ShadowIndex = ListBoxLights.ItemIndex;
  end;
end;

procedure TLightSourceManagerForm.CheckBoxLensFlareLightClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    if LightSourceManager.LensFlareIndex = ListBoxLights.ItemIndex then
    begin
      LightSourceManager.LensFlareIndex := -1;
      CheckBoxLensFlareLight.Checked := False;
    end
    else
    begin
      LightSourceManager.LensFlareIndex := ListBoxLights.ItemIndex;
      CheckBoxLensFlareLight.Checked := True;
    end;
end;

procedure TLightSourceManagerForm.CheckBoxMoonLightClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
    if LightSourceManager.MoonIndex = ListBoxLights.ItemIndex then
    begin
      LightSourceManager.MoonIndex := -1;
      CheckBoxMoonLight.Checked := False;
    end
    else
    begin
      LightSourceManager.MoonIndex := ListBoxLights.ItemIndex;
      CheckBoxMoonLight.Checked := True;
    end;
end;

procedure TLightSourceManagerForm.ButtonPositionCameraClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and Assigned(gProject) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.Get(ListBoxLights.ItemIndex).SetAbsolutePosition(gProject.GetCamera.GetAbsolutePosition);
    UpdateItem;
  end;
end;

procedure TLightSourceManagerForm.ButtonPositionShadowClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and Assigned(gProject) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.Get(ListBoxLights.ItemIndex).SetAbsolutePosition(LightSourceManager.GetShadowLight.GetAbsolutePosition);
    UpdateItem;
  end;
end;

procedure TLightSourceManagerForm.ButtonPostionLensFlareClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and Assigned(gProject) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.Get(ListBoxLights.ItemIndex).SetAbsolutePosition(gProject.GetEnvironment.LensFlare.GetAbsolutePosition);
    UpdateItem;
  end;
end;

procedure TLightSourceManagerForm.ButtonPositionMoonClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and Assigned(gProject) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.Get(ListBoxLights.ItemIndex).SetAbsolutePosition(gProject.GetEnvironment.Moon.GetAbsolutePosition);
    UpdateItem;
  end;
end;

procedure TLightSourceManagerForm.ButtonSpotDirectionCameraClick(Sender: TObject);
begin
  if Assigned(LightSourceManager) and Assigned(gProject) and (ListBoxLights.ItemIndex >= 0) and
     (ListBoxLights.ItemIndex < LightSourceManager.Count) then
  begin
    LightSourceManager.Get(ListBoxLights.ItemIndex).SpotDirection.AsVector := gProject.GetCamera.GetAbsolutePosition;
    UpdateItem;
  end;
end;

initialization
finalization
  ReleaseLightSourceManagerForm;

end.
