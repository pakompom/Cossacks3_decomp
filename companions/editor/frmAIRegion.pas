unit frmAIRegion;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, XAIRegion;

type
  TFormAIRegion = class(TForm) // @size $394
  published
    ListBoxAIRegionList: TListBox; // @offset $2F8
    LabelAIRegionList: TLabel; // @offset $2FC
    LabelAIRegionName: TLabel; // @offset $300
    EditAIRegionName: TEdit; // @offset $304
    CheckBoxAIRegionEnabled: TCheckBox; // @offset $308
    LabelAIRegionMinX: TLabel; // @offset $30C
    LabelAIRegionMinY: TLabel; // @offset $310
    LabelAIRegionMaxX: TLabel; // @offset $314
    EditAIRegionMinX: TEdit; // @offset $318
    EditAIRegionMinY: TEdit; // @offset $31C
    EditAIRegionMaxX: TEdit; // @offset $320
    CheckBoxAIRegionScanObjects: TCheckBox; // @offset $324
    LabelAIRegionOnProgress: TLabel; // @offset $328
    LabelAIRegionInterval: TLabel; // @offset $32C
    EditAIRegionInterval: TEdit; // @offset $330
    EditAIRegionDeltaTime: TEdit; // @offset $334
    LabelAIRegionDeltaTime: TLabel; // @offset $338
    EditAIRegionMaxY: TEdit; // @offset $33C
    LabelAIRegionMaxY: TLabel; // @offset $340
    ButtonAIRegionStateMachine: TButton; // @offset $344
    ComboBoxAIRegionStateOnProgress: TComboBox; // @offset $348
    ButtonAIRegionAdd: TButton; // @offset $34C
    ButtonAIRegionRemove: TButton; // @offset $350
    CheckBoxAIRegionManagerEnable: TCheckBox; // @offset $354
    LabelAIRegionScanPlayerName: TLabel; // @offset $358
    EditAIRegionScanPlayerName: TEdit; // @offset $35C
    LabelAIRegionScanMode: TLabel; // @offset $360
    ComboBoxAIRegionScanMode: TComboBox; // @offset $364
    LabelOnInclude: TLabel; // @offset $368
    LabelOnDeclude: TLabel; // @offset $36C
    ComboBoxAIRegionStateOnInclude: TComboBox; // @offset $370
    ComboBoxAIRegionStateOnDeclude: TComboBox; // @offset $374
    SpeedButtonGetAreaFromTerrain: TSpeedButton; // @offset $378
    LabelOnNotify: TLabel; // @offset $37C
    EditOnNotify: TEdit; // @offset $380
    ButtonSave: TButton; // @offset $384
    ButtonLoad: TButton; // @offset $388
    CheckBoxAIRegionExecuteAsFunc: TCheckBox; // @offset $38C
    procedure ButtonAIRegionAddClick(Sender: TObject); // @addr $65D360
    procedure ListBoxAIRegionListClick(Sender: TObject); // @addr $65D454
    procedure ButtonAIRegionRemoveClick(Sender: TObject); // @addr $65D4A0
    procedure EditAIRegionNameChange(Sender: TObject); // @addr $65D4D8
    procedure ButtonAIRegionStateMachineClick(Sender: TObject); // @addr $65D58C
    procedure ComboBoxAIRegionStateOnProgressChange(Sender: TObject); // @addr $65D5F8
    procedure CheckBoxAIRegionEnabledClick(Sender: TObject); // @addr $65D684
    procedure CheckBoxAIRegionScanObjectsClick(Sender: TObject); // @addr $65D6C4
    procedure EditAIRegionMinXChange(Sender: TObject); // @addr $65D704
    procedure EditAIRegionMinYChange(Sender: TObject); // @addr $65D790
    procedure EditAIRegionMaxXChange(Sender: TObject); // @addr $65D81C
    procedure EditAIRegionMaxYChange(Sender: TObject); // @addr $65D8A8
    procedure EditAIRegionIntervalChange(Sender: TObject); // @addr $65D934
    procedure EditAIRegionDeltaTimeChange(Sender: TObject); // @addr $65D9B4
    procedure CheckBoxAIRegionManagerEnableClick(Sender: TObject); // @addr $65DA38
    procedure EditAIRegionScanPlayerNameChange(Sender: TObject); // @addr $65DA60
    procedure ComboBoxAIRegionScanModeChange(Sender: TObject); // @addr $65DAD4
    procedure ComboBoxAIRegionStateOnIncludeChange(Sender: TObject); // @addr $65DB14
    procedure ComboBoxAIRegionStateOnDecludeChange(Sender: TObject); // @addr $65DB88
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject); // @addr $65DBFC
    procedure EditOnNotifyChange(Sender: TObject); // @addr $65DCC8
    procedure ButtonSaveClick(Sender: TObject); // @addr $65DD58
    procedure ButtonLoadClick(Sender: TObject); // @addr $65DDB4
    procedure CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject); // @addr $65DE20
  private
    FManager: TXAIRegionManager; // @offset $390
  public
    procedure SetManager(Value: TXAIRegionManager); // @addr $65C488
    procedure RefreshRegions; // @addr $65C4C0
    procedure RefreshStates; // @addr $65C520
    procedure EnableControls; // @addr $65C68C
    procedure DisableControls; // @addr $65CEC8
    procedure GetAreaFromTerrain(Sender: TObject); // @addr $65DC18
  published
    property AIRegionManager: TXAIRegionManager read FManager write SetManager;
  end;

