unit frmAmbientSound;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, Buttons, ExtCtrls, ComCtrls, Spin, XSound, OSWSound;

type
  TFormAmbientSound = class(TForm) // @size $3B4
  published
    ListBoxThreadSounds: TListBox; // @offset $2F8
    LabelAmbientSound: TLabel; // @offset $2FC
    ListBoxSoundLibrarySamples: TListBox; // @offset $300
    LabelSoundLibrarySounds: TLabel; // @offset $304
    ListBoxAmbientThreads: TListBox; // @offset $308
    LabelAmbientThreads: TLabel; // @offset $30C
    ButtonSoundAdd: TSpeedButton; // @offset $310
    ButtonSoundRemove: TSpeedButton; // @offset $314
    ButtonAddThread: TButton; // @offset $318
    ButtonRemoveThread: TButton; // @offset $31C
    Bevel1: TBevel; // @offset $320
    ButtonSoundLibraryEdit: TSpeedButton; // @offset $324
    PanelThreadOptions: TPanel; // @offset $328
    PanelThread: TPanel; // @offset $32C
    PanelThreadSound: TPanel; // @offset $330
    StaticText1: TStaticText; // @offset $334
    LabelThreadPriority: TLabel; // @offset $338
    EditThreadPriority: TSpinEdit; // @offset $33C
    CheckBoxThreadPlaying: TCheckBox; // @offset $340
    CheckBoxThreadPause: TCheckBox; // @offset $344
    CheckBoxThreadMute: TCheckBox; // @offset $348
    CheckBoxThreadLoopMode: TCheckBox; // @offset $34C
    StaticText2: TStaticText; // @offset $350
    LabelThreadSoundDelay: TLabel; // @offset $354
    EditThreadSoundDelay: TEdit; // @offset $358
    LabelThreadSoundVolume: TLabel; // @offset $35C
    EditThreadSoundVolume: TTrackBar; // @offset $360
    LabelThreadSoundVolumeValue: TLabel; // @offset $364
    EditThreadSoundFrequency: TSpinEdit; // @offset $368
    LabelThreadSoundFrequency: TLabel; // @offset $36C
    LabelThreadName: TLabel; // @offset $370
    EditThreadName: TEdit; // @offset $374
    CheckBoxThreadDeferredDestroy: TCheckBox; // @offset $378
    StaticTextThreadActiveSound: TStaticText; // @offset $37C
    LabelThreadActiveSound: TLabel; // @offset $380
    SpeedButtonThreadSelActiveSound: TSpeedButton; // @offset $384
    LabelLowRange: TLabel; // @offset $388
    CheckBoxUseRange: TCheckBox; // @offset $38C
    EditLowRange: TEdit; // @offset $390
    LabelHighRange: TLabel; // @offset $394
    EditHighRange: TEdit; // @offset $398
    Bevel2: TBevel; // @offset $39C
    ButtonExprort: TButton; // @offset $3A0
    ButtonImport: TButton; // @offset $3A4
    OpenDialog: TOpenDialog; // @offset $3A8
    SaveDialog: TSaveDialog; // @offset $3AC
    procedure ButtonSoundAddClick(Sender: TObject); // @addr $6281AC
    procedure ButtonSoundRemoveClick(Sender: TObject); // @addr $6281F8
    procedure ButtonSoundLibraryEditClick(Sender: TObject); // @addr $628220
    procedure CheckBoxThreadPlayingClick(Sender: TObject); // @addr $62824C
    procedure EditThreadPriorityChange(Sender: TObject); // @addr $628288
    procedure ButtonAddThreadClick(Sender: TObject); // @addr $6285DC
    procedure ButtonRemoveThreadClick(Sender: TObject); // @addr $6285F8
    procedure ListBoxAmbientThreadsClick(Sender: TObject); // @addr $628714
    procedure CheckBoxThreadMuteClick(Sender: TObject); // @addr $62871C
    procedure CheckBoxThreadPauseClick(Sender: TObject); // @addr $628748
    procedure CheckBoxThreadLoopModeClick(Sender: TObject); // @addr $628774
    procedure EditThreadSoundVolumeChange(Sender: TObject); // @addr $6287A0
    procedure EditThreadSoundFrequencyChange(Sender: TObject); // @addr $6288A8
    procedure EditThreadSoundDelayChange(Sender: TObject); // @addr $628974
    procedure ListBoxThreadSoundsClick(Sender: TObject); // @addr $628D40
    procedure EditThreadNameExit(Sender: TObject); // @addr $628D60
    procedure EditThreadNameKeyPress(Sender: TObject; var Key: Char); // @addr $628E04
    procedure CheckBoxThreadDeferredDestroyClick(Sender: TObject); // @addr $628E14
    procedure SpeedButtonThreadSelActiveSoundClick(Sender: TObject); // @addr $628E40
    procedure EditLowRangeChange(Sender: TObject); // @addr $628E74
    procedure EditHighRangeChange(Sender: TObject); // @addr $628EE8
    procedure CheckBoxUseRangeClick(Sender: TObject); // @addr $628F5C
    procedure EditFloatPress(Sender: TObject; var Key: Char); // @addr $628F88
    procedure EditLowRangeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $628F9C
    procedure ButtonExprortClick(Sender: TObject); // @addr $629038
    procedure ButtonImportClick(Sender: TObject); // @addr $6290CC
  private
    FAmbientSound: TXAmbientThreadCollection; // @offset $3B0
  public
    procedure SetAmbientSound(Value: TXAmbientThreadCollection); // @addr $627C30
    procedure EnableThread; // @addr $627C4C
    procedure DisableThread; // @addr $627F8C
    function SelectedThread: TXAmbientThreadItem; // @addr $6282F0
    function SelectedSound: TXSoundItem; // @addr $62832C
    function SelectedSample: TOSWSoundSample; // @addr $628368
    procedure RefreshSounds(Item: TXSoundItem); // @addr $6283A4
    procedure RefreshThreads(Item: TXAmbientThreadItem); // @addr $6284D0
    procedure RefreshSamples; // @addr $628620
    procedure RefreshThread; // @addr $6284B0
    procedure DisableSound; // @addr $628A48
    procedure EnableSound; // @addr $628B68
  published
    property ClassAmbientSound: TXAmbientThreadCollection read FAmbientSound write SetAmbientSound;
  end;

