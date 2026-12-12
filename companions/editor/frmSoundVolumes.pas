unit frmSoundVolumes;

interface

uses Buttons, Classes, ComCtrls, Controls, Forms, Spin, StdCtrls, XProject, XSound;

type
  TFormSoundVolumes = class(TForm) // @size $3B0
  published
    ListBoxSoundVolumes: TListBox; // @offset $2F8
    LabelSoundVolumes: TLabel; // @offset $2FC
    ButtonSoundVolumeAdd: TButton; // @offset $300
    ButtonSoundVolumeRemove: TButton; // @offset $304
    LabelSoundVolumesName: TLabel; // @offset $308
    ButtonSoundLibraryEdit: TButton; // @offset $30C
    CheckBoxSoundVolumesPlaying: TCheckBox; // @offset $310
    CheckBoxSoundVolumesPause: TCheckBox; // @offset $314
    CheckBoxSoundVolumesMute: TCheckBox; // @offset $318
    LabelSoundVolumesPriority: TLabel; // @offset $31C
    LabelSoundVolumesVolume: TLabel; // @offset $320
    LabelSoundVolumesMinDistance: TLabel; // @offset $324
    EditSoundVolumesMinDistance: TEdit; // @offset $328
    LabelSoundVolumesMaxDistance: TLabel; // @offset $32C
    EditSoundVolumesMaxDistance: TEdit; // @offset $330
    LabelSoundVolumesInsideConeAngle: TLabel; // @offset $334
    EditSoundVolumesInsideConeAngle: TEdit; // @offset $338
    LabelSoundVolumesOutsideConeAngle: TLabel; // @offset $33C
    EditSoundVolumesOutsideConeAngle: TEdit; // @offset $340
    LabelSoundVolumesConeOutsideVolume: TLabel; // @offset $344
    EditSoundVolumesConeOutsideVolume: TEdit; // @offset $348
    LabelSoundVolumesNbLoops: TLabel; // @offset $34C
    LabelSoundVolumesFrequency: TLabel; // @offset $350
    ComboBoxSoundVolumesName: TComboBox; // @offset $354
    LabelSoundVolumesVolumeName: TLabel; // @offset $358
    EditSoundVolumesVolumeName: TEdit; // @offset $35C
    LabelSoundVolumesPosition: TLabel; // @offset $360
    ButtontSoundVolumesPositionEdit: TButton; // @offset $364
    EditSoundVolumesPriority: TSpinEdit; // @offset $368
    EditSoundVolumesVolume: TTrackBar; // @offset $36C
    LabelSoundVolumesVolumeValue: TLabel; // @offset $370
    EditSoundVolumesNbLoops: TSpinEdit; // @offset $374
    EditSoundVolumesFrequency: TSpinEdit; // @offset $378
    EditSoundVolumesPosition: TStaticText; // @offset $37C
    LabelSoundVolumesRadius: TLabel; // @offset $380
    EditSoundVolumesRadius: TEdit; // @offset $384
    CheckBoxSoundVolumesKillSndOutOfRad: TCheckBox; // @offset $388
    LabelSoundMaxVolumesRadius: TLabel; // @offset $38C
    EditSoundMaxVolumesRadius: TEdit; // @offset $390
    SpeedButtonGetAreaFromTerrain: TSpeedButton; // @offset $394
    LabelVolumeRandomOffset: TLabel; // @offset $398
    EditVolumeRandomOffset: TEdit; // @offset $39C
    procedure ListBoxSoundVolumesClick(Sender: TObject); // @addr $62639C
    procedure ButtonSoundVolumeAddClick(Sender: TObject); // @addr $626468
    procedure ButtonSoundVolumeRemoveClick(Sender: TObject); // @addr $626564
    procedure ButtonSoundLibraryEditClick(Sender: TObject); // @addr $6265A4
    procedure CheckBoxSoundVolumesPlayingClick(Sender: TObject); // @addr $6265EC
    procedure CheckBoxSoundVolumesPauseClick(Sender: TObject); // @addr $62662C
    procedure CheckBoxSoundVolumesMuteClick(Sender: TObject); // @addr $62666C
    procedure EditSoundVolumesPriorityChange(Sender: TObject); // @addr $6266EC
    procedure EditSoundVolumesVolumeChange(Sender: TObject); // @addr $626768
    procedure EditSoundVolumesMinDistanceChange(Sender: TObject); // @addr $626820
    procedure EditSoundVolumesMaxDistanceChange(Sender: TObject); // @addr $6268A8
    procedure EditSoundVolumesInsideConeAngleChange(Sender: TObject); // @addr $626930
    procedure EditSoundVolumesOutsideConeAngleChange(Sender: TObject); // @addr $6269B8
    procedure EditSoundVolumesConeOutsideVolumeChange(Sender: TObject); // @addr $626A40
    procedure EditSoundVolumesNbLoopsChange(Sender: TObject); // @addr $626AC4
    procedure EditSoundVolumesFrequencyChange(Sender: TObject); // @addr $626B40
    procedure ComboBoxSoundVolumesNameChange(Sender: TObject); // @addr $626BBC
    procedure EditSoundVolumesVolumeNameChange(Sender: TObject); // @addr $626C58
    procedure ButtontSoundVolumesPositionEditClick(Sender: TObject); // @addr $626D0C
    procedure EditSoundVolumesPositionDblClick(Sender: TObject); // @addr $626F2C
    procedure EditSoundVolumesRadiusChange(Sender: TObject); // @addr $626F40
    procedure CheckBoxSoundVolumesKillSndOutOfRadClick(Sender: TObject); // @addr $6266AC
    procedure EditSoundMaxVolumesRadiusChange(Sender: TObject); // @addr $626FC8
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject); // @addr $627050
    procedure EditVolumeRandomOffsetChange(Sender: TObject); // @addr $6271BC
  private
    FSoundVolumes: TXSoundVolumes; // @offset $3A0
    FFileName: string; // @offset $3A4
    FChanged: Boolean; // @offset $3A8
    FProject: TXProject; // @offset $3AC
    procedure SetSoundVolumes(Value: TXSoundVolumes); // @addr $625394
    procedure RefreshNames; // @addr $6253BC
    procedure EnableEdits; // @addr $625430
    procedure DisableEdits; // @addr $625DD0
    procedure RefreshList; // @addr $62633C
    procedure GetAreaFromTerrain(Sender: TObject); // @addr $62706C
  public
    property SoundVolumes: TXSoundVolumes read FSoundVolumes write SetSoundVolumes;
    property Project: TXProject read FProject write FProject;
  end;

