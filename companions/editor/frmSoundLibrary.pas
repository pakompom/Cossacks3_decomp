unit frmSoundLibrary;

interface

uses Classes, Controls, Dialogs, Forms, Menus, StdCtrls, XSoundLibrary;

type
  TFormSoundLibrary = class(TForm) // @size $398
  published
    MainMenuSoundLibrary: TMainMenu; // @offset $2F8
    MainMenuSoundLibraryFile: TMenuItem; // @offset $2FC
    MainMenuSoundLibraryOpen: TMenuItem; // @offset $300
    MainMenuSoundLibrarySaveAs: TMenuItem; // @offset $304
    OpenDialogSoundLibrary: TOpenDialog; // @offset $308
    SaveDialogSoundLibrary: TSaveDialog; // @offset $30C
    ListBoxSoundLibrary: TListBox; // @offset $310
    LabelSound: TLabel; // @offset $314
    ButtonSoundNameAdd: TButton; // @offset $318
    ButtonSoundNameRemove: TButton; // @offset $31C
    LabelSoundPath: TLabel; // @offset $320
    EditSoundPath: TEdit; // @offset $324
    LabelSoundDefPriority: TLabel; // @offset $328
    EditSoundDefPriority: TEdit; // @offset $32C
    LabelSoundDefVolume: TLabel; // @offset $330
    EditSoundDefVolume: TEdit; // @offset $334
    LabelSoundDefMinDistance: TLabel; // @offset $338
    EditSoundDefMinDistance: TEdit; // @offset $33C
    LabelSoundDefMaxDistance: TLabel; // @offset $340
    EditSoundDefMaxDistance: TEdit; // @offset $344
    LabelSoundDefInsideConeAngle: TLabel; // @offset $348
    EditSoundDefInsideConeAngle: TEdit; // @offset $34C
    LabelSoundDefOutsideConeAngle: TLabel; // @offset $350
    EditSoundDefOutsideConeAngle: TEdit; // @offset $354
    LabelSoundDefConeOutsideVolume: TLabel; // @offset $358
    EditSoundDefConeOutsideVolume: TEdit; // @offset $35C
    LabelSoundDefNbLoops: TLabel; // @offset $360
    EditSoundDefNbLoops: TEdit; // @offset $364
    LabelSoundDefFrequency: TLabel; // @offset $368
    EditSoundDefFrequency: TEdit; // @offset $36C
    LabelSoundName: TLabel; // @offset $370
    EditSoundName: TEdit; // @offset $374
    CheckBoxDefKillSndOutOfRad: TCheckBox; // @offset $378
    LabelVolumeMode: TLabel; // @offset $37C
    ComboBoxVolumeMode: TComboBox; // @offset $380
    LabelSoundDefRandomOffset: TLabel; // @offset $384
    EditSoundDefRandomOffset: TEdit; // @offset $388
    procedure MainMenuSoundLibraryOpenClick(Sender: TObject); // @addr $623CE4
    procedure MainMenuSoundLibrarySaveAsClick(Sender: TObject); // @addr $623E00
    procedure ButtonSoundNameAddClick(Sender: TObject); // @addr $623E08
    procedure ListBoxSoundLibraryClick(Sender: TObject); // @addr $623EF4
    procedure ButtonSoundNameRemoveClick(Sender: TObject); // @addr $623F40
    procedure EditSoundPathChange(Sender: TObject); // @addr $623F90
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $62401C
    procedure EditSoundDefPriorityChange(Sender: TObject); // @addr $62408C
    procedure EditSoundDefVolumeChange(Sender: TObject); // @addr $624120
    procedure EditSoundDefMinDistanceChange(Sender: TObject); // @addr $6241BC
    procedure EditSoundDefMaxDistanceChange(Sender: TObject); // @addr $624258
    procedure EditSoundDefInsideConeAngleChange(Sender: TObject); // @addr $6242F4
    procedure EditSoundDefOutsideConeAngleChange(Sender: TObject); // @addr $624390
    procedure EditSoundDefConeOutsideVolumeChange(Sender: TObject); // @addr $62442C
    procedure EditSoundDefNbLoopsChange(Sender: TObject); // @addr $6244C0
    procedure EditSoundDefFrequencyChange(Sender: TObject); // @addr $624554
    procedure EditSoundNameChange(Sender: TObject); // @addr $6245E4
    procedure CheckBoxDefKillSndOutOfRadClick(Sender: TObject); // @addr $6246A8
    procedure ComboBoxVolumeModeChange(Sender: TObject); // @addr $6246F8
    procedure FormCreate(Sender: TObject); // @addr $62475C
    procedure EditSoundDefRandomOffsetChange(Sender: TObject); // @addr $624798
  private
    FSoundLibrary: TXSoundLibrary; // @offset $38C
    FFileName: string; // @offset $390
    FChanged: Boolean; // @offset $394
    procedure SetSoundLibrary(Value: TXSoundLibrary); // @addr $6230E8
    procedure RefreshList; // @addr $623114
    procedure EnableEdits; // @addr $623168
    procedure DisableEdits; // @addr $6237E0
    procedure SaveAs; // @addr $623BBC
    procedure Save; // @addr $623CCC
  published
    property ClassSoundLibrary: TXSoundLibrary read FSoundLibrary write SetSoundLibrary;
    property Filename: String read FFileName write FFileName;
  end;