procedure ReleaseFormAIRegion; // @addr $65C46C
function FormAIRegion: TFormAIRegion; // @addr $65C448

var
  vFormAIRegion: TFormAIRegion; // @addr $A39A20

implementation

uses SysUtils, Dialogs, XProject, XManager, OSWGeometry, frmAIXEditor, OSWCrossPlatform;

{$R *.dfm}

function FormAIRegion: TFormAIRegion;
begin
  if vFormAIRegion = nil then vFormAIRegion := TFormAIRegion.Create(nil);
  Result := vFormAIRegion;
end;

procedure ReleaseFormAIRegion;
begin
  if vFormAIRegion <> nil then
  begin
    vFormAIRegion.Free;
    vFormAIRegion := nil;
  end;
end;

procedure TFormAIRegion.SetManager(Value: TXAIRegionManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    DisableControls;
    RefreshRegions;
    CheckBoxAIRegionManagerEnable.Checked := FManager.Enabled;
  end;
end;

procedure TFormAIRegion.RefreshRegions;
var
  I: Integer;
begin
  if FManager <> nil then
  begin
    ListBoxAIRegionList.Clear;
    for I := 0 to FManager.AIRegions.Count - 1 do
      ListBoxAIRegionList.Items.Add(FManager.AIRegions.GetItems(I).Name);
  end;
end;

procedure TFormAIRegion.RefreshStates;
var
  I: Integer;
begin
  if FManager <> nil then
  begin
    ComboBoxAIRegionStateOnProgress.Clear;
    ComboBoxAIRegionStateOnProgress.Items.Add('');
    ComboBoxAIRegionStateOnInclude.Clear;
    ComboBoxAIRegionStateOnInclude.Items.Add('');
    ComboBoxAIRegionStateOnDeclude.Clear;
    ComboBoxAIRegionStateOnDeclude.Items.Add('');
    for I := 0 to FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).StateMachine.StateCount - 1 do
    begin
      ComboBoxAIRegionStateOnProgress.Items.Add(
        FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).StateMachine.GetStates(I).FName);
      ComboBoxAIRegionStateOnInclude.Items.Add(
        FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).StateMachine.GetStates(I).FName);
      ComboBoxAIRegionStateOnDeclude.Items.Add(
        FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).StateMachine.GetStates(I).FName);
    end;
  end;
end;

