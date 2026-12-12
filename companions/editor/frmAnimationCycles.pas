unit frmAnimationCycles;

interface

uses Classes, Controls, Forms, StdCtrls, ExtCtrls, ComCtrls, Spin, Grids, Menus, Dialogs, Buttons, Graphics, Windows, XAnimation;

type
  TFormAnimationCycles = class(TForm) // @size $458
  published
    PanelEditAnimationCycle: TPanel; // @offset $2F8
    PanelCyclesTree: TPanel; // @offset $2FC
    StaticTextCyclesList: TStaticText; // @offset $300
    PanelEditCyclesTree: TPanel; // @offset $304
    ListBoxAnimations: TListBox; // @offset $308
    LabelCycleAnimationsList: TLabel; // @offset $30C
    ButtonAddNewCycle: TButton; // @offset $310
    ButtonCycleMoveUp: TButton; // @offset $314
    ButtonCycleMoveDown: TButton; // @offset $318
    StringGridCycles: TStringGrid; // @offset $31C
    ButtonRemoveCellCycle: TButton; // @offset $320
    ButtonRemoveRowCycle: TButton; // @offset $324
    ButtonChangeRowNameCycle: TButton; // @offset $328
    OpenDialogAAF: TOpenDialog; // @offset $32C
    MainMenu: TMainMenu; // @offset $330
    MenuItemFile: TMenuItem; // @offset $334
    MenuItemLoad: TMenuItem; // @offset $338
    MenuItemSave: TMenuItem; // @offset $33C
    OpenDialogCycles: TOpenDialog; // @offset $340
    SaveDialogCycles: TSaveDialog; // @offset $344
    MenuItemEdit: TMenuItem; // @offset $348
    MenuCopyAnimationItem: TMenuItem; // @offset $34C
    MenuPast: TMenuItem; // @offset $350
    PanelAnimationItemSetup: TPanel; // @offset $354
    ButtonRemoveAnimation: TButton; // @offset $358
    ButtonLoadAAF: TButton; // @offset $35C
    ButtonAnimationMoveUp: TButton; // @offset $360
    ButtonAnimationMoveDown: TButton; // @offset $364
    ButtonAddAnimation: TButton; // @offset $368
    BevelAnimationItemPanel: TBevel; // @offset $36C
    PageControlAnimation: TPageControl; // @offset $370
    TabSheetAnimationItem: TTabSheet; // @offset $374
    LabelAnimationName: TLabel; // @offset $378
    LabelAnimationTPTurnStep: TLabel; // @offset $37C
    LabelAnimationTPMoveStep: TLabel; // @offset $380
    LabelAnimationTPNameStend: TLabel; // @offset $384
    RadioButtonAnimationPlayAnimation: TRadioButton; // @offset $388
    SpinEditAnimationPlayCount: TSpinEdit; // @offset $38C
    ComboBoxAnimationName: TComboBox; // @offset $390
    RadioButtonAnimationSetupTrackPoint: TRadioButton; // @offset $394
    EditAnimationTPMoveStep: TEdit; // @offset $398
    EditAnimationTPTurnStep: TEdit; // @offset $39C
    EditAnimationTPNameStend: TEdit; // @offset $3A0
    ComboBoxAnimationTPMovementMode: TComboBox; // @offset $3A4
    RadioButtonAnimationExecuteState: TRadioButton; // @offset $3A8
    EditAnimationExecuteStateName: TEdit; // @offset $3AC
    TabSheetAnimationGlobal: TTabSheet; // @offset $3B0
    LabelAnimationGlobalTPMoveStep: TLabel; // @offset $3B4
    LabelAnimationGlobalTPTurnStep: TLabel; // @offset $3B8
    LabelAnimationGlobalTPNameStend: TLabel; // @offset $3BC
    RadioButtonAnimationGlobalDisabled: TRadioButton; // @offset $3C0
    RadioButtonAnimationGlobalSetupTrackPoint: TRadioButton; // @offset $3C4
    EditAnimationGlobalTPMoveStep: TEdit; // @offset $3C8
    EditAnimationGlobalTPTurnStep: TEdit; // @offset $3CC
    EditAnimationGlobalTPNameStend: TEdit; // @offset $3D0
    ComboBoxAnimationGlobalTPMovementMode: TComboBox; // @offset $3D4
    RadioButtonAnimationGlobalExecuteState: TRadioButton; // @offset $3D8
    EditAnimationGlobalExecuteStateName: TEdit; // @offset $3DC
    MenuItemN2: TMenuItem; // @offset $3E0
    MenuCopyAnimationGlobal: TMenuItem; // @offset $3E4
    MenuCopyAnimationCycle: TMenuItem; // @offset $3E8
    MenuItemInsert: TMenuItem; // @offset $3EC
    ButtonInsertAnimation: TButton; // @offset $3F0
    MenuItemN3: TMenuItem; // @offset $3F4
    MenuItemDeleteAnimationItem: TMenuItem; // @offset $3F8
    MenuItemN4: TMenuItem; // @offset $3FC
    MenuItemSelectUpAnimation: TMenuItem; // @offset $400
    MenuItemSelectDownAnimation: TMenuItem; // @offset $404
    MenuItemN5: TMenuItem; // @offset $408
    MenuItemSelectItemSetup: TMenuItem; // @offset $40C
    MenuItemSelectGlobalSetup: TMenuItem; // @offset $410
    CheckBoxAnimationSkipActions: TCheckBox; // @offset $414
    CheckBoxAnimationRandomCycle: TCheckBox; // @offset $418
    CheckBoxAnimationRandomFrame: TCheckBox; // @offset $41C
    RadioButtonAnimationGlobalCyclesList: TRadioButton; // @offset $420
    CheckBoxAnimationSmoothAnimation: TCheckBox; // @offset $424
    LabelAnimationGlobalTPPPresetName: TLabel; // @offset $428
    ComboBoxAnimationGlobalTPPPresetName: TComboBox; // @offset $42C
    RadioButtonAnimationGlobalSetupTrackPointPreset: TRadioButton; // @offset $430
    RadioButtonAnimationSetupTrackPointPreset: TRadioButton; // @offset $434
    LabelAnimationTPPPresetName: TLabel; // @offset $438
    ComboBoxAnimationTPPPresetName: TComboBox; // @offset $43C
    LabelAnimationTPMovementMode: TLabel; // @offset $440
    LabelAnimationGlobalTPMovementMode: TLabel; // @offset $444
    SpeedButtonEditItemPresset: TSpeedButton; // @offset $448
    SpeedButtonEditGlobalPreset: TSpeedButton; // @offset $44C
    procedure ButtonAddNewCycleClick(Sender: TObject); // @addr $66E3E8
    procedure StringGridCyclesClick(Sender: TObject); // @addr $66EE88
    procedure ListBoxAnimationsClick(Sender: TObject); // @addr $66E520
    procedure ButtonRemoveAnimationClick(Sender: TObject); // @addr $66EF7C
    procedure ButtonAddAnimationClick(Sender: TObject); // @addr $66EFC4
    procedure ButtonRemoveCellCycleClick(Sender: TObject); // @addr $66F144
    procedure ButtonRemoveRowCycleClick(Sender: TObject); // @addr $66F240
    procedure ButtonChangeRowNameCycleClick(Sender: TObject); // @addr $66F338
    procedure StringGridCyclesDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState); // @addr $66F45C
    procedure ButtonCycleMoveUpClick(Sender: TObject); // @addr $66FBE8
    procedure ButtonCycleMoveDownClick(Sender: TObject); // @addr $66FC44
    procedure ButtonLoadAAFClick(Sender: TObject); // @addr $66FCA8
    procedure ListBoxAnimationsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState); // @addr $66FDBC
    procedure MenuItemLoadClick(Sender: TObject); // @addr $66FE84
    procedure MenuItemSaveClick(Sender: TObject); // @addr $66FF7C
    procedure ButtonAnimationMoveUpClick(Sender: TObject); // @addr $67002C
    procedure ButtonAnimationMoveDownClick(Sender: TObject); // @addr $6700E4
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $6701AC
    procedure MenuCopyAnimationItemClick(Sender: TObject); // @addr $670230
    procedure MenuPastClick(Sender: TObject); // @addr $670500
    procedure RadioButtonAnimationPlayAnimationClick(Sender: TObject); // @addr $670830
    procedure ComboBoxAnimationNameChange(Sender: TObject); // @addr $67086C
    procedure RadioButtonAnimationSetupTrackPointClick(Sender: TObject); // @addr $670934
    procedure EditAnimationTPMoveStepChange(Sender: TObject); // @addr $6709AC
    procedure EditAnimationTPTurnStepChange(Sender: TObject); // @addr $670A50
    procedure EditAnimationTPNameStendChange(Sender: TObject); // @addr $670AF4
    procedure RadioButtonAnimationExecuteStateClick(Sender: TObject); // @addr $670B9C
    procedure EditAnimationExecuteStateNameChange(Sender: TObject); // @addr $670BD8
    procedure ComboBoxAnimationTPMovementModeChange(Sender: TObject); // @addr $670E9C
    procedure RadioButtonAnimationGlobalDisabledClick(Sender: TObject); // @addr $670FA8
    procedure RadioButtonAnimationGlobalSetupTrackPointClick(Sender: TObject); // @addr $670FF4
    procedure EditAnimationGlobalTPMoveStepChange(Sender: TObject); // @addr $67108C
    procedure EditAnimationGlobalTPTurnStepChange(Sender: TObject); // @addr $671130
    procedure EditAnimationGlobalTPNameStendChange(Sender: TObject); // @addr $6711D4
    procedure ComboBoxAnimationGlobalTPMovementModeChange(Sender: TObject); // @addr $67127C
    procedure RadioButtonAnimationGlobalExecuteStateClick(Sender: TObject); // @addr $671388
    procedure EditAnimationGlobalExecuteStateNameChange(Sender: TObject); // @addr $6713D4
    procedure StringGridCyclesDblClick(Sender: TObject); // @addr $67147C
    procedure EditAnimationTPMoveStepKeyPress(Sender: TObject; var Key: Char); // @addr $671520
    procedure MenuCopyAnimationCycleClick(Sender: TObject); // @addr $670410
    procedure MenuCopyAnimationGlobalClick(Sender: TObject); // @addr $670320
    procedure MenuItemDeleteAnimationItemClick(Sender: TObject); // @addr $67081C
    procedure MenuItemSelectUpAnimationClick(Sender: TObject); // @addr $671560
    procedure MenuItemSelectDownAnimationClick(Sender: TObject); // @addr $6715C4
    procedure MenuItemSelectItemSetupClick(Sender: TObject); // @addr $671640
    procedure MenuItemSelectGlobalSetupClick(Sender: TObject); // @addr $671654
    procedure CheckBoxAnimationSkipActionsClick(Sender: TObject); // @addr $671668
    procedure CheckBoxAnimationRandomCycleClick(Sender: TObject); // @addr $6716DC
    procedure CheckBoxAnimationRandomFrameClick(Sender: TObject); // @addr $671750
    procedure RadioButtonAnimationGlobalCyclesListClick(Sender: TObject); // @addr $6717C4
    procedure CheckBoxAnimationSmoothAnimationClick(Sender: TObject); // @addr $671800
    procedure RadioButtonAnimationGlobalSetupTrackPointPresetClick(Sender: TObject); // @addr $671040
    procedure RadioButtonAnimationSetupTrackPointPresetClick(Sender: TObject); // @addr $670970
    procedure ComboBoxAnimationGlobalTPPPresetNameChange(Sender: TObject); // @addr $6712E4
    procedure ComboBoxAnimationTPPPresetNameChange(Sender: TObject); // @addr $670F04
    procedure SpeedButtonEditItemPressetClick(Sender: TObject); // @addr $671874
    procedure SpeedButtonEditGlobalPresetClick(Sender: TObject); // @addr $6718EC

  private
    FList: TXAnimationCyclesList; // @offset $450
    FChanged: Boolean; // @offset $454
    FUpdating: Boolean; // @offset $455
    procedure UpdateAnimations; // @addr $66DEF0
    procedure UpdateGrid; // @addr $66E074
    procedure ResizeGrid; // @addr $66F934
    function CurrentCycle: TXAnimationCycles; // @addr $66E4C4
    function CurrentItem: TXAnimationCycleItem; // @addr $66E4E4
    function ItemText(Item: TXAnimationCycleItem): AnsiString; // @addr $670C80
    function ItemColor(Item: TXAnimationCycleItem; Selected: Boolean): TColor; // @addr $670DFC
  public
    constructor Create(AOwner: TComponent); override; // @addr $66DCE0
    destructor Destroy; override; // @addr $66DD30
    procedure SetCycles(Value: TXAnimationCyclesList); // @addr $66DD64
    property Cycles: TXAnimationCyclesList read FList write SetCycles;
  end;

