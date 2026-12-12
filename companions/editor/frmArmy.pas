unit frmArmy;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XPlayer;

type
  TFormArmy = class(TForm) // @size $370
  published
    ListBoxArmiesList: TListBox; // @offset $2F8
    LabelArmyList: TLabel; // @offset $2FC
    ButtonArmyAdd: TButton; // @offset $300
    ButtonArmyRemove: TButton; // @offset $304
    LabelArmyName: TLabel; // @offset $308
    EditArmyName: TEdit; // @offset $30C
    ButtonStackEdit: TButton; // @offset $310
    ListBoxInArmy: TListBox; // @offset $314
    ListBoxOutArmy: TListBox; // @offset $318
    LabelInArmy: TLabel; // @offset $31C
    LabelOutArmy: TLabel; // @offset $320
    ButtonInArmy: TButton; // @offset $324
    ButtonOutArmy: TButton; // @offset $328
    LabelArmyDirection: TLabel; // @offset $32C
    EditArmyDirection: TEdit; // @offset $330
    ButtonArmyDirection: TButton; // @offset $334
    LabelArmyRectangle: TLabel; // @offset $338
    EditArmyRectangleA: TEdit; // @offset $33C
    ButtonArmyRectangleA: TButton; // @offset $340
    EditArmyRectangleB: TEdit; // @offset $344
    ButtonArmyRectangleB: TButton; // @offset $348
    EditArmyRectangleC: TEdit; // @offset $34C
    ButtonArmyRectangleC: TButton; // @offset $350
    EditArmyRectangleD: TEdit; // @offset $354
    ButtonArmyRectangleD: TButton; // @offset $358
    ButtonExport: TButton; // @offset $35C
    ButtonImport: TButton; // @offset $360
    OpenDialog: TOpenDialog; // @offset $364
    SaveDialog: TSaveDialog; // @offset $368
    procedure ButtonArmyAddClick(Sender: TObject); // @addr $70EF64
    procedure ButtonArmyRemoveClick(Sender: TObject); // @addr $70F03C
    procedure EditArmyNameChange(Sender: TObject); // @addr $70F074
    procedure ButtonStackEditClick(Sender: TObject); // @addr $70F124
    procedure ListBoxArmiesListClick(Sender: TObject); // @addr $70F16C
    procedure ButtonInArmyClick(Sender: TObject); // @addr $70F1B8
    procedure ButtonOutArmyClick(Sender: TObject); // @addr $70F280
    procedure ButtonArmyDirectionClick(Sender: TObject); // @addr $70F2E0
    procedure ButtonArmyRectangleAClick(Sender: TObject); // @addr $70F454
    procedure ButtonArmyRectangleBClick(Sender: TObject); // @addr $70F608
    procedure ButtonArmyRectangleCClick(Sender: TObject); // @addr $70F7BC
    procedure ButtonArmyRectangleDClick(Sender: TObject); // @addr $70F970
    procedure ButtonExportClick(Sender: TObject); // @addr $70FB6C
    procedure ButtonImportClick(Sender: TObject); // @addr $70FBD8
    procedure ListBoxArmiesListDblClick(Sender: TObject); // @addr $70FB24
  private
    FArmies: TXArmies; // @offset $36C
  public
    procedure SetArmies(Value: TXArmies); // @addr $70E764
    procedure EnableControls; // @addr $70E784
    procedure DisableControls; // @addr $70EC9C
    procedure RefreshArmies; // @addr $70EE0C
    procedure RefreshGroups; // @addr $70EE68
  end;

procedure ReleaseFormArmy; // @addr $70E748
function FormArmy: TFormArmy; // @addr $70E724

var
  vFormArmy: TFormArmy; // @addr $A3A140

implementation

uses SysUtils, XGroup, XMath, OSWGeometry, OSWVectorTypes, FVectorEditor, frmAIXVarsEditor;

{$R *.dfm}

function FormArmy: TFormArmy;
begin
  if vFormArmy = nil then vFormArmy := TFormArmy.Create(nil);
  Result := vFormArmy;
end;

procedure ReleaseFormArmy;
begin
  if vFormArmy <> nil then
  begin
    vFormArmy.Free;
    vFormArmy := nil;
  end;
end;