procedure TFormAIRegion.EnableControls;
begin
  FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).CorrectMinMax;
  LabelAIRegionName.Enabled := True;
  EditAIRegionName.Enabled := True;
  EditAIRegionName.OnChange := nil;
  EditAIRegionName.Text := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Name;
  EditAIRegionName.OnChange := EditAIRegionNameChange;
  ButtonAIRegionStateMachine.Enabled := True;
  LabelAIRegionOnProgress.Enabled := True;
  ComboBoxAIRegionStateOnProgress.Enabled := True;
  ComboBoxAIRegionStateOnProgress.OnChange := nil;
  RefreshStates;
  ComboBoxAIRegionStateOnProgress.ItemIndex := ComboBoxAIRegionStateOnProgress.Items.IndexOf(
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnProgress);
  ComboBoxAIRegionStateOnProgress.OnChange := ComboBoxAIRegionStateOnProgressChange;
  LabelOnInclude.Enabled := True;
  ComboBoxAIRegionStateOnInclude.Enabled := True;
  ComboBoxAIRegionStateOnInclude.OnChange := nil;
  ComboBoxAIRegionStateOnInclude.ItemIndex := ComboBoxAIRegionStateOnInclude.Items.IndexOf(
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnInclude);
  ComboBoxAIRegionStateOnInclude.Text := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnInclude;
  ComboBoxAIRegionStateOnInclude.OnChange := ComboBoxAIRegionStateOnIncludeChange;
  LabelOnDeclude.Enabled := True;
  ComboBoxAIRegionStateOnDeclude.Enabled := True;
  ComboBoxAIRegionStateOnDeclude.OnChange := nil;
  ComboBoxAIRegionStateOnDeclude.ItemIndex := ComboBoxAIRegionStateOnDeclude.Items.IndexOf(
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnDeclude);
  ComboBoxAIRegionStateOnDeclude.Text := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnDeclude;
  ComboBoxAIRegionStateOnDeclude.OnChange := ComboBoxAIRegionStateOnDecludeChange;
  ButtonAIRegionRemove.Enabled := True;
  CheckBoxAIRegionEnabled.Enabled := True;
  CheckBoxAIRegionEnabled.OnClick := nil;
  CheckBoxAIRegionEnabled.Checked := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Enabled;
  CheckBoxAIRegionEnabled.OnClick := CheckBoxAIRegionEnabledClick;
  CheckBoxAIRegionScanObjects.Enabled := True;
  CheckBoxAIRegionScanObjects.OnClick := nil;
  CheckBoxAIRegionScanObjects.Checked := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanObjects;
  CheckBoxAIRegionScanObjects.OnClick := CheckBoxAIRegionScanObjectsClick;
  CheckBoxAIRegionExecuteAsFunc.Enabled := True;
  CheckBoxAIRegionExecuteAsFunc.OnClick := nil;
  CheckBoxAIRegionExecuteAsFunc.Checked := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ExecuteAsFunc;
  CheckBoxAIRegionExecuteAsFunc.OnClick := CheckBoxAIRegionExecuteAsFuncClick;
  LabelOnNotify.Enabled := True;
  EditOnNotify.Enabled := True;
  EditOnNotify.OnChange := nil;
  EditOnNotify.Text := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnNotify;
  EditOnNotify.OnChange := EditOnNotifyChange;
  LabelAIRegionMinX.Enabled := True;
  EditAIRegionMinX.Enabled := True;
  EditAIRegionMinX.OnChange := nil;
  EditAIRegionMinX.Text := FloatToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MinX);
  EditAIRegionMinX.OnChange := EditAIRegionMinXChange;
  LabelAIRegionMinY.Enabled := True;
  EditAIRegionMinY.Enabled := True;
  EditAIRegionMinY.OnChange := nil;
  EditAIRegionMinY.Text := FloatToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MinY);
  EditAIRegionMinY.OnChange := EditAIRegionMinYChange;
  LabelAIRegionMaxX.Enabled := True;
  EditAIRegionMaxX.Enabled := True;
  EditAIRegionMaxX.OnChange := nil;
  EditAIRegionMaxX.Text := FloatToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MaxX);
  EditAIRegionMaxX.OnChange := EditAIRegionMaxXChange;
  LabelAIRegionMaxY.Enabled := True;
  EditAIRegionMaxY.Enabled := True;
  EditAIRegionMaxY.OnChange := nil;
  EditAIRegionMaxY.Text := FloatToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MaxY);
  EditAIRegionMaxY.OnChange := EditAIRegionMaxYChange;
  LabelAIRegionInterval.Enabled := True;
  EditAIRegionInterval.Enabled := True;
  EditAIRegionInterval.OnChange := nil;
  EditAIRegionInterval.Text := IntToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Interval);
  EditAIRegionInterval.OnChange := EditAIRegionIntervalChange;
  LabelAIRegionDeltaTime.Enabled := True;
  EditAIRegionDeltaTime.Enabled := True;
  EditAIRegionDeltaTime.OnChange := nil;
  EditAIRegionDeltaTime.Text := FloatToStr(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).DeltaTime);
  EditAIRegionDeltaTime.OnChange := EditAIRegionDeltaTimeChange;
  LabelAIRegionScanPlayerName.Enabled := True;
  EditAIRegionScanPlayerName.Enabled := True;
  EditAIRegionScanPlayerName.OnChange := nil;
  EditAIRegionScanPlayerName.Text := FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanPlayerName;
  EditAIRegionScanPlayerName.OnChange := EditAIRegionScanPlayerNameChange;
  LabelAIRegionScanMode.Enabled := True;
  ComboBoxAIRegionScanMode.Enabled := True;
  ComboBoxAIRegionScanMode.OnChange := nil;
  ComboBoxAIRegionScanMode.ItemIndex := Ord(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanMode);
  ComboBoxAIRegionScanMode.OnChange := ComboBoxAIRegionScanModeChange;
  SpeedButtonGetAreaFromTerrain.Enabled := True;