function FormSoundLibrary: TFormSoundLibrary; // @addr $6230A8
procedure ReleaseFormSoundLibrary; // @addr $6230CC

var
  VFormSoundLibrary: TFormSoundLibrary; // @addr $A39450

implementation

uses Windows, SysUtils, OSWSound, frmTools;

{$R *.dfm}

function FormSoundLibrary: TFormSoundLibrary;
begin
  if VFormSoundLibrary = nil then VFormSoundLibrary := TFormSoundLibrary.Create(nil);
  Result := VFormSoundLibrary;
end;

procedure ReleaseFormSoundLibrary;
begin
  if VFormSoundLibrary <> nil then
  begin
    VFormSoundLibrary.Free;
    VFormSoundLibrary := nil;
  end;
end;

procedure TFormSoundLibrary.SetSoundLibrary(Value: TXSoundLibrary);
begin
  FSoundLibrary := Value;
  if FSoundLibrary <> nil then
  begin
    MainMenuSoundLibrarySaveAs.Enabled := False;
    RefreshList;
    DisableEdits;
  end;
end;

procedure TFormSoundLibrary.RefreshList;
var
  I: Integer;
begin
  ListBoxSoundLibrary.Clear;
  for I := 0 to ClassSoundLibrary.Count - 1 do
    ListBoxSoundLibrary.Items.Add(ClassSoundLibrary.GetSoundSample(I).Name);
end;

