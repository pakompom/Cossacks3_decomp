unit frmAnimationEditor;

interface

uses Classes, Controls, Forms, StdCtrls, Menus, Dialogs, XBaseActor;

type
  TFrmAnimations = class(TForm) // @size $354
  published
    MainMenuAnimations: TMainMenu; // @offset $2F8
    AnimationsFile: TMenuItem; // @offset $2FC
    AnimationsSaveAs: TMenuItem; // @offset $300
    OpenDialogAnimations: TOpenDialog; // @offset $304
    SaveDialogAnimations: TSaveDialog; // @offset $308
    OpenAnimations: TMenuItem; // @offset $30C
    EditAnimationsName: TEdit; // @offset $310
    LabelAnimations: TLabel; // @offset $314
    LabelAnimationsName: TLabel; // @offset $318
    ListBoxAnimations: TListBox; // @offset $31C
    EditStartFrameAnimations: TEdit; // @offset $320
    EditEndFrameAnimations: TEdit; // @offset $324
    LabelStartFrameAnimations: TLabel; // @offset $328
    LabelEndFrameAnimations: TLabel; // @offset $32C
    ButtonAddAnimations: TButton; // @offset $330
    ButtonRemoveAnimations: TButton; // @offset $334
    LabelAddAnimations: TLabel; // @offset $338
    LabelRemoveAnimations: TLabel; // @offset $33C
    LabelAAGroup: TLabel; // @offset $340
    EditAAGroup: TEdit; // @offset $344
    procedure AnimationsOpenClick(Sender: TObject); // @addr $68862C
    procedure EditAnimationsNameChange(Sender: TObject); // @addr $68873C
    procedure ListBoxAnimationsClick(Sender: TObject); // @addr $68884C
    procedure EditRangeFrameAnimationsChange(Sender: TObject); // @addr $688A48
    procedure ButtonAddAnimationsClick(Sender: TObject); // @addr $688CB0
    procedure ButtonRemoveAnimationsClick(Sender: TObject); // @addr $688D8C
    procedure AnimationsSaveAsClick(Sender: TObject); // @addr $688DCC
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $688E18
    procedure EditAAGroupChange(Sender: TObject); // @addr $688B9C
  private
    FAnimations: TXAnimations; // @offset $348
    FChanged: Boolean; // @offset $34C
    FFileName: AnsiString; // @offset $350
    procedure SaveAs; // @addr $6882A0
    procedure Save; // @addr $688394
    procedure UpdateList; // @addr $6883B0
    procedure DisableEditors; // @addr $688454
    procedure EnableEditors; // @addr $688580
    procedure SetAnimations(Value: TXAnimations); // @addr $6885F0
  published
    property Animations: TXAnimations read FAnimations write SetAnimations;
    property Changed: Boolean read FChanged write FChanged;
    property FileName: AnsiString read FFileName write FFileName;
  end;

var
  FrmAnimations: TFrmAnimations; // @addr $A39AB8

function AnimationsForm: TFrmAnimations; // @addr $688260
procedure ReleaseAnimationsForm; // @addr $688284

implementation

uses Windows, SysUtils;

{$R *.dfm}

function AnimationsForm: TFrmAnimations;
begin
  if FrmAnimations = nil then FrmAnimations := TFrmAnimations.Create(nil);
  Result := FrmAnimations;
end;

procedure ReleaseAnimationsForm;
begin
  if FrmAnimations <> nil then
  begin
    FrmAnimations.Free;
    FrmAnimations := nil;
  end;
end;

procedure TFrmAnimations.SaveAs;
var
  Path: AnsiString;
begin
  if SaveDialogAnimations.Execute then
  begin
    FFileName := SaveDialogAnimations.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FAnimations.SaveToFile(FFileName);
  end;
end;

procedure TFrmAnimations.Save;
begin
  if FrmAnimations <> nil then FAnimations.SaveToFile(FFileName);
end;

procedure TFrmAnimations.UpdateList;
var
  I: Integer;
begin
  if FrmAnimations <> nil then
  begin
    ListBoxAnimations.Clear;
    for I := 0 to FAnimations.Count - 1 do
      ListBoxAnimations.Items.Add(FAnimations.GetItems(I).GetDisplayName);
  end;
end;

procedure TFrmAnimations.DisableEditors;
begin
  LabelAnimationsName.Enabled := False;
  EditAnimationsName.OnChange := nil;
  EditAnimationsName.Text := '';
  EditAnimationsName.OnChange := EditAnimationsNameChange;
  EditAnimationsName.Enabled := False;
  LabelStartFrameAnimations.Enabled := False;
  EditStartFrameAnimations.OnChange := nil;
  EditStartFrameAnimations.Text := '';
  EditStartFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
  EditStartFrameAnimations.Enabled := False;
  LabelEndFrameAnimations.Enabled := False;
  EditEndFrameAnimations.OnChange := nil;
  EditEndFrameAnimations.Text := '';
  EditEndFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
  EditAAGroup.OnChange := nil;
  EditAAGroup.Text := '';
  EditAAGroup.OnChange := EditAAGroupChange;
  EditEndFrameAnimations.Enabled := False;
  ButtonRemoveAnimations.Enabled := False;
  LabelRemoveAnimations.Enabled := False;
