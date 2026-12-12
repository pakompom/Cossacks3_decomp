unit frmEnvironment;

interface

uses Classes, Controls, Dialogs, Forms, StdCtrls, XEnvironment;

type
  TEnvironmentForm = class(TForm) // @size $33C
  published
    ButtonDateTimeManager: TButton; // @offset $2F8
    ButtonColorTableInterface: TButton; // @offset $2FC
    ButtonSkyDome: TButton; // @offset $300
    ButtonAir: TButton; // @offset $304
    ButtonCloudsBlock: TButton; // @offset $308
    ButtonLightSourceManager: TButton; // @offset $30C
    CheckBoxVisible: TCheckBox; // @offset $310
    CheckBoxActive: TCheckBox; // @offset $314
    ButtonLensFlare: TButton; // @offset $318
    SaveDialog1: TSaveDialog; // @offset $31C
    ButtonSaveAs: TButton; // @offset $320
    ButtonSave: TButton; // @offset $324
    ButtonOpen: TButton; // @offset $328
    OpenDialog1: TOpenDialog; // @offset $32C
    ButtonMoon: TButton; // @offset $330
    ButtonParticleCubeManager: TButton; // @offset $334
    procedure ButtonDateTimeManagerClick(Sender: TObject); // @addr $6F6CF4
    procedure ButtonColorTableInterfaceClick(Sender: TObject); // @addr $6F6D24
    procedure ButtonSkyDomeClick(Sender: TObject); // @addr $6F6D4C
    procedure ButtonAirClick(Sender: TObject); // @addr $6F6D7C
    procedure ButtonCloudsBlockClick(Sender: TObject); // @addr $6F6DAC
    procedure ButtonLightSourceManagerClick(Sender: TObject); // @addr $6F6DDC
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6F6E60
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6F6E88
    procedure ButtonLensFlareClick(Sender: TObject); // @addr $6F6E0C
    procedure ButtonSaveClick(Sender: TObject); // @addr $6F6EB0
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6F6ECC
    procedure ButtonOpenClick(Sender: TObject); // @addr $6F6F38
    procedure ButtonMoonClick(Sender: TObject); // @addr $6F6FAC
    procedure ButtonParticleCubeManagerClick(Sender: TObject); // @addr $6F6FEC
  private
    FEnvironment: TXEnvironment; // @offset $338
    procedure SetEnvironment(Value: TXEnvironment); // @addr $6F6CA8
    procedure UpdateData; // @addr $6F6CB4
  public
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

function EnvironmentForm: TEnvironmentForm; // @addr $6F6C68
procedure ReleaseEnvironmentForm; // @addr $6F6C8C

var
  VEnvironmentForm: TEnvironmentForm; // @addr $A3A0B8

implementation

uses frmDateTimeManager, frmColorTableInterface, frmSkyDome, frmAir,
  frmCloudsBlock, frmLightSourceManager, frmLensFlare, frmMoon, frmParticleCubeManager;

{$R *.dfm}

function EnvironmentForm: TEnvironmentForm;
begin
  if VEnvironmentForm = nil then VEnvironmentForm := TEnvironmentForm.Create(nil);
  Result := VEnvironmentForm;
end;

procedure ReleaseEnvironmentForm;
begin
  if VEnvironmentForm <> nil then
  begin
    VEnvironmentForm.Free;
    VEnvironmentForm := nil;
  end;
end;

procedure TEnvironmentForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
  UpdateData;
end;

procedure TEnvironmentForm.UpdateData;
begin
  if Assigned(Environment) then
  begin
    CheckBoxVisible.Checked := Environment.Visible;
    CheckBoxActive.Checked := Environment.Active;
  end;
end;

procedure TEnvironmentForm.ButtonDateTimeManagerClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    DateTimeManagerForm.DateTimeManager := Environment.DateTimeManager;
    DateTimeManagerForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonColorTableInterfaceClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    ColorTableInterfaceForm.Environment := Environment;
    ColorTableInterfaceForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonSkyDomeClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    SkyDomeForm.SkyDome := Environment.SkyDome;
    SkyDomeForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonAirClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    AirForm.Air := Environment.Air;
    AirForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonCloudsBlockClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    CloudsBlockForm.CloudsBlock := Environment.CloudsBlock;
    CloudsBlockForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonLightSourceManagerClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    LightSourceManagerForm.LightSourceManager := Environment.LightSourceManager;
    LightSourceManagerForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonLensFlareClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    LensFlareForm.LensFlare := Environment.LensFlare;
    LensFlareForm.TexturedLensFlare := Environment.TexturedLensFlare;
    LensFlareForm.Environment := Environment;
    LensFlareForm.Show;
  end;
end;

procedure TEnvironmentForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(Environment) then Environment.Visible := CheckBoxVisible.Checked;
end;

procedure TEnvironmentForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(Environment) then Environment.Active := CheckBoxActive.Checked;
end;

procedure TEnvironmentForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Environment) then Environment.SaveToFile(Environment.FileName);
end;

procedure TEnvironmentForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(Environment) and SaveDialog1.Execute then Environment.SaveToFile(SaveDialog1.FileName);
end;

procedure TEnvironmentForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(Environment) and OpenDialog1.Execute then
  begin
    Environment.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TEnvironmentForm.ButtonMoonClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    MoonForm.Moon := Environment.Moon;
    MoonForm.Environment := Environment;
    MoonForm.Show;
  end;
end;

procedure TEnvironmentForm.ButtonParticleCubeManagerClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    ParticleCubeManagerForm.ParticleCubeManager := Environment.ParticleCubeManager;
    ParticleCubeManagerForm.Show;
  end;
end;

initialization
finalization
  ReleaseEnvironmentForm;

end.
