unit frmGameObjectsGrid;

interface

uses Classes, Controls, Forms, StdCtrls, ComCtrls, Grids, XGameObjectsGrid;

type
  TGameObjectsGridForm = class(TForm) // @size $368
  published
    StringGridGameObjects: TStringGrid; // @offset $2F8
    ButtonRebuild: TButton; // @offset $2FC
    ComboBoxGameObjectsGrid: TComboBox; // @offset $300
    Width: TLabel; // @offset $304
    EditWidth: TEdit; // @offset $308
    UpDownWidth: TUpDown; // @offset $30C
    LabelHeight: TLabel; // @offset $310
    EditHeight: TEdit; // @offset $314
    UpDownHeight: TUpDown; // @offset $318
    LabelPhisicalWidth: TLabel; // @offset $31C
    EditPhisicalWidth: TEdit; // @offset $320
    UpDownPhisicalWidth: TUpDown; // @offset $324
    LabelPhisicalHeight: TLabel; // @offset $328
    EditPhisicalHeight: TEdit; // @offset $32C
    UpDownPhisicalHeight: TUpDown; // @offset $330
    ButtonTrim: TButton; // @offset $334
    LabelUsedTopRowIndex: TLabel; // @offset $338
    LabelUsedBottomRowIndex: TLabel; // @offset $33C
    LabelUsedLeftColIndex: TLabel; // @offset $340
    LabelUsedRightColIndex: TLabel; // @offset $344
    LabelUsedTopRowIndexRes: TLabel; // @offset $348
    LabelUsedBottomRowIndexRes: TLabel; // @offset $34C
    LabelUsedLeftColIndexRes: TLabel; // @offset $350
    LabelUsedRightColIndexRes: TLabel; // @offset $354
    ButtonHeightReflect: TButton; // @offset $358
    ButtonWidthReflect: TButton; // @offset $35C
    ButtonDefragmantation: TButton; // @offset $360
    procedure ButtonRebuildClick(Sender: TObject); // @addr $6D3A94
    procedure ButtonTrimClick(Sender: TObject); // @addr $6D3AB0
    procedure ComboBoxGameObjectsGridChange(Sender: TObject); // @addr $6D3AC0
    procedure UpDownWidthClick(Sender: TObject; Button: TUDBtnType); // @addr $6D3A34
    procedure UpDownHeightClick(Sender: TObject; Button: TUDBtnType); // @addr $6D3A44
    procedure UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType); // @addr $6D3A54
    procedure UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType); // @addr $6D3A84
    procedure ButtonHeightReflectClick(Sender: TObject); // @addr $6D3B4C
    procedure ButtonWidthReflectClick(Sender: TObject); // @addr $6D3B68
    procedure ButtonDefragmantationClick(Sender: TObject); // @addr $6D3B84

  private
    FGrid: TXGameObjectsGrid; // @offset $364
    procedure UpdateGrid; // @addr $6D37FC
  public
    procedure SetGrid(Value: TXGameObjectsGrid); // @addr $6D37F0
  end;

procedure ReleaseGameObjectsGridForm; // @addr $6D37B0
function GameObjectsGridForm: TGameObjectsGridForm; // @addr $6D37CC

var
  GridForm: TGameObjectsGridForm; // @addr $A39FE8

implementation

uses SysUtils, XTypes;

{$R *.dfm}

procedure ReleaseGameObjectsGridForm;
begin
  if Assigned(GridForm) then
  begin
    GridForm.Free;
    GridForm := nil;
  end;
end;

function GameObjectsGridForm: TGameObjectsGridForm;
begin
  if not Assigned(GridForm) then GridForm := TGameObjectsGridForm.Create(nil);
  Result := GridForm;
end;

procedure TGameObjectsGridForm.SetGrid(Value: TXGameObjectsGrid);
begin
  FGrid := Value;
  UpdateGrid;
end;