end;

procedure TFormAIRegion.DisableControls;
begin
  LabelAIRegionName.Enabled := False;
  EditAIRegionName.OnChange := nil;
  EditAIRegionName.Text := '';
  EditAIRegionName.OnChange := EditAIRegionNameChange;
  EditAIRegionName.Enabled := False;
  ButtonAIRegionStateMachine.Enabled := False;
  LabelAIRegionOnProgress.Enabled := False;
  ComboBoxAIRegionStateOnProgress.OnChange := nil;
  ComboBoxAIRegionStateOnProgress.ItemIndex := -1;
  ComboBoxAIRegionStateOnProgress.OnChange := ComboBoxAIRegionStateOnProgressChange;
  ComboBoxAIRegionStateOnProgress.Enabled := False;
  LabelOnInclude.Enabled := False;
  ComboBoxAIRegionStateOnInclude.OnChange := nil;
  ComboBoxAIRegionStateOnInclude.ItemIndex := -1;
  ComboBoxAIRegionStateOnInclude.OnChange := ComboBoxAIRegionStateOnIncludeChange;
  ComboBoxAIRegionStateOnInclude.Enabled := False;
  LabelOnDeclude.Enabled := False;
  ComboBoxAIRegionStateOnDeclude.OnChange := nil;
  ComboBoxAIRegionStateOnDeclude.ItemIndex := -1;
  ComboBoxAIRegionStateOnDeclude.OnChange := ComboBoxAIRegionStateOnDecludeChange;
  ComboBoxAIRegionStateOnDeclude.Enabled := False;
  ButtonAIRegionRemove.Enabled := False;
  CheckBoxAIRegionEnabled.OnClick := nil;
  CheckBoxAIRegionEnabled.Checked := False;
  CheckBoxAIRegionEnabled.OnClick := CheckBoxAIRegionEnabledClick;
  CheckBoxAIRegionEnabled.Enabled := False;
  CheckBoxAIRegionScanObjects.OnClick := nil;
  CheckBoxAIRegionScanObjects.Checked := False;
  CheckBoxAIRegionScanObjects.OnClick := CheckBoxAIRegionScanObjectsClick;
  CheckBoxAIRegionScanObjects.Enabled := False;
  CheckBoxAIRegionExecuteAsFunc.OnClick := nil;
  CheckBoxAIRegionExecuteAsFunc.Checked := False;
  CheckBoxAIRegionExecuteAsFunc.OnClick := CheckBoxAIRegionExecuteAsFuncClick;
  CheckBoxAIRegionExecuteAsFunc.Enabled := False;
  LabelOnNotify.Enabled := False;
  EditOnNotify.Enabled := False;
  EditOnNotify.OnChange := nil;
  EditOnNotify.Text := '';
  EditOnNotify.OnChange := EditOnNotifyChange;
  LabelAIRegionMinX.Enabled := False;
  EditAIRegionMinX.OnChange := nil;
  EditAIRegionMinX.Text := '';
  EditAIRegionMinX.OnChange := EditAIRegionMinXChange;
  EditAIRegionMinX.Enabled := False;
  LabelAIRegionMinY.Enabled := False;
  EditAIRegionMinY.OnChange := nil;
  EditAIRegionMinY.Text := '';
  EditAIRegionMinY.OnChange := EditAIRegionMinYChange;
  EditAIRegionMinY.Enabled := False;
  LabelAIRegionMaxX.Enabled := False;
  EditAIRegionMaxX.OnChange := nil;
  EditAIRegionMaxX.Text := '';
  EditAIRegionMaxX.OnChange := EditAIRegionMaxXChange;
  EditAIRegionMaxX.Enabled := False;
  LabelAIRegionMaxY.Enabled := False;
  EditAIRegionMaxY.OnChange := nil;
  EditAIRegionMaxY.Text := '';
  EditAIRegionMaxY.OnChange := EditAIRegionMaxYChange;
  EditAIRegionMaxY.Enabled := False;
  LabelAIRegionInterval.Enabled := False;
  EditAIRegionInterval.OnChange := nil;
  EditAIRegionInterval.Text := '';
  EditAIRegionInterval.OnChange := EditAIRegionIntervalChange;
  EditAIRegionInterval.Enabled := False;
  LabelAIRegionDeltaTime.Enabled := False;
  EditAIRegionDeltaTime.OnChange := nil;
  EditAIRegionDeltaTime.Text := '';
  EditAIRegionDeltaTime.OnChange := EditAIRegionDeltaTimeChange;
  EditAIRegionDeltaTime.Enabled := False;
  LabelAIRegionScanPlayerName.Enabled := False;
  EditAIRegionScanPlayerName.OnChange := nil;
  EditAIRegionScanPlayerName.Text := '';
  EditAIRegionScanPlayerName.OnChange := EditAIRegionScanPlayerNameChange;
  EditAIRegionScanPlayerName.Enabled := False;
  LabelAIRegionScanMode.Enabled := False;
  ComboBoxAIRegionScanMode.OnChange := nil;
  ComboBoxAIRegionScanMode.ItemIndex := 0;
  ComboBoxAIRegionScanMode.OnChange := ComboBoxAIRegionScanModeChange;
  ComboBoxAIRegionScanMode.Enabled := False;
  SpeedButtonGetAreaFromTerrain.Enabled := False;
