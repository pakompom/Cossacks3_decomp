unit frmTrackPointPreset;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, Menus, Dialogs, XTrackPointPreset;

type
  TFormTrackPointPreset = class(TForm) // @size $42C
  published
    ListBoxMoves: TListBox; // @offset $2F8
    GroupBoxAnimations: TGroupBox; // @offset $2FC
    CBoxAnimationMoveCycle: TComboBox; // @offset $300
    LabelAnimationMoveCycle: TLabel; // @offset $304
    CBoxAnimationMoveStart: TComboBox; // @offset $308
    LabelAnimationMoveStart: TLabel; // @offset $30C
    CBoxAnimationMoveStop: TComboBox; // @offset $310
    LabelAnimationMoveStop: TLabel; // @offset $314
    CBoxAnimationTurnLeft: TComboBox; // @offset $318
    LabelAnimationTurnLeft: TLabel; // @offset $31C
    CBoxAnimationTurnRight: TComboBox; // @offset $320
    LabelAnimationTurnRight: TLabel; // @offset $324
    TrackPointMainMenu: TMainMenu; // @offset $328
    File1: TMenuItem; // @offset $32C
    MenuItemExport: TMenuItem; // @offset $330
    MenuItemImport: TMenuItem; // @offset $334
    N1: TMenuItem; // @offset $338
    MenuItemClose: TMenuItem; // @offset $33C
    OpenDialogAAF: TOpenDialog; // @offset $340
    TPointExportDialog: TSaveDialog; // @offset $344
    TPointImportDialog: TOpenDialog; // @offset $348
    EditPresetName: TEdit; // @offset $34C
    StaticTextSpeedList: TStaticText; // @offset $350
    LabelAnimationMoveInc: TLabel; // @offset $354
    LabelAnimationMoveDec: TLabel; // @offset $358
    CBoxAnimationMoveDec: TComboBox; // @offset $35C
    CBoxAnimationMoveInc: TComboBox; // @offset $360
    LabelAnimationIdleTLeft: TLabel; // @offset $364
    LabelAnimationIdleTRight: TLabel; // @offset $368
    CBoxAnimationIdleTRight: TComboBox; // @offset $36C
    CBoxAnimationIdleTLeft: TComboBox; // @offset $370
    CBoxAnimationIdle: TComboBox; // @offset $374
    CBoxAnimationIdleStop: TComboBox; // @offset $378
    LabelAnimationIdle: TLabel; // @offset $37C
    LabelAnimationStepForward: TLabel; // @offset $380
    CBoxAnimationStepForward: TComboBox; // @offset $384
    CBoxAnimationStepBackward: TComboBox; // @offset $388
    CBoxAnimationStepLeft: TComboBox; // @offset $38C
    CBoxAnimationStepRight: TComboBox; // @offset $390
    LabelAnimationStepRight: TLabel; // @offset $394
    LabelAnimationStepLeft: TLabel; // @offset $398
    LabelAnimationStepBackward: TLabel; // @offset $39C
    LabelMaxTurnAngle: TLabel; // @offset $3A0
    LabelAnimationMaxStrafeDist: TLabel; // @offset $3A4
    EditAnimationMaxStrafeDist: TEdit; // @offset $3A8
    EditMaxTurnAngle: TEdit; // @offset $3AC
    ButtonMoveAdd: TButton; // @offset $3B0
    ButtonMoveRemove: TButton; // @offset $3B4
    ButtonLoadAAF: TButton; // @offset $3B8
    LabelAnimationMoveStartAccel: TLabel; // @offset $3BC
    EditAnimationMoveStartAccel: TEdit; // @offset $3C0
    LabelAnimationMoveStopAccel: TLabel; // @offset $3C4
    EditAnimationMoveStopAccel: TEdit; // @offset $3C8
    LabelAnimationIntervalMin: TLabel; // @offset $3CC
    EditAnimationIntervalMin: TEdit; // @offset $3D0
    EditTurnRadius: TEdit; // @offset $3D4
    LabelTurnRadius: TLabel; // @offset $3D8
    EditMoveStep: TEdit; // @offset $3DC
    LabelMoveStep: TLabel; // @offset $3E0
    Bevel1: TBevel; // @offset $3E4
    LabelAnimationStrafeMoveStep: TLabel; // @offset $3E8
    EditAnimationStrafeMoveStep: TEdit; // @offset $3EC
    LabelAnimationIntervalMax: TLabel; // @offset $3F0
    EditAnimationIntervalMax: TEdit; // @offset $3F4
    LabelAnimationMaxTurnAngle: TLabel; // @offset $3F8
    EditAnimationMaxTurnAngle: TEdit; // @offset $3FC
    LabelAnimationMinMoveStep: TLabel; // @offset $400
    LabelAnimationMaxMoveStep: TLabel; // @offset $404
    EditAnimationMinMoveStep: TEdit; // @offset $408
    EditAnimationMaxMoveStep: TEdit; // @offset $40C
    CheckBoxZeroStart: TCheckBox; // @offset $410
    LabelSlowSpeedDist: TLabel; // @offset $414
    EditSlowSpeedDist: TEdit; // @offset $418
    LabelAnimationIdleStop: TLabel; // @offset $41C
    procedure MenuItemExportClick(Sender: TObject); // @addr $66B424
    procedure MenuItemImportClick(Sender: TObject); // @addr $66B4C8
    procedure MenuItemCloseClick(Sender: TObject); // @addr $66B570
    procedure OnControInfoChange(Sender: TObject); // @addr $66C2D4
    procedure ButtonLoadAAFClick(Sender: TObject); // @addr $66C2DC
    procedure ButtonMoveAddClick(Sender: TObject); // @addr $66C748
    procedure ButtonMoveRemoveClick(Sender: TObject); // @addr $66C76C
    procedure ListBoxMovesClick(Sender: TObject); // @addr $66C7B0
    procedure EditFloatControInfoKeyPress(Sender: TObject; var Key: Char); // @addr $66C7C8
  private
    FChanged: Boolean; // @offset $420
    FUpdating: Integer; // @offset $424
    FPreset: TXTrackPointPreset; // @offset $428
  public
    destructor Destroy; override; // @addr $66B3F0
    procedure SetSource(Value: TXTrackPointPreset); // @addr $66B574
    procedure RefreshList(Selected: TXTrackPointMoveInfo); // @addr $66B594
    function SelectedMove: TXTrackPointMoveInfo; // @addr $66C250
    procedure BeginUpdate; // @addr $66C2B0
    procedure EndUpdate; // @addr $66C2B8
    function Edit(Value: TXTrackPointPreset): TFormTrackPointPreset; // @addr $66C7B8
    procedure RefreshControls; // @addr $66B6E0
    procedure ApplyControls; // @addr $66BB9C
    function ItemText(Value: TXTrackPointMoveInfo): AnsiString; // @addr $66C178
    procedure LoadAAF(const FileName: AnsiString); // @addr $66C33C
  end;

