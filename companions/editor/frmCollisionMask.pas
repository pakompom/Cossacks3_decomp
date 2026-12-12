unit frmCollisionMask;

interface

uses Classes, Controls, Forms, StdCtrls, ComCtrls, Grids, XCollisionMask;

type
  TFormCollisionMask = class(TForm) // @size $328
  published
    StringGridCollisionMask: TStringGrid; // @offset $2F8
    GroupBoxMaskSize: TGroupBox; // @offset $2FC
    LabelCollisionMaskWidth: TLabel; // @offset $300
    LabelCollisionMaskHeight: TLabel; // @offset $304
    EditCollisionMaskWidth: TEdit; // @offset $308
    EditCollisionMaskHeight: TEdit; // @offset $30C
    UpDownCollisionMaskWidth: TUpDown; // @offset $310
    UpDownCollisionMaskHeight: TUpDown; // @offset $314
    ButtonClear: TButton; // @offset $318
    ButtonClose: TButton; // @offset $31C
    procedure UpDownCollisionMaskWidthClick(Sender: TObject; Button: TUDBtnType); // @addr $66A81C
    procedure UpDownCollisionMaskHeightClick(Sender: TObject; Button: TUDBtnType); // @addr $66A850
    procedure StringGridCollisionMaskSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean); // @addr $66A884
    procedure ButtonClearClick(Sender: TObject); // @addr $66A8C8
    procedure ButtonCloseClick(Sender: TObject); // @addr $66A8EC

  private
    FMask: TXCollisionMask; // @offset $320
    FChanged: Boolean; // @offset $324
    procedure UpdateGrid; // @addr $66A70C
  public
    procedure SetMask(Value: TXCollisionMask); // @addr $66A7D0
    property MaskChanged: Boolean read FChanged;
  end;

function CollisionMaskForm: TFormCollisionMask; // @addr $66A6CC
procedure ReleaseCollisionMaskForm; // @addr $66A6F0

var
  MaskForm: TFormCollisionMask; // @addr $A39A98

implementation

{$R *.dfm}

function CollisionMaskForm: TFormCollisionMask;
begin
  if not Assigned(MaskForm) then MaskForm := TFormCollisionMask.Create(nil);
  Result := MaskForm;
end;

procedure ReleaseCollisionMaskForm;
begin
  if Assigned(MaskForm) then
  begin
    MaskForm.Free;
    MaskForm := nil;
  end;
end;

procedure TFormCollisionMask.UpdateGrid;
var
  Row, Col: Integer;
begin
  if Assigned(FMask) then
  begin
    StringGridCollisionMask.ColCount := FMask.Width;
    StringGridCollisionMask.RowCount := FMask.Height;
    for Row := 0 to FMask.Height - 1 do
      for Col := 0 to FMask.Width - 1 do
        if FMask.GetItem(Row, Col) then
          StringGridCollisionMask.Cells[Col, Row] := '*'
        else
          StringGridCollisionMask.Cells[Col, Row] := ' ';
  end;
end;

procedure TFormCollisionMask.SetMask(Value: TXCollisionMask);
begin
  FMask := Value;
  if Assigned(FMask) then
  begin
    FChanged := False;
    UpDownCollisionMaskWidth.Position := FMask.Width;
    UpDownCollisionMaskHeight.Position := FMask.Height;
    UpdateGrid;
  end;
end;

procedure TFormCollisionMask.UpDownCollisionMaskWidthClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FMask) then
  begin
    FMask.Width := UpDownCollisionMaskWidth.Position;
    UpdateGrid;
    FChanged := True;
  end;
end;

procedure TFormCollisionMask.UpDownCollisionMaskHeightClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(FMask) then
  begin
    FMask.Height := UpDownCollisionMaskHeight.Position;
    UpdateGrid;
    FChanged := True;
  end;
end;

procedure TFormCollisionMask.StringGridCollisionMaskSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  if Assigned(FMask) then
  begin
    FMask.SetItem(ARow, ACol, not FMask.GetItem(ARow, ACol));
    UpdateGrid;
    FChanged := True;
  end;
end;

procedure TFormCollisionMask.ButtonClearClick(Sender: TObject);
begin
  if Assigned(FMask) then
  begin
    FMask.Clear;
    UpdateGrid;
    FChanged := True;
  end;
end;

procedure TFormCollisionMask.ButtonCloseClick(Sender: TObject);
begin
  Close;
end;

initialization
finalization
  ReleaseCollisionMaskForm;
end.