procedure TFormSoundLibrary.EnableEdits;
begin
  ButtonSoundNameRemove.Enabled := True;
  CheckBoxDefKillSndOutOfRad.Enabled := True;
  CheckBoxDefKillSndOutOfRad.OnClick := nil;
  CheckBoxDefKillSndOutOfRad.Checked := ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefKillSndOutOfRad;
  CheckBoxDefKillSndOutOfRad.OnClick := CheckBoxDefKillSndOutOfRadClick;
  EditSoundDefRandomOffset.Enabled := True;
  EditSoundDefRandomOffset.OnChange := nil;
  EditSoundDefRandomOffset.Text := IntToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefRandomOffset);
  EditSoundDefRandomOffset.OnChange := EditSoundDefRandomOffsetChange;
  TXFrmTools.SetValue(ComboBoxVolumeMode, Ord(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).VolumeGroup));
  ComboBoxVolumeMode.Enabled := True;
  LabelVolumeMode.Enabled := True;
  LabelSoundName.Enabled := True;
  EditSoundName.Enabled := True;
  EditSoundName.OnChange := nil;
  EditSoundName.Text := ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).Name;
  EditSoundName.OnChange := EditSoundNameChange;
  LabelSoundPath.Enabled := True;
  EditSoundPath.Enabled := True;
  EditSoundPath.OnChange := nil;
  EditSoundPath.Text := ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).Path;
  EditSoundPath.OnChange := EditSoundPathChange;
  LabelSoundDefPriority.Enabled := True;
  EditSoundDefPriority.Enabled := True;
  EditSoundDefPriority.OnChange := nil;
  EditSoundDefPriority.Text := IntToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefPriority);
  EditSoundDefPriority.OnChange := EditSoundDefPriorityChange;
  LabelSoundDefVolume.Enabled := True;
  EditSoundDefVolume.Enabled := True;
  EditSoundDefVolume.OnChange := nil;
  EditSoundDefVolume.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefVolume);
  EditSoundDefVolume.OnChange := EditSoundDefVolumeChange;
  LabelSoundDefMinDistance.Enabled := True;
  EditSoundDefMinDistance.Enabled := True;
  EditSoundDefMinDistance.OnChange := nil;
  EditSoundDefMinDistance.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefMinDistance);
  EditSoundDefMinDistance.OnChange := EditSoundDefMinDistanceChange;
  LabelSoundDefMaxDistance.Enabled := True;
  EditSoundDefMaxDistance.Enabled := True;
  EditSoundDefMaxDistance.OnChange := nil;
  EditSoundDefMaxDistance.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefMaxDistance);
  EditSoundDefMaxDistance.OnChange := EditSoundDefMaxDistanceChange;
  LabelSoundDefInsideConeAngle.Enabled := True;
  EditSoundDefInsideConeAngle.Enabled := True;
  EditSoundDefInsideConeAngle.OnChange := nil;
  EditSoundDefInsideConeAngle.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefInsideConeAngle);
  EditSoundDefInsideConeAngle.OnChange := EditSoundDefInsideConeAngleChange;
  LabelSoundDefOutsideConeAngle.Enabled := True;
  EditSoundDefOutsideConeAngle.Enabled := True;
  EditSoundDefOutsideConeAngle.OnChange := nil;
  EditSoundDefOutsideConeAngle.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefOutsideConeAngle);
  EditSoundDefOutsideConeAngle.OnChange := EditSoundDefOutsideConeAngleChange;
  LabelSoundDefConeOutsideVolume.Enabled := True;
  EditSoundDefConeOutsideVolume.Enabled := True;
  EditSoundDefConeOutsideVolume.OnChange := nil;
  EditSoundDefConeOutsideVolume.Text := FloatToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefConeOutsideVolume);
  EditSoundDefConeOutsideVolume.OnChange := EditSoundDefConeOutsideVolumeChange;
  LabelSoundDefNbLoops.Enabled := True;
  EditSoundDefNbLoops.Enabled := True;
  EditSoundDefNbLoops.OnChange := nil;
  EditSoundDefNbLoops.Text := IntToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefNbLoops);
  EditSoundDefNbLoops.OnChange := EditSoundDefNbLoopsChange;
  LabelSoundDefFrequency.Enabled := True;
  EditSoundDefFrequency.Enabled := True;
  EditSoundDefFrequency.OnChange := nil;
  EditSoundDefFrequency.Text := IntToStr(ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefFrequency);
  EditSoundDefFrequency.OnChange := EditSoundDefFrequencyChange;
end;