procedure TFormArmy.SetArmies(Value: TXArmies);
begin
  if Value <> nil then
  begin
    FArmies := Value;
    DisableControls;
    RefreshArmies;
  end;
end;

procedure TFormArmy.EnableControls;
begin
  LabelArmyName.Enabled := True;
  EditArmyName.Enabled := True;
  EditArmyName.OnChange := nil;
  EditArmyName.Text := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Name;
  EditArmyName.OnChange := EditArmyNameChange;
  LabelInArmy.Enabled := True;
  ListBoxInArmy.Enabled := True;
  LabelOutArmy.Enabled := True;
  ListBoxOutArmy.Enabled := True;
  LabelArmyDirection.Enabled := True;
  EditArmyDirection.Enabled := True;
  EditArmyDirection.Text := FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[0]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[1]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[2]);
  ButtonArmyDirection.Enabled := True;
  LabelArmyRectangle.Enabled := True;
  EditArmyRectangleA.Text := FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][0]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][1]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][2]);
  ButtonArmyRectangleA.Enabled := True;
  EditArmyRectangleB.Text := FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][0]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][1]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][2]);
  ButtonArmyRectangleB.Enabled := True;
  EditArmyRectangleC.Text := FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][0]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][1]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][2]);
  ButtonArmyRectangleC.Enabled := True;
  EditArmyRectangleD.Text := FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][0]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][1]) + '    ' +
    FloatToStr(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][2]);
  ButtonArmyRectangleD.Enabled := True;
  RefreshGroups;
  ButtonStackEdit.Enabled := True;
  ButtonInArmy.Enabled := True;
  ButtonOutArmy.Enabled := True;
end;

procedure TFormArmy.DisableControls;
begin
  LabelArmyName.Enabled := False;
  EditArmyName.Enabled := False;
  EditArmyName.OnChange := nil;
  EditArmyName.Text := '';
  EditArmyName.OnChange := EditArmyNameChange;
  LabelInArmy.Enabled := False;
  ListBoxInArmy.Enabled := False;
  LabelOutArmy.Enabled := False;
  ListBoxOutArmy.Enabled := False;
  LabelArmyDirection.Enabled := False;
  EditArmyDirection.Enabled := False;
  EditArmyDirection.Text := '';
  ButtonArmyDirection.Enabled := False;
  LabelArmyRectangle.Enabled := False;
  EditArmyRectangleA.Text := '';
  ButtonArmyRectangleA.Enabled := False;
  EditArmyRectangleB.Text := '';
  ButtonArmyRectangleB.Enabled := False;
  EditArmyRectangleC.Text := '';
  ButtonArmyRectangleC.Enabled := False;
  EditArmyRectangleD.Text := '';
  ButtonArmyRectangleD.Enabled := False;
  ListBoxInArmy.Clear;
  ListBoxOutArmy.Clear;
  ButtonStackEdit.Enabled := False;
  ButtonInArmy.Enabled := False;
  ButtonOutArmy.Enabled := False;
end;

procedure TFormArmy.RefreshArmies;
var
  I: Integer;
begin
  if FArmies <> nil then
  begin
    ListBoxArmiesList.Clear;
    for I := 0 to FArmies.Count - 1 do
      ListBoxArmiesList.Items.Add(FArmies.GetArmy(I).Name);
  end;
end;

procedure TFormArmy.RefreshGroups;
var
  I: Integer;
begin
  ListBoxInArmy.Clear;
  for I := 0 to FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Groups.Count - 1 do
    ListBoxInArmy.Items.Add(TXGroup(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Groups[I]).GroupName);
  ListBoxOutArmy.Clear;
  for I := 0 to FArmies.Player.FGroups.Count - 1 do
    if ListBoxInArmy.Items.IndexOf(FArmies.Player.FGroups.GetItems(I).GroupName) < 0 then
      ListBoxOutArmy.Items.Add(FArmies.Player.FGroups.GetItems(I).GroupName);
end;

procedure TFormArmy.ButtonArmyAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FArmies <> nil then
  begin
    S := 'Default String';
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FArmies.Add;
      FArmies.GetArmy(FArmies.Count - 1).Name := S;
      RefreshArmies;
    end;
  end;
end;