function FormTrackPointPreset: TFormTrackPointPreset; // @addr $66B3CC

implementation

uses SysUtils, Math, OSWApplicationFileIO, OSWSerializer, XBaseActor;

{$R *.dfm}

var
  vFormTrackPointPreset: TFormTrackPointPreset; // @addr $A39AA4

function FormTrackPointPreset: TFormTrackPointPreset;
begin
  if vFormTrackPointPreset = nil then vFormTrackPointPreset := TFormTrackPointPreset.Create(nil);
  Result := vFormTrackPointPreset;
end;

destructor TFormTrackPointPreset.Destroy;
begin
  if Self = vFormTrackPointPreset then vFormTrackPointPreset := nil;
  inherited Destroy;
end;

procedure TFormTrackPointPreset.MenuItemExportClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if FPreset <> nil then
  begin
    Parser := TOSWParserEx.Create;
    if TPointExportDialog.Execute then
    begin
      FPreset.SaveToStruct(Parser.AddSection(nil, '', '', ''));
      Parser.SaveToFile(TPointExportDialog.FileName);
      FChanged := False;
    end;
    Parser.Free;
  end;
end;

procedure TFormTrackPointPreset.MenuItemImportClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if FPreset <> nil then
  begin
    Parser := TOSWParserEx.Create;
    if TPointExportDialog.Execute and Parser.LoadFromFile(TPointExportDialog.FileName) then
    begin
      FPreset.LoadFromStruct(Parser.GetSection(0));
      FChanged := False;
      RefreshList(nil);
    end;
    Parser.Free;
  end;
