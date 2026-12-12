unit frmCadencerSetup;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, ComCtrls, XProject;

type
  TFormCandencerSetup = class(TForm) // @size $33C
  published
    TrackBarCadencerTime: TTrackBar; // @offset $2F8
    LabelCadencerTime: TLabel; // @offset $2FC
    CheckBoxEnabledCadencer: TCheckBox; // @offset $300
    LabelSlot1: TLabel; // @offset $304
    SpeedButtonTimeSlot1: TSpeedButton; // @offset $308
    LabelSlot2: TLabel; // @offset $30C
    SpeedButtonTimeSlot2: TSpeedButton; // @offset $310
    LabelSlot3: TLabel; // @offset $314
    SpeedButtonTimeSlot3: TSpeedButton; // @offset $318
    SpeedButtonTimeSlot4: TSpeedButton; // @offset $31C
    LabelSlot4: TLabel; // @offset $320
    LabelTimeSlotHint: TLabel; // @offset $324
    CheckBoxPauseCadencer: TCheckBox; // @offset $328
    ButtonUnlockScene: TButton; // @offset $32C
    LabelSleepLength: TLabel; // @offset $330
    EditSleepLength: TEdit; // @offset $334
    procedure TrackBarCadencerTimeChange(Sender: TObject); // @addr $726A14
    procedure CheckBoxEnabledCadencerClick(Sender: TObject); // @addr $726C2C
    procedure CheckBoxPauseCadencerClick(Sender: TObject); // @addr $726D58
    procedure SpeedButtonTimeSlotClick(Sender: TObject); // @addr $726C50
    procedure SpeedButtonTimeSlotMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $726C90
    procedure ButtonUnlockSceneClick(Sender: TObject); // @addr $726D78
    procedure EditSleepLengthChange(Sender: TObject); // @addr $726DCC
  private
    FProject: TXProject; // @offset $338
  public
    procedure SetProject(Value: TXProject); // @addr $726AEC
  end;

function FormCadencerSetup: TFormCandencerSetup; // @addr $7269F0

implementation

uses SysUtils, frmTools;

{$R *.dfm}

var
  vFormCadencerSetup: TFormCandencerSetup; // @addr $A3A6A8

function FormCadencerSetup: TFormCandencerSetup;
begin
  if vFormCadencerSetup = nil then vFormCadencerSetup := TFormCandencerSetup.Create(nil);
  Result := vFormCadencerSetup;
end;

procedure TFormCandencerSetup.TrackBarCadencerTimeChange(Sender: TObject);
begin
  FProject.Cadencer.TimeMultiplier := (TrackBarCadencerTime.Position / TrackBarCadencerTime.Max) * 2 + 1E-7;
  LabelCadencerTime.Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
end;

procedure TFormCandencerSetup.SetProject(Value: TXProject);
begin
  FProject := Value;
  LabelCadencerTime.Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
  TrackBarCadencerTime.OnChange := nil;
  TrackBarCadencerTime.Position := Round(TrackBarCadencerTime.Max * FProject.Cadencer.TimeMultiplier / 2);
  TrackBarCadencerTime.OnChange := TrackBarCadencerTimeChange;
  TXFrmTools.SetValue(CheckBoxEnabledCadencer, FProject.Cadencer.Enabled);
  TXFrmTools.SetValue(CheckBoxPauseCadencer, FProject.ProgressPauseMode);
  TXFrmTools.SetValue(EditSleepLength, FProject.Cadencer.SleepLength);
end;

procedure TFormCandencerSetup.CheckBoxEnabledCadencerClick(Sender: TObject);
begin
  FProject.Cadencer.Enabled := CheckBoxEnabledCadencer.Checked;
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotClick(Sender: TObject);
begin
  TrackBarCadencerTime.OnChange := nil;
  TrackBarCadencerTime.Position := TSpeedButton(Sender).Tag;
  TrackBarCadencerTime.OnChange := TrackBarCadencerTimeChange;
  TrackBarCadencerTimeChange(TrackBarCadencerTime);
end;

procedure TFormCandencerSetup.SpeedButtonTimeSlotMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbRight then
  begin
    TSpeedButton(Sender).Tag := Round(TrackBarCadencerTime.Max * FProject.Cadencer.TimeMultiplier / 2);
    TSpeedButton(Sender).Caption := Format('Time : %0.3f', [FProject.Cadencer.TimeMultiplier]);
  end;
end;

procedure TFormCandencerSetup.CheckBoxPauseCadencerClick(Sender: TObject);
begin
  FProject.ProgressPauseMode := CheckBoxPauseCadencer.Checked;
end;

procedure TFormCandencerSetup.ButtonUnlockSceneClick(Sender: TObject);
begin
  while FProject.Scene.IsLocking do FProject.Scene.EndLock;
  while FProject.Scene.IsUpdating do FProject.Scene.EndUpdate;
end;

procedure TFormCandencerSetup.EditSleepLengthChange(Sender: TObject);
begin
  FProject.Cadencer.SleepLength := StrToIntDef(EditSleepLength.Text, -1);
end;

end.