function FormSoundVolumes: TFormSoundVolumes; // @addr $625354
procedure ReleaseFormSoundVolumes; // @addr $625378

var
  VFormSoundVolumes: TFormSoundVolumes; // @addr $A39458

implementation

uses Dialogs, SysUtils, OSWGeometry, OSWMisc, XManager, XSoundLibrary, FVectorEditor, frmSoundLibrary;

{$R *.dfm}

function FormSoundVolumes: TFormSoundVolumes;
begin
  if VFormSoundVolumes = nil then VFormSoundVolumes := TFormSoundVolumes.Create(nil);
  Result := VFormSoundVolumes;
end;

procedure ReleaseFormSoundVolumes;
begin
  if VFormSoundVolumes <> nil then
  begin
    VFormSoundVolumes.Free;
    VFormSoundVolumes := nil;
  end;
end;

procedure TFormSoundVolumes.SetSoundVolumes(Value: TXSoundVolumes);
begin
  FSoundVolumes := Value;
  if FSoundVolumes <> nil then
  begin
    RefreshList;
    DisableEdits;
    RefreshNames;
  end;
end;

procedure TFormSoundVolumes.RefreshNames;
var
  I: Integer;
begin
  if SoundVolumes <> nil then
  begin
    ComboBoxSoundVolumesName.Clear;
    if SoundVolumes.SoundLibrary <> nil then
      for I := 0 to SoundVolumes.SoundLibrary.Count - 1 do
        ComboBoxSoundVolumesName.Items.Add(SoundVolumes.SoundLibrary.GetSoundSample(I).Name);
  end;
end;