function FormAnimationCycles: TFormAnimationCycles; // @addr $66DCB8

implementation

uses Types, SysUtils, Math, Messages, Clipbrd, OSWSerializer, XTypes, XBaseActor, XTrackPointPreset, frmTrackPointPreset, OSWApplicationFileIO;

{$R *.dfm}

var
  vFormAnimationCycles: TFormAnimationCycles; // @addr $A39AAC

function FormAnimationCycles: TFormAnimationCycles;
begin
  if vFormAnimationCycles = nil then vFormAnimationCycles := TFormAnimationCycles.Create(Application);
  Result := vFormAnimationCycles;
end;

constructor TFormAnimationCycles.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  StringGridCycles.DoubleBuffered := True;
  ListBoxAnimations.DoubleBuffered := True;
end;

destructor TFormAnimationCycles.Destroy;
begin
  if Self = vFormAnimationCycles then vFormAnimationCycles := nil;
  inherited Destroy;
end;

procedure TFormAnimationCycles.SetCycles(Value: TXAnimationCyclesList);
var
  I: Integer;
begin
  FList := Value;
  FUpdating := True;
  ComboBoxAnimationGlobalTPPPresetName.Items.Clear;
  for I := 0 to FList.LibraryOwner.FTrackPointPresets.GetCount - 1 do
    ComboBoxAnimationGlobalTPPPresetName.Items.Add(FList.LibraryOwner.FTrackPointPresets.GetItemByIndex(I).Name);
  ComboBoxAnimationTPPPresetName.Items.AddStrings(ComboBoxAnimationGlobalTPPPresetName.Items);
  FUpdating := False;
  UpdateGrid;
  FChanged := False;
  FUpdating := False;
  ResizeGrid;
  if Value <> nil then
    Caption := 'AnimationCyclesEditor: ' + Value.Name + '[' + Value.FileName + ']'
  else Caption := 'AnimationCyclesEditor';