end;

procedure TFormTrackPointPreset.MenuItemCloseClick(Sender: TObject);
begin
end;

procedure TFormTrackPointPreset.SetSource(Value: TXTrackPointPreset);
begin
  FChanged := False;
  FUpdating := 0;
  FPreset := Value;
  RefreshList(nil);
end;

procedure TFormTrackPointPreset.RefreshList(Selected: TXTrackPointMoveInfo);
var
  Top, Index, I: Integer;
begin
  Top := ListBoxMoves.TopIndex;
  Index := Max(ListBoxMoves.ItemIndex, 0);
  ListBoxMoves.Items.BeginUpdate;
  ListBoxMoves.Clear;
  for I := 0 to FPreset.GetCount - 1 do
    ListBoxMoves.AddItem(ItemText(FPreset.GetItemByIndex(I)), FPreset.GetItemByIndex(I));
  if Selected <> nil then Index := ListBoxMoves.Items.IndexOfObject(Selected);
  ListBoxMoves.ItemIndex := Min(Index, ListBoxMoves.Count - 1);
  ListBoxMoves.TopIndex := Top;
  RefreshControls;
  ListBoxMoves.Items.EndUpdate;
end;

procedure TFormTrackPointPreset.RefreshControls;
begin
  BeginUpdate;
  if SelectedMove <> nil then
  begin
    EditMoveStep.Text := Format('%0.5f', [SelectedMove.MinSpeed]);
    EditTurnRadius.Text := Format('%0.5f', [SelectedMove.TurnRadius]);
    EditAnimationIntervalMin.Text := Format('%0.5f', [SelectedMove.IntervalMin]);
    EditAnimationIntervalMax.Text := Format('%0.5f', [SelectedMove.IntervalMax]);
    EditAnimationMaxTurnAngle.Text := Format('%0.5f', [SelectedMove.MaxTurnAngle]);
    CBoxAnimationMoveCycle.Text := SelectedMove.AnimCycle;
    CBoxAnimationMoveStart.Text := SelectedMove.AnimStart;
    CBoxAnimationMoveStop.Text := SelectedMove.AnimStop;
    EditAnimationMoveStartAccel.Text := Format('%0.5f', [SelectedMove.AccelStart]);
    EditAnimationMoveStopAccel.Text := Format('%0.5f', [SelectedMove.AccelStop]);
    CBoxAnimationMoveInc.Text := SelectedMove.AnimInc;
    CBoxAnimationMoveDec.Text := SelectedMove.AnimDec;
    CBoxAnimationTurnLeft.Text := SelectedMove.AnimTLeft;
    CBoxAnimationTurnRight.Text := SelectedMove.AnimTRight;
    EditMaxTurnAngle.Text := Format('%0.5f', [FPreset.MaxTurnAngle]);
    EditAnimationMaxStrafeDist.Text := Format('%0.5f', [FPreset.MaxStrafeDist]);
    EditAnimationStrafeMoveStep.Text := Format('%0.5f', [FPreset.StrafeMoveStep]);
    EditAnimationMinMoveStep.Text := Format('%0.5f', [FPreset.MinSpeed]);
    EditAnimationMaxMoveStep.Text := Format('%0.5f', [FPreset.MaxSpeed]);
    CheckBoxZeroStart.Checked := FPreset.ZeroStart;
    EditSlowSpeedDist.Text := Format('%0.5f', [FPreset.SlowSpeedDist]);
    CBoxAnimationStepForward.Text := FPreset.AnimForward;
    CBoxAnimationStepBackward.Text := FPreset.AnimBackward;
    CBoxAnimationStepLeft.Text := FPreset.AnimLeft;
    CBoxAnimationStepRight.Text := FPreset.AnimRight;
    EditPresetName.Text := FPreset.Name;
    CBoxAnimationIdleTLeft.Text := FPreset.AnimIdleTurnLeft;
    CBoxAnimationIdleTRight.Text := FPreset.AnimIdleTurnRight;
    CBoxAnimationIdle.Text := FPreset.AnimIdle;
    CBoxAnimationIdleStop.Text := FPreset.AnimIdleStop;
  end;
  EndUpdate;
