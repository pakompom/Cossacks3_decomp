unit frmMoon;

interface

uses Classes, ComCtrls, Controls, Dialogs, Forms, StdCtrls, OSWLensFlare, XEnvironment;

type
  TMoonForm = class(TForm) // @size $3AC
  published
    ButtonOpen: TButton; // @offset $2F8
    ButtonSave: TButton; // @offset $2FC
    ButtonSaveAs: TButton; // @offset $300
    OpenDialog1: TOpenDialog; // @offset $304
    SaveDialog1: TSaveDialog; // @offset $308
    LabelSize: TLabel; // @offset $30C
    LabelSeed: TLabel; // @offset $310
    EditSize: TEdit; // @offset $314
    UpDownSize: TUpDown; // @offset $318
    EditSeed: TEdit; // @offset $31C
    UpDownSeed: TUpDown; // @offset $320
    UpDownNumSecs: TUpDown; // @offset $324
    EditNumSecs: TEdit; // @offset $328
    LabelNumSecs: TLabel; // @offset $32C
    CheckBoxAutoZTest: TCheckBox; // @offset $330
    CheckBoxVisible: TCheckBox; // @offset $334
    CheckBox1: TCheckBox; // @offset $338
    CheckBoxActive: TCheckBox; // @offset $33C
    GroupBoxMoonTime: TGroupBox; // @offset $340
    LabelSunriseHour: TLabel; // @offset $344
    LabelDawnHour: TLabel; // @offset $348
    EditSunriseHour: TEdit; // @offset $34C
    UpDownSunriseHour: TUpDown; // @offset $350
    UpDownDawnHour: TUpDown; // @offset $354
    EditDawnHour: TEdit; // @offset $358
    LabelImgGlow: TLabel; // @offset $35C
    LabelImgRays: TLabel; // @offset $360
    LabelImgRing: TLabel; // @offset $364
    LabelImgSecondaries: TLabel; // @offset $368
    ButtonImgRing: TButton; // @offset $36C
    ButtonImgSecondaries: TButton; // @offset $370
    ButtonImgGlow: TButton; // @offset $374
    ButtonImgRays: TButton; // @offset $378
    PageControl1: TPageControl; // @offset $37C
    TabSheetImgGlow: TTabSheet; // @offset $380
    TabSheetImgRays: TTabSheet; // @offset $384
    TabSheetImgRing: TTabSheet; // @offset $388
    TabSheetImgSecondaries: TTabSheet; // @offset $38C
    EditZOffset: TEdit; // @offset $390
    LabelZOffset: TLabel; // @offset $394
    EditAngle: TEdit; // @offset $398
    LabelAngle: TLabel; // @offset $39C
    UpDownAngle: TUpDown; // @offset $3A0
    procedure ButtonOpenClick(Sender: TObject); // @addr $6E1BC4
    procedure ButtonSaveClick(Sender: TObject); // @addr $6E1C38
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6E1C54
    procedure CheckBoxAutoZTestClick(Sender: TObject); // @addr $6E1CC0
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6E1CE8
    procedure EditSizeChange(Sender: TObject); // @addr $6E1D10
    procedure EditSeedChange(Sender: TObject); // @addr $6E1D38
    procedure EditNumSecsChange(Sender: TObject); // @addr $6E1D60
    procedure EditSunriseHourChange(Sender: TObject); // @addr $6E1D88
    procedure EditDawnHourChange(Sender: TObject); // @addr $6E1DB0
    procedure ButtonImgGlowClick(Sender: TObject); // @addr $6E1DD8
    procedure ButtonImgRaysClick(Sender: TObject); // @addr $6E1DF4
    procedure ButtonImgRingClick(Sender: TObject); // @addr $6E1E10
    procedure ButtonImgSecondariesClick(Sender: TObject); // @addr $6E1E2C
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean); // @addr $6E1E48
    procedure EditAngleChange(Sender: TObject); // @addr $6E1E4C
    procedure EditZOffsetChange(Sender: TObject); // @addr $6E1E7C
  private
    FMoon: TOSWTextureLensFlare; // @offset $3A4
    FEnvironment: TXEnvironment; // @offset $3A8
    procedure SetMoon(Value: TOSWTextureLensFlare); // @addr $6E1A74
    procedure SetEnvironment(Value: TXEnvironment); // @addr $6E1A84
    procedure UpdateData; // @addr $6E1A94
  public
    property Moon: TOSWTextureLensFlare read FMoon write SetMoon;
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

