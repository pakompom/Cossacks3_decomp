unit frmAir;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XAir;

type
  TAirForm = class(TForm) // @size $388
  published
    TimerActive: TTimer; // @offset $2F8
    CheckBoxActive: TCheckBox; // @offset $2FC
    GroupBoxWeather: TGroupBox; // @offset $300
    LabelWeather: TLabel; // @offset $304
    LabelWeatherTarget: TLabel; // @offset $308
    LabelWeatherIntervalTarget: TLabel; // @offset $30C
    UpDownWeather: TUpDown; // @offset $310
    EditWeather: TEdit; // @offset $314
    CheckBoxWeatherRandom: TCheckBox; // @offset $318
    EditWeatherTarget: TEdit; // @offset $31C
    UpDownWeatherTarget: TUpDown; // @offset $320
    EditWeatherIntervalTarget: TEdit; // @offset $324
    UpDownWeatherIntervalTarget: TUpDown; // @offset $328
    GroupBoxWind: TGroupBox; // @offset $32C
    Label1: TLabel; // @offset $330
    EditWindVector: TEdit; // @offset $334
    ButtonWindVector: TButton; // @offset $338
    LabelWindVectorTarget: TLabel; // @offset $33C
    EditWindVectorTarget: TEdit; // @offset $340
    ButtonWindVectorTarget: TButton; // @offset $344
    UpDownWindIntervalTarget: TUpDown; // @offset $348
    EditWindIntervalTarget: TEdit; // @offset $34C
    LabelWindIntervalTarget: TLabel; // @offset $350
    CheckBoxWindRandom: TCheckBox; // @offset $354
    OpenDialog1: TOpenDialog; // @offset $358
    ButtonOpen: TButton; // @offset $35C
    ButtonSave: TButton; // @offset $360
    ButtonSaveAs: TButton; // @offset $364
    SaveDialog1: TSaveDialog; // @offset $368
    LabelRandomStart: TLabel; // @offset $36C
    EditRandomStart: TEdit; // @offset $370
    UpDownRandomStart: TUpDown; // @offset $374
    UpDownRandomEnd: TUpDown; // @offset $378
    EditRandomEnd: TEdit; // @offset $37C
    LabelRandomEnd: TLabel; // @offset $380
    procedure TimerActiveTimer(Sender: TObject); // @addr $6E4630
    procedure EditWeatherChange(Sender: TObject); // @addr $6E4638
    procedure CheckBoxWeatherRandomClick(Sender: TObject); // @addr $6E46B0
    procedure EditWeatherTargetChange(Sender: TObject); // @addr $6E4660
    procedure EditWeatherIntervalTargetChange(Sender: TObject); // @addr $6E4688
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6E46D8
    procedure ButtonWindVectorClick(Sender: TObject); // @addr $6E4700
    procedure ButtonWindVectorTargetClick(Sender: TObject); // @addr $6E4758
    procedure EditWindIntervalTargetChange(Sender: TObject); // @addr $6E47B0
    procedure CheckBoxWindRandomClick(Sender: TObject); // @addr $6E47D8
    procedure ButtonOpenClick(Sender: TObject); // @addr $6E4800
    procedure ButtonSaveClick(Sender: TObject); // @addr $6E4874
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6E488C
    procedure EditRandomStartChange(Sender: TObject); // @addr $6E48F8
    procedure EditRandomEndChange(Sender: TObject); // @addr $6E4920
  private
    FAir: TXAir; // @offset $384
    procedure SetAir(Value: TXAir); // @addr $6E43E0
    procedure UpdateData; // @addr $6E43EC
  public
    property Air: TXAir read FAir write SetAir;
  end;

function AirForm: TAirForm; // @addr $6E43BC
procedure ReleaseAirForm; // @addr $6E43A0

var
  VAirForm: TAirForm; // @addr $A3A060

implementation

uses OSWGeometry, XMisc, FVectorEditor;

{$R *.dfm}

procedure ReleaseAirForm;
begin
  if VAirForm <> nil then
  begin
    VAirForm.Free;
    VAirForm := nil;
  end;
end;