procedure TFormSoundVolumes.EnableEdits;
begin
  ButtonSoundVolumeRemove.Enabled := True;
  LabelSoundVolumesName.Enabled := True;
  ButtonSoundLibraryEdit.Enabled := True;
  EditVolumeRandomOffset.OnChange := nil;
  EditVolumeRandomOffset.Text := IntToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).RandomOffset);
  EditVolumeRandomOffset.OnChange := EditVolumeRandomOffsetChange;
  EditVolumeRandomOffset.Enabled := True;
  CheckBoxSoundVolumesPlaying.OnClick := nil;
  CheckBoxSoundVolumesPlaying.Checked := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Playing;
  CheckBoxSoundVolumesPlaying.OnClick := CheckBoxSoundVolumesPlayingClick;
  CheckBoxSoundVolumesPlaying.Enabled := True;
  CheckBoxSoundVolumesPause.OnClick := nil;
  CheckBoxSoundVolumesPause.Checked := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Pause;
  CheckBoxSoundVolumesPause.OnClick := CheckBoxSoundVolumesPauseClick;
  CheckBoxSoundVolumesPause.Enabled := True;
  CheckBoxSoundVolumesMute.OnClick := nil;
  CheckBoxSoundVolumesMute.Checked := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Mute;
  CheckBoxSoundVolumesMute.OnClick := CheckBoxSoundVolumesMuteClick;
  CheckBoxSoundVolumesMute.Enabled := True;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := nil;
  CheckBoxSoundVolumesKillSndOutOfRad.Checked := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).KillSndOutOfRad;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := CheckBoxSoundVolumesKillSndOutOfRadClick;
  CheckBoxSoundVolumesKillSndOutOfRad.Enabled := True;
  LabelSoundVolumesPriority.Enabled := True;
  EditSoundVolumesPriority.Enabled := True;
  EditSoundVolumesPriority.OnChange := nil;
  EditSoundVolumesPriority.Text := IntToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Priority);
  EditSoundVolumesPriority.OnChange := EditSoundVolumesPriorityChange;
  LabelSoundVolumesVolume.Enabled := True;
  LabelSoundVolumesVolumeValue.Enabled := True;
  EditSoundVolumesVolume.Enabled := True;
  EditSoundVolumesVolume.OnChange := nil;
  EditSoundVolumesVolume.Position := OSWGeometry.Round(
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Volume * EditSoundVolumesVolume.Max);
  LabelSoundVolumesVolumeValue.Caption := IntToStr(EditSoundVolumesVolume.Position) + '%';
  EditSoundVolumesVolume.OnChange := EditSoundVolumesVolumeChange;
  LabelSoundVolumesMinDistance.Enabled := True;
  EditSoundVolumesMinDistance.Enabled := True;
  EditSoundVolumesMinDistance.OnChange := nil;
  EditSoundVolumesMinDistance.Text := FloatToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MinDistance);
  EditSoundVolumesMinDistance.OnChange := EditSoundVolumesMinDistanceChange;
  LabelSoundVolumesMaxDistance.Enabled := True;
  EditSoundVolumesMaxDistance.Enabled := True;
  EditSoundVolumesMaxDistance.OnChange := nil;
  EditSoundVolumesMaxDistance.Text := FloatToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MaxDistance);
  EditSoundVolumesMaxDistance.OnChange := EditSoundVolumesMaxDistanceChange;
  LabelSoundVolumesInsideConeAngle.Enabled := True;
  EditSoundVolumesInsideConeAngle.Enabled := True;
  EditSoundVolumesInsideConeAngle.OnChange := nil;
  EditSoundVolumesInsideConeAngle.Text := FloatToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).InsideConeAngle);
  EditSoundVolumesInsideConeAngle.OnChange := EditSoundVolumesInsideConeAngleChange;
  LabelSoundVolumesOutsideConeAngle.Enabled := True;
  EditSoundVolumesOutsideConeAngle.Enabled := True;
  EditSoundVolumesOutsideConeAngle.OnChange := nil;
  EditSoundVolumesOutsideConeAngle.Text := FloatToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).OutsideConeAngle);
  EditSoundVolumesOutsideConeAngle.OnChange := EditSoundVolumesOutsideConeAngleChange;
  LabelSoundVolumesConeOutsideVolume.Enabled := True;
  EditSoundVolumesConeOutsideVolume.Enabled := True;
  EditSoundVolumesConeOutsideVolume.OnChange := nil;
  EditSoundVolumesConeOutsideVolume.Text := FloatToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).ConeOutsideVolume);
  EditSoundVolumesConeOutsideVolume.OnChange := EditSoundVolumesConeOutsideVolumeChange;
  LabelSoundVolumesNbLoops.Enabled := True;
  EditSoundVolumesNbLoops.Enabled := True;
  EditSoundVolumesNbLoops.OnChange := nil;
  EditSoundVolumesNbLoops.Text := IntToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).NbLoops);
  EditSoundVolumesNbLoops.OnChange := EditSoundVolumesNbLoopsChange;
  LabelSoundVolumesFrequency.Enabled := True;
  EditSoundVolumesFrequency.Enabled := True;
  EditSoundVolumesFrequency.OnChange := nil;
  EditSoundVolumesFrequency.Text := IntToStr(SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Frequency);
  EditSoundVolumesFrequency.OnChange := EditSoundVolumesFrequencyChange;
  ComboBoxSoundVolumesName.Enabled := True;
  LabelSoundVolumesVolumeName.Enabled := True;
  EditSoundVolumesVolumeName.Enabled := True;
  EditSoundVolumesVolumeName.OnChange := nil;
  EditSoundVolumesVolumeName.Text := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Name;
  EditSoundVolumesVolumeName.OnChange := EditSoundVolumesVolumeNameChange;
  LabelSoundVolumesPosition.Enabled := True;
  EditSoundVolumesPosition.Enabled := True;
  EditSoundVolumesPosition.Caption := Format('%0.3f, %0.3f, %0.3f',
    [SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.X,
     SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Y,
     SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Z]);
  ButtontSoundVolumesPositionEdit.Enabled := True;
  LabelSoundVolumesRadius.Enabled := True;
  EditSoundVolumesRadius.Enabled := True;
  EditSoundVolumesRadius.OnChange := nil;
  EditSoundVolumesRadius.Text := Format('%0.3f', [SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).VolumeRadius]);
  EditSoundVolumesRadius.OnChange := EditSoundVolumesRadiusChange;
  LabelSoundMaxVolumesRadius.Enabled := True;
  EditSoundMaxVolumesRadius.Enabled := True;
  EditSoundMaxVolumesRadius.OnChange := nil;
  EditSoundMaxVolumesRadius.Text := Format('%0.3f', [SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MaxVolumeRadius]);
  EditSoundMaxVolumesRadius.OnChange := EditSoundMaxVolumesRadiusChange;
