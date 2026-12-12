unit frmLightShader;

interface

uses Classes, Controls, Forms, StdCtrls, XLightShader;

type
  TLightShaderForm = class(TForm) // @size $340
  published
    ButtonHFShader20: TButton; // @offset $2F8
    ButtonDefShader20: TButton; // @offset $2FC
    ButtonCustomShaderLib20: TButton; // @offset $300
    ButtonHFShader30: TButton; // @offset $304
    ButtonDefShader30: TButton; // @offset $308
    ButtonCustomShaderLib30: TButton; // @offset $30C
    ButtonSave: TButton; // @offset $310
    ComboBoxLightShaderType: TComboBox; // @offset $314
    ButtonGrassShader20: TButton; // @offset $318
    ButtonGrassShader30: TButton; // @offset $31C
    ButtonDecalShader20: TButton; // @offset $320
    ButtonDecalCubeMapShader20: TButton; // @offset $324
    ButtonDecalShader30: TButton; // @offset $328
    ButtonDecalCubeMapShader30: TButton; // @offset $32C
    ButtonCompile: TButton; // @offset $330
    ButtonNoneShader20: TButton; // @offset $334
    ButtonNoneShader30: TButton; // @offset $338
    procedure ComboBoxLightShaderTypeChange(Sender: TObject); // @addr $7373F8
    procedure ButtonHFShader20Click(Sender: TObject); // @addr $73744C
    procedure ButtonDefShader20Click(Sender: TObject); // @addr $737510
    procedure ButtonHFShader30Click(Sender: TObject); // @addr $7375D4
    procedure ButtonDefShader30Click(Sender: TObject); // @addr $737698
    procedure ButtonSaveClick(Sender: TObject); // @addr $73775C
    procedure ButtonCustomShaderLib20Click(Sender: TObject); // @addr $737778
    procedure ButtonCustomShaderLib30Click(Sender: TObject); // @addr $7377B8
    procedure ButtonGrassShader20Click(Sender: TObject); // @addr $7377F8
    procedure ButtonGrassShader30Click(Sender: TObject); // @addr $7378BC
    procedure ButtonDecalShader20Click(Sender: TObject); // @addr $737980
    procedure ButtonDecalCubeMapShader20Click(Sender: TObject); // @addr $737A44
    procedure ButtonDecalShader30Click(Sender: TObject); // @addr $737B08
    procedure ButtonDecalCubeMapShader30Click(Sender: TObject); // @addr $737BCC
    procedure ButtonCompileClick(Sender: TObject); // @addr $737E18
    procedure ButtonNoneShader20Click(Sender: TObject); // @addr $737C90
    procedure ButtonNoneShader30Click(Sender: TObject); // @addr $737D54
  private
    FLightShader: TXLightShader; // @offset $33C
    procedure SetLightShader(Value: TXLightShader); // @addr $737390
    procedure UpdateData; // @addr $7373A0
  public
    property LightShader: TXLightShader read FLightShader write SetLightShader;
  end;

function LightShaderForm: TLightShaderForm; // @addr $73736C
procedure ReleaseLightShaderForm; // @addr $737350

var
  VLightShaderForm: TLightShaderForm; // @addr $A3A714

implementation

uses frmCustomShader, frmCustomShaderLib;

{$R *.dfm}

procedure ReleaseLightShaderForm;
begin
  if VLightShaderForm <> nil then
  begin
    VLightShaderForm.Free;
    VLightShaderForm := nil;
  end;
end;

function LightShaderForm: TLightShaderForm;
begin
  if VLightShaderForm = nil then VLightShaderForm := TLightShaderForm.Create(nil);
  Result := VLightShaderForm;
end;

procedure TLightShaderForm.SetLightShader(Value: TXLightShader);
begin
  FLightShader := Value;
  if Assigned(Value) then UpdateData;
end;

procedure TLightShaderForm.UpdateData;
begin
  if Assigned(LightShader) then
    case LightShader.ShaderLevel of
      stNone: ComboBoxLightShaderType.ItemIndex := 0;
      stSM20: ComboBoxLightShaderType.ItemIndex := 1;
      stSM30: ComboBoxLightShaderType.ItemIndex := 2;
    end;
end;

procedure TLightShaderForm.ComboBoxLightShaderTypeChange(Sender: TObject);
begin
  if Assigned(LightShader) then
    case ComboBoxLightShaderType.ItemIndex of
      0: LightShader.ShaderLevel := stNone;
      1: LightShader.ShaderLevel := stSM20;
      2: LightShader.ShaderLevel := stSM30;
    end;
end;

procedure TLightShaderForm.ButtonHFShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.HFCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonHFShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDefShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DefCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDefShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonHFShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.HFCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonHFShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDefShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DefCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDefShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(LightShader) then LightShader.SaveToFile(LightShader.FileName);
end;

procedure TLightShaderForm.ButtonCustomShaderLib20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderLibForm.ShaderLibrary := LightShader.CustomShaderLib20;
    CustomShaderLibForm.LightShader := LightShader;
    CustomShaderLibForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonCustomShaderLib30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderLibForm.ShaderLibrary := LightShader.CustomShaderLib30;
    CustomShaderLibForm.LightShader := LightShader;
    CustomShaderLibForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonGrassShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.GrassCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonGrassShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonGrassShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.GrassCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonGrassShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DecalCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DecalCubeMapCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalCubeMapShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DecalCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonDecalCubeMapShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.DecalCubeMapCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonDecalCubeMapShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonNoneShader20Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.NoneCustomShader20;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonNoneShader20.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonNoneShader30Click(Sender: TObject);
begin
  if Assigned(LightShader) then
  begin
    CustomShaderForm.CustomShader := LightShader.NoneCustomShader30;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader - ' + ButtonNoneShader30.Caption;
    CustomShaderForm.ShowModal;
  end;
end;

procedure TLightShaderForm.ButtonCompileClick(Sender: TObject);
begin
  if Assigned(LightShader) then LightShader.RecompileRequest;
end;

initialization
finalization
  ReleaseLightShaderForm;

end.