end;

procedure TFormAnimationCycles.UpdateAnimations;
var
  I, OldTop, Idx: Integer;
  Cycle: TXAnimationCycles;
begin
  StaticTextCyclesList.Caption := '    Cycles list: ' + StringGridCycles.Cells[StringGridCycles.Col, StringGridCycles.Row];
  OldTop := ListBoxAnimations.TopIndex;
  Idx := Max(ListBoxAnimations.ItemIndex, 0);
  ListBoxAnimations.Clear;
  Cycle := CurrentCycle;
  if Cycle <> nil then
    for I := 0 to Cycle.GetCount - 1 do
      ListBoxAnimations.AddItem(ItemText(Cycle.GetItems(I)), Cycle.GetItems(I));
  ListBoxAnimations.ItemIndex := Min(Idx, ListBoxAnimations.Count);
  ListBoxAnimations.TopIndex := OldTop;
  if not FUpdating then ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.UpdateGrid;
var
  I, J: Integer;
begin
  StringGridCycles.Enabled := FList <> nil;
  ButtonAddNewCycle.Enabled := FList <> nil;
  ButtonRemoveCellCycle.Enabled := FList <> nil;
  ButtonRemoveRowCycle.Enabled := FList <> nil;
  ButtonChangeRowNameCycle.Enabled := FList <> nil;
  ButtonRemoveAnimation.Enabled := FList <> nil;
  ButtonAnimationMoveUp.Enabled := FList <> nil;
  ButtonAnimationMoveDown.Enabled := FList <> nil;
  ButtonCycleMoveUp.Enabled := FList <> nil;
  ButtonCycleMoveUp.Enabled := FList <> nil;
  ListBoxAnimations.Enabled := FList <> nil;
  StaticTextCyclesList.Enabled := FList <> nil;
  if FList <> nil then
  begin
    StringGridCycles.RowCount := Max(2, FList.Count + 1);
    StringGridCycles.ColCount := Max(2, FList.Count + 1);
    StringGridCycles.Rows[0].Clear;
    StringGridCycles.Cols[0].Clear;
    StringGridCycles.Rows[1].Clear;
    StringGridCycles.Cols[1].Clear;
    StringGridCycles.FixedCols := 1;
    StringGridCycles.FixedRows := 1;
    for I := 1 to FList.Count do
    begin
      StringGridCycles.Cells[I, 0] := FList.GetAnimationCycles(I - 1).Name;
      StringGridCycles.Cells[0, I] := FList.GetAnimationCycles(I - 1).Name;
      for J := 1 to FList.Count do
      begin
        StringGridCycles.Objects[I, J] := FList.GetAnimationSwitches(I - 1, J - 1);
        StringGridCycles.Cells[I, J] := 'from "' + FList.GetAnimationCycles(I - 1).Name + '" to "' +
          FList.GetAnimationCycles(J - 1).Name + '"';
      end;
    end;
  end
  else
  begin
    StringGridCycles.RowCount := 1;
    StringGridCycles.ColCount := 1;
    StringGridCycles.Rows[0].Clear;
    StringGridCycles.Cols[0].Clear;
  end;
  UpdateAnimations;
end;

procedure TFormAnimationCycles.ButtonAddNewCycleClick(Sender: TObject);
var
  Value: AnsiString;
  Cycle: TXAnimationCycles;
begin
  if (FList <> nil) and InputQuery('Create new cycle', 'Cycle name', Value) and (Trim(Value) <> '') then
  begin
    FChanged := True;
    Cycle := FList.Add;
    Cycle.SetName(Trim(Value));
    UpdateGrid;
    ResizeGrid;
  end;
end;

function TFormAnimationCycles.CurrentCycle: TXAnimationCycles;
begin
  Result := TXAnimationCycles(StringGridCycles.Objects[StringGridCycles.Col, StringGridCycles.Row]);
end;

function TFormAnimationCycles.CurrentItem: TXAnimationCycleItem;
begin
  if ListBoxAnimations.ItemIndex >= 0 then
    Result := TXAnimationCycleItem(ListBoxAnimations.Items.Objects[ListBoxAnimations.ItemIndex])
  else Result := nil;
end;