procedure TFormArmy.ButtonArmyRemoveClick(Sender: TObject);
begin
  if FArmies <> nil then
  begin
    FArmies.Delete(ListBoxArmiesList.ItemIndex);
    RefreshArmies;
    DisableControls;
  end;
end;

procedure TFormArmy.EditArmyNameChange(Sender: TObject);
begin
  if FArmies <> nil then
  begin
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Name := EditArmyName.Text;
    ListBoxArmiesList.Items[ListBoxArmiesList.ItemIndex] := EditArmyName.Text;
  end;
end;

procedure TFormArmy.ButtonStackEditClick(Sender: TObject);
begin
  if FArmies <> nil then
  begin
    AIXVarsEditor.SetVariables(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).StateStack);
    AIXVarsEditor.Show;
  end;
end;

procedure TFormArmy.ListBoxArmiesListClick(Sender: TObject);
begin
  if (FArmies <> nil) and (ListBoxArmiesList.ItemIndex >= 0) and
    (ListBoxArmiesList.ItemIndex < ListBoxArmiesList.Count) then EnableControls;
end;

procedure TFormArmy.ButtonInArmyClick(Sender: TObject);
var
  I: Integer;
  GroupName: AnsiString;
begin
  for I := 0 to ListBoxOutArmy.Count - 1 do
    if ListBoxOutArmy.Selected[I] then
    begin
      GroupName := ListBoxOutArmy.Items[I];
      FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Groups.Add(
        FArmies.Player.FGroups.GetGroupByName(GroupName));
    end;
  RefreshGroups;
end;

procedure TFormArmy.ButtonOutArmyClick(Sender: TObject);
var
  I: Integer;
begin
  for I := ListBoxInArmy.Count - 1 downto 0 do
    if ListBoxInArmy.Selected[I] then
      FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Groups.Delete(I);
  RefreshGroups;
end;

procedure TFormArmy.ButtonArmyDirectionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  X := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[0];
  Y := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[1];
  Z := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Direction[2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).SetDirection(V);
    EditArmyDirection.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleAClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Bounds: TQuad;
begin
  X := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][0];
  Y := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][1];
  Z := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[0][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Bounds := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds;
    Bounds[0] := V;
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).SetRectangle(Bounds);
    EditArmyRectangleA.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleBClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Bounds: TQuad;
begin
  X := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][0];
  Y := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][1];
  Z := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[1][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Bounds := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds;
    Bounds[1] := V;
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).SetRectangle(Bounds);
    EditArmyRectangleB.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleCClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Bounds: TQuad;
begin
  X := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][0];
  Y := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][1];
  Z := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[2][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Bounds := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds;
    Bounds[2] := V;
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).SetRectangle(Bounds);
    EditArmyRectangleC.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ButtonArmyRectangleDClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
  Bounds: TQuad;
begin
  X := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][0];
  Y := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][1];
  Z := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds[3][2];
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    MakeVector(V, X, Y, Z);
    Bounds := FArmies.GetArmy(ListBoxArmiesList.ItemIndex).Bounds;
    Bounds[3] := V;
    FArmies.GetArmy(ListBoxArmiesList.ItemIndex).SetRectangle(Bounds);
    EditArmyRectangleD.Text := FloatToStr(V[0]) + '    ' + FloatToStr(V[1]) + '    ' + FloatToStr(V[2]);
  end;
end;

procedure TFormArmy.ListBoxArmiesListDblClick(Sender: TObject);
begin
  if FArmies <> nil then
  begin
    AIXVarsEditor.SetVariables(FArmies.GetArmy(ListBoxArmiesList.ItemIndex).StateStack);
    AIXVarsEditor.Show;
  end;
end;

procedure TFormArmy.ButtonExportClick(Sender: TObject);
begin
  if (FArmies <> nil) and SaveDialog.Execute then
    FArmies.SaveToBinFile(SaveDialog.FileName);
end;

procedure TFormArmy.ButtonImportClick(Sender: TObject);
begin
  if (FArmies <> nil) and OpenDialog.Execute then
  begin
    FArmies.LoadFromBinFile(OpenDialog.FileName);
    SetArmies(FArmies);
  end;
end;

initialization
finalization
  ReleaseFormArmy;
end.
