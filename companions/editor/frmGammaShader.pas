unit frmGammaShader;

interface

uses Classes, Controls, Forms, StdCtrls, XPHDR;

type
  TGammaShaderForm = class(TForm) // @size $318
  published
    CheckBoxGammaEnabled: TCheckBox; // @offset $2F8
    LabelGammaFade: TLabel; // @offset $2FC
    EditGammaFade: TEdit; // @offset $300
    LabelGammaTexture: TLabel; // @offset $304
    EditGammaTexture: TEdit; // @offset $308
    procedure CheckBoxGammaEnabledClick(Sender: TObject); // @addr $72B948
    procedure EditGammaFadeChange(Sender: TObject); // @addr $72B994
    procedure EditGammaTextureChange(Sender: TObject); // @addr $72BA28
  private
    FPHDRCollection: TXPHDRCollection; // @offset $30C
    FSelectedHDR: TXPHDRItem; // @offset $310
    FCurrentHDR: TXPHDRItem; // @offset $314
    procedure SetSelectedHDR(Value: TXPHDRItem); // @addr $72B8A4
    procedure UpdateData; // @addr $72B8B0
  public
    property PHDRCollection: TXPHDRCollection read FPHDRCollection write FPHDRCollection;
    property SelectedHDR: TXPHDRItem read FSelectedHDR write SetSelectedHDR;
    property CurrentHDR: TXPHDRItem read FCurrentHDR write FCurrentHDR;
  end;

function GammaShaderForm: TGammaShaderForm; // @addr $72B880
procedure ReleaseGammaShaderForm; // @addr $72B864

var
  VGammaShaderForm: TGammaShaderForm; // @addr $A3A6C4

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseGammaShaderForm;
begin
  if VGammaShaderForm <> nil then
  begin
    VGammaShaderForm.Free;
    VGammaShaderForm := nil;
  end;
end;

function GammaShaderForm: TGammaShaderForm;
begin
  if VGammaShaderForm = nil then VGammaShaderForm := TGammaShaderForm.Create(nil);
  Result := VGammaShaderForm;
end;

procedure TGammaShaderForm.SetSelectedHDR(Value: TXPHDRItem);
begin
  FSelectedHDR := Value;
  UpdateData;
end;

procedure TGammaShaderForm.UpdateData;
begin
  if Assigned(SelectedHDR) then
  begin
    EditGammaFade.Text := FloatToStr(SelectedHDR.GammaFade);
    EditGammaTexture.Text := SelectedHDR.GammaTexName;
    CheckBoxGammaEnabled.Checked := SelectedHDR.GammaEnabled;
  end;
end;

procedure TGammaShaderForm.CheckBoxGammaEnabledClick(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.GammaEnabled := CheckBoxGammaEnabled.Checked;
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TGammaShaderForm.EditGammaFadeChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.GammaFade := StrToFloatDef(EditGammaFade.Text, 1);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

procedure TGammaShaderForm.EditGammaTextureChange(Sender: TObject);
begin
  if Assigned(SelectedHDR) then
  begin
    SelectedHDR.SetGammaTexName(EditGammaTexture.Text);
    if (CurrentHDR = SelectedHDR) and Assigned(PHDRCollection) then PHDRCollection.ResetShaders;
  end;
end;

initialization
finalization
  ReleaseGammaShaderForm;

end.