end;

procedure TFormTrackPointPreset.ApplyControls;
begin
  if (FUpdating <= 0) and (SelectedMove <> nil) then
  begin
    SelectedMove.MinSpeed := StrToFloatDef(EditMoveStep.Text, SelectedMove.MinSpeed);
    SelectedMove.TurnRadius := StrToFloatDef(EditTurnRadius.Text, SelectedMove.TurnRadius);
    SelectedMove.IntervalMin := StrToFloatDef(EditAnimationIntervalMin.Text, SelectedMove.IntervalMin);
    SelectedMove.IntervalMax := StrToFloatDef(EditAnimationIntervalMax.Text, SelectedMove.IntervalMax);
    SelectedMove.MaxTurnAngle := StrToFloatDef(EditAnimationMaxTurnAngle.Text, SelectedMove.MaxTurnAngle);
    SelectedMove.SetAnimCycle(CBoxAnimationMoveCycle.Text);
    SelectedMove.SetAnimStart(CBoxAnimationMoveStart.Text);
    SelectedMove.SetAnimStop(CBoxAnimationMoveStop.Text);
    SelectedMove.AccelStart := StrToFloatDef(EditAnimationMoveStartAccel.Text, SelectedMove.AccelStart);
    SelectedMove.AccelStop := StrToFloatDef(EditAnimationMoveStopAccel.Text, SelectedMove.AccelStop);
    SelectedMove.SetAnimInc(CBoxAnimationMoveInc.Text);
    SelectedMove.SetAnimDec(CBoxAnimationMoveDec.Text);
    SelectedMove.SetAnimTLeft(CBoxAnimationTurnLeft.Text);
    SelectedMove.SetAnimTRight(CBoxAnimationTurnRight.Text);
    FPreset.MaxTurnAngle := StrToFloatDef(EditMaxTurnAngle.Text, FPreset.MaxTurnAngle);
    FPreset.MaxStrafeDist := StrToFloatDef(EditAnimationMaxStrafeDist.Text, FPreset.MaxStrafeDist);
    FPreset.StrafeMoveStep := StrToFloatDef(EditAnimationStrafeMoveStep.Text, FPreset.StrafeMoveStep);
    FPreset.MinSpeed := StrToFloatDef(EditAnimationMinMoveStep.Text, FPreset.MinSpeed);
    FPreset.MaxSpeed := StrToFloatDef(EditAnimationMaxMoveStep.Text, FPreset.MaxSpeed);
    FPreset.ZeroStart := CheckBoxZeroStart.Checked;
    FPreset.SlowSpeedDist := StrToFloatDef(EditSlowSpeedDist.Text, FPreset.SlowSpeedDist);
    FPreset.SetAnimForward(CBoxAnimationStepForward.Text);
    FPreset.SetAnimBackward(CBoxAnimationStepBackward.Text);
    FPreset.SetAnimLeft(CBoxAnimationStepLeft.Text);
    FPreset.SetAnimRight(CBoxAnimationStepRight.Text);
    FPreset.Name := Trim(EditPresetName.Text);
    FPreset.SetAnimIdleTurnLeft(Trim(CBoxAnimationIdleTLeft.Text));
    FPreset.SetAnimIdleTurnRight(Trim(CBoxAnimationIdleTRight.Text));
    FPreset.SetAnimIdle(Trim(CBoxAnimationIdle.Text));
    FPreset.SetAnimIdleStop(Trim(CBoxAnimationIdleStop.Text));
    ListBoxMoves.Items[ListBoxMoves.Items.IndexOfObject(SelectedMove)] := ItemText(SelectedMove);
    FChanged := True;
  end;
