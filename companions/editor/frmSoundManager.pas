unit frmSoundManager;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XSound;

type
  TFormSoundManager = class(TForm) // @size $378
  published
    LabelSoundInterface: TLabel; // @offset $2F8
    ComboBoxSoundInterface: TComboBox; // @offset $2FC
    CheckBoxActive: TCheckBox; // @offset $300
    LabelMaxChannels: TLabel; // @offset $304
    EditMaxChannels: TEdit; // @offset $308
    LabelMasterVolume: TLabel; // @offset $30C
    EditMasterVolume: TEdit; // @offset $310
    LabelEnvironment: TLabel; // @offset $314
    ComboBoxEnvironment: TComboBox; // @offset $318
    LabelOutputFrequency: TLabel; // @offset $31C
    EditOutputFrequency: TEdit; // @offset $320
    LabelUpdateFrequency: TLabel; // @offset $324
    EditUpdateFrequency: TEdit; // @offset $328
    LabelDistanceFactor: TLabel; // @offset $32C
    EditDistanceFactor: TEdit; // @offset $330
    LabelRollOffFactor: TLabel; // @offset $334
    EditRollOffFactor: TEdit; // @offset $338
    EditDopplerFactor: TEdit; // @offset $33C
    LabelDopplerFactor: TLabel; // @offset $340
    LabelSFXVolume: TLabel; // @offset $344
    TrackBarSFXVolume: TTrackBar; // @offset $348
    Label1: TLabel; // @offset $34C
    TrackBarMusicVolume: TTrackBar; // @offset $350
    Label2: TLabel; // @offset $354
    TrackBarAmbientVolume: TTrackBar; // @offset $358
    Label3: TLabel; // @offset $35C
    TrackBarInterfaceVolume: TTrackBar; // @offset $360
    LabelHeightFactor: TLabel; // @offset $364
    EditHeightFactor: TEdit; // @offset $368
    LabelScaleFactor: TLabel; // @offset $36C
    EditScaleFactor: TEdit; // @offset $370
    procedure ComboBoxSoundInterfaceChange(Sender: TObject); // @addr $62ACB4
    procedure ComboBoxEnvironmentChange(Sender: TObject); // @addr $62AD1C
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $62AF6C
    procedure EditMaxChannelsChange(Sender: TObject); // @addr $62AF94
    procedure EditMasterVolumeChange(Sender: TObject); // @addr $62AFFC
    procedure EditOutputFrequencyChange(Sender: TObject); // @addr $62B070
    procedure EditUpdateFrequencyChange(Sender: TObject); // @addr $62B0D8
    procedure EditDistanceFactorChange(Sender: TObject); // @addr $62B14C
    procedure EditRollOffFactorChange(Sender: TObject); // @addr $62B1C0
    procedure EditDopplerFactorChange(Sender: TObject); // @addr $62B234
    procedure TrackBarSFXVolumeChange(Sender: TObject); // @addr $62B2A8
    procedure TrackBarMusicVolumeChange(Sender: TObject); // @addr $62B2E4
    procedure TrackBarAmbientVolumeChange(Sender: TObject); // @addr $62B320
    procedure TrackBarInterfaceVolumeChange(Sender: TObject); // @addr $62B35C
    procedure EditHeightFactorChange(Sender: TObject); // @addr $62B398
    procedure EditScaleFactorChange(Sender: TObject); // @addr $62B40C
  private
    FSoundManager: TXSoundManager; // @offset $374
    procedure SetSoundManager(Value: TXSoundManager); // @addr $62A598
  published
    property SoundManager: TXSoundManager read FSoundManager write SetSoundManager;
  end;

function FormSoundManager: TFormSoundManager; // @addr $62A558
procedure ReleaseFormSoundManager; // @addr $62A57C

var
  VFormSoundManager: TFormSoundManager; // @addr $A39470

implementation

uses SysUtils, OSWSound;

{$R *.dfm}

function FormSoundManager: TFormSoundManager;
begin
  if VFormSoundManager = nil then VFormSoundManager := TFormSoundManager.Create(nil);
  Result := VFormSoundManager;
end;

procedure ReleaseFormSoundManager;
begin
  if VFormSoundManager <> nil then
  begin
    VFormSoundManager.Free;
    VFormSoundManager := nil;
  end;
end;

