unit frmLensFlare;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, OSWLensFlare, XEnvironment;

type
  TLensFlareForm = class(TForm) // @size $5E4
  published
    LabelSize: TLabel; // @offset $2F8
    LabelSeed: TLabel; // @offset $2FC
    Squeeze: TLabel; // @offset $300
    LabelNumStreaks: TLabel; // @offset $304
    LabelStreakWidth: TLabel; // @offset $308
    LabelNumSecs: TLabel; // @offset $30C
    LabelResolution: TLabel; // @offset $310
    EditSize: TEdit; // @offset $314
    UpDownSize: TUpDown; // @offset $318
    EditSeed: TEdit; // @offset $31C
    UpDownSeed: TUpDown; // @offset $320
    EditSqueeze: TEdit; // @offset $324
    EditNumStreaks: TEdit; // @offset $328
    UpDownNumStreaks: TUpDown; // @offset $32C
    EditStreakWidth: TEdit; // @offset $330
    EditNumSecs: TEdit; // @offset $334
    UpDownNumSecs: TUpDown; // @offset $338
    EditResolution: TEdit; // @offset $33C
    UpDownResolution: TUpDown; // @offset $340
    GroupBoxFlareElement: TGroupBox; // @offset $344
    CheckBoxfeGlow: TCheckBox; // @offset $348
    CheckBoxfeRing: TCheckBox; // @offset $34C
    CheckBoxfeStreaks: TCheckBox; // @offset $350
    CheckBoxfeRays: TCheckBox; // @offset $354
    CheckBoxfeSecondaries: TCheckBox; // @offset $358
    GroupBoxLensFlareTime: TGroupBox; // @offset $35C
    LabelSunriseHour: TLabel; // @offset $360
    LabelDawnHour: TLabel; // @offset $364
    EditSunriseHour: TEdit; // @offset $368
    UpDownSunriseHour: TUpDown; // @offset $36C
    UpDownDawnHour: TUpDown; // @offset $370
    EditDawnHour: TEdit; // @offset $374
    ButtonOpen: TButton; // @offset $378
    OpenDialog1: TOpenDialog; // @offset $37C
    ButtonSave: TButton; // @offset $380
    ButtonSaveAs: TButton; // @offset $384
    SaveDialog1: TSaveDialog; // @offset $388
    CheckBoxVisible: TCheckBox; // @offset $38C
    CheckBoxDynamic: TCheckBox; // @offset $390
    LabelGlowGradient: TLabel; // @offset $394
    LabelRingGradient: TLabel; // @offset $398
    LabelRaysGradient: TLabel; // @offset $39C
    LabelSecondariesGradient: TLabel; // @offset $3A0
    EditGlowGradientStart: TEdit; // @offset $3A4
    EditRingGradientStart: TEdit; // @offset $3A8
    ButtonGlowGradientStart: TButton; // @offset $3AC
    ButtonRingGradientStart: TButton; // @offset $3B0
    EditGlowGradientEnd: TEdit; // @offset $3B4
    EditRingGradientEnd: TEdit; // @offset $3B8
    ButtonGlowGradientEnd: TButton; // @offset $3BC
    ButtonRingGradientEnd: TButton; // @offset $3C0
    EditRaysGradientStart: TEdit; // @offset $3C4
    EditSecondariesGradientStart: TEdit; // @offset $3C8
    ButtonRaysGradientStart: TButton; // @offset $3CC
    ButtonSecondariesGradientStart: TButton; // @offset $3D0
    EditRaysGradientEnd: TEdit; // @offset $3D4
    EditSecondariesGradientEnd: TEdit; // @offset $3D8
    ButtonRaysGradientEnd: TButton; // @offset $3DC
    ButtonSecondariesGradientEnd: TButton; // @offset $3E0
    LabelStreaksGradient: TLabel; // @offset $3E4
    EditStreaksGradientStart: TEdit; // @offset $3E8
    ButtonStreaksGradientStart: TButton; // @offset $3EC
    EditStreaksGradientEnd: TEdit; // @offset $3F0
    ButtonStreaksGradientEnd: TButton; // @offset $3F4
    EditZOffset: TEdit; // @offset $3F8
    LabelZOffset: TLabel; // @offset $3FC
    EditAngle: TEdit; // @offset $400
    LabelAngle: TLabel; // @offset $404
    UpDownAngle: TUpDown; // @offset $408
    CheckBoxTextured: TCheckBox; // @offset $40C
    LabelImgGlow: TLabel; // @offset $410
    LabelImgRays: TLabel; // @offset $414
    LabelImgRing: TLabel; // @offset $418
    LabelImgSecondaries: TLabel; // @offset $41C
    ButtonImgRing: TButton; // @offset $420
    ButtonImgSecondaries: TButton; // @offset $424
    ButtonImgGlow: TButton; // @offset $428
    ButtonImgRays: TButton; // @offset $42C
    LabelSizeTex: TLabel; // @offset $430
    LabelSeedTex: TLabel; // @offset $434
    LabelNumSecTex: TLabel; // @offset $438
    EditSizeTex: TEdit; // @offset $43C
    UpDownSizeTex: TUpDown; // @offset $440
    EditSeedTex: TEdit; // @offset $444
    UpDownSeedTex: TUpDown; // @offset $448
    UpDownNumSecTex: TUpDown; // @offset $44C
    EditNumSecTex: TEdit; // @offset $450
    CheckBoxAutoZTest: TCheckBox; // @offset $454
    CheckBoxVisibleTexture: TCheckBox; // @offset $458
    Panel1: TPanel; // @offset $45C
    LabelImgSec0: TLabel; // @offset $460
    ButtonImgSec0: TButton; // @offset $464
    LabelImgGlowSec: TLabel; // @offset $468
    ButtonImgGlowSec: TButton; // @offset $46C
    LabelImgSec1: TLabel; // @offset $470
    ButtonImgSec1: TButton; // @offset $474
    LabelImgSec2: TLabel; // @offset $478
    ButtonImgSec2: TButton; // @offset $47C
    LabelImgSec3: TLabel; // @offset $480
    ButtonImgSec3: TButton; // @offset $484
    LabelImgSec4: TLabel; // @offset $488
    ButtonImgSec4: TButton; // @offset $48C
    LabelImgSec5: TLabel; // @offset $490
    ButtonImgSec5: TButton; // @offset $494
    LabelGlowScaleX: TLabel; // @offset $498
    EditGlowScaleX: TEdit; // @offset $49C
    LabelGlowScaleY: TLabel; // @offset $4A0
    EditGlowScaleY: TEdit; // @offset $4A4
    LabelGlowSecScaleX: TLabel; // @offset $4A8
    EditGlowSecScaleX: TEdit; // @offset $4AC
    LabelGlowSecScaleY: TLabel; // @offset $4B0
    EditGlowSecScaleY: TEdit; // @offset $4B4
    LabelRaysScaleX: TLabel; // @offset $4B8
    EditRaysScaleX: TEdit; // @offset $4BC
    LabelRaysScaleY: TLabel; // @offset $4C0
    EditRaysScaleY: TEdit; // @offset $4C4
    LabelRingScaleX: TLabel; // @offset $4C8
    EditRingScaleX: TEdit; // @offset $4CC
    LabelRingScaleY: TLabel; // @offset $4D0
    EditRingScaleY: TEdit; // @offset $4D4
    LabelRingMulX: TLabel; // @offset $4D8
    EditRingMulX: TEdit; // @offset $4DC
    LabelRingMulY: TLabel; // @offset $4E0
    EditRingMulY: TEdit; // @offset $4E4
    LabelSecondariesScaleX: TLabel; // @offset $4E8
    EditSecondariesScaleX: TEdit; // @offset $4EC
    LabelSecondariesScaleY: TLabel; // @offset $4F0
    EditSecondariesScaleY: TEdit; // @offset $4F4
    LabelSec0ScaleX: TLabel; // @offset $4F8
    EditSec0ScaleX: TEdit; // @offset $4FC
    LabelSec0ScaleY: TLabel; // @offset $500
    EditSec0ScaleY: TEdit; // @offset $504
    LabelSec0MulX: TLabel; // @offset $508
    EditSec0MulX: TEdit; // @offset $50C
    LabelSec0MulY: TLabel; // @offset $510
    EditSec0MulY: TEdit; // @offset $514
    LabelSec1ScaleX: TLabel; // @offset $518
    EditSec1ScaleX: TEdit; // @offset $51C
    LabelSec1ScaleY: TLabel; // @offset $520
    EditSec1ScaleY: TEdit; // @offset $524
    LabelSec1MulX: TLabel; // @offset $528
    EditSec1MulX: TEdit; // @offset $52C
    LabelSec1MulY: TLabel; // @offset $530
    EditSec1MulY: TEdit; // @offset $534
    LabelSec2ScaleX: TLabel; // @offset $538
    EditSec2ScaleX: TEdit; // @offset $53C
    LabelSec2ScaleY: TLabel; // @offset $540
    EditSec2ScaleY: TEdit; // @offset $544
    LabelSec2MulX: TLabel; // @offset $548
    EditSec2MulX: TEdit; // @offset $54C
    LabelSec2MulY: TLabel; // @offset $550
    EditSec2MulY: TEdit; // @offset $554
    LabelSec3ScaleX: TLabel; // @offset $558
    EditSec3ScaleX: TEdit; // @offset $55C
    LabelSec3ScaleY: TLabel; // @offset $560
    EditSec3ScaleY: TEdit; // @offset $564
    LabelSec3MulX: TLabel; // @offset $568
    EditSec3MulX: TEdit; // @offset $56C
    LabelSec3MulY: TLabel; // @offset $570
    EditSec3MulY: TEdit; // @offset $574
    LabelSec4ScaleX: TLabel; // @offset $578
    EditSec4ScaleX: TEdit; // @offset $57C
    LabelSec4ScaleY: TLabel; // @offset $580
    EditSec4ScaleY: TEdit; // @offset $584
    LabelSec4MulX: TLabel; // @offset $588
    EditSec4MulX: TEdit; // @offset $58C
    LabelSec4MulY: TLabel; // @offset $590
    EditSec4MulY: TEdit; // @offset $594
    LabelSec5ScaleX: TLabel; // @offset $598
    EditSec5ScaleX: TEdit; // @offset $59C
    LabelSec5ScaleY: TLabel; // @offset $5A0
    EditSec5ScaleY: TEdit; // @offset $5A4
    LabelSec5MulX: TLabel; // @offset $5A8
    EditSec5MulX: TEdit; // @offset $5AC
    LabelSec5MulY: TLabel; // @offset $5B0
    EditSec5MulY: TEdit; // @offset $5B4
    LabelInterpolationTime: TLabel; // @offset $5B8
    EditInterpolationTime: TEdit; // @offset $5BC
    LabelLensFlareFileName: TLabel; // @offset $5C0
    LabelOffsetX: TLabel; // @offset $5C4
    LabelOffsetY: TLabel; // @offset $5C8
    EditOffsetX: TEdit; // @offset $5CC
    EditOffsetY: TEdit; // @offset $5D0
    CheckBoxAutoZTestNoTex: TCheckBox; // @offset $5D4
    procedure EditSizeChange(Sender: TObject); // @addr $6F1C60
    procedure EditSeedChange(Sender: TObject); // @addr $6F1C88
    procedure EditSqueezeChange(Sender: TObject); // @addr $6F1CB0
    procedure EditNumSecsChange(Sender: TObject); // @addr $6F1D24
    procedure EditNumStreaksChange(Sender: TObject); // @addr $6F1D4C
    procedure EditResolutionChange(Sender: TObject); // @addr $6F1D74
    procedure EditStreakWidthChange(Sender: TObject); // @addr $6F1D9C
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6F1E10
    procedure CheckBoxDynamicClick(Sender: TObject); // @addr $6F1E38
    procedure CheckBoxfeGlowClick(Sender: TObject); // @addr $6F1E60
    procedure CheckBoxfeRingClick(Sender: TObject); // @addr $6F1EBC
    procedure CheckBoxfeStreaksClick(Sender: TObject); // @addr $6F1F18
    procedure CheckBoxfeRaysClick(Sender: TObject); // @addr $6F1F74
    procedure CheckBoxfeSecondariesClick(Sender: TObject); // @addr $6F1FD0
    procedure EditSunriseHourChange(Sender: TObject); // @addr $6F202C
    procedure EditDawnHourChange(Sender: TObject); // @addr $6F2054
    procedure ButtonOpenClick(Sender: TObject); // @addr $6F207C
    procedure ButtonSaveClick(Sender: TObject); // @addr $6F2104
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6F2120
    procedure ButtonGlowGradientStartClick(Sender: TObject); // @addr $6F218C
    procedure ButtonGlowGradientEndClick(Sender: TObject); // @addr $6F2250
    procedure ButtonRingGradientStartClick(Sender: TObject); // @addr $6F2314
    procedure ButtonRingGradientEndClick(Sender: TObject); // @addr $6F23D8
    procedure ButtonStreaksGradientStartClick(Sender: TObject); // @addr $6F249C
    procedure ButtonStreaksGradientEndClick(Sender: TObject); // @addr $6F2560
    procedure ButtonRaysGradientStartClick(Sender: TObject); // @addr $6F2624
    procedure ButtonRaysGradientEndClick(Sender: TObject); // @addr $6F26E8
    procedure ButtonSecondariesGradientStartClick(Sender: TObject); // @addr $6F27AC
    procedure ButtonSecondariesGradientEndClick(Sender: TObject); // @addr $6F2870
    procedure EditZOffsetChange(Sender: TObject); // @addr $6F2934
    procedure EditAngleChange(Sender: TObject); // @addr $6F29A0
    procedure CheckBoxTexturedClick(Sender: TObject); // @addr $6F29D0
    procedure ButtonImgGlowClick(Sender: TObject); // @addr $6F2A00
    procedure ButtonImgRaysClick(Sender: TObject); // @addr $6F2A30
    procedure ButtonImgRingClick(Sender: TObject); // @addr $6F2A60
    procedure ButtonImgSecondariesClick(Sender: TObject); // @addr $6F2A90
    procedure CheckBoxAutoZTestClick(Sender: TObject); // @addr $6F2AC0
    procedure CheckBoxVisibleTextureClick(Sender: TObject); // @addr $6F2AE8
    procedure EditSizeTexChange(Sender: TObject); // @addr $6F2B10
    procedure EditSeedTexChange(Sender: TObject); // @addr $6F2B38
    procedure EditNumSecTexChange(Sender: TObject); // @addr $6F2B60
    procedure ButtonImgGlowSecClick(Sender: TObject); // @addr $6F2B88
    procedure ButtonImgSec0Click(Sender: TObject); // @addr $6F2BB8
    procedure ButtonImgSec1Click(Sender: TObject); // @addr $6F2BE8
    procedure ButtonImgSec2Click(Sender: TObject); // @addr $6F2C18
    procedure ButtonImgSec3Click(Sender: TObject); // @addr $6F2C48
    procedure ButtonImgSec4Click(Sender: TObject); // @addr $6F2C78
    procedure ButtonImgSec5Click(Sender: TObject); // @addr $6F2CA8
    procedure EditGlowScaleXChange(Sender: TObject); // @addr $6F2CD8
    procedure EditGlowScaleYChange(Sender: TObject); // @addr $6F2D48
    procedure EditGlowSecScaleXChange(Sender: TObject); // @addr $6F2DB8
    procedure EditGlowSecScaleYChange(Sender: TObject); // @addr $6F2E28
    procedure EditRaysScaleXChange(Sender: TObject); // @addr $6F2E98
    procedure EditRaysScaleYChange(Sender: TObject); // @addr $6F2F08
    procedure EditRingScaleXChange(Sender: TObject); // @addr $6F2F78
    procedure EditRingScaleYChange(Sender: TObject); // @addr $6F2FE8
    procedure EditRingMulXChange(Sender: TObject); // @addr $6F3058
    procedure EditRingMulYChange(Sender: TObject); // @addr $6F30CC
    procedure EditSecondariesScaleXChange(Sender: TObject); // @addr $6F3140
    procedure EditSecondariesScaleYChange(Sender: TObject); // @addr $6F31B0
    procedure EditSec0ScaleXChange(Sender: TObject); // @addr $6F3220
    procedure EditSec0ScaleYChange(Sender: TObject); // @addr $6F3290
    procedure EditSec0MulXChange(Sender: TObject); // @addr $6F3300
    procedure EditSec0MulYChange(Sender: TObject); // @addr $6F3374
    procedure EditSec1ScaleXChange(Sender: TObject); // @addr $6F33E8
    procedure EditSec1ScaleYChange(Sender: TObject); // @addr $6F3458
    procedure EditSec1MulXChange(Sender: TObject); // @addr $6F34C8
    procedure EditSec1MulYChange(Sender: TObject); // @addr $6F353C
    procedure EditSec2ScaleXChange(Sender: TObject); // @addr $6F35B0
    procedure EditSec2ScaleYChange(Sender: TObject); // @addr $6F3620
    procedure EditSec2MulXChange(Sender: TObject); // @addr $6F3690
    procedure EditSec2MulYChange(Sender: TObject); // @addr $6F3700
    procedure EditSec3ScaleXChange(Sender: TObject); // @addr $6F3770
    procedure EditSec3ScaleYChange(Sender: TObject); // @addr $6F37E0
    procedure EditSec3MulXChange(Sender: TObject); // @addr $6F3850
    procedure EditSec3MulYChange(Sender: TObject); // @addr $6F38C4
    procedure EditSec4ScaleXChange(Sender: TObject); // @addr $6F3938
    procedure EditSec4ScaleYChange(Sender: TObject); // @addr $6F39A8
    procedure EditSec4MulXChange(Sender: TObject); // @addr $6F3A18
    procedure EditSec4MulYChange(Sender: TObject); // @addr $6F3A8C
    procedure EditSec5ScaleXChange(Sender: TObject); // @addr $6F3B00
    procedure EditSec5ScaleYChange(Sender: TObject); // @addr $6F3B70
    procedure EditSec5MulXChange(Sender: TObject); // @addr $6F3BE0
    procedure EditSec5MulYChange(Sender: TObject); // @addr $6F3C54
    procedure EditInterpolationTimeChange(Sender: TObject); // @addr $6F3CC8
    procedure EditOffsetXChange(Sender: TObject); // @addr $6F3D38
    procedure EditOffsetYChange(Sender: TObject); // @addr $6F3DA4
    procedure CheckBoxAutoZTestNoTexClick(Sender: TObject); // @addr $6F3E10
  private
    FLensFlare: TOSWLensFlare; // @offset $5D8
    FTexturedLensFlare: TOSWTextureLensFlare; // @offset $5DC
    FEnvironment: TXEnvironment; // @offset $5E0
    procedure SetLensFlare(Value: TOSWLensFlare); // @addr $6F105C
    procedure SetTexturedLensFlare(Value: TOSWTextureLensFlare); // @addr $6F1068
    procedure SetEnvironment(Value: TXEnvironment); // @addr $6F1070
    procedure UpdateData; // @addr $6F107C
  public
    property LensFlare: TOSWLensFlare read FLensFlare write SetLensFlare;
    property TexturedLensFlare: TOSWTextureLensFlare read FTexturedLensFlare write SetTexturedLensFlare;
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
  end;

