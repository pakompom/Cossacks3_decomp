unit frmWaterFields;

interface

uses Buttons, Classes, Controls, Forms, StdCtrls, XWaterField;

type
  TWaterFieldsForm = class(TForm) // @size $33C
  published
    LabelWaterFieldList: TLabel; // @offset $2F8
    LabelWaterFieldHeight: TLabel; // @offset $2FC
    LabelWaterFieldWidth: TLabel; // @offset $300
    SpeedButtonGetAreaFromTerrain: TSpeedButton; // @offset $304
    ListBoxWaterFieldList: TListBox; // @offset $308
    EditWaterFieldHeight: TEdit; // @offset $30C
    EditWaterFieldWidth: TEdit; // @offset $310
    ButtonWaterFieldAdd: TButton; // @offset $314
    ButtonWaterFieldRemove: TButton; // @offset $318
    LabelWaterFieldName: TLabel; // @offset $31C
    EditWaterFieldName: TEdit; // @offset $320
    LabelWaterFieldPosition: TLabel; // @offset $324
    ButtonWaterFieldPosition: TButton; // @offset $328
    EditWaterFieldPosition: TEdit; // @offset $32C
    LabelOffsetY: TLabel; // @offset $330
    EditOffsetY: TEdit; // @offset $334
    procedure ButtonWaterFieldAddClick(Sender: TObject); // @addr $748E50
    procedure ButtonWaterFieldRemoveClick(Sender: TObject); // @addr $748F2C
    procedure EditWaterFieldWidthChange(Sender: TObject); // @addr $748FEC
    procedure EditWaterFieldHeightChange(Sender: TObject); // @addr $748F64
    procedure EditWaterFieldNameChange(Sender: TObject); // @addr $749074
    procedure ListBoxWaterFieldListClick(Sender: TObject); // @addr $749128
    procedure SpeedButtonGetAreaFromTerrainClick(Sender: TObject); // @addr $749174
    procedure ButtonWaterFieldPositionClick(Sender: TObject); // @addr $749190
    procedure EditOffsetYChange(Sender: TObject); // @addr $749290
  private
    FWaterFields: TXWaterFields; // @offset $338
    procedure SetWaterFields(Value: TXWaterFields); // @addr $7488EC
    procedure RefreshList; // @addr $748908
    procedure EnableEdits; // @addr $748968
    procedure DisableEdits; // @addr $748C1C
    procedure GetAreaFromTerrain(Sender: TObject); // @addr $748D9C
  public
    property WaterFields: TXWaterFields read FWaterFields write SetWaterFields;
  end;

function WaterFieldsForm: TWaterFieldsForm; // @addr $7488C8
procedure ReleaseWaterFieldsForm; // @addr $7488AC

var
  VWaterFieldsForm: TWaterFieldsForm; // @addr $A3A784

implementation

uses Dialogs, SysUtils, OSWGeometry, XManager, XMisc, FVectorEditor, WinMain;

{$R *.dfm}

procedure ReleaseWaterFieldsForm;
begin
  if VWaterFieldsForm <> nil then
  begin
    VWaterFieldsForm.Free;
    VWaterFieldsForm := nil;
  end;
end;

function WaterFieldsForm: TWaterFieldsForm;
begin
  if VWaterFieldsForm = nil then VWaterFieldsForm := TWaterFieldsForm.Create(nil);
  Result := VWaterFieldsForm;
end;

procedure TWaterFieldsForm.SetWaterFields(Value: TXWaterFields);
begin
  FWaterFields := Value;
  DisableEdits;
  RefreshList;
end;

procedure TWaterFieldsForm.RefreshList;
var
  I: Integer;
begin
  if Assigned(WaterFields) then
  begin
    ListBoxWaterFieldList.Clear;
    for I := 0 to WaterFields.GetWaterFieldCount - 1 do
      ListBoxWaterFieldList.Items.Add(WaterFields.GetByIndex(I).Name);
  end;
end;

procedure TWaterFieldsForm.EnableEdits;
begin
  if Assigned(WaterFields) then
  begin
    LabelWaterFieldName.Enabled := True;
    EditWaterFieldName.Enabled := True;
    EditWaterFieldName.OnChange := nil;
    EditWaterFieldName.Text := WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).Name;
    EditWaterFieldName.OnChange := EditWaterFieldNameChange;
    LabelWaterFieldWidth.Enabled := True;
    EditWaterFieldWidth.Enabled := True;
    EditWaterFieldWidth.OnChange := nil;
    EditWaterFieldWidth.Text := FloatToStr(WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).Width);
    EditWaterFieldWidth.OnChange := EditWaterFieldWidthChange;
    LabelWaterFieldHeight.Enabled := True;
    EditWaterFieldHeight.Enabled := True;
    EditWaterFieldHeight.OnChange := nil;
    EditWaterFieldHeight.Text := FloatToStr(WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).Depth);
    EditWaterFieldHeight.OnChange := EditWaterFieldHeightChange;
    LabelWaterFieldPosition.Enabled := True;
    EditWaterFieldPosition.Enabled := True;
    EditWaterFieldPosition.Text := VectorAsString(WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector);
    ButtonWaterFieldPosition.Enabled := True;
    LabelOffsetY.Enabled := True;
    EditOffsetY.Enabled := True;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := FloatToStr(WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).GetOffsetY);
    EditOffsetY.OnChange := EditOffsetYChange;
    SpeedButtonGetAreaFromTerrain.Enabled := True;
  end;