end;

function TFormTrackPointPreset.ItemText(Value: TXTrackPointMoveInfo): AnsiString;
begin
  if Value = nil then
    Result := '<nil>'
  else
    Result := 'Speed: ' + Format('%0.3f', [Value.MinSpeed]) + ' Cycle: ' + Value.AnimCycle;
end;

function TFormTrackPointPreset.SelectedMove: TXTrackPointMoveInfo;
begin
  if Cardinal(ListBoxMoves.ItemIndex) < ListBoxMoves.Count then
    Result := TXTrackPointMoveInfo(ListBoxMoves.Items.Objects[ListBoxMoves.ItemIndex])
  else
    Result := nil;
end;

procedure TFormTrackPointPreset.BeginUpdate;
begin
  Inc(FUpdating);
end;

procedure TFormTrackPointPreset.EndUpdate;
begin
  FUpdating := Max(FUpdating - 1, 0);
end;

procedure TFormTrackPointPreset.OnControInfoChange(Sender: TObject);
begin
  ApplyControls;
end;

procedure TFormTrackPointPreset.ButtonLoadAAFClick(Sender: TObject);
begin
  if OpenDialogAAF.Execute then LoadAAF(OpenDialogAAF.FileName);
end;

procedure TFormTrackPointPreset.LoadAAF(const FileName: AnsiString);
var
  Animations: TXAnimations;
  I: Integer;
begin
  OpenDialogAAF.FileName := FileName;
  if FileStreamExists(FileName) then
  begin
    BeginUpdate;
    Animations := TXAnimations.Create;
    CBoxAnimationMoveCycle.Clear;
    CBoxAnimationMoveStart.Clear;
    CBoxAnimationMoveStop.Clear;
    CBoxAnimationMoveInc.Clear;
    CBoxAnimationMoveDec.Clear;
    CBoxAnimationTurnLeft.Clear;
    CBoxAnimationTurnRight.Clear;
    CBoxAnimationStepForward.Clear;
    CBoxAnimationStepBackward.Clear;
    CBoxAnimationStepLeft.Clear;
    CBoxAnimationStepRight.Clear;
    CBoxAnimationIdle.Clear;
    CBoxAnimationIdleStop.Clear;
    CBoxAnimationIdleTLeft.Clear;
    CBoxAnimationIdleTRight.Clear;
    try
      Animations.LoadFromFile(OpenDialogAAF.FileName);
      for I := 0 to Animations.Count - 1 do
        CBoxAnimationMoveCycle.AddItem(Animations.GetItems(I).Name, nil);
      CBoxAnimationMoveCycle.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveStart.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveStop.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveInc.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationMoveDec.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationTurnLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationTurnRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepForward.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepBackward.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationStepRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdle.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleStop.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleTLeft.Items.AddStrings(CBoxAnimationMoveCycle.Items);
      CBoxAnimationIdleTRight.Items.AddStrings(CBoxAnimationMoveCycle.Items);
    finally
      Animations.Free;
      EndUpdate;
      RefreshControls;
    end;
  end;
end;

procedure TFormTrackPointPreset.ButtonMoveAddClick(Sender: TObject);
begin
  if FPreset <> nil then RefreshList(FPreset.Add);
end;

procedure TFormTrackPointPreset.ButtonMoveRemoveClick(Sender: TObject);
begin
  if (FPreset <> nil) and (SelectedMove <> nil) then
  begin
    FPreset.Delete(FPreset.IndexOf(SelectedMove));
    RefreshList(nil);
  end;
end;

procedure TFormTrackPointPreset.ListBoxMovesClick(Sender: TObject);
begin
  RefreshControls;
end;

function TFormTrackPointPreset.Edit(Value: TXTrackPointPreset): TFormTrackPointPreset;
begin
  SetSource(Value);
  Result := Self;
end;

procedure TFormTrackPointPreset.EditFloatControInfoKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

end.