end;

procedure TFrmAnimations.EnableEditors;
begin
  LabelAnimationsName.Enabled := True;
  EditAnimationsName.Enabled := True;
  LabelStartFrameAnimations.Enabled := True;
  EditStartFrameAnimations.Enabled := True;
  LabelEndFrameAnimations.Enabled := True;
  EditEndFrameAnimations.Enabled := True;
  ButtonRemoveAnimations.Enabled := True;
  LabelRemoveAnimations.Enabled := True;
end;

procedure TFrmAnimations.SetAnimations(Value: TXAnimations);
begin
  FAnimations := Value;
  if FrmAnimations <> nil then
  begin
    FFileName := FAnimations.FileName;
    FChanged := False;
    UpdateList;
    DisableEditors;
  end;
end;

procedure TFrmAnimations.AnimationsOpenClick(Sender: TObject);
var
  Path: AnsiString;
begin
  if (FrmAnimations <> nil) and OpenDialogAnimations.Execute then
  begin
    DisableEditors;
    FFileName := OpenDialogAnimations.FileName;
    Path := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Path) >= 0 then Delete(FFileName, 1, Length(Path));
    FFileName := '.\' + FFileName;
    FAnimations.LoadFromFile(FFileName);
    UpdateList;
  end;
end;

procedure TFrmAnimations.EditAnimationsNameChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
     (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    FAnimations.GetItems(ListBoxAnimations.ItemIndex).Name := EditAnimationsName.Text;
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := FAnimations.GetItems(ListBoxAnimations.ItemIndex).GetDisplayName;
    FChanged := True;
  end;
end;

procedure TFrmAnimations.ListBoxAnimationsClick(Sender: TObject);
begin
  if FrmAnimations <> nil then
    if (ListBoxAnimations.ItemIndex >= 0) and (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
    begin
      EnableEditors;
      EditAnimationsName.OnChange := nil;
      EditAnimationsName.Text := FAnimations.GetItems(ListBoxAnimations.ItemIndex).Name;
      EditAnimationsName.OnChange := EditAnimationsNameChange;
      EditStartFrameAnimations.OnChange := nil;
      EditStartFrameAnimations.Text := IntToStr(FAnimations.GetItems(ListBoxAnimations.ItemIndex).StartFrame);
      EditStartFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
      EditEndFrameAnimations.OnChange := nil;
      EditEndFrameAnimations.Text := IntToStr(FAnimations.GetItems(ListBoxAnimations.ItemIndex).EndFrame);
      EditEndFrameAnimations.OnChange := EditRangeFrameAnimationsChange;
      EditAAGroup.OnChange := nil;
      EditAAGroup.Text := IntToStr(FAnimations.GetItems(ListBoxAnimations.ItemIndex).AAGroup);
      EditAAGroup.OnChange := EditAAGroupChange;
    end
    else
      DisableEditors;
end;

procedure TFrmAnimations.EditRangeFrameAnimationsChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
     (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    FAnimations.GetItems(ListBoxAnimations.ItemIndex).StartFrame := StrToIntDef(EditStartFrameAnimations.Text, 0);
    FAnimations.GetItems(ListBoxAnimations.ItemIndex).EndFrame := StrToIntDef(EditEndFrameAnimations.Text, 0);
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := FAnimations.GetItems(ListBoxAnimations.ItemIndex).GetDisplayName;
    FChanged := True;
  end;
end;

procedure TFrmAnimations.EditAAGroupChange(Sender: TObject);
begin
  if (FrmAnimations <> nil) and (ListBoxAnimations.ItemIndex >= 0) and
     (ListBoxAnimations.ItemIndex < ListBoxAnimations.Count) then
  begin
    FAnimations.GetItems(ListBoxAnimations.ItemIndex).AAGroup := StrToIntDef(EditAAGroup.Text, -1);
    ListBoxAnimations.Items[ListBoxAnimations.ItemIndex] := FAnimations.GetItems(ListBoxAnimations.ItemIndex).GetDisplayName;
    FChanged := True;
  end;
end;

procedure TFrmAnimations.ButtonAddAnimationsClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FrmAnimations <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FAnimations.Add;
      FAnimations.GetItems(FAnimations.Count - 1).Name := S;
      UpdateList;
      FChanged := True;
    end;
  end;
end;

procedure TFrmAnimations.ButtonRemoveAnimationsClick(Sender: TObject);
begin
  if FrmAnimations <> nil then
  begin
    FAnimations.Delete(ListBoxAnimations.ItemIndex);
    UpdateList;
    DisableEditors;
    FChanged := True;
  end;
end;

procedure TFrmAnimations.AnimationsSaveAsClick(Sender: TObject);
begin
  try
    if (FrmAnimations <> nil) and SaveDialogAnimations.Execute then SaveAs;
  finally
  end;
end;

procedure TFrmAnimations.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FrmAnimations <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

initialization
finalization
  ReleaseAnimationsForm;
end.