procedure ReleaseFormAmbientSound; // @addr $627C14
function FormAmbientSound: TFormAmbientSound; // @addr $627BF0

var
  vFormAmbientSound: TFormAmbientSound; // @addr $A39460

implementation

uses SysUtils, Math, XProject, frmSoundLibrary, frmTools, OSWSerializer;

{$R *.dfm}

function FormAmbientSound: TFormAmbientSound;
begin
  if vFormAmbientSound = nil then vFormAmbientSound := TFormAmbientSound.Create(nil);
  Result := vFormAmbientSound;
end;

procedure ReleaseFormAmbientSound;
begin
  if vFormAmbientSound <> nil then
  begin
    vFormAmbientSound.Free;
    vFormAmbientSound := nil;
  end;
end;

procedure TFormAmbientSound.SetAmbientSound(Value: TXAmbientThreadCollection);
begin
  FAmbientSound := Value;
  RefreshSamples;
  RefreshThreads(nil);
end;

procedure TFormAmbientSound.EnableThread;
begin
  if SelectedThread <> nil then
  begin
    ButtonSoundRemove.Enabled := True;
    ButtonSoundLibraryEdit.Enabled := True;
    EditThreadName.Text := SelectedThread.FName;
    EditThreadName.Enabled := True;
    CheckBoxThreadPlaying.OnClick := nil;
    CheckBoxThreadPlaying.Checked := SelectedThread.FPlaying;
    CheckBoxThreadPlaying.OnClick := CheckBoxThreadPlayingClick;
    CheckBoxThreadPlaying.Enabled := True;
    CheckBoxThreadDeferredDestroy.OnClick := nil;
    CheckBoxThreadDeferredDestroy.Checked := SelectedThread.FFadeOnClear;
    CheckBoxThreadDeferredDestroy.OnClick := CheckBoxThreadDeferredDestroyClick;
    CheckBoxThreadDeferredDestroy.Enabled := True;
    CheckBoxThreadMute.OnClick := nil;
    CheckBoxThreadMute.Checked := SelectedThread.FMute;
    CheckBoxThreadMute.OnClick := CheckBoxThreadMuteClick;
    CheckBoxThreadMute.Enabled := True;
    CheckBoxThreadPause.OnClick := nil;
    CheckBoxThreadPause.Checked := SelectedThread.FPause;
    CheckBoxThreadPause.OnClick := CheckBoxThreadPauseClick;
    CheckBoxThreadPause.Enabled := True;
    CheckBoxThreadLoopMode.OnClick := nil;
    CheckBoxThreadLoopMode.Checked := SelectedThread.FLoop;
    CheckBoxThreadLoopMode.OnClick := CheckBoxThreadLoopModeClick;
    CheckBoxThreadLoopMode.Enabled := True;
    LabelThreadPriority.Enabled := True;
    EditThreadPriority.Enabled := True;
    EditThreadPriority.OnChange := nil;
    EditThreadPriority.Text := IntToStr(SelectedThread.FPriority);
    EditThreadPriority.OnChange := EditThreadPriorityChange;
    LabelThreadActiveSound.Enabled := True;
    SpeedButtonThreadSelActiveSound.Enabled := True;
    StaticTextThreadActiveSound.Caption := SelectedThread.GetActiveSoundName;
    TXFrmTools.SetValue(CheckBoxUseRange, SelectedThread.FUseRanges);
    CheckBoxUseRange.Enabled := True;
    TXFrmTools.SetValue(EditLowRange, SelectedThread.FLowRange, '%0.4f');
    EditLowRange.Enabled := True;
    TXFrmTools.SetValue(EditHighRange, SelectedThread.FHighRange, '%0.4f');
    EditHighRange.Enabled := True;
    if SelectedSound <> nil then EnableSound else DisableSound;
  end;