procedure TFormAnimationCycles.ListBoxAnimationsClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  Item := CurrentItem;
  FUpdating := True;
  if Item <> nil then
  begin
    LabelAnimationName.Enabled := True;
    LabelAnimationTPTurnStep.Enabled := not CurrentCycle.CyclesList;
    LabelAnimationTPMoveStep.Enabled := not CurrentCycle.CyclesList;
    LabelAnimationTPNameStend.Enabled := not CurrentCycle.CyclesList;
    RadioButtonAnimationPlayAnimation.Font.Style := [];
    RadioButtonAnimationSetupTrackPoint.Font.Style := [];
    RadioButtonAnimationSetupTrackPointPreset.Font.Style := [];
    RadioButtonAnimationExecuteState.Font.Style := [];
    case Item.Action of
      actAnimation:
        begin
          RadioButtonAnimationPlayAnimation.Checked := True;
          RadioButtonAnimationPlayAnimation.Font.Style := [fsBold];
        end;
      actTrackPoint:
        begin
          RadioButtonAnimationSetupTrackPoint.Checked := True;
          RadioButtonAnimationSetupTrackPoint.Font.Style := [fsBold];
        end;
      actTrackPointPreset:
        begin
          RadioButtonAnimationSetupTrackPointPreset.Checked := True;
          RadioButtonAnimationSetupTrackPointPreset.Font.Style := [fsBold];
        end;
    else
      begin
        RadioButtonAnimationExecuteState.Checked := True;
        RadioButtonAnimationExecuteState.Font.Style := [fsBold];
      end;
    end;
    ComboBoxAnimationName.Enabled := True;
    SpinEditAnimationPlayCount.Enabled := not CurrentCycle.CyclesList;
    CheckBoxAnimationSkipActions.Enabled := not CurrentCycle.CyclesList;
    CheckBoxAnimationRandomCycle.Enabled := not CurrentCycle.CyclesList;
    CheckBoxAnimationRandomFrame.Enabled := not CurrentCycle.CyclesList;
    CheckBoxAnimationSmoothAnimation.Enabled := not CurrentCycle.CyclesList;
    EditAnimationTPTurnStep.Enabled := not CurrentCycle.CyclesList;
    EditAnimationTPMoveStep.Enabled := not CurrentCycle.CyclesList;
    EditAnimationTPNameStend.Enabled := not CurrentCycle.CyclesList;
    EditAnimationExecuteStateName.Enabled := not CurrentCycle.CyclesList;
    ComboBoxAnimationTPMovementMode.Enabled := not CurrentCycle.CyclesList;
    ComboBoxAnimationTPPPresetName.Enabled := not CurrentCycle.CyclesList;
    ComboBoxAnimationName.Text := Item.AnimationName;
    SpinEditAnimationPlayCount.Value := Item.NumberCycle;
    CheckBoxAnimationSkipActions.Checked := acoSkipActions in CurrentCycle.Options;
    CheckBoxAnimationRandomCycle.Checked := acoRandomCycle in CurrentCycle.Options;
    CheckBoxAnimationRandomFrame.Checked := acoRandomFrame in CurrentCycle.Options;
    CheckBoxAnimationSmoothAnimation.Checked := acoSmoothAnimation in CurrentCycle.Options;
    EditAnimationTPTurnStep.Text := FloatToStr(Item.TrackPointTurnStep);
    EditAnimationTPMoveStep.Text := FloatToStr(Item.TrackPointMoveStep);
    EditAnimationTPNameStend.Text := Item.TrackPointIdleName;
    EditAnimationExecuteStateName.Text := Item.ExecuteStateName;
    ComboBoxAnimationTPMovementMode.ItemIndex := Ord(Item.TrackPointMode);
    ComboBoxAnimationTPPPresetName.Text := Item.TrackPointPresetName;
    RadioButtonAnimationPlayAnimation.Enabled := not CurrentCycle.CyclesList;
    RadioButtonAnimationSetupTrackPoint.Enabled := not CurrentCycle.CyclesList;
    RadioButtonAnimationSetupTrackPointPreset.Enabled := not CurrentCycle.CyclesList;
    RadioButtonAnimationExecuteState.Enabled := not CurrentCycle.CyclesList;
  end
  else
  begin
    LabelAnimationName.Enabled := False;
    LabelAnimationTPTurnStep.Enabled := False;
    LabelAnimationTPMoveStep.Enabled := False;
    LabelAnimationTPNameStend.Enabled := False;
    ComboBoxAnimationName.Text := '';
    SpinEditAnimationPlayCount.Value := 1;
    CheckBoxAnimationSkipActions.Enabled := False;
    CheckBoxAnimationRandomCycle.Enabled := False;
    CheckBoxAnimationRandomFrame.Enabled := False;
    CheckBoxAnimationSmoothAnimation.Enabled := False;
    EditAnimationTPTurnStep.Text := '';
    EditAnimationTPMoveStep.Text := '';
    EditAnimationTPNameStend.Text := '';
    EditAnimationExecuteStateName.Text := '';
    ComboBoxAnimationName.Enabled := False;
    SpinEditAnimationPlayCount.Enabled := False;
    EditAnimationTPTurnStep.Enabled := False;
    EditAnimationTPMoveStep.Enabled := False;
    EditAnimationTPNameStend.Enabled := False;
    EditAnimationExecuteStateName.Enabled := False;
    ComboBoxAnimationTPMovementMode.Enabled := False;
    ComboBoxAnimationTPPPresetName.Enabled := False;
    RadioButtonAnimationPlayAnimation.Enabled := False;
    RadioButtonAnimationSetupTrackPoint.Enabled := False;
    RadioButtonAnimationSetupTrackPointPreset.Enabled := False;
    RadioButtonAnimationExecuteState.Enabled := False;
  end;
  if CurrentCycle <> nil then
  begin
    LabelAnimationGlobalTPTurnStep.Enabled := not CurrentCycle.CyclesList;
    LabelAnimationGlobalTPMoveStep.Enabled := not CurrentCycle.CyclesList;
    LabelAnimationGlobalTPNameStend.Enabled := not CurrentCycle.CyclesList;
    RadioButtonAnimationGlobalDisabled.Font.Style := [];
    RadioButtonAnimationGlobalSetupTrackPoint.Font.Style := [];
    RadioButtonAnimationGlobalSetupTrackPointPreset.Font.Style := [];
    RadioButtonAnimationGlobalExecuteState.Font.Style := [];
    RadioButtonAnimationGlobalCyclesList.Font.Style := [];
    if CurrentCycle.CyclesList then
    begin
      RadioButtonAnimationGlobalCyclesList.Checked := True;
      RadioButtonAnimationGlobalCyclesList.Font.Style := [fsBold];
    end
    else
      case CurrentCycle.Action of
        actAnimation:
          begin
            RadioButtonAnimationGlobalDisabled.Checked := True;
            RadioButtonAnimationGlobalDisabled.Font.Style := [fsBold];
          end;
        actTrackPoint:
          begin
            RadioButtonAnimationGlobalSetupTrackPoint.Checked := True;
            RadioButtonAnimationGlobalSetupTrackPoint.Font.Style := [fsBold];
          end;
        actTrackPointPreset:
          begin
            RadioButtonAnimationGlobalSetupTrackPointPreset.Checked := True;
            RadioButtonAnimationGlobalSetupTrackPointPreset.Font.Style := [fsBold];
          end;
      else
        begin
          RadioButtonAnimationGlobalExecuteState.Checked := True;
          RadioButtonAnimationGlobalExecuteState.Font.Style := [fsBold];
        end;
      end;
    EditAnimationGlobalTPTurnStep.Enabled := not CurrentCycle.CyclesList;
    EditAnimationGlobalTPMoveStep.Enabled := not CurrentCycle.CyclesList;
    EditAnimationGlobalTPNameStend.Enabled := not CurrentCycle.CyclesList;
    EditAnimationGlobalExecuteStateName.Enabled := not CurrentCycle.CyclesList;
    ComboBoxAnimationGlobalTPMovementMode.Enabled := not CurrentCycle.CyclesList;
    ComboBoxAnimationGlobalTPPPresetName.Enabled := not CurrentCycle.CyclesList;
    EditAnimationGlobalTPTurnStep.Text := FloatToStr(CurrentCycle.TrackPointTurnStep);
    EditAnimationGlobalTPMoveStep.Text := FloatToStr(CurrentCycle.TrackPointMoveStep);
    EditAnimationGlobalTPNameStend.Text := CurrentCycle.TrackPointIdleName;
    EditAnimationGlobalExecuteStateName.Text := CurrentCycle.ExecuteStateName;
    ComboBoxAnimationGlobalTPMovementMode.ItemIndex := Ord(CurrentCycle.TrackPointMode);
    ComboBoxAnimationGlobalTPPPresetName.Text := CurrentCycle.TrackPointPresetName;
    RadioButtonAnimationGlobalDisabled.Enabled := True;
    RadioButtonAnimationGlobalSetupTrackPoint.Enabled := True;
    RadioButtonAnimationGlobalSetupTrackPointPreset.Enabled := True;
    RadioButtonAnimationGlobalExecuteState.Enabled := True;
    RadioButtonAnimationGlobalCyclesList.Enabled := True;
  end
  else
  begin
    LabelAnimationGlobalTPTurnStep.Enabled := False;
    LabelAnimationGlobalTPMoveStep.Enabled := False;
    LabelAnimationGlobalTPNameStend.Enabled := False;
    EditAnimationGlobalTPTurnStep.Enabled := False;
    EditAnimationGlobalTPMoveStep.Enabled := False;
    EditAnimationGlobalTPNameStend.Enabled := False;
    EditAnimationGlobalExecuteStateName.Enabled := False;
    ComboBoxAnimationGlobalTPMovementMode.Enabled := False;
    ComboBoxAnimationGlobalTPPPresetName.Enabled := False;
    RadioButtonAnimationGlobalDisabled.Enabled := False;
    RadioButtonAnimationGlobalSetupTrackPoint.Enabled := False;
    RadioButtonAnimationGlobalSetupTrackPointPreset.Enabled := False;
    RadioButtonAnimationGlobalExecuteState.Enabled := False;
    RadioButtonAnimationGlobalCyclesList.Enabled := False;
  end;
  StringGridCycles.Invalidate;
  FUpdating := False;