function LensFlareForm: TLensFlareForm; // @addr $6F1038
procedure ReleaseLensFlareForm; // @addr $6F101C

var
  VLensFlareForm: TLensFlareForm; // @addr $A3A098

implementation

uses SysUtils, OSWGeometry, XMisc, frmColorEditor;

{$R *.dfm}

procedure ReleaseLensFlareForm;
begin
  if VLensFlareForm <> nil then
  begin
    VLensFlareForm.Free;
    VLensFlareForm := nil;
  end;
end;

function LensFlareForm: TLensFlareForm;
begin
  if VLensFlareForm = nil then VLensFlareForm := TLensFlareForm.Create(nil);
  Result := VLensFlareForm;
end;

procedure TLensFlareForm.SetLensFlare(Value: TOSWLensFlare);
begin
  FLensFlare := Value;
  UpdateData;
end;

procedure TLensFlareForm.SetTexturedLensFlare(Value: TOSWTextureLensFlare);
begin
  FTexturedLensFlare := Value;
end;

procedure TLensFlareForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
  UpdateData;
end;

procedure TLensFlareForm.UpdateData;
begin
  if Assigned(LensFlare) then
  begin
    UpDownSize.Position := LensFlare.Size;
    UpDownSeed.Position := LensFlare.Seed;
    UpDownNumSecs.Position := LensFlare.NumSecs;
    UpDownNumStreaks.Position := LensFlare.NumStreaks;
    UpDownResolution.Position := LensFlare.Resolution;
    EditSqueeze.Text := FloatToStr(LensFlare.Squeeze);
    EditStreakWidth.Text := FloatToStr(LensFlare.StreakWidth);
    CheckBoxVisible.Checked := LensFlare.Visible;
    CheckBoxDynamic.Checked := LensFlare.Dynamic;
    CheckBoxAutoZTestNoTex.Checked := LensFlare.AutoZTest;
    EditGlowGradientStart.Text := LensFlare.GlowGradient.FromColor.AsString;
    EditGlowGradientEnd.Text := LensFlare.GlowGradient.ToColor.AsString;
    EditRingGradientStart.Text := LensFlare.RingGradient.FromColor.AsString;
    EditRingGradientEnd.Text := LensFlare.RingGradient.ToColor.AsString;
    EditStreaksGradientStart.Text := LensFlare.StreaksGradient.FromColor.AsString;
    EditStreaksGradientEnd.Text := LensFlare.StreaksGradient.ToColor.AsString;
    EditRaysGradientStart.Text := LensFlare.RaysGradient.FromColor.AsString;
    EditRaysGradientEnd.Text := LensFlare.RaysGradient.ToColor.AsString;
    EditSecondariesGradientStart.Text := LensFlare.SecondariesGradient.FromColor.AsString;
    EditSecondariesGradientEnd.Text := LensFlare.SecondariesGradient.ToColor.AsString;
    if feGlow in LensFlare.Elements then CheckBoxfeGlow.Checked := True
      else CheckBoxfeGlow.Checked := False;
    if feRing in LensFlare.Elements then CheckBoxfeRing.Checked := True
      else CheckBoxfeRing.Checked := False;
    if feStreaks in LensFlare.Elements then CheckBoxfeStreaks.Checked := True
      else CheckBoxfeStreaks.Checked := False;
    if feRays in LensFlare.Elements then CheckBoxfeRays.Checked := True
      else CheckBoxfeRays.Checked := False;
    if feSecondaries in LensFlare.Elements then CheckBoxfeSecondaries.Checked := True
      else CheckBoxfeSecondaries.Checked := False;
    CheckBoxVisible.Checked := LensFlare.Visible;
    CheckBoxDynamic.Checked := LensFlare.Dynamic;
  end;
  if Assigned(TexturedLensFlare) then
  begin
    UpDownSizeTex.Position := TexturedLensFlare.Size;
    UpDownSeedTex.Position := TexturedLensFlare.Seed;
    UpDownNumSecs.Position := TexturedLensFlare.NumSecs;
    CheckBoxVisibleTexture.Checked := TexturedLensFlare.Visible;
    CheckBoxAutoZTest.Checked := TexturedLensFlare.AutoZTest;
    EditGlowScaleX.Text := FloatToStr(TexturedLensFlare.GlowScaleX);
    EditGlowScaleY.Text := FloatToStr(TexturedLensFlare.GlowScaleY);
    EditGlowSecScaleX.Text := FloatToStr(TexturedLensFlare.GlowSecScaleX);
    EditGlowSecScaleY.Text := FloatToStr(TexturedLensFlare.GlowSecScaleY);
    EditRaysScaleX.Text := FloatToStr(TexturedLensFlare.RaysScaleX);
    EditRaysScaleY.Text := FloatToStr(TexturedLensFlare.RaysScaleY);
    EditRingScaleX.Text := FloatToStr(TexturedLensFlare.RingScaleX);
    EditRingScaleY.Text := FloatToStr(TexturedLensFlare.RingScaleY);
    EditRingMulX.Text := FloatToStr(TexturedLensFlare.RingMulX);
    EditRingMulY.Text := FloatToStr(TexturedLensFlare.RingMulY);
    EditSecondariesScaleX.Text := FloatToStr(TexturedLensFlare.SecondariesScaleX);
    EditSecondariesScaleY.Text := FloatToStr(TexturedLensFlare.SecondariesScaleY);
    EditSec0ScaleX.Text := FloatToStr(TexturedLensFlare.Sec0ScaleX);
    EditSec0ScaleY.Text := FloatToStr(TexturedLensFlare.Sec0ScaleY);
    EditSec0MulX.Text := FloatToStr(TexturedLensFlare.Sec0MulX);
    EditSec0MulY.Text := FloatToStr(TexturedLensFlare.Sec0MulY);
    EditSec1ScaleX.Text := FloatToStr(TexturedLensFlare.Sec1ScaleX);
    EditSec1ScaleY.Text := FloatToStr(TexturedLensFlare.Sec1ScaleY);
    EditSec1MulX.Text := FloatToStr(TexturedLensFlare.Sec1MulX);
    EditSec1MulY.Text := FloatToStr(TexturedLensFlare.Sec1MulY);
    EditSec2ScaleX.Text := FloatToStr(TexturedLensFlare.Sec2ScaleX);
    EditSec2ScaleY.Text := FloatToStr(TexturedLensFlare.Sec2ScaleY);
    EditSec2MulX.Text := FloatToStr(TexturedLensFlare.Sec2MulX);
    EditSec2MulY.Text := FloatToStr(TexturedLensFlare.Sec2MulY);
    EditSec3ScaleX.Text := FloatToStr(TexturedLensFlare.Sec3ScaleX);
    EditSec3ScaleY.Text := FloatToStr(TexturedLensFlare.Sec3ScaleY);
    EditSec3MulX.Text := FloatToStr(TexturedLensFlare.Sec3MulX);
    EditSec3MulY.Text := FloatToStr(TexturedLensFlare.Sec3MulY);
    EditSec4ScaleX.Text := FloatToStr(TexturedLensFlare.Sec4ScaleX);
    EditSec4ScaleY.Text := FloatToStr(TexturedLensFlare.Sec4ScaleY);
    EditSec4MulX.Text := FloatToStr(TexturedLensFlare.Sec4MulX);
    EditSec4MulY.Text := FloatToStr(TexturedLensFlare.Sec4MulY);
    EditSec5ScaleX.Text := FloatToStr(TexturedLensFlare.Sec5ScaleX);
    EditSec5ScaleY.Text := FloatToStr(TexturedLensFlare.Sec5ScaleY);
    EditSec5MulX.Text := FloatToStr(TexturedLensFlare.Sec5MulX);
    EditSec5MulY.Text := FloatToStr(TexturedLensFlare.Sec5MulY);
    EditOffsetX.Text := FloatToStr(TexturedLensFlare.OffsetX);
    EditOffsetY.Text := FloatToStr(TexturedLensFlare.OffsetY);
    EditInterpolationTime.Text := IntToStr(TexturedLensFlare.InterpTime);
  end;
  if Assigned(Environment) then
  begin
    UpDownSunriseHour.Position := Environment.LensFlareSunriseHour;
    UpDownDawnHour.Position := Environment.LensFlareDawnHour;
    EditZOffset.Text := FloatToStr(Environment.LensFlareZOffset);
    UpDownAngle.Position := OSWGeometry.Round(Environment.LensFlareAngle);
    CheckBoxTextured.Checked := Environment.LensFlareTextured;
    LabelLensFlareFileName.Caption := Environment.LensFlareFileName;
  end;