end;

procedure TFormAIRegion.ButtonAIRegionAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FManager <> nil then
  begin
    S := Format('AIRegion%d', [FManager.AIRegions.Count]);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FManager.AIRegions.Add;
      FManager.AIRegions.GetItems(FManager.AIRegions.Count - 1).Name := S;
      RefreshRegions;
    end;
  end;
end;

procedure TFormAIRegion.ListBoxAIRegionListClick(Sender: TObject);
begin
  if (FManager <> nil) and (ListBoxAIRegionList.ItemIndex >= 0) and
    (ListBoxAIRegionList.ItemIndex < ListBoxAIRegionList.Count) then EnableControls;
end;

procedure TFormAIRegion.ButtonAIRegionRemoveClick(Sender: TObject);
begin
  if FManager <> nil then
  begin
    FManager.AIRegions.Delete(ListBoxAIRegionList.ItemIndex);
    RefreshRegions;
    DisableControls;
  end;
end;

procedure TFormAIRegion.EditAIRegionNameChange(Sender: TObject);
begin
  if FManager <> nil then
  begin
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Name := EditAIRegionName.Text;
    ListBoxAIRegionList.Items[ListBoxAIRegionList.ItemIndex] := EditAIRegionName.Text;
  end;
end;

procedure TFormAIRegion.ButtonAIRegionStateMachineClick(Sender: TObject);
begin
  if FManager <> nil then
  begin
    AIXEditor.SetStateMachine(FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).StateMachine);
    AIXEditor.SetOnEnter(nil);
    AIXEditor.SetOnExit(nil);
    AIXEditorShowModal;
    SetManager(FManager);
  end;
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnProgressChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnProgress :=
      ComboBoxAIRegionStateOnProgress.Items[ComboBoxAIRegionStateOnProgress.ItemIndex];