end;

procedure TFormAnimationCycles.StringGridCyclesClick(Sender: TObject);
var
  P: TPoint;
  R: TRect;
  I: Integer;
begin
  UpdateAnimations;
  if CurrentCycle <> nil then
  begin
    P := StringGridCycles.ScreenToClient(Mouse.CursorPos);
    R := StringGridCycles.CellRect(StringGridCycles.Col, StringGridCycles.Row);
    if CurrentCycle.Action <> actAnimation then Inc(R.Top, 2);
    I := (P.Y - R.Top) div Abs(StringGridCycles.Font.Height - 2);
    if I < 0 then I := 0;
    if CurrentCycle.Action <> actAnimation then
    begin
      if I = 0 then Exit;
      Dec(I);
    end;
    ListBoxAnimations.ItemIndex := Min(I, ListBoxAnimations.Count - 1);
    if not FUpdating then ListBoxAnimationsClick(ListBoxAnimations);
  end;
end;

procedure TFormAnimationCycles.ButtonRemoveAnimationClick(Sender: TObject);
begin
  if CurrentItem <> nil then
  begin
    FChanged := True;
    CurrentCycle.Remove(CurrentItem);
    UpdateAnimations;
    StringGridCycles.Invalidate;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonAddAnimationClick(Sender: TObject);
var
  Cycle: TXAnimationCycles;
  Item: TXAnimationCycleItem;
begin
  if (FList = nil) or (FList.Count = 0) then Exit;
  if CurrentCycle = nil then
  begin
    FChanged := True;
    Cycle := FList.GetOrCreateSwitcher(StringGridCycles.Cells[StringGridCycles.Col, 0],
      StringGridCycles.Cells[0, StringGridCycles.Row]);
    StringGridCycles.Objects[StringGridCycles.Col, StringGridCycles.Row] := Cycle;
  end;
  if CurrentCycle <> nil then
  begin
    FChanged := True;
    PageControlAnimation.ActivePage := TabSheetAnimationItem;
    if Sender = ButtonAddAnimation then Item := CurrentCycle.Add(-1)
    else Item := CurrentCycle.Add(ListBoxAnimations.ItemIndex);
    UpdateAnimations;
    ListBoxAnimations.ItemIndex := ListBoxAnimations.Items.IndexOfObject(Item);
    ListBoxAnimationsClick(ListBoxAnimations);
    StringGridCycles.Invalidate;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonRemoveCellCycleClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and
    (MessageDlg('Remove animation cell: from "' + CurrentCycle.FromName + '" to "' + CurrentCycle.Name + '"',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FChanged := True;
    FList.Delete(CurrentCycle);
    UpdateGrid;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonRemoveRowCycleClick(Sender: TObject);
begin
  if (FList <> nil) and (FList.Count > 0) and (FList.Count > 0) and
    (MessageDlg('Remove animation cycles: ' + FList.GetAnimationCycles(StringGridCycles.Row - 1).Name,
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FChanged := True;
    FList.Delete(StringGridCycles.Row - 1);
    UpdateGrid;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonChangeRowNameCycleClick(Sender: TObject);
var
  Value: AnsiString;
begin
  if (FList = nil) or (FList.Count = 0) then Exit;
  Value := FList.GetAnimationCycles(StringGridCycles.Row - 1).Name;
  if InputQuery('Change row cycle name', 'New cycle name', Value) and (Trim(Value) <> '') then
  begin
    FChanged := True;
    FList.GetAnimationCycles(StringGridCycles.Row - 1).SetName(Trim(Value));
    UpdateGrid;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.StringGridCyclesDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  Cycle: TXAnimationCycles;
  Y: Integer;
  S: AnsiString;
  OldColor: TColor;
  I: Integer;
begin
  with StringGridCycles.Canvas do
  begin
    Brush.Style := bsSolid;
    Font := StringGridCycles.Font;
    if gdSelected in State then
    begin
      Brush.Color := clHighlight;
      Font.Color := clHighlightText;
    end
    else if (ACol = 0) or (ARow = 0) then Brush.Color := StringGridCycles.FixedColor
    else if (StringGridCycles.Objects[ACol, ARow] <> nil) and
      TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]).CyclesList then Brush.Color := $FFDDDD
    else if ACol = ARow then Brush.Color := $CAFFFF
    else if (ACol = StringGridCycles.Col) or (ARow = StringGridCycles.Row) then Brush.Color := $E8E8E8
    else Brush.Color := StringGridCycles.Color;
    FillRect(Rect);
    if (gdSelected in State) and (ListBoxAnimations.ItemIndex >= 0) and
      (StringGridCycles.Objects[ACol, ARow] <> nil) then
    begin
      Brush.Style := bsSolid;
      Brush.Color := $CAFFFF;
      Pen.Color := clBlack;
      if TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]).Action = actAnimation then
        Rectangle(Types.Rect(Rect.Left, Rect.Top + Abs(ListBoxAnimations.ItemIndex * (Font.Height - 2)),
          Rect.Right, Rect.Top + 3 + Abs((ListBoxAnimations.ItemIndex + 1) * (Font.Height - 2))))
      else
        Rectangle(Types.Rect(Rect.Left, Rect.Top + 2 + Abs((ListBoxAnimations.ItemIndex + 1) * (Font.Height - 2)),
          Rect.Right, Rect.Top + 3 + Abs((ListBoxAnimations.ItemIndex + 2) * (Font.Height - 2))));
      Brush.Style := bsClear;
    end;
    OldColor := Font.Color;
    Brush.Style := bsClear;
    Y := Rect.Top;
    if (ACol = 0) or (ARow = 0) then
    begin
      S := StringGridCycles.Cells[ACol, ARow];
      Font.Color := OldColor;
      TextRect(Rect, Rect.Left + 2, Y + 2, S);
    end
    else
    begin
      Cycle := TXAnimationCycles(StringGridCycles.Objects[ACol, ARow]);
      if Cycle <> nil then
      begin
        if Cycle.Action <> actAnimation then
        begin
          S := ItemText(Cycle);
          Font.Color := ItemColor(Cycle, False);
          Brush.Style := bsClear;
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left, Rect.Top, Rect.Right, Rect.Top - (Font.Height - 2) + 3));
          Brush.Style := bsSolid;
          Brush.Color := clBtnFace;
          TextRect(Types.Rect(Rect.Left + 1, Rect.Top + 1, Rect.Right - 1, Rect.Top - (Font.Height - 2) + 2),
            Rect.Left + 2, Y, S);
          Y := Y - (Font.Height - 2) + 2;
          Brush.Style := bsClear;
        end;
        for I := 0 to Cycle.GetCount - 1 do
        begin
          S := ItemText(Cycle.GetItems(I));
          if (gdSelected in State) and (I = ListBoxAnimations.ItemIndex) then
            Font.Color := ItemColor(Cycle.GetItems(I), False)
          else Font.Color := ItemColor(Cycle.GetItems(I), gdSelected in State);
          TextRect(Rect, Rect.Left + 2, Y, S);
          Dec(Y, Font.Height - 2);
        end;
      end;
    end;
  end;