end;

procedure TFormSoundVolumes.DisableEdits;
begin
  ButtonSoundVolumeRemove.Enabled := False;
  LabelSoundVolumesName.Enabled := False;
  ButtonSoundLibraryEdit.Enabled := False;
  EditVolumeRandomOffset.OnChange := nil;
  EditVolumeRandomOffset.Text := '0';
  EditVolumeRandomOffset.OnChange := EditVolumeRandomOffsetChange;
  EditVolumeRandomOffset.Enabled := False;
  CheckBoxSoundVolumesPlaying.OnClick := nil;
  CheckBoxSoundVolumesPlaying.Checked := False;
  CheckBoxSoundVolumesPlaying.OnClick := CheckBoxSoundVolumesPlayingClick;
  CheckBoxSoundVolumesPlaying.Enabled := False;
  CheckBoxSoundVolumesPause.OnClick := nil;
  CheckBoxSoundVolumesPause.Checked := False;
  CheckBoxSoundVolumesPause.OnClick := CheckBoxSoundVolumesPauseClick;
  CheckBoxSoundVolumesPause.Enabled := False;
  CheckBoxSoundVolumesMute.OnClick := nil;
  CheckBoxSoundVolumesMute.Checked := False;
  CheckBoxSoundVolumesMute.OnClick := CheckBoxSoundVolumesMuteClick;
  CheckBoxSoundVolumesMute.Enabled := False;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := nil;
  CheckBoxSoundVolumesKillSndOutOfRad.Checked := False;
  CheckBoxSoundVolumesKillSndOutOfRad.OnClick := CheckBoxSoundVolumesKillSndOutOfRadClick;
  CheckBoxSoundVolumesKillSndOutOfRad.Enabled := False;
  LabelSoundVolumesPriority.Enabled := False;
  EditSoundVolumesPriority.OnChange := nil;
  EditSoundVolumesPriority.Text := '';
  EditSoundVolumesPriority.OnChange := EditSoundVolumesPriorityChange;
  EditSoundVolumesPriority.Enabled := False;
  LabelSoundVolumesVolume.Enabled := False;
  LabelSoundVolumesVolumeValue.Enabled := False;
  EditSoundVolumesVolume.OnChange := nil;
  EditSoundVolumesVolume.Position := 0;
  LabelSoundVolumesVolumeValue.Caption := '0%';
  EditSoundVolumesVolume.OnChange := EditSoundVolumesVolumeChange;
  EditSoundVolumesVolume.Enabled := False;
  LabelSoundVolumesMinDistance.Enabled := False;
  EditSoundVolumesMinDistance.OnChange := nil;
  EditSoundVolumesMinDistance.Text := '';
  EditSoundVolumesMinDistance.OnChange := EditSoundVolumesMinDistanceChange;
  EditSoundVolumesMinDistance.Enabled := False;
  LabelSoundVolumesMaxDistance.Enabled := False;
  EditSoundVolumesMaxDistance.OnChange := nil;
  EditSoundVolumesMaxDistance.Text := '';
  EditSoundVolumesMaxDistance.OnChange := EditSoundVolumesMaxDistanceChange;
  EditSoundVolumesMaxDistance.Enabled := False;
  LabelSoundVolumesInsideConeAngle.Enabled := False;
  EditSoundVolumesInsideConeAngle.OnChange := nil;
  EditSoundVolumesInsideConeAngle.Text := '';
  EditSoundVolumesInsideConeAngle.OnChange := EditSoundVolumesInsideConeAngleChange;
  EditSoundVolumesInsideConeAngle.Enabled := False;
  LabelSoundVolumesOutsideConeAngle.Enabled := False;
  EditSoundVolumesOutsideConeAngle.OnChange := nil;
  EditSoundVolumesOutsideConeAngle.Text := '';
  EditSoundVolumesOutsideConeAngle.OnChange := EditSoundVolumesOutsideConeAngleChange;
  EditSoundVolumesOutsideConeAngle.Enabled := False;
  LabelSoundVolumesConeOutsideVolume.Enabled := False;
  EditSoundVolumesConeOutsideVolume.OnChange := nil;
  EditSoundVolumesConeOutsideVolume.Text := '';
  EditSoundVolumesConeOutsideVolume.OnChange := EditSoundVolumesConeOutsideVolumeChange;
  EditSoundVolumesConeOutsideVolume.Enabled := False;
  LabelSoundVolumesNbLoops.Enabled := False;
  EditSoundVolumesNbLoops.OnChange := nil;
  EditSoundVolumesNbLoops.Text := '';
  EditSoundVolumesNbLoops.OnChange := EditSoundVolumesNbLoopsChange;
  EditSoundVolumesNbLoops.Enabled := False;
  LabelSoundVolumesFrequency.Enabled := False;
  EditSoundVolumesFrequency.OnChange := nil;
  EditSoundVolumesFrequency.Text := '';
  EditSoundVolumesFrequency.OnChange := EditSoundVolumesFrequencyChange;
  EditSoundVolumesFrequency.Enabled := False;
  ComboBoxSoundVolumesName.Enabled := False;
  LabelSoundVolumesVolumeName.Enabled := False;
  EditSoundVolumesVolumeName.OnChange := nil;
  EditSoundVolumesVolumeName.Text := '';
  EditSoundVolumesVolumeName.OnChange := EditSoundVolumesVolumeNameChange;
  EditSoundVolumesVolumeName.Enabled := False;
  LabelSoundVolumesPosition.Enabled := False;
  EditSoundVolumesPosition.Caption := '<not defined>';
  EditSoundVolumesPosition.Enabled := False;
  ButtontSoundVolumesPositionEdit.Enabled := False;
  LabelSoundVolumesRadius.Enabled := False;
  EditSoundVolumesRadius.Enabled := False;
  EditSoundVolumesRadius.OnChange := nil;
  EditSoundVolumesRadius.Text := '0.0';
  EditSoundVolumesRadius.OnChange := EditSoundVolumesRadiusChange;
  LabelSoundMaxVolumesRadius.Enabled := False;
  EditSoundMaxVolumesRadius.Enabled := False;
  EditSoundMaxVolumesRadius.OnChange := nil;
  EditSoundMaxVolumesRadius.Text := '0.0';
  EditSoundMaxVolumesRadius.OnChange := EditSoundMaxVolumesRadiusChange;