end;

procedure TFormAmbientSound.DisableThread;
begin
  ButtonSoundRemove.Enabled := False;
  EditThreadName.Text := '';
  EditThreadName.Enabled := False;
  CheckBoxThreadDeferredDestroy.OnClick := nil;
  CheckBoxThreadDeferredDestroy.Checked := False;
  CheckBoxThreadDeferredDestroy.Enabled := False;
  CheckBoxThreadPlaying.OnClick := nil;
  CheckBoxThreadPlaying.Checked := False;
  CheckBoxThreadPlaying.OnClick := CheckBoxThreadPlayingClick;
  CheckBoxThreadPlaying.Enabled := False;
  CheckBoxThreadMute.OnClick := nil;
  CheckBoxThreadMute.Checked := False;
  CheckBoxThreadMute.OnClick := CheckBoxThreadMuteClick;
  CheckBoxThreadMute.Enabled := False;
  CheckBoxThreadPause.OnClick := nil;
  CheckBoxThreadPause.Checked := False;
  CheckBoxThreadPause.OnClick := CheckBoxThreadPauseClick;
  CheckBoxThreadPause.Enabled := False;
  CheckBoxThreadLoopMode.OnClick := nil;
  CheckBoxThreadLoopMode.Checked := False;
  CheckBoxThreadLoopMode.OnClick := CheckBoxThreadLoopModeClick;
  CheckBoxThreadLoopMode.Enabled := False;
  LabelThreadPriority.Enabled := False;
  EditThreadPriority.OnChange := nil;
  EditThreadPriority.Text := '';
  EditThreadPriority.OnChange := EditThreadPriorityChange;
  EditThreadPriority.Enabled := False;
  LabelThreadActiveSound.Enabled := False;
  SpeedButtonThreadSelActiveSound.Enabled := False;
  StaticTextThreadActiveSound.Caption := '';
  TXFrmTools.SetValue(CheckBoxUseRange, False);
  CheckBoxUseRange.Enabled := False;
  TXFrmTools.SetValue(EditLowRange, 0);
  EditLowRange.Enabled := False;
  TXFrmTools.SetValue(EditHighRange, 0);
  EditHighRange.Enabled := False;
  DisableSound;
end;

procedure TFormAmbientSound.ButtonSoundAddClick(Sender: TObject);
var
  Sound: TXSoundItem;