end;

procedure TFormAIRegion.CheckBoxAIRegionEnabledClick(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Enabled :=
      CheckBoxAIRegionEnabled.Checked;
end;

procedure TFormAIRegion.CheckBoxAIRegionScanObjectsClick(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanObjects :=
      CheckBoxAIRegionScanObjects.Checked;
end;

procedure TFormAIRegion.EditAIRegionMinXChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MinX :=
      StrToFloatDef(EditAIRegionMinX.Text, -1);
end;

procedure TFormAIRegion.EditAIRegionMinYChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MinY :=
      StrToFloatDef(EditAIRegionMinY.Text, -1);
end;

procedure TFormAIRegion.EditAIRegionMaxXChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MaxX :=
      StrToFloatDef(EditAIRegionMaxX.Text, 1);
end;

procedure TFormAIRegion.EditAIRegionMaxYChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).MaxY :=
      StrToFloatDef(EditAIRegionMaxY.Text, 1);
end;

procedure TFormAIRegion.EditAIRegionIntervalChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).Interval :=
      StrToIntDef(EditAIRegionInterval.Text, 1000);
end;

procedure TFormAIRegion.EditAIRegionDeltaTimeChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).DeltaTime :=
      StrToFloatDef(EditAIRegionDeltaTime.Text, 0);
end;

procedure TFormAIRegion.CheckBoxAIRegionManagerEnableClick(Sender: TObject);
begin
  if FManager <> nil then FManager.Enabled := CheckBoxAIRegionManagerEnable.Checked;
end;

procedure TFormAIRegion.EditAIRegionScanPlayerNameChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanPlayerName :=
      EditAIRegionScanPlayerName.Text;
end;

procedure TFormAIRegion.ComboBoxAIRegionScanModeChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ScanMode :=
      TXAIRegionScanMode(ComboBoxAIRegionScanMode.ItemIndex);
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnIncludeChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnInclude :=
      ComboBoxAIRegionStateOnInclude.Text;
end;

procedure TFormAIRegion.ComboBoxAIRegionStateOnDecludeChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnDeclude :=
      ComboBoxAIRegionStateOnDeclude.Text;
end;

procedure TFormAIRegion.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  TXProject(FManager.Players.Project).EditManager.SetOnGetAreaNotify(GetAreaFromTerrain);
end;

procedure TFormAIRegion.GetAreaFromTerrain(Sender: TObject);
var
  A, B: TAffineVector;
begin
  if (FManager <> nil) and (Sender is TXEditManager) then
  begin
    A := TXProject(FManager.Players.Project).PixelRayToWorld(
      TXEditManager(Sender).FCameraBrushEvent.StartX, TXEditManager(Sender).FCameraBrushEvent.StartY);
    B := TXProject(FManager.Players.Project).PixelRayToWorld(
      TXEditManager(Sender).FCameraBrushEvent.EndX, TXEditManager(Sender).FCameraBrushEvent.EndY);
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).SetRectangle(A[0], -A[2], B[0], -B[2]);
    EnableControls;
  end;
end;

procedure TFormAIRegion.EditOnNotifyChange(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).OnNotify :=
      Trim(EditOnNotify.Text);
end;

procedure TFormAIRegion.ButtonSaveClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if (FManager <> nil) and SaveDialog(FileName, '') then
    FManager.SaveToTextFile(FileName);
end;

procedure TFormAIRegion.ButtonLoadClick(Sender: TObject);
var
  FileName: AnsiString;
begin
  if (FManager <> nil) and OpenDialog(FileName, '') then
  begin
    FManager.LoadFromTextFile(FileName);
    SetManager(FManager);
  end;
end;

procedure TFormAIRegion.CheckBoxAIRegionExecuteAsFuncClick(Sender: TObject);
begin
  if FManager <> nil then
    FManager.AIRegions.GetItems(ListBoxAIRegionList.ItemIndex).ExecuteAsFunc :=
      CheckBoxAIRegionExecuteAsFunc.Checked;
end;

initialization
finalization
  ReleaseFormAIRegion;
end.