end;

procedure TFormAnimationCycles.ResizeGrid;
var
  I, J, MaxSize, Size, K, Width: Integer;
  Cycle: TXAnimationCycles;
begin
  StringGridCycles.RowHeights[0] := 20;
  StringGridCycles.Canvas.Font := StringGridCycles.Font;
  for I := 0 to StringGridCycles.ColCount - 1 do
  begin
    MaxSize := 0;
    for J := 0 to StringGridCycles.RowCount - 1 do
    begin
      if StringGridCycles.Objects[I, J] = nil then
        Size := StringGridCycles.Canvas.TextWidth(StringGridCycles.Cells[I, J])
      else
      begin
        Size := 0;
        Cycle := TXAnimationCycles(StringGridCycles.Objects[I, J]);
        if Cycle.Action <> actAnimation then
        begin
          Width := StringGridCycles.Canvas.TextWidth(ItemText(Cycle));
          if Width > Size then Size := Width;
        end;
        for K := Cycle.GetCount - 1 downto 0 do
        begin
          Width := StringGridCycles.Canvas.TextWidth(ItemText(Cycle.GetItems(K)));
          if Width > Size then Size := Width;
        end;
      end;
      if Size > MaxSize then MaxSize := Size;
    end;
    Inc(MaxSize, 8);
    StringGridCycles.ColWidths[I] := MaxSize;
  end;
  for J := 0 to StringGridCycles.RowCount - 1 do
  begin
    MaxSize := 0;
    for I := 0 to StringGridCycles.ColCount - 1 do
    begin
      if StringGridCycles.Objects[I, J] = nil then Size := 1
      else if TXAnimationCycles(StringGridCycles.Objects[I, J]).Action <> actAnimation then
        Size := TXAnimationCycles(StringGridCycles.Objects[I, J]).GetCount + 1
      else Size := TXAnimationCycles(StringGridCycles.Objects[I, J]).GetCount;
      if Size > MaxSize then MaxSize := Size;
    end;
    MaxSize := Abs(StringGridCycles.Font.Height - 2) * MaxSize + 8;
    StringGridCycles.RowHeights[J] := MaxSize;
  end;
end;

procedure TFormAnimationCycles.ButtonCycleMoveUpClick(Sender: TObject);
begin
  if (FList <> nil) and (StringGridCycles.Row > 1) then
  begin
    FChanged := True;
    FList.SwapIndices(StringGridCycles.Row - 1, StringGridCycles.Row - 2);
    StringGridCycles.Row := StringGridCycles.Row - 1;
    UpdateGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonCycleMoveDownClick(Sender: TObject);
begin
  if (FList <> nil) and (StringGridCycles.Row < StringGridCycles.RowCount - 1) then
  begin
    FChanged := True;
    FList.SwapIndices(StringGridCycles.Row - 1, StringGridCycles.Row);
    StringGridCycles.Row := StringGridCycles.Row + 1;
    UpdateGrid;
  end;
end;

procedure TFormAnimationCycles.ButtonLoadAAFClick(Sender: TObject);
var
  Animations: TXAnimations;
  I: Integer;
begin
  if OpenDialogAAF.Execute then
  begin
    Animations := TXAnimations.Create;
    ComboBoxAnimationName.Clear;
    try
      Animations.LoadFromFile(OpenDialogAAF.FileName);
      for I := 0 to Animations.Count - 1 do
        ComboBoxAnimationName.AddItem(Animations.GetItems(I).Name, nil);
    finally
      UpdateAnimations;
      StringGridCycles.Invalidate;
      ResizeGrid;
      Animations.Free;
    end;
  end;
end;

procedure TFormAnimationCycles.ListBoxAnimationsDrawItem(Control: TWinControl; Index: Integer; Rect: TRect; State: TOwnerDrawState);
var
  Item: TXAnimationCycleItem;
  S: AnsiString;
begin
  with ListBoxAnimations.Canvas do
  begin
    Item := TXAnimationCycleItem(ListBoxAnimations.Items.Objects[Index]);
    if Item <> nil then
    begin
      S := ItemText(Item);
      Font.Color := ItemColor(Item, [odSelected, odFocused] * State <> []);
      TextRect(Rect, Rect.Left + 2, Rect.Top, S);
    end;
  end;
end;

procedure TFormAnimationCycles.MenuItemLoadClick(Sender: TObject);
begin
  if (FList <> nil) and OpenDialogCycles.Execute then
  begin
    FList.LoadFromFile(OpenDialogCycles.FileName);
    Caption := 'AnimationCyclesEditor: ' + FList.Name + '[' + FList.FileName + ']';
    UpdateGrid;
    ResizeGrid;
    FChanged := False;
  end;
end;

procedure TFormAnimationCycles.MenuItemSaveClick(Sender: TObject);
begin
  if FList <> nil then
  begin
    if FileStreamExists(FList.FileName) then SaveDialogCycles.FileName := ExpandFileName(FList.FileName);
    if SaveDialogCycles.Execute then FList.SaveToFile(SaveDialogCycles.FileName);
    FChanged := False;
  end;
end;