function AirForm: TAirForm;
begin
  if VAirForm = nil then VAirForm := TAirForm.Create(nil);
  Result := VAirForm;
end;

procedure TAirForm.SetAir(Value: TXAir);
begin
  FAir := Value;
  UpdateData;
end;

procedure TAirForm.UpdateData;
begin
  if Assigned(Air) then
  begin
    CheckBoxActive.Checked := Air.Active;
    EditWeather.OnChange := nil;
    UpDownWeather.Position := Air.Weather;
    EditWeather.OnChange := EditWeatherChange;
    EditWeatherTarget.OnChange := nil;
    UpDownWeatherTarget.Position := Air.WeatherTarget;
    EditWeatherTarget.OnChange := EditWeatherTargetChange;
    EditRandomStart.OnChange := nil;
    UpDownRandomStart.Position := Air.WeatherRandomStart;
    EditRandomStart.OnChange := EditRandomStartChange;
    EditRandomEnd.OnChange := nil;
    UpDownRandomEnd.Position := Air.WeatherRandomEnd;
    EditRandomEnd.OnChange := EditRandomEndChange;
    EditWeatherIntervalTarget.OnChange := nil;
    UpDownWeatherIntervalTarget.Position := Air.WeatherIntervalTarget;
    EditWeatherIntervalTarget.OnChange := EditWeatherIntervalTargetChange;
    CheckBoxWeatherRandom.Checked := Air.WeatherRandom;
    EditWindVector.Text := VectorAsString(Air.WindVector);
    EditWindVectorTarget.Text := VectorAsString(Air.WindVectorTarget);
    EditWindIntervalTarget.OnChange := nil;
    UpDownWindIntervalTarget.Position := Air.WindIntervalTarget;
    EditWindIntervalTarget.OnChange := EditWindIntervalTargetChange;
    CheckBoxWindRandom.Checked := Air.WindRandom;
  end;
end;

procedure TAirForm.TimerActiveTimer(Sender: TObject);
begin
  UpdateData;
end;

procedure TAirForm.EditWeatherChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeather(UpDownWeather.Position);
end;

procedure TAirForm.EditWeatherTargetChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeatherTarget(UpDownWeatherTarget.Position);
end;

procedure TAirForm.EditWeatherIntervalTargetChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeatherIntervalTarget(UpDownWeatherIntervalTarget.Position);
end;

procedure TAirForm.CheckBoxWeatherRandomClick(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeatherRandom(CheckBoxWeatherRandom.Checked);
end;

procedure TAirForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(Air) then Air.Active := CheckBoxActive.Checked;
end;

procedure TAirForm.ButtonWindVectorClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TVector;
begin
  if Assigned(Air) and VectorEditorForm.Execute(X, Y, Z) then
  begin
    SetVector(V, X, Y, Z, 1);
    Air.SetWindVector(V);
  end;
end;

procedure TAirForm.ButtonWindVectorTargetClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TVector;
begin
  if Assigned(Air) and VectorEditorForm.Execute(X, Y, Z) then
  begin
    SetVector(V, X, Y, Z, 1);
    Air.SetWindVectorTarget(V);
  end;
end;

procedure TAirForm.EditWindIntervalTargetChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWindIntervalTarget(UpDownWindIntervalTarget.Position);
end;

procedure TAirForm.CheckBoxWindRandomClick(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWindRandom(CheckBoxWindRandom.Checked);
end;

procedure TAirForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(Air) and OpenDialog1.Execute then
  begin
    Air.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TAirForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Air) then Air.SaveToFile(Air.FileName);
end;

procedure TAirForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(Air) and SaveDialog1.Execute then Air.SaveToFile(SaveDialog1.FileName);
end;

procedure TAirForm.EditRandomStartChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeatherRandomStart(UpDownRandomStart.Position);
end;

procedure TAirForm.EditRandomEndChange(Sender: TObject);
begin
  if Assigned(Air) then Air.SetWeatherRandomEnd(UpDownRandomEnd.Position);
end;

initialization
finalization
  ReleaseAirForm;

end.