end;

procedure TFormSoundVolumes.RefreshList;
var
  I: Integer;
begin
  if SoundVolumes <> nil then
  begin
    ListBoxSoundVolumes.Clear;
    for I := 0 to SoundVolumes.GetCount - 1 do
      ListBoxSoundVolumes.Items.Add(SoundVolumes.GetSoundVolumeByIndex(I).Name);
  end;
end;

procedure TFormSoundVolumes.ListBoxSoundVolumesClick(Sender: TObject);
begin
  if (SoundVolumes <> nil) and (ListBoxSoundVolumes.ItemIndex >= 0) and
     (ListBoxSoundVolumes.ItemIndex < ListBoxSoundVolumes.Count) then
  begin
    RefreshNames;
    EnableEdits;
    ComboBoxSoundVolumesName.ItemIndex := ComboBoxSoundVolumesName.Items.IndexOf(
      SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).SoundName);
  end;
end;

procedure TFormSoundVolumes.ButtonSoundVolumeAddClick(Sender: TObject);
var
  ItemName: string;
begin
  if SoundVolumes <> nil then ItemName := 'Default String';
  if InputQuery('Input Box', 'Prompt', ItemName) then
  begin
    SoundVolumes.AddSoundVolume;
    SoundVolumes.GetSoundVolumeByIndex(SoundVolumes.CountOfSoundVolume - 1).Name := ItemName;
    RefreshList;
    ListBoxSoundVolumes.ItemIndex := SoundVolumes.CountOfSoundVolume - 1;
    ListBoxSoundVolumesClick(nil);
  end;