procedure TFormAnimationCycles.ButtonAnimationMoveUpClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  if (CurrentItem <> nil) and (CurrentCycle.IndexOf(CurrentItem) > 0) then
  begin
    FChanged := True;
    Item := CurrentItem;
    CurrentCycle.Swap(CurrentCycle.IndexOf(Item), CurrentCycle.IndexOf(Item) - 1);
    UpdateAnimations;
    ListBoxAnimations.ItemIndex := CurrentCycle.IndexOf(Item);
    ListBoxAnimationsClick(ListBoxAnimations);
    ListBoxAnimations.Invalidate;
    StringGridCycles.Invalidate;
  end;
end;

procedure TFormAnimationCycles.ButtonAnimationMoveDownClick(Sender: TObject);
var
  Item: TXAnimationCycleItem;
begin
  if (CurrentItem <> nil) and (CurrentCycle.IndexOf(CurrentItem) < CurrentCycle.GetCount - 1) then
  begin
    FChanged := True;
    Item := CurrentItem;
    CurrentCycle.Swap(CurrentCycle.IndexOf(Item), CurrentCycle.IndexOf(Item) + 1);
    UpdateAnimations;
    ListBoxAnimations.ItemIndex := CurrentCycle.IndexOf(Item);
    ListBoxAnimationsClick(ListBoxAnimations);
    ListBoxAnimations.Invalidate;
    StringGridCycles.Invalidate;
  end;
end;

procedure TFormAnimationCycles.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if FChanged then
    case MessageDlg('Animation cycles changed, save it?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrCancel:
        begin
          CanClose := False;
          Exit;
        end;
      mrNo: CanClose := True;
      mrYes:
        begin
          MenuItemSave.Click;
          CanClose := True;
        end;
    end
  else CanClose := True;
end;

procedure TFormAnimationCycles.MenuCopyAnimationItemClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (CurrentItem <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    CurrentItem.SaveItemToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'item');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuCopyAnimationGlobalClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (CurrentCycle <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    CurrentCycle.SaveItemToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'global');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuCopyAnimationCycleClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (CurrentCycle <> nil) and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Parser.AddSection(nil, '', '', '');
    CurrentCycle.SaveToStruct(Parser.GetSection(0));
    Parser.GetSection(0).WriteAsString('Class', 'cycle');
    Parser.SaveToStream(Stream);
    Clipboard.AsText := Stream.DataString;
    Stream.Free;
    Parser.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_COPY, 0, 0);
end;

procedure TFormAnimationCycles.MenuPastClick(Sender: TObject);
var
  Parser: TOSWParserEx;
  Stream: TStringStream;
begin
  if (FList <> nil) and (Clipboard.AsText <> '') and ((ActiveControl = nil) or (ActiveControl.Tag = 100)) then
  begin
    FChanged := True;
    Parser := TOSWParserEx.Create;
    Stream := TStringStream.Create('');
    Stream.WriteString(Clipboard.AsText);
    Stream.Position := 0;
    if Parser.LoadFromStream(Stream) and (Parser.GetCount > 0) and
      (Parser.GetSection(0).ReadAsString('class', '') <> '') then
    begin
      if Parser.GetSection(0).ReadAsString('class', '') = 'item' then
      begin
        if Sender = MenuPast then ButtonAddAnimation.Click else ButtonInsertAnimation.Click;
        if CurrentItem <> nil then CurrentItem.LoadItemFromStruct(Parser.GetSection(0));
      end
      else if Parser.GetSection(0).ReadAsString('class', '') = 'global' then
      begin
        if CurrentCycle <> nil then CurrentCycle.LoadItemFromStruct(Parser.GetSection(0));
      end
      else if Parser.GetSection(0).ReadAsString('class', '') = 'cycle' then
      begin
        if CurrentCycle = nil then ButtonAddAnimation.Click;
        if CurrentCycle <> nil then CurrentCycle.LoadFromStruct(Parser.GetSection(0));
      end;
      UpdateAnimations;
      StringGridCycles.Invalidate;
      ResizeGrid;
    end
    else
    begin
      if Sender = MenuPast then ButtonAddAnimation.Click else ButtonInsertAnimation.Click;
      if CurrentItem <> nil then CurrentItem.AnimationName := Clipboard.AsText;
    end;
    Parser.Free;
    Stream.Free;
  end
  else if ActiveControl <> nil then
    SendMessage(ActiveControl.Handle, WM_PASTE, 0, 0);
end;

procedure TFormAnimationCycles.MenuItemDeleteAnimationItemClick(Sender: TObject);
begin
  ButtonRemoveAnimation.Click;
end;