end;

procedure TWaterFieldsForm.DisableEdits;
begin
  if Assigned(WaterFields) then
  begin
    LabelWaterFieldName.Enabled := False;
    EditWaterFieldName.Enabled := False;
    EditWaterFieldName.OnChange := nil;
    EditWaterFieldName.Text := '';
    EditWaterFieldName.OnChange := EditWaterFieldNameChange;
    LabelWaterFieldWidth.Enabled := False;
    EditWaterFieldWidth.Enabled := False;
    EditWaterFieldWidth.OnChange := nil;
    EditWaterFieldWidth.Text := '';
    EditWaterFieldWidth.OnChange := EditWaterFieldWidthChange;
    LabelWaterFieldHeight.Enabled := False;
    EditWaterFieldHeight.Enabled := False;
    EditWaterFieldHeight.OnChange := nil;
    EditWaterFieldHeight.Text := '';
    EditWaterFieldHeight.OnChange := EditWaterFieldHeightChange;
    LabelOffsetY.Enabled := False;
    EditOffsetY.Enabled := False;
    EditOffsetY.OnChange := nil;
    EditOffsetY.Text := '';
    EditOffsetY.OnChange := EditOffsetYChange;
    LabelWaterFieldPosition.Enabled := False;
    EditWaterFieldPosition.Enabled := False;
    EditWaterFieldPosition.Text := '';
    ButtonWaterFieldPosition.Enabled := True;
    SpeedButtonGetAreaFromTerrain.Enabled := False;
  end;
end;

procedure TWaterFieldsForm.GetAreaFromTerrain(Sender: TObject);
var
  A, B: TAffineVector;
begin
  if Assigned(WaterFields) and (Sender is TXEditManager) then
  begin
    A := MainForm.Project.PixelRayToWorld(TXEditManager(Sender).FCameraBrushEvent.StartX,
      TXEditManager(Sender).FCameraBrushEvent.StartY);
    B := MainForm.Project.PixelRayToWorld(TXEditManager(Sender).FCameraBrushEvent.EndX,
      TXEditManager(Sender).FCameraBrushEvent.EndY);
    WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).SetRectangle(A[0], -A[2], B[0], -B[2]);
    EnableEdits;
  end;
end;

procedure TWaterFieldsForm.ButtonWaterFieldAddClick(Sender: TObject);
var
  FieldName: string;
begin
  if Assigned(WaterFields) then
  begin
    FieldName := 'WaterFieldDef' + IntToStr(WaterFields.GetWaterFieldCount);
    if InputQuery('Input Box', 'Prompt', FieldName) then
    begin
      WaterFields.AddWaterField.Name := FieldName;
      RefreshList;
    end;
  end;
end;

procedure TWaterFieldsForm.ButtonWaterFieldRemoveClick(Sender: TObject);
begin
  if Assigned(WaterFields) then
  begin
    WaterFields.DeleteWaterField(ListBoxWaterFieldList.ItemIndex);
    RefreshList;
    DisableEdits;
  end;
end;

procedure TWaterFieldsForm.EditWaterFieldHeightChange(Sender: TObject);
begin
  if Assigned(WaterFields) then
    WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).SetHeight(StrToFloatDef(EditWaterFieldHeight.Text, -1));
end;

procedure TWaterFieldsForm.EditWaterFieldWidthChange(Sender: TObject);
begin
  if Assigned(WaterFields) then
    WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).SetWidth(StrToFloatDef(EditWaterFieldWidth.Text, -1));
end;

procedure TWaterFieldsForm.EditWaterFieldNameChange(Sender: TObject);
begin
  if Assigned(WaterFields) then
  begin
    WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).Name := EditWaterFieldName.Text;
    ListBoxWaterFieldList.Items[ListBoxWaterFieldList.ItemIndex] := EditWaterFieldName.Text;
  end;
end;

procedure TWaterFieldsForm.ListBoxWaterFieldListClick(Sender: TObject);
begin
  if Assigned(WaterFields) and (ListBoxWaterFieldList.ItemIndex >= 0) and
     (ListBoxWaterFieldList.ItemIndex < ListBoxWaterFieldList.Count) then EnableEdits;
end;

procedure TWaterFieldsForm.SpeedButtonGetAreaFromTerrainClick(Sender: TObject);
begin
  MainForm.Project.EditManager.SetOnGetAreaNotify(GetAreaFromTerrain);
end;

procedure TWaterFieldsForm.ButtonWaterFieldPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(WaterFields) then
  begin
    X := WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector[0];
    Y := WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector[1];
    Z := WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector := V;
      EnableEdits;
    end;
  end;
end;

procedure TWaterFieldsForm.EditOffsetYChange(Sender: TObject);
begin
  if Assigned(WaterFields) then
  begin
    WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).SetOffsetY(StrToFloatDef(EditOffsetY.Text, 0));
    EditWaterFieldPosition.Text := VectorAsString(WaterFields.GetByIndex(ListBoxWaterFieldList.ItemIndex).FPosition.AsAffineVector);
  end;
end;

initialization
finalization
  ReleaseWaterFieldsForm;

end.