end;

procedure TLensFlareForm.EditSizeChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Size := UpDownSize.Position;
end;

procedure TLensFlareForm.EditSeedChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Seed := UpDownSeed.Position;
end;

procedure TLensFlareForm.EditSqueezeChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Squeeze := StrToFloatDef(EditSqueeze.Text, 1);
end;

procedure TLensFlareForm.EditNumSecsChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.NumSecs := UpDownNumSecs.Position;
end;

procedure TLensFlareForm.EditNumStreaksChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.NumStreaks := UpDownNumStreaks.Position;
end;

procedure TLensFlareForm.EditResolutionChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Resolution := UpDownResolution.Position;
end;

procedure TLensFlareForm.EditStreakWidthChange(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.StreakWidth := StrToFloatDef(EditStreakWidth.Text, 10);
end;

procedure TLensFlareForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Visible := CheckBoxVisible.Checked;
end;

procedure TLensFlareForm.CheckBoxDynamicClick(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.Dynamic := CheckBoxDynamic.Checked;
end;

procedure TLensFlareForm.CheckBoxfeGlowClick(Sender: TObject);
begin
  if Assigned(LensFlare) then
    if CheckBoxfeGlow.Checked then
      LensFlare.Elements := LensFlare.Elements + [feGlow]
    else
      LensFlare.Elements := LensFlare.Elements - [feGlow];
end;

procedure TLensFlareForm.CheckBoxfeRingClick(Sender: TObject);
begin
  if Assigned(LensFlare) then
    if CheckBoxfeRing.Checked then
      LensFlare.Elements := LensFlare.Elements + [feRing]
    else
      LensFlare.Elements := LensFlare.Elements - [feRing];
end;

procedure TLensFlareForm.CheckBoxfeStreaksClick(Sender: TObject);
begin
  if Assigned(LensFlare) then
    if CheckBoxfeStreaks.Checked then
      LensFlare.Elements := LensFlare.Elements + [feStreaks]
    else
      LensFlare.Elements := LensFlare.Elements - [feStreaks];
end;

procedure TLensFlareForm.CheckBoxfeRaysClick(Sender: TObject);
begin
  if Assigned(LensFlare) then
    if CheckBoxfeRays.Checked then
      LensFlare.Elements := LensFlare.Elements + [feRays]
    else
      LensFlare.Elements := LensFlare.Elements - [feRays];
end;

procedure TLensFlareForm.CheckBoxfeSecondariesClick(Sender: TObject);
begin
  if Assigned(LensFlare) then
    if CheckBoxfeSecondaries.Checked then
      LensFlare.Elements := LensFlare.Elements + [feSecondaries]
    else
      LensFlare.Elements := LensFlare.Elements - [feSecondaries];
end;

procedure TLensFlareForm.EditSunriseHourChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LensFlareSunriseHour := UpDownSunriseHour.Position;
end;

procedure TLensFlareForm.EditDawnHourChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LensFlareDawnHour := UpDownDawnHour.Position;
end;

procedure TLensFlareForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(Environment) and OpenDialog1.Execute then
  begin
    Environment.LFLoadFromFile(ApplicationRelFilePath(OpenDialog1.FileName));
    UpdateData;
  end;
end;

procedure TLensFlareForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LFSaveToFile(Environment.LensFlareFileName);
end;

procedure TLensFlareForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(Environment) and SaveDialog1.Execute then Environment.LFSaveToFile(SaveDialog1.FileName);
end;

procedure TLensFlareForm.ButtonGlowGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.GlowGradient.FromColor.Red;
    Color[1] := LensFlare.GlowGradient.FromColor.Green;
    Color[2] := LensFlare.GlowGradient.FromColor.Blue;
    Color[3] := LensFlare.GlowGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.GlowGradient.FromColor.Red := Color[0];
      LensFlare.GlowGradient.FromColor.Green := Color[1];
      LensFlare.GlowGradient.FromColor.Blue := Color[2];
      LensFlare.GlowGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonGlowGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.GlowGradient.ToColor.Red;
    Color[1] := LensFlare.GlowGradient.ToColor.Green;
    Color[2] := LensFlare.GlowGradient.ToColor.Blue;
    Color[3] := LensFlare.GlowGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.GlowGradient.ToColor.Red := Color[0];
      LensFlare.GlowGradient.ToColor.Green := Color[1];
      LensFlare.GlowGradient.ToColor.Blue := Color[2];
      LensFlare.GlowGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRingGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.RingGradient.FromColor.Red;
    Color[1] := LensFlare.RingGradient.FromColor.Green;
    Color[2] := LensFlare.RingGradient.FromColor.Blue;
    Color[3] := LensFlare.RingGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RingGradient.FromColor.Red := Color[0];
      LensFlare.RingGradient.FromColor.Green := Color[1];
      LensFlare.RingGradient.FromColor.Blue := Color[2];
      LensFlare.RingGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRingGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.RingGradient.ToColor.Red;
    Color[1] := LensFlare.RingGradient.ToColor.Green;
    Color[2] := LensFlare.RingGradient.ToColor.Blue;
    Color[3] := LensFlare.RingGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RingGradient.ToColor.Red := Color[0];
      LensFlare.RingGradient.ToColor.Green := Color[1];
      LensFlare.RingGradient.ToColor.Blue := Color[2];
      LensFlare.RingGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonStreaksGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.StreaksGradient.FromColor.Red;
    Color[1] := LensFlare.StreaksGradient.FromColor.Green;
    Color[2] := LensFlare.StreaksGradient.FromColor.Blue;
    Color[3] := LensFlare.StreaksGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.StreaksGradient.FromColor.Red := Color[0];
      LensFlare.StreaksGradient.FromColor.Green := Color[1];
      LensFlare.StreaksGradient.FromColor.Blue := Color[2];
      LensFlare.StreaksGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonStreaksGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.StreaksGradient.ToColor.Red;
    Color[1] := LensFlare.StreaksGradient.ToColor.Green;
    Color[2] := LensFlare.StreaksGradient.ToColor.Blue;
    Color[3] := LensFlare.StreaksGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.StreaksGradient.ToColor.Red := Color[0];
      LensFlare.StreaksGradient.ToColor.Green := Color[1];
      LensFlare.StreaksGradient.ToColor.Blue := Color[2];
      LensFlare.StreaksGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRaysGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.RaysGradient.FromColor.Red;
    Color[1] := LensFlare.RaysGradient.FromColor.Green;
    Color[2] := LensFlare.RaysGradient.FromColor.Blue;
    Color[3] := LensFlare.RaysGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RaysGradient.FromColor.Red := Color[0];
      LensFlare.RaysGradient.FromColor.Green := Color[1];
      LensFlare.RaysGradient.FromColor.Blue := Color[2];
      LensFlare.RaysGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonRaysGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.RaysGradient.ToColor.Red;
    Color[1] := LensFlare.RaysGradient.ToColor.Green;
    Color[2] := LensFlare.RaysGradient.ToColor.Blue;
    Color[3] := LensFlare.RaysGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.RaysGradient.ToColor.Red := Color[0];
      LensFlare.RaysGradient.ToColor.Green := Color[1];
      LensFlare.RaysGradient.ToColor.Blue := Color[2];
      LensFlare.RaysGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonSecondariesGradientStartClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.SecondariesGradient.FromColor.Red;
    Color[1] := LensFlare.SecondariesGradient.FromColor.Green;
    Color[2] := LensFlare.SecondariesGradient.FromColor.Blue;
    Color[3] := LensFlare.SecondariesGradient.FromColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.SecondariesGradient.FromColor.Red := Color[0];
      LensFlare.SecondariesGradient.FromColor.Green := Color[1];
      LensFlare.SecondariesGradient.FromColor.Blue := Color[2];
      LensFlare.SecondariesGradient.FromColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.ButtonSecondariesGradientEndClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(LensFlare) then
  begin
    Color[0] := LensFlare.SecondariesGradient.ToColor.Red;
    Color[1] := LensFlare.SecondariesGradient.ToColor.Green;
    Color[2] := LensFlare.SecondariesGradient.ToColor.Blue;
    Color[3] := LensFlare.SecondariesGradient.ToColor.Alpha;
    if ColorEditorForm.Execute(Color) then
    begin
      LensFlare.SecondariesGradient.ToColor.Red := Color[0];
      LensFlare.SecondariesGradient.ToColor.Green := Color[1];
      LensFlare.SecondariesGradient.ToColor.Blue := Color[2];
      LensFlare.SecondariesGradient.ToColor.Alpha := Color[3];
      UpdateData;
    end;
  end;
end;

procedure TLensFlareForm.EditZOffsetChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LensFlareZOffset := StrToFloatDef(EditZOffset.Text, 0);
end;

procedure TLensFlareForm.EditAngleChange(Sender: TObject);
begin
  if Assigned(Environment) then Environment.LensFlareAngle := UpDownAngle.Position;
end;

procedure TLensFlareForm.CheckBoxTexturedClick(Sender: TObject);
begin
  if Assigned(Environment) then
  begin
    Environment.LensFlareTextured := CheckBoxTextured.Checked;
    UpdateData;
  end;
end;

procedure TLensFlareForm.ButtonImgGlowClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgGlow.Image.Edit;
    TexturedLensFlare.ImgGlow.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgRaysClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgRays.Image.Edit;
    TexturedLensFlare.ImgRays.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgRingClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgRing.Image.Edit;
    TexturedLensFlare.ImgRing.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSecondariesClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSecondaries.Image.Edit;
    TexturedLensFlare.ImgSecondaries.Disabled := False;
  end;
end;

procedure TLensFlareForm.CheckBoxAutoZTestClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.AutoZTest := CheckBoxAutoZTest.Checked;
end;

procedure TLensFlareForm.CheckBoxVisibleTextureClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Visible := CheckBoxVisibleTexture.Checked;
end;

procedure TLensFlareForm.EditSizeTexChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Size := UpDownSizeTex.Position;
end;

procedure TLensFlareForm.EditSeedTexChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Seed := UpDownSeedTex.Position;
end;

procedure TLensFlareForm.EditNumSecTexChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.NumSecs := UpDownNumSecs.Position;
end;

procedure TLensFlareForm.ButtonImgGlowSecClick(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgGlowSec.Image.Edit;
    TexturedLensFlare.ImgGlowSec.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec0Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec0.Image.Edit;
    TexturedLensFlare.ImgSec0.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec1Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec1.Image.Edit;
    TexturedLensFlare.ImgSec1.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec2Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec2.Image.Edit;
    TexturedLensFlare.ImgSec2.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec3Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec3.Image.Edit;
    TexturedLensFlare.ImgSec3.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec4Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec4.Image.Edit;
    TexturedLensFlare.ImgSec4.Disabled := False;
  end;
end;

procedure TLensFlareForm.ButtonImgSec5Click(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
  begin
    TexturedLensFlare.ImgSec5.Image.Edit;
    TexturedLensFlare.ImgSec5.Disabled := False;
  end;
end;

procedure TLensFlareForm.EditGlowScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.GlowScaleX := StrToFloatDef(EditGlowScaleX.Text, 1);
end;

procedure TLensFlareForm.EditGlowScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.GlowScaleY := StrToFloatDef(EditGlowScaleY.Text, 1);
end;

procedure TLensFlareForm.EditGlowSecScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.GlowSecScaleX := StrToFloatDef(EditGlowSecScaleX.Text, 1);
end;

procedure TLensFlareForm.EditGlowSecScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.GlowSecScaleY := StrToFloatDef(EditGlowSecScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRaysScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RaysScaleX := StrToFloatDef(EditRaysScaleX.Text, 1);
end;

procedure TLensFlareForm.EditRaysScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RaysScaleY := StrToFloatDef(EditRaysScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRingScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RingScaleX := StrToFloatDef(EditRingScaleX.Text, 1);
end;

procedure TLensFlareForm.EditRingScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RingScaleY := StrToFloatDef(EditRingScaleY.Text, 1);
end;

procedure TLensFlareForm.EditRingMulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RingMulX := StrToFloatDef(EditRingMulX.Text, 1.1);
end;

procedure TLensFlareForm.EditRingMulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.RingMulY := StrToFloatDef(EditRingMulY.Text, 1.1);
end;

procedure TLensFlareForm.EditSecondariesScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.SecondariesScaleX := StrToFloatDef(EditSecondariesScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSecondariesScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.SecondariesScaleY := StrToFloatDef(EditSecondariesScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec0ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec0ScaleX := StrToFloatDef(EditSec0ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec0ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec0ScaleY := StrToFloatDef(EditSec0ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec0MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec0MulX := StrToFloatDef(EditSec0MulX.Text, 1.15);
end;

procedure TLensFlareForm.EditSec0MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec0MulY := StrToFloatDef(EditSec0MulY.Text, 1.15);
end;

procedure TLensFlareForm.EditSec1ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec1ScaleX := StrToFloatDef(EditSec1ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec1ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec1ScaleY := StrToFloatDef(EditSec1ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec1MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec1MulX := StrToFloatDef(EditSec1MulX.Text, 1.2);
end;

procedure TLensFlareForm.EditSec1MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec1MulY := StrToFloatDef(EditSec1MulY.Text, 1.2);
end;

procedure TLensFlareForm.EditSec2ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec2ScaleX := StrToFloatDef(EditSec2ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec2ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec2ScaleY := StrToFloatDef(EditSec2ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec2MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec2MulX := StrToFloatDef(EditSec2MulX.Text, 1.25);
end;

procedure TLensFlareForm.EditSec2MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec2MulY := StrToFloatDef(EditSec2MulY.Text, 1.25);
end;

procedure TLensFlareForm.EditSec3ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec3ScaleX := StrToFloatDef(EditSec3ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec3ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec3ScaleY := StrToFloatDef(EditSec3ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec3MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec3MulX := StrToFloatDef(EditSec3MulX.Text, 1.3);
end;

procedure TLensFlareForm.EditSec3MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec3MulY := StrToFloatDef(EditSec3MulY.Text, 1.3);
end;

procedure TLensFlareForm.EditSec4ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec4ScaleX := StrToFloatDef(EditSec4ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec4ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec4ScaleY := StrToFloatDef(EditSec4ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec4MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec4MulX := StrToFloatDef(EditSec4MulX.Text, 1.35);
end;

procedure TLensFlareForm.EditSec4MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec4MulY := StrToFloatDef(EditSec4MulY.Text, 1.35);
end;

procedure TLensFlareForm.EditSec5ScaleXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec5ScaleX := StrToFloatDef(EditSec5ScaleX.Text, 1);
end;

procedure TLensFlareForm.EditSec5ScaleYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec5ScaleY := StrToFloatDef(EditSec5ScaleY.Text, 1);
end;

procedure TLensFlareForm.EditSec5MulXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec5MulX := StrToFloatDef(EditSec5MulX.Text, 1.4);
end;

procedure TLensFlareForm.EditSec5MulYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.Sec5MulY := StrToFloatDef(EditSec5MulY.Text, 1.4);
end;

procedure TLensFlareForm.EditInterpolationTimeChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then
    TexturedLensFlare.InterpTime := StrToIntDef(EditInterpolationTime.Text, TexturedLensFlare.InterpTime);
end;

procedure TLensFlareForm.EditOffsetXChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.OffsetX := StrToFloatDef(EditOffsetX.Text, 0);
end;

procedure TLensFlareForm.EditOffsetYChange(Sender: TObject);
begin
  if Assigned(TexturedLensFlare) then TexturedLensFlare.OffsetY := StrToFloatDef(EditOffsetY.Text, 0);
end;

procedure TLensFlareForm.CheckBoxAutoZTestNoTexClick(Sender: TObject);
begin
  if Assigned(LensFlare) then LensFlare.AutoZTest := CheckBoxAutoZTestNoTex.Checked;
end;

initialization
finalization
  ReleaseLensFlareForm;

end.