procedure TGameObjectsGridForm.UpdateGrid;
begin
  if Assigned(FGrid) then
  begin
    case FGrid.RequestedFormation of
      gfNone: ComboBoxGameObjectsGrid.ItemIndex := 0;
      gfWedge: ComboBoxGameObjectsGrid.ItemIndex := 1;
      gfLine: ComboBoxGameObjectsGrid.ItemIndex := 2;
      gfChess: ComboBoxGameObjectsGrid.ItemIndex := 3;
      gfStatic: ComboBoxGameObjectsGrid.ItemIndex := 4;
    end;
    UpDownWidth.OnClick := nil;
    UpDownWidth.OnClick := UpDownWidthClick;
    UpDownHeight.OnClick := nil;
    UpDownHeight.OnClick := UpDownHeightClick;
    UpDownPhisicalWidth.OnClick := nil;
    UpDownPhisicalWidth.Position := FGrid.Width;
    UpDownPhisicalWidth.OnClick := UpDownPhisicalWidthClick;
    UpDownPhisicalHeight.OnClick := nil;
    UpDownPhisicalHeight.Position := FGrid.Height;
    UpDownPhisicalHeight.OnClick := UpDownPhisicalHeightClick;
    StringGridGameObjects.RowCount := FGrid.Height;
    StringGridGameObjects.ColCount := FGrid.Width;
    LabelUsedTopRowIndexRes.Caption := IntToStr(FGrid.MinY);
    LabelUsedBottomRowIndexRes.Caption := IntToStr(FGrid.MaxY);
    LabelUsedLeftColIndexRes.Caption := IntToStr(FGrid.MinX);
    LabelUsedRightColIndexRes.Caption := IntToStr(FGrid.MaxX);
  end;
end;

procedure TGameObjectsGridForm.UpDownWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FGrid) then UpdateGrid;
end;

procedure TGameObjectsGridForm.UpDownHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FGrid) then UpdateGrid;
end;

procedure TGameObjectsGridForm.UpDownPhisicalWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FGrid) then
  begin
    FGrid.SetGridColsChanged(UpDownPhisicalWidth.Position);
    UpdateGrid;
  end;
end;

procedure TGameObjectsGridForm.UpDownPhisicalHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FGrid) then UpdateGrid;
end;

procedure TGameObjectsGridForm.ButtonRebuildClick(Sender: TObject);
begin
  if Assigned(FGrid) then
  begin
    FGrid.Rebuild;
    UpdateGrid;
  end;
end;

procedure TGameObjectsGridForm.ButtonTrimClick(Sender: TObject);
begin
  if Assigned(FGrid) then UpdateGrid;
end;

procedure TGameObjectsGridForm.ComboBoxGameObjectsGridChange(Sender: TObject);
begin
  if Assigned(FGrid) then
  begin
    case ComboBoxGameObjectsGrid.ItemIndex of
      0: FGrid.SetGridFormatChanged(gfNone);
      1: FGrid.SetGridFormatChanged(gfWedge);
      2: FGrid.SetGridFormatChanged(gfLine);
      3: FGrid.SetGridFormatChanged(gfChess);
      4: FGrid.SetGridFormatChanged(gfStatic);
    end;
    UpdateGrid;
  end;
end;

procedure TGameObjectsGridForm.ButtonHeightReflectClick(Sender: TObject);
begin
  if Assigned(FGrid) then
  begin
    FGrid.HeightReflect;
    UpdateGrid;
  end;
end;

procedure TGameObjectsGridForm.ButtonWidthReflectClick(Sender: TObject);
begin
  if Assigned(FGrid) then
  begin
    FGrid.WidthReflect;
    UpdateGrid;
  end;
end;

procedure TGameObjectsGridForm.ButtonDefragmantationClick(Sender: TObject);
begin
  if Assigned(FGrid) then
  begin
    FGrid.Defragmentation;
    UpdateGrid;
  end;
end;

initialization
finalization
  ReleaseGameObjectsGridForm;
end.