procedure TFormSoundManager.SetSoundManager(Value: TXSoundManager);
begin
  FSoundManager := Value;
  if FSoundManager = nil then Exit;
  case SoundManager.SoundInterface of
    smiNone: ComboBoxSoundInterface.ItemIndex := 0;
    smiFMOD: ComboBoxSoundInterface.ItemIndex := 1;
    smiBASS: ComboBoxSoundInterface.ItemIndex := 2;
    smiOpenAL: ComboBoxSoundInterface.ItemIndex := 3;
  end;
  case SoundManager.Environment of
    seDefault: ComboBoxEnvironment.ItemIndex := 0;
    sePaddedCell: ComboBoxEnvironment.ItemIndex := 1;
    seRoom: ComboBoxEnvironment.ItemIndex := 2;
    seBathroom: ComboBoxEnvironment.ItemIndex := 3;
    seLivingRoom: ComboBoxEnvironment.ItemIndex := 4;
    seStoneroom: ComboBoxEnvironment.ItemIndex := 5;
    seAuditorium: ComboBoxEnvironment.ItemIndex := 6;
    seConcertHall: ComboBoxEnvironment.ItemIndex := 7;
    seCave: ComboBoxEnvironment.ItemIndex := 8;
    seArena: ComboBoxEnvironment.ItemIndex := 9;
    seHangar: ComboBoxEnvironment.ItemIndex := 10;
    seCarpetedHallway: ComboBoxEnvironment.ItemIndex := 11;
    seHallway: ComboBoxEnvironment.ItemIndex := 12;
    seStoneCorridor: ComboBoxEnvironment.ItemIndex := 13;
    seAlley: ComboBoxEnvironment.ItemIndex := 14;
    seForest: ComboBoxEnvironment.ItemIndex := 15;
    seCity: ComboBoxEnvironment.ItemIndex := 16;
    seMountains: ComboBoxEnvironment.ItemIndex := 17;
    seQuarry: ComboBoxEnvironment.ItemIndex := 18;
    sePlain: ComboBoxEnvironment.ItemIndex := 19;
    seParkingLot: ComboBoxEnvironment.ItemIndex := 20;
    seSewerPipe: ComboBoxEnvironment.ItemIndex := 21;
    seUnderWater: ComboBoxEnvironment.ItemIndex := 22;
    seDrugged: ComboBoxEnvironment.ItemIndex := 23;
    seDizzy: ComboBoxEnvironment.ItemIndex := 24;
    sePsychotic: ComboBoxEnvironment.ItemIndex := 25;
  end;
  CheckBoxActive.Checked := SoundManager.Active;
  if SoundManager.ActiveManager <> nil then
  begin
    TrackBarSFXVolume.Position := Round(SoundManager.ActiveManager.GetSFXVolume * 100);
    TrackBarMusicVolume.Position := Round(SoundManager.ActiveManager.GetMusicVolume * 100);
    TrackBarAmbientVolume.Position := Round(SoundManager.ActiveManager.GetAmbientVolume * 100);
    TrackBarInterfaceVolume.Position := Round(SoundManager.ActiveManager.GetInterfaceVolume * 100);
  end;
  EditMaxChannels.OnChange := nil;
  EditMaxChannels.Text := IntToStr(SoundManager.MaxChannels);
  EditMaxChannels.OnChange := EditMaxChannelsChange;
  EditMasterVolume.OnChange := nil;
  EditMasterVolume.Text := FloatToStr(SoundManager.MasterVolume);
  EditMasterVolume.OnChange := EditMasterVolumeChange;
  EditOutputFrequency.OnChange := nil;
  EditOutputFrequency.Text := IntToStr(SoundManager.OutputFrequency);
  EditOutputFrequency.OnChange := EditOutputFrequencyChange;
  EditUpdateFrequency.OnChange := nil;
  EditUpdateFrequency.Text := FloatToStr(SoundManager.UpdateFrequency);
  EditUpdateFrequency.OnChange := EditUpdateFrequencyChange;
  EditDistanceFactor.OnChange := nil;
  EditDistanceFactor.Text := FloatToStr(SoundManager.DistanceFactor);
  EditDistanceFactor.OnChange := EditDistanceFactorChange;
  EditRollOffFactor.OnChange := nil;
  EditRollOffFactor.Text := FloatToStr(SoundManager.RollOffFactor);
  EditRollOffFactor.OnChange := EditRollOffFactorChange;
  EditDopplerFactor.OnChange := nil;
  EditDopplerFactor.Text := FloatToStr(SoundManager.DopplerFactor);
  EditDopplerFactor.OnChange := EditDopplerFactorChange;
  EditHeightFactor.OnChange := nil;
  EditHeightFactor.Text := FloatToStr(SoundManager.HeightFactor);
  EditHeightFactor.OnChange := EditHeightFactorChange;
  EditScaleFactor.OnChange := nil;
  EditScaleFactor.Text := FloatToStr(SoundManager.ScaleFactor);
  EditScaleFactor.OnChange := EditScaleFactorChange;