end;

procedure TFormSoundVolumes.ButtonSoundVolumeRemoveClick(Sender: TObject);
begin
  if SoundVolumes <> nil then
  begin
    SoundVolumes.RemoveSoundVolume(ListBoxSoundVolumes.ItemIndex);
    RefreshList;
    DisableEdits;
    RefreshNames;
  end;
end;

procedure TFormSoundVolumes.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := SoundVolumes.SoundLibrary;
  FormSoundLibrary.ShowModal;
  RefreshNames;
  DisableEdits;
  ListBoxSoundVolumes.ItemIndex := -1;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPlayingClick(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Playing := CheckBoxSoundVolumesPlaying.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesPauseClick(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Pause := CheckBoxSoundVolumesPause.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesMuteClick(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Mute := CheckBoxSoundVolumesMute.Checked;
end;

procedure TFormSoundVolumes.CheckBoxSoundVolumesKillSndOutOfRadClick(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).KillSndOutOfRad := CheckBoxSoundVolumesKillSndOutOfRad.Checked;
end;

procedure TFormSoundVolumes.EditSoundVolumesPriorityChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Priority :=
      StrToIntDef(EditSoundVolumesPriority.Text, 0);
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Volume :=
      EditSoundVolumesVolume.Position / EditSoundVolumesVolume.Max;
  LabelSoundVolumesVolumeValue.Caption := IntToStr(EditSoundVolumesVolume.Position) + '%';
end;

procedure TFormSoundVolumes.EditSoundVolumesMinDistanceChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MinDistance :=
      StrToFloatDef(EditSoundVolumesMinDistance.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundVolumesMaxDistanceChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MaxDistance :=
      StrToFloatDef(EditSoundVolumesMaxDistance.Text, 100);
end;

procedure TFormSoundVolumes.EditSoundVolumesInsideConeAngleChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).InsideConeAngle :=
      StrToFloatDef(EditSoundVolumesInsideConeAngle.Text, 360);
end;

procedure TFormSoundVolumes.EditSoundVolumesOutsideConeAngleChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).OutsideConeAngle :=
      StrToFloatDef(EditSoundVolumesOutsideConeAngle.Text, 360);
end;

procedure TFormSoundVolumes.EditSoundVolumesConeOutsideVolumeChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).ConeOutsideVolume :=
      StrToFloatDef(EditSoundVolumesConeOutsideVolume.Text, 0);
end;

procedure TFormSoundVolumes.EditSoundVolumesNbLoopsChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).NbLoops :=
      StrToIntDef(EditSoundVolumesNbLoops.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundVolumesFrequencyChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Frequency :=
      StrToIntDef(EditSoundVolumesFrequency.Text, -1);
end;

procedure TFormSoundVolumes.ComboBoxSoundVolumesNameChange(Sender: TObject);
begin
  if (SoundVolumes <> nil) and (ComboBoxSoundVolumesName.ItemIndex >= 0) then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).SoundName :=
      ComboBoxSoundVolumesName.Items[ComboBoxSoundVolumesName.ItemIndex];