procedure TFormSoundLibrary.DisableEdits;
begin
  ButtonSoundNameRemove.Enabled := False;
  CheckBoxDefKillSndOutOfRad.Enabled := False;
  CheckBoxDefKillSndOutOfRad.OnClick := nil;
  CheckBoxDefKillSndOutOfRad.Checked := False;
  CheckBoxDefKillSndOutOfRad.OnClick := CheckBoxDefKillSndOutOfRadClick;
  EditSoundDefRandomOffset.Enabled := False;
  EditSoundDefRandomOffset.OnChange := nil;
  EditSoundDefRandomOffset.Text := '0';
  EditSoundDefRandomOffset.OnChange := EditSoundDefRandomOffsetChange;
  TXFrmTools.SetValue(ComboBoxVolumeMode, 0);
  ComboBoxVolumeMode.Enabled := False;
  LabelVolumeMode.Enabled := False;
  LabelSoundName.Enabled := False;
  EditSoundName.OnChange := nil;
  EditSoundName.Text := '';
  EditSoundName.OnChange := EditSoundNameChange;
  EditSoundName.Enabled := False;
  LabelSoundPath.Enabled := False;
  EditSoundPath.OnChange := nil;
  EditSoundPath.Text := '';
  EditSoundPath.OnChange := EditSoundPathChange;
  EditSoundPath.Enabled := False;
  LabelSoundDefPriority.Enabled := False;
  EditSoundDefPriority.OnChange := nil;
  EditSoundDefPriority.Text := '';
  EditSoundDefPriority.OnChange := EditSoundDefPriorityChange;
  EditSoundDefPriority.Enabled := False;
  LabelSoundDefVolume.Enabled := False;
  EditSoundDefVolume.OnChange := nil;
  EditSoundDefVolume.Text := '';
  EditSoundDefVolume.OnChange := EditSoundDefVolumeChange;
  EditSoundDefVolume.Enabled := False;
  LabelSoundDefMinDistance.Enabled := False;
  EditSoundDefMinDistance.OnChange := nil;
  EditSoundDefMinDistance.Text := '';
  EditSoundDefMinDistance.OnChange := EditSoundDefMinDistanceChange;
  EditSoundDefMinDistance.Enabled := False;
  LabelSoundDefMaxDistance.Enabled := False;
  EditSoundDefMaxDistance.OnChange := nil;
  EditSoundDefMaxDistance.Text := '';
  EditSoundDefMaxDistance.OnChange := EditSoundDefMaxDistanceChange;
  EditSoundDefMaxDistance.Enabled := False;
  LabelSoundDefInsideConeAngle.Enabled := False;
  EditSoundDefInsideConeAngle.OnChange := nil;
  EditSoundDefInsideConeAngle.Text := '';
  EditSoundDefInsideConeAngle.OnChange := EditSoundDefInsideConeAngleChange;
  EditSoundDefInsideConeAngle.Enabled := False;
  LabelSoundDefOutsideConeAngle.Enabled := False;
  EditSoundDefOutsideConeAngle.OnChange := nil;
  EditSoundDefOutsideConeAngle.Text := '';
  EditSoundDefOutsideConeAngle.OnChange := EditSoundDefOutsideConeAngleChange;
  EditSoundDefOutsideConeAngle.Enabled := False;
  LabelSoundDefConeOutsideVolume.Enabled := False;
  EditSoundDefConeOutsideVolume.OnChange := nil;
  EditSoundDefConeOutsideVolume.Text := '';
  EditSoundDefConeOutsideVolume.OnChange := EditSoundDefConeOutsideVolumeChange;
  EditSoundDefConeOutsideVolume.Enabled := False;
  LabelSoundDefNbLoops.Enabled := False;
  EditSoundDefNbLoops.OnChange := nil;
  EditSoundDefNbLoops.Text := '';
  EditSoundDefNbLoops.OnChange := EditSoundDefNbLoopsChange;
  EditSoundDefNbLoops.Enabled := False;
  LabelSoundDefFrequency.Enabled := False;
  EditSoundDefFrequency.OnChange := nil;
  EditSoundDefFrequency.Text := '';
  EditSoundDefFrequency.OnChange := EditSoundDefFrequencyChange;
  EditSoundDefFrequency.Enabled := False;
end;

procedure TFormSoundLibrary.SaveAs;
var
  Dir: string;
begin
  if (ClassSoundLibrary <> nil) and SaveDialogSoundLibrary.Execute then
  begin
    FFileName := SaveDialogSoundLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    ClassSoundLibrary.SaveToFile(FFileName);
    SetSoundLibrary(ClassSoundLibrary);
  end;
end;

procedure TFormSoundLibrary.Save;
begin
  if ClassSoundLibrary <> nil then ClassSoundLibrary.SaveToFile(FFileName);
end;

procedure TFormSoundLibrary.MainMenuSoundLibraryOpenClick(Sender: TObject);
var
  Dir: string;