end;

procedure TFormSoundManager.ComboBoxSoundInterfaceChange(Sender: TObject);
begin
  if SoundManager <> nil then
    case ComboBoxSoundInterface.ItemIndex of
      0: SoundManager.SoundInterface := smiNone;
      1: SoundManager.SoundInterface := smiFMOD;
      2: SoundManager.SoundInterface := smiBASS;
      3: SoundManager.SoundInterface := smiOpenAL;
    end;
end;

procedure TFormSoundManager.ComboBoxEnvironmentChange(Sender: TObject);
begin
  if SoundManager <> nil then
    case ComboBoxEnvironment.ItemIndex of
      0: SoundManager.Environment := seDefault;
      1: SoundManager.Environment := sePaddedCell;
      2: SoundManager.Environment := seRoom;
      3: SoundManager.Environment := seBathroom;
      4: SoundManager.Environment := seLivingRoom;
      5: SoundManager.Environment := seStoneroom;
      6: SoundManager.Environment := seAuditorium;
      7: SoundManager.Environment := seConcertHall;
      8: SoundManager.Environment := seCave;
      9: SoundManager.Environment := seArena;
      10: SoundManager.Environment := seHangar;
      11: SoundManager.Environment := seCarpetedHallway;
      12: SoundManager.Environment := seHallway;
      13: SoundManager.Environment := seStoneCorridor;
      14: SoundManager.Environment := seAlley;
      15: SoundManager.Environment := seForest;
      16: SoundManager.Environment := seCity;
      17: SoundManager.Environment := seMountains;
      18: SoundManager.Environment := seQuarry;
      19: SoundManager.Environment := sePlain;
      20: SoundManager.Environment := seParkingLot;
      21: SoundManager.Environment := seSewerPipe;
      22: SoundManager.Environment := seUnderWater;
      23: SoundManager.Environment := seDrugged;
      24: SoundManager.Environment := seDizzy;
      25: SoundManager.Environment := sePsychotic;
    end;
end;

procedure TFormSoundManager.CheckBoxActiveClick(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.Active := CheckBoxActive.Checked;
end;

procedure TFormSoundManager.EditMaxChannelsChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.MaxChannels := StrToIntDef(EditMaxChannels.Text, 32);
end;

procedure TFormSoundManager.EditMasterVolumeChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.MasterVolume := StrToFloatDef(EditMasterVolume.Text, 1);
end;

procedure TFormSoundManager.EditOutputFrequencyChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.OutputFrequency := StrToIntDef(EditOutputFrequency.Text, 44100);
end;

procedure TFormSoundManager.EditUpdateFrequencyChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.UpdateFrequency := StrToFloatDef(EditUpdateFrequency.Text, 10);
end;

procedure TFormSoundManager.EditDistanceFactorChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.DistanceFactor := StrToFloatDef(EditDistanceFactor.Text, 1);
end;

procedure TFormSoundManager.EditRollOffFactorChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.RollOffFactor := StrToFloatDef(EditRollOffFactor.Text, 1);
end;

procedure TFormSoundManager.EditDopplerFactorChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.DopplerFactor := StrToFloatDef(EditDopplerFactor.Text, 1);
end;

procedure TFormSoundManager.TrackBarSFXVolumeChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.ActiveManager.SetSFXVolume(TrackBarSFXVolume.Position / 100);
end;

procedure TFormSoundManager.TrackBarMusicVolumeChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.ActiveManager.SetMusicVolume(TrackBarMusicVolume.Position / 100);
end;

procedure TFormSoundManager.TrackBarAmbientVolumeChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.ActiveManager.SetAmbientVolume(TrackBarAmbientVolume.Position / 100);
end;

procedure TFormSoundManager.TrackBarInterfaceVolumeChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.ActiveManager.SetInterfaceVolume(TrackBarInterfaceVolume.Position / 100);
end;

procedure TFormSoundManager.EditHeightFactorChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.HeightFactor := StrToFloatDef(EditHeightFactor.Text, 1);
end;

procedure TFormSoundManager.EditScaleFactorChange(Sender: TObject);
begin
  if SoundManager <> nil then
    SoundManager.ScaleFactor := StrToFloatDef(EditScaleFactor.Text, 1);
end;

initialization
finalization
  ReleaseFormSoundManager;

end.