end;

procedure TFormSoundVolumes.EditSoundVolumesVolumeNameChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
  begin
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Name := EditSoundVolumesVolumeName.Text;
    ListBoxSoundVolumes.Items[ListBoxSoundVolumes.ItemIndex] := EditSoundVolumesVolumeName.Text;
  end;
end;

procedure TFormSoundVolumes.ButtontSoundVolumesPositionEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if SoundVolumes <> nil then
  begin
    X := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.X;
    Y := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Y;
    Z := SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Z;
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.X := X;
      SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Y := Y;
      SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Z := Z;
      EditSoundVolumesPosition.Caption := Format('%0.3f, %0.3f, %0.3f',
        [SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.X,
         SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Y,
         SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Z]);
    end;
  end;
end;

procedure TFormSoundVolumes.EditSoundVolumesPositionDblClick(Sender: TObject);
begin
  ButtontSoundVolumesPositionEdit.Click;
end;

procedure TFormSoundVolumes.EditSoundVolumesRadiusChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).VolumeRadius :=
      StrToFloatDef(EditSoundVolumesRadius.Text, 1);
end;

procedure TFormSoundVolumes.EditSoundMaxVolumesRadiusChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).MaxVolumeRadius :=
      StrToFloatDef(EditSoundMaxVolumesRadius.Text, 1);
end;

procedure TFormSoundVolumes.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  if Project <> nil then Project.EditManager.SetOnGetAreaNotify(GetAreaFromTerrain);
end;

procedure TFormSoundVolumes.GetAreaFromTerrain(Sender: TObject);
var
  Radius: Single;
  A, B, Center: TAffineVector;
begin
  if (SoundVolumes <> nil) and (Sender is TXEditManager) then
  begin
    A := Project.PixelRayToWorld(TXEditManager(Sender).FCameraBrushEvent.StartX,
      TXEditManager(Sender).FCameraBrushEvent.StartY);
    B := Project.PixelRayToWorld(TXEditManager(Sender).FCameraBrushEvent.EndX,
      TXEditManager(Sender).FCameraBrushEvent.EndY);
    Center := VectorLerp(A, B, 0.5);
    Radius := VectorLength(VectorSubtract(Center, A));
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.X := Center[0];
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Y := Center[1];
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).Position.Z := -Center[2];
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).VolumeRadius := Radius;
    ListBoxSoundVolumesClick(ListBoxSoundVolumes);
  end;
end;

procedure TFormSoundVolumes.EditVolumeRandomOffsetChange(Sender: TObject);
begin
  if SoundVolumes <> nil then
    SoundVolumes.GetSoundVolumeByIndex(ListBoxSoundVolumes.ItemIndex).RandomOffset :=
      StrToIntDef(EditVolumeRandomOffset.Text, 0);
end;

initialization
finalization
  ReleaseFormSoundVolumes;

end.