begin
  if (SelectedThread <> nil) and (SelectedSample <> nil) then
  begin
    Sound := SelectedThread.FSounds.Add('');
    Sound.SoundName := SelectedSample.Name;
    RefreshSounds(Sound);
  end;
end;

procedure TFormAmbientSound.ButtonSoundRemoveClick(Sender: TObject);
begin
  if SelectedSound <> nil then
  begin
    SelectedSound.Free;
    RefreshSounds(nil);
  end;
end;

procedure TFormAmbientSound.ButtonSoundLibraryEditClick(Sender: TObject);
begin
  FormSoundLibrary.ClassSoundLibrary := FAmbientSound.FLibrary;
  FormSoundLibrary.ShowModal;
  RefreshSamples;
end;

procedure TFormAmbientSound.CheckBoxThreadPlayingClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.SetPlaying(CheckBoxThreadPlaying.Checked, False, 0);
    RefreshThreads(nil);
  end;
end;

procedure TFormAmbientSound.EditThreadPriorityChange(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.SetPriority(StrToIntDef(EditThreadPriority.Text, 0));
end;

function TFormAmbientSound.SelectedThread: TXAmbientThreadItem;
begin
  Result := nil;
  if ListBoxAmbientThreads.ItemIndex >= 0 then
    Result := TXAmbientThreadItem(ListBoxAmbientThreads.Items.Objects[ListBoxAmbientThreads.ItemIndex]);
end;

function TFormAmbientSound.SelectedSound: TXSoundItem;
begin
  Result := nil;
  if ListBoxThreadSounds.ItemIndex >= 0 then
    Result := TXSoundItem(ListBoxThreadSounds.Items.Objects[ListBoxThreadSounds.ItemIndex]);
end;

function TFormAmbientSound.SelectedSample: TOSWSoundSample;
begin
  Result := nil;
  if ListBoxSoundLibrarySamples.ItemIndex >= 0 then
    Result := TOSWSoundSample(ListBoxSoundLibrarySamples.Items.Objects[ListBoxSoundLibrarySamples.ItemIndex]);
end;

procedure TFormAmbientSound.RefreshSounds(Item: TXSoundItem);
var
  Index, Top, I: Integer;
  Thread: TXAmbientThreadItem;
begin
  Top := ListBoxThreadSounds.TopIndex;
  if Item <> nil then Index := Item.Index
  else Index := ListBoxThreadSounds.ItemIndex;
  Index := Math.Max(0, Index);
  ListBoxThreadSounds.Items.BeginUpdate;
  ListBoxThreadSounds.Clear;
  Thread := SelectedThread;
  if Thread <> nil then
    for I := 0 to Thread.FSounds.Count - 1 do
      ListBoxThreadSounds.AddItem(Thread.FSounds.GetItems(I).SoundName, Thread.FSounds.GetItems(I));
  ListBoxThreadSounds.ItemIndex := Math.Min(Index, ListBoxThreadSounds.Count - 1);
  ListBoxThreadSounds.TopIndex := Top;
  ListBoxThreadSounds.Items.EndUpdate;
  RefreshThread;
end;

procedure TFormAmbientSound.RefreshThread;
begin
  if SelectedThread <> nil then EnableThread else DisableThread;
end;

procedure TFormAmbientSound.RefreshThreads(Item: TXAmbientThreadItem);
var
  Index, Top, I: Integer;
begin
  Top := ListBoxAmbientThreads.TopIndex;
  if Item <> nil then Index := Item.GetIndex
  else Index := ListBoxAmbientThreads.ItemIndex;
  Index := Math.Max(0, Index);
  ListBoxAmbientThreads.Items.BeginUpdate;
  ListBoxAmbientThreads.Clear;
  if FAmbientSound <> nil then
    for I := 0 to FAmbientSound.GetCount - 1 do
      ListBoxAmbientThreads.AddItem(FAmbientSound.GetItem(I).FName, FAmbientSound.GetItem(I));
  ListBoxAmbientThreads.ItemIndex := Math.Min(Index, ListBoxAmbientThreads.Count - 1);
  ListBoxAmbientThreads.TopIndex := Top;
  ListBoxAmbientThreads.Items.EndUpdate;
  RefreshSounds(nil);
end;

procedure TFormAmbientSound.ButtonAddThreadClick(Sender: TObject);
begin
  RefreshThreads(FAmbientSound.AddThread(''));
end;

procedure TFormAmbientSound.ButtonRemoveThreadClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.Free;
    RefreshThreads(nil);
  end;
end;

procedure TFormAmbientSound.RefreshSamples;
var
  Index, Top, I: Integer;
begin
  Top := ListBoxSoundLibrarySamples.TopIndex;
  Index := Math.Max(0, ListBoxSoundLibrarySamples.ItemIndex);
  ListBoxSoundLibrarySamples.Items.BeginUpdate;
  ListBoxSoundLibrarySamples.Clear;
  if FAmbientSound <> nil then
    for I := 0 to FAmbientSound.FLibrary.Count - 1 do
      ListBoxSoundLibrarySamples.AddItem(FAmbientSound.FLibrary.GetSoundSample(I).Name, FAmbientSound.FLibrary.GetSoundSample(I));
  ListBoxSoundLibrarySamples.ItemIndex := Math.Min(Index, ListBoxSoundLibrarySamples.Count - 1);
  ListBoxSoundLibrarySamples.TopIndex := Top;
  ListBoxSoundLibrarySamples.Items.EndUpdate;
end;

procedure TFormAmbientSound.ListBoxAmbientThreadsClick(Sender: TObject);
begin
  RefreshSounds(nil);
end;

procedure TFormAmbientSound.CheckBoxThreadMuteClick(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.SetMute(CheckBoxThreadMute.Checked);
end;

procedure TFormAmbientSound.CheckBoxThreadPauseClick(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.SetPause(CheckBoxThreadPause.Checked);
end;

procedure TFormAmbientSound.CheckBoxThreadLoopModeClick(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.SetLoops(CheckBoxThreadLoopMode.Checked);
end;

procedure TFormAmbientSound.EditThreadSoundVolumeChange(Sender: TObject);
var
  I: Integer;
  Sound: TXSoundItem;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
    begin
      Sound := TXSoundItem(ListBoxThreadSounds.Items.Objects[I]);
      Sound.Volume := EditThreadSoundVolume.Position / EditThreadSoundVolume.Max;
      LabelThreadSoundVolumeValue.Caption := IntToStr(EditThreadSoundVolume.Position) + '%';
    end;
end;

procedure TFormAmbientSound.EditThreadSoundFrequencyChange(Sender: TObject);
var
  I: Integer;
  Sound: TXSoundItem;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
    begin
      Sound := TXSoundItem(ListBoxThreadSounds.Items.Objects[I]);
      Sound.Frequency := StrToIntDef(EditThreadSoundFrequency.Text, -1);
    end;
end;

procedure TFormAmbientSound.EditThreadSoundDelayChange(Sender: TObject);
var
  I: Integer;
  Sound: TXSoundItem;
begin
  for I := 0 to ListBoxThreadSounds.Count - 1 do
    if ListBoxThreadSounds.Selected[I] or
      ((I = ListBoxThreadSounds.ItemIndex) and (ListBoxThreadSounds.SelCount <= 1)) then
    begin
      Sound := TXSoundItem(ListBoxThreadSounds.Items.Objects[I]);
      Sound.Delay := StrToFloatDef(EditThreadSoundDelay.Text, 0);
    end;
end;

procedure TFormAmbientSound.DisableSound;
begin
  EditThreadSoundVolume.Enabled := False;
  EditThreadSoundVolume.OnChange := nil;
  EditThreadSoundVolume.Position := 0;
  EditThreadSoundVolume.OnChange := EditThreadSoundVolumeChange;
  LabelThreadSoundVolume.Enabled := False;
  LabelThreadSoundVolumeValue.Enabled := False;
  LabelThreadSoundVolumeValue.Caption := '0%';
  LabelThreadSoundFrequency.Enabled := False;
  EditThreadSoundFrequency.Enabled := False;
  EditThreadSoundFrequency.OnChange := nil;
  EditThreadSoundFrequency.Value := 0;
  EditThreadSoundFrequency.OnChange := EditThreadSoundFrequencyChange;
  LabelThreadSoundDelay.Enabled := False;
  EditThreadSoundDelay.Enabled := False;
  EditThreadSoundDelay.OnChange := nil;
  EditThreadSoundDelay.Text := '0';
  EditThreadSoundDelay.OnChange := EditThreadSoundDelayChange;
end;

procedure TFormAmbientSound.EnableSound;
begin
  EditThreadSoundVolume.Enabled := True;
  EditThreadSoundVolume.OnChange := nil;
  EditThreadSoundVolume.Position := Round(SelectedSound.Volume * EditThreadSoundVolume.Max);
  EditThreadSoundVolume.OnChange := EditThreadSoundVolumeChange;
  LabelThreadSoundVolume.Enabled := True;
  LabelThreadSoundVolumeValue.Enabled := True;
  LabelThreadSoundVolumeValue.Caption := IntToStr(EditThreadSoundVolume.Position) + '%';
  LabelThreadSoundFrequency.Enabled := True;
  EditThreadSoundFrequency.Enabled := True;
  EditThreadSoundFrequency.OnChange := nil;
  EditThreadSoundFrequency.Value := SelectedSound.Frequency;
  EditThreadSoundFrequency.OnChange := EditThreadSoundFrequencyChange;
  LabelThreadSoundDelay.Enabled := True;
  EditThreadSoundDelay.Enabled := True;
  EditThreadSoundDelay.OnChange := nil;
  EditThreadSoundDelay.Text := Format('%0.3f', [SelectedSound.Delay]);
  EditThreadSoundDelay.OnChange := EditThreadSoundDelayChange;
end;

procedure TFormAmbientSound.ListBoxThreadSoundsClick(Sender: TObject);
begin
  if SelectedSound <> nil then EnableSound else DisableSound;
end;

procedure TFormAmbientSound.EditThreadNameExit(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.FName := Trim(EditThreadName.Text);
    ListBoxAmbientThreads.Items[ListBoxAmbientThreads.ItemIndex] := SelectedThread.FName;
  end;
end;

procedure TFormAmbientSound.EditThreadNameKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    EditThreadNameExit(Sender);
  end;
end;

procedure TFormAmbientSound.CheckBoxThreadDeferredDestroyClick(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.FFadeOnClear := CheckBoxThreadDeferredDestroy.Checked;
end;

procedure TFormAmbientSound.SpeedButtonThreadSelActiveSoundClick(Sender: TObject);
begin
  if SelectedThread <> nil then
  begin
    SelectedThread.SetActiveSoundIndex(ListBoxThreadSounds.ItemIndex);
    EnableThread;
  end;
end;

procedure TFormAmbientSound.EditLowRangeChange(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.FLowRange := StrToFloatDef(EditLowRange.Text, -100);
end;

procedure TFormAmbientSound.EditHighRangeChange(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.FHighRange := StrToFloatDef(EditHighRange.Text, 100);
end;

procedure TFormAmbientSound.CheckBoxUseRangeClick(Sender: TObject);
begin
  if SelectedThread <> nil then SelectedThread.SetUseRange(CheckBoxUseRange.Checked);
end;

procedure TFormAmbientSound.EditFloatPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '-', '.'] then Key := DecimalSeparator;
end;

procedure TFormAmbientSound.EditLowRangeMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbLeft) and (ssCtrl in Shift) then
    TEdit(Sender).Text := Format('%0.3f', [TXProject(FAmbientSound.FProject).Camera.GetCurrentTrnHeight]);
end;

procedure TFormAmbientSound.ButtonExprortClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if SaveDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    FAmbientSound.SaveToStruct(Parser.AddSection(nil, '', '', ''));
    Parser.SaveToFile(SaveDialog.FileName);
    Parser.Free;
  end;
end;

procedure TFormAmbientSound.ButtonImportClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    if Parser.LoadFromFile(OpenDialog.FileName) then
      FAmbientSound.LoadFromStruct(Parser.GetSection(0));
    Parser.Free;
    SetAmbientSound(FAmbientSound);
  end;
end;

initialization
finalization
  ReleaseFormAmbientSound;
end.