function MoonForm: TMoonForm; // @addr $6E1A50
procedure ReleaseMoonForm; // @addr $6E1A34

var
  VMoonForm: TMoonForm; // @addr $A3A048

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseMoonForm;
begin
  if VMoonForm <> nil then
  begin
    VMoonForm.Free;
    VMoonForm := nil;
  end;
end;

function MoonForm: TMoonForm;
begin
  if VMoonForm = nil then VMoonForm := TMoonForm.Create(nil);
  Result := VMoonForm;
end;

procedure TMoonForm.SetMoon(Value: TOSWTextureLensFlare);
begin
  if Assigned(Value) then
  begin
    FMoon := Value;
    UpdateData;
  end;
end;

procedure TMoonForm.SetEnvironment(Value: TXEnvironment);
begin
  if Assigned(Value) then
  begin
    FEnvironment := Value;
    UpdateData;
  end;
end;

procedure TMoonForm.UpdateData;
begin
  if Assigned(Moon) then
  begin
    UpDownSize.Position := Moon.Size;
    UpDownSeed.Position := Moon.Seed;
    UpDownNumSecs.Position := Moon.NumSecs;
    CheckBoxVisible.Checked := Moon.Visible;
    CheckBoxAutoZTest.Checked := Moon.AutoZTest;
  end;
  if Assigned(Environment) then
  begin
    UpDownSunriseHour.Position := Environment.MoonSunriseHour;
    UpDownDawnHour.Position := Environment.MoonDawnHour;
    EditZOffset.Text := FloatToStr(Environment.MoonZOffset);
    UpDownAngle.Position := Round(Environment.MoonAngle);
  end;
end;

procedure TMoonForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(Environment) and OpenDialog1.Execute then
  begin
    Environment.MoonLoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TMoonForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Environment) then Environment.MoonSaveToFile(Environment.LensFlareFileName);
end;

procedure TMoonForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(Environment) and SaveDialog1.Execute then Environment.MoonSaveToFile(SaveDialog1.FileName);
end;

procedure TMoonForm.CheckBoxAutoZTestClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.AutoZTest := CheckBoxAutoZTest.Checked;
end;

procedure TMoonForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.Visible := CheckBoxVisible.Checked;
end;

procedure TMoonForm.EditSizeChange(Sender: TObject);
begin
  if Assigned(Moon) then Moon.Size := UpDownSize.Position;
end;

procedure TMoonForm.EditSeedChange(Sender: TObject);
begin
  if Assigned(Moon) then Moon.Seed := UpDownSeed.Position;
end;

procedure TMoonForm.EditNumSecsChange(Sender: TObject);
begin
  if Assigned(Moon) then Moon.NumSecs := UpDownNumSecs.Position;
end;

procedure TMoonForm.EditSunriseHourChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.MoonSunriseHour := UpDownSunriseHour.Position;
end;

procedure TMoonForm.EditDawnHourChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.MoonDawnHour := UpDownDawnHour.Position;
end;

procedure TMoonForm.ButtonImgGlowClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.ImgGlow.Image.Edit;
end;

procedure TMoonForm.ButtonImgRaysClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.ImgRays.Image.Edit;
end;

procedure TMoonForm.ButtonImgRingClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.ImgRing.Image.Edit;
end;

procedure TMoonForm.ButtonImgSecondariesClick(Sender: TObject);
begin
  if Assigned(Moon) then Moon.ImgSecondaries.Image.Edit;
end;

procedure TMoonForm.PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
begin

end;

procedure TMoonForm.EditAngleChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.MoonAngle := UpDownAngle.Position;
end;

procedure TMoonForm.EditZOffsetChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LensFlareZOffset := StrToFloatDef(EditZOffset.Text, 0);
end;

initialization
finalization
  ReleaseMoonForm;

end.