procedure TFormAnimationCycles.RadioButtonAnimationPlayAnimationClick(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.Action := actAnimation;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationNameChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.NumberCycle := StrToIntDef(SpinEditAnimationPlayCount.Text, CurrentItem.NumberCycle);
    CurrentItem.AnimationName := ComboBoxAnimationName.Text;
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointClick(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.Action := actTrackPoint;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationSetupTrackPointPresetClick(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.Action := actTrackPointPreset;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.TrackPointMoveStep := StrToFloatDef(EditAnimationTPMoveStep.Text, CurrentItem.TrackPointMoveStep);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPTurnStepChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.TrackPointTurnStep := StrToFloatDef(EditAnimationTPTurnStep.Text, CurrentItem.TrackPointTurnStep);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPNameStendChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.TrackPointIdleName := Trim(EditAnimationTPNameStend.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationExecuteStateClick(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.Action := actExecuteState;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.EditAnimationExecuteStateNameChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.ExecuteStateName := Trim(EditAnimationExecuteStateName.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

function TFormAnimationCycles.ItemText(Item: TXAnimationCycleItem): AnsiString;
begin
  if Item.Action = actAnimation then
    Result := IntToStr(Item.NumberCycle) + ': ' + Item.AnimationName
  else if Item.Action = actTrackPoint then
    Result := Format('TP: [%0.3f/%0.3f - %s]: %s', [Item.TrackPointMoveStep, Item.TrackPointTurnStep,
      cMovementMode[Item.TrackPointMode], Item.TrackPointIdleName])
  else if Item.Action = actTrackPointPreset then
    Result := Format('TPP: [%0.3f - %s]: %s', [Item.TrackPointMoveStep, Item.TrackPointPresetName, Item.TrackPointIdleName])
  else Result := 'Execute: ' + Item.ExecuteStateName;
end;

function TFormAnimationCycles.ItemColor(Item: TXAnimationCycleItem; Selected: Boolean): TColor;
begin
  if Item.Action = actAnimation then
  begin
    if Selected then Result := clWhite else Result := clBlack;
    if (ComboBoxAnimationName.Items.Count > 0) and ((Item.Owner = nil) or not Item.Owner.CyclesList) and
      (ComboBoxAnimationName.Items.IndexOf(Item.AnimationName) < 0) then Result := clRed;
  end
  else if Item.Action = actTrackPoint then
  begin
    if Selected then Result := clLime else Result := clGreen;
  end
  else if Item.Action = actTrackPointPreset then
  begin
    if Selected then Result := clLime else Result := clGreen;
  end
  else if Selected then Result := clSilver else Result := clGray;
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPMovementModeChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) and (ComboBoxAnimationTPMovementMode.ItemIndex >= 0) then
  begin
    CurrentItem.TrackPointMode := TXMovementMode(ComboBoxAnimationTPMovementMode.ItemIndex);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationTPPPresetNameChange(Sender: TObject);
begin
  if not FUpdating and (CurrentItem <> nil) then
  begin
    CurrentItem.TrackPointPresetName := Trim(ComboBoxAnimationTPPPresetName.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalDisabledClick(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.SetIsCyclesList(False);
    CurrentCycle.Action := actAnimation;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointClick(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.SetIsCyclesList(False);
    CurrentCycle.Action := actTrackPoint;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalSetupTrackPointPresetClick(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.SetIsCyclesList(False);
    CurrentCycle.Action := actTrackPointPreset;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPMoveStepChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.TrackPointMoveStep := StrToFloatDef(EditAnimationGlobalTPMoveStep.Text, CurrentCycle.TrackPointMoveStep);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPTurnStepChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.TrackPointTurnStep := StrToFloatDef(EditAnimationGlobalTPTurnStep.Text, CurrentCycle.TrackPointTurnStep);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalTPNameStendChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.TrackPointIdleName := Trim(EditAnimationGlobalTPNameStend.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPMovementModeChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) and (ComboBoxAnimationGlobalTPMovementMode.ItemIndex >= 0) then
  begin
    CurrentCycle.TrackPointMode := TXMovementMode(ComboBoxAnimationGlobalTPMovementMode.ItemIndex);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.ComboBoxAnimationGlobalTPPPresetNameChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.TrackPointPresetName := Trim(ComboBoxAnimationGlobalTPPPresetName.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalExecuteStateClick(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.SetIsCyclesList(False);
    CurrentCycle.Action := actExecuteState;
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.EditAnimationGlobalExecuteStateNameChange(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.ExecuteStateName := Trim(EditAnimationGlobalExecuteStateName.Text);
    FChanged := True;
    FUpdating := True;
    UpdateAnimations;
    ResizeGrid;
    FUpdating := False;
  end;
end;

procedure TFormAnimationCycles.StringGridCyclesDblClick(Sender: TObject);
var
  P: TPoint;
  X, Y: Integer;
begin
  P := StringGridCycles.ScreenToClient(Mouse.CursorPos);
  StringGridCycles.MouseToCell(P.X, P.Y, X, Y);
  if (X = 0) and (Y <> 0) then
  begin
    StringGridCycles.Col := Y;
    StringGridCycles.Row := Y;
  end
  else if (X <> 0) and (Y = 0) then
  begin
    StringGridCycles.Col := X;
    StringGridCycles.Row := X;
  end;
end;

procedure TFormAnimationCycles.EditAnimationTPMoveStepKeyPress(Sender: TObject; var Key: Char);
begin
  if GetAsyncKeyState(VK_CONTROL) >= 0 then
    if Key in [',', '.'] then Key := DecimalSeparator
    else if (Key in [#8, '0'..'9']) = False then Key := #0;
end;

procedure TFormAnimationCycles.MenuItemSelectUpAnimationClick(Sender: TObject);
begin
  if ListBoxAnimations.ItemIndex <= 0 then
    ListBoxAnimations.ItemIndex := ListBoxAnimations.Count - 1
  else ListBoxAnimations.ItemIndex := ListBoxAnimations.ItemIndex - 1;
  ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.MenuItemSelectDownAnimationClick(Sender: TObject);
begin
  if ListBoxAnimations.ItemIndex >= ListBoxAnimations.Count - 1 then
    ListBoxAnimations.ItemIndex := Min(0, ListBoxAnimations.Count - 1)
  else ListBoxAnimations.ItemIndex := ListBoxAnimations.ItemIndex + 1;
  ListBoxAnimationsClick(ListBoxAnimations);
end;

procedure TFormAnimationCycles.MenuItemSelectItemSetupClick(Sender: TObject);
begin
  PageControlAnimation.ActivePage := TabSheetAnimationItem;
end;

procedure TFormAnimationCycles.MenuItemSelectGlobalSetupClick(Sender: TObject);
begin
  PageControlAnimation.ActivePage := TabSheetAnimationGlobal;
end;

procedure TFormAnimationCycles.CheckBoxAnimationSkipActionsClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and not FUpdating then
  begin
    if CheckBoxAnimationSkipActions.Checked then
      CurrentCycle.Options := CurrentCycle.Options + [acoSkipActions]
    else
      CurrentCycle.Options := CurrentCycle.Options - [acoSkipActions];
    FChanged := True;
  end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomCycleClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and not FUpdating then
  begin
    if CheckBoxAnimationRandomCycle.Checked then
      CurrentCycle.Options := CurrentCycle.Options + [acoRandomCycle]
    else
      CurrentCycle.Options := CurrentCycle.Options - [acoRandomCycle];
    FChanged := True;
  end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationRandomFrameClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and not FUpdating then
  begin
    if CheckBoxAnimationRandomFrame.Checked then
      CurrentCycle.Options := CurrentCycle.Options + [acoRandomFrame]
    else
      CurrentCycle.Options := CurrentCycle.Options - [acoRandomFrame];
    FChanged := True;
  end;
end;

procedure TFormAnimationCycles.RadioButtonAnimationGlobalCyclesListClick(Sender: TObject);
begin
  if not FUpdating and (CurrentCycle <> nil) then
  begin
    CurrentCycle.SetIsCyclesList(True);
    FChanged := True;
    UpdateAnimations;
    ResizeGrid;
  end;
end;

procedure TFormAnimationCycles.CheckBoxAnimationSmoothAnimationClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and not FUpdating then
  begin
    if CheckBoxAnimationSmoothAnimation.Checked then
      CurrentCycle.Options := CurrentCycle.Options + [acoSmoothAnimation]
    else
      CurrentCycle.Options := CurrentCycle.Options - [acoSmoothAnimation];
    FChanged := True;
  end;
end;

procedure TFormAnimationCycles.SpeedButtonEditItemPressetClick(Sender: TObject);
begin
  if (CurrentItem <> nil) and (CurrentItem.TrackPointPreset <> nil) then
  begin
    FormTrackPointPreset.Edit(CurrentItem.TrackPointPreset).ShowModal;
    CurrentItem.TrackPointPreset.Resort;
    CurrentItem.TrackPointPresetName := CurrentItem.TrackPointPreset.Name;
    UpdateAnimations;
  end;
end;

procedure TFormAnimationCycles.SpeedButtonEditGlobalPresetClick(Sender: TObject);
begin
  if (CurrentCycle <> nil) and (CurrentCycle.TrackPointPreset <> nil) then
  begin
    FormTrackPointPreset.Edit(CurrentCycle.TrackPointPreset).ShowModal;
    CurrentCycle.TrackPointPreset.Resort;
    CurrentCycle.TrackPointPresetName := CurrentCycle.TrackPointPreset.Name;
    UpdateGrid;
  end;
end;

end.