begin
  if (ClassSoundLibrary <> nil) and OpenDialogSoundLibrary.Execute then
  begin
    FFileName := OpenDialogSoundLibrary.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    ClassSoundLibrary.LoadFromFile(FFileName);
    SetSoundLibrary(ClassSoundLibrary);
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.MainMenuSoundLibrarySaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormSoundLibrary.ButtonSoundNameAddClick(Sender: TObject);
var
  ItemName: string;
begin
  if ClassSoundLibrary <> nil then ItemName := 'Default String';
  if InputQuery('Input Box', 'Prompt', ItemName) then
  begin
    ClassSoundLibrary.FSamples.Add;
    ClassSoundLibrary.GetSoundSample(ClassSoundLibrary.Count - 1).Name := ItemName;
    RefreshList;
    MainMenuSoundLibrarySaveAs.Enabled := True;
    FChanged := True;
  end;
end;

procedure TFormSoundLibrary.ListBoxSoundLibraryClick(Sender: TObject);
begin
  if (ClassSoundLibrary <> nil) and (ListBoxSoundLibrary.ItemIndex >= 0) and
     (ListBoxSoundLibrary.ItemIndex < ListBoxSoundLibrary.Count) then EnableEdits;
end;

procedure TFormSoundLibrary.ButtonSoundNameRemoveClick(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    FChanged := True;
    ClassSoundLibrary.FSamples.Delete(ListBoxSoundLibrary.ItemIndex);
    RefreshList;
    DisableEdits;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundPathChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).Path := EditSoundPath.Text;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (ClassSoundLibrary <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

procedure TFormSoundLibrary.EditSoundDefPriorityChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefPriority := StrToIntDef(EditSoundDefPriority.Text, 100);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefVolumeChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefVolume := StrToFloatDef(EditSoundDefVolume.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefMinDistanceChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefMinDistance := StrToFloatDef(EditSoundDefMinDistance.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefMaxDistanceChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefMaxDistance := StrToFloatDef(EditSoundDefMaxDistance.Text, 100);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefInsideConeAngleChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefInsideConeAngle := StrToFloatDef(EditSoundDefInsideConeAngle.Text, 360);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefOutsideConeAngleChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefOutsideConeAngle := StrToFloatDef(EditSoundDefOutsideConeAngle.Text, 360);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefConeOutsideVolumeChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefConeOutsideVolume := StrToFloatDef(EditSoundDefConeOutsideVolume.Text, 0);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefNbLoopsChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefNbLoops := StrToIntDef(EditSoundDefNbLoops.Text, 1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundDefFrequencyChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefFrequency := StrToIntDef(EditSoundDefFrequency.Text, -1);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.EditSoundNameChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).Name := EditSoundName.Text;
    ListBoxSoundLibrary.Items[ListBoxSoundLibrary.ItemIndex] := EditSoundName.Text;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.CheckBoxDefKillSndOutOfRadClick(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefKillSndOutOfRad := CheckBoxDefKillSndOutOfRad.Checked;
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.ComboBoxVolumeModeChange(Sender: TObject);
begin
  if (ClassSoundLibrary <> nil) and (ComboBoxVolumeMode.ItemIndex >= 0) then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).VolumeGroup := TOSWSoundVolumeGroup(ComboBoxVolumeMode.ItemIndex);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

procedure TFormSoundLibrary.FormCreate(Sender: TObject);
var
  Group: TOSWSoundVolumeGroup;
begin
  ComboBoxVolumeMode.Clear;
  for Group := Low(TOSWSoundVolumeGroup) to High(TOSWSoundVolumeGroup) do
    ComboBoxVolumeMode.Items.Add(cTOSWSoundVolumeGroup[Group]);
end;

procedure TFormSoundLibrary.EditSoundDefRandomOffsetChange(Sender: TObject);
begin
  if ClassSoundLibrary <> nil then
  begin
    ClassSoundLibrary.GetSoundSample(ListBoxSoundLibrary.ItemIndex).DefRandomOffset := StrToIntDef(EditSoundDefRandomOffset.Text, 0);
    FChanged := True;
    MainMenuSoundLibrarySaveAs.Enabled := True;
  end;
end;

initialization
finalization
  ReleaseFormSoundLibrary;

end.
