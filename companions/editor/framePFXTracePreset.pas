unit framePFXTracePreset;

interface

uses Classes, Forms, Controls, StdCtrls, FRColorEditor, XTracerFX;

type
  TFramePFXTraceParticlePreset = class(TFrame) // @size $260
  published
    LabelMatTileLength: TLabel; // @offset $220
    LabelWaveLength: TLabel; // @offset $224
    LabelTraceSize: TLabel; // @offset $228
    LabelAmplitude: TLabel; // @offset $22C
    EditMatTileLength: TEdit; // @offset $230
    EditWaveLength: TEdit; // @offset $234
    EditTraceSize: TEdit; // @offset $238
    EditAmplitude: TEdit; // @offset $23C
    ColorEditorColor: TRColorEditor; // @offset $240
    LabelLifeTime: TLabel; // @offset $244
    EditLifeTime: TEdit; // @offset $248
    LabelRotation: TLabel; // @offset $24C
    EditRotation: TEdit; // @offset $250
    LabelScaleRotation: TLabel; // @offset $254
    EditScaleRotation: TEdit; // @offset $258
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $661864
    procedure EditChange(Sender: TObject); // @addr $661AA0
  private
    FPreset: TXTracerFXLifePreset; // @offset $25C
  public
    procedure SetPreset(Value: TXTracerFXLifePreset); // @addr $661878
    procedure Apply; // @addr $661990
  end;

implementation

uses Graphics, SysUtils, frmTools;

{$R *.dfm}

procedure TFramePFXTraceParticlePreset.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TFramePFXTraceParticlePreset.SetPreset(Value: TXTracerFXLifePreset);
begin
  FPreset := Value;
  if FPreset <> nil then
  begin
    ColorEditorColor.SetColor(FPreset.Color);
    TXFrmTools.SetFloatValue(EditTraceSize, FPreset.TraceSize, '%0.4f');
    TXFrmTools.SetFloatValue(EditWaveLength, FPreset.WaveLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditAmplitude, FPreset.Amplitude, '%0.4f');
    TXFrmTools.SetFloatValue(EditMatTileLength, FPreset.MatTileLength, '%0.4f');
    TXFrmTools.SetFloatValue(EditLifeTime, FPreset.LifeTime, '%0.4f');
    TXFrmTools.SetFloatValue(EditScaleRotation, FPreset.ScaleRotation, '%0.4f');
    TXFrmTools.SetFloatValue(EditRotation, FPreset.Rotation, '%0.4f');
    TXFrmTools.SetColorByTag(Self, clWindow, -1);
  end;
end;

procedure TFramePFXTraceParticlePreset.Apply;
begin
  if FPreset <> nil then
  begin
    FPreset.Color := ColorEditorColor.GetColor;
    FPreset.TraceSize := TXFrmTools.GetFloatValue(EditTraceSize, FPreset.TraceSize);
    FPreset.WaveLength := TXFrmTools.GetFloatValue(EditWaveLength, FPreset.WaveLength);
    FPreset.Amplitude := TXFrmTools.GetFloatValue(EditAmplitude, FPreset.Amplitude);
    FPreset.MatTileLength := TXFrmTools.GetFloatValue(EditMatTileLength, FPreset.MatTileLength);
    FPreset.LifeTime := TXFrmTools.GetFloatValue(EditLifeTime, FPreset.LifeTime);
    FPreset.ScaleRotation := TXFrmTools.GetFloatValue(EditScaleRotation, FPreset.ScaleRotation);
    FPreset.Rotation := TXFrmTools.GetFloatValue(EditRotation, FPreset.Rotation);
    SetPreset(FPreset);
  end;
end;

procedure TFramePFXTraceParticlePreset.EditChange(Sender: TObject);
begin
  if Sender is TEdit then TEdit(Sender).Color := clGray
  else if Sender is TComboBox then TComboBox(Sender).Color := clGray;
end;

end.
