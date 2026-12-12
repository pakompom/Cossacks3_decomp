unit frmImageSize;

interface

uses Classes, Forms, Controls, StdCtrls, Types, ExtCtrls, ComCtrls, Graphics;

type
  TRectEdge = (reLeft, reTop, reRight, reBottom);
  TRectEdges = set of TRectEdge;

  TFormImageSize = class(TForm) // @size $360
  published
    ToolBar: TToolBar; // @offset $2F8
    ToolButtonOk: TToolButton; // @offset $2FC
    ToolButtonCancel: TToolButton; // @offset $300
    Label1: TLabel; // @offset $304
    ScrollBox1: TScrollBox; // @offset $308
    Image: TImage; // @offset $30C
    EditX: TEdit; // @offset $310
    Label2: TLabel; // @offset $314
    EditY: TEdit; // @offset $318
    Label3: TLabel; // @offset $31C
    EditW: TEdit; // @offset $320
    Label4: TLabel; // @offset $324
    EditH: TEdit; // @offset $328
    procedure ImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $61CE84
    procedure ImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $61D078
    procedure ImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $61D23C
    procedure ToolButtonOkClick(Sender: TObject); // @addr $61D374
    procedure ToolButtonCancelClick(Sender: TObject); // @addr $61D380
    procedure EditXChange(Sender: TObject); // @addr $61D3F8
    procedure EditYChange(Sender: TObject); // @addr $61D4F4
    procedure EditWChange(Sender: TObject); // @addr $61D5F0
    procedure EditHChange(Sender: TObject); // @addr $61D6C4
  private
    FPreviousRect: TRect; // @offset $32C
    FRect: TRect; // @offset $33C
    FEdges: TRectEdges; // @offset $34C
    FAnchor: TPoint; // @offset $34D
    FCursor: TPoint; // @offset $355
    function GetPicture: TPicture; // @addr $61D254
    procedure SetRect(const Value: TRect); // @addr $61D2C0
    procedure RefreshRectInfo; // @addr $61D38C
  public
    class function Execute(Bitmap: TBitmap; var R: TRect): Boolean; // @addr $61D264
    property Picture: TPicture read GetPicture;
  end;

implementation

uses SysUtils, frmTools;

{$R *.dfm}

{ @routine $61CE84 TFormImageSize_ImageMouseDown }
procedure TFormImageSize.ImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (Button = mbLeft) and (FEdges = []) then
  begin
    FEdges := [];
    FPreviousRect := FRect;
    if (X > FRect.Left - 5) and (X < FRect.Left + 5) then FEdges := FEdges + [reLeft]
    else if (X > FRect.Right - 5) and (X < FRect.Right + 5) then FEdges := FEdges + [reRight];
    if (Y > FRect.Top - 5) and (Y < FRect.Top + 5) then FEdges := FEdges + [reTop]
    else if (Y > FRect.Bottom - 5) and (Y < FRect.Bottom + 5) then FEdges := FEdges + [reBottom];
    if (FEdges = []) and (X > FRect.Left) and (X < FRect.Right) and
      (Y > FRect.Top) and (Y < FRect.Bottom) then
      FEdges := FEdges + [reLeft, reTop, reRight, reBottom];
    FAnchor := Point(X, Y);
  end
  else if (Button = mbRight) and (FEdges = []) then
  begin
    FRect.Left := X;
    FRect.Top := Y;
    FRect.Right := X;
    FRect.Bottom := Y;
    FEdges := FEdges + [reRight, reBottom];
    FAnchor := Point(X, Y);
  end;
  FCursor := Mouse.CursorPos;
  RefreshRectInfo;
end;
{ @end $61CE84 }

{ @routine $61D078 TFormImageSize_ImageMouseMove }
procedure TFormImageSize.ImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FEdges <> [] then
  begin
    if reLeft in FEdges then Dec(FRect.Left, FAnchor.X - X);
    if reRight in FEdges then Dec(FRect.Right, FAnchor.X - X);
    if reTop in FEdges then Dec(FRect.Top, FAnchor.Y - Y);
    if reBottom in FEdges then Dec(FRect.Bottom, FAnchor.Y - Y);
    Image.Canvas.Pen.Mode := pmNot;
    Image.Canvas.Pen.Color := clWhite;
    Image.Canvas.Brush.Style := bsClear;
    Image.Canvas.Rectangle(FPreviousRect);
    Image.Canvas.Rectangle(FRect);
    FAnchor := Point(X, Y);
    FPreviousRect := FRect;
    RefreshRectInfo;
  end
  else if ssMiddle in Shift then
  begin
    ScrollBox1.HorzScrollBar.Position := ScrollBox1.HorzScrollBar.Position - (Mouse.CursorPos.X - FCursor.X);
    ScrollBox1.VertScrollBar.Position := ScrollBox1.VertScrollBar.Position - (Mouse.CursorPos.Y - FCursor.Y);
    FCursor := Mouse.CursorPos;
  end;
end;
{ @end $61D078 }

{ @routine $61D23C TFormImageSize_ImageMouseUp }
procedure TFormImageSize.ImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FEdges := [];
end;
{ @end $61D23C }

{ @routine $61D254 TFormImageSize_GetPicture }
function TFormImageSize.GetPicture: TPicture;
begin
  Result := Image.Picture;
end;
{ @end $61D254 }

{ @routine $61D264 TFormImageSize_Execute }
class function TFormImageSize.Execute(Bitmap: TBitmap; var R: TRect): Boolean;
var
  Form: TFormImageSize;
begin
  Result := False;
  if Bitmap = nil then Exit;
  Form := TFormImageSize.Create(nil);
  Form.Picture.Assign(Bitmap);
  Form.SetRect(R);
  if Form.ShowModal = mrOk then
  begin
    Result := True;
    R := Form.FRect;
  end;
  Form.Free;
end;
{ @end $61D264 }

{ @routine $61D2C0 TFormImageSize_SetRect }
procedure TFormImageSize.SetRect(const Value: TRect);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FPreviousRect);
  FRect := Value;
  FPreviousRect := FRect;
  Image.Canvas.Rectangle(FRect);
  RefreshRectInfo;
  ScrollBox1.HorzScrollBar.Position := FRect.Left;
  ScrollBox1.VertScrollBar.Position := FRect.Top;
end;
{ @end $61D2C0 }

{ @routine $61D374 TFormImageSize_ToolButtonOkClick }
procedure TFormImageSize.ToolButtonOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;
{ @end $61D374 }

{ @routine $61D380 TFormImageSize_ToolButtonCancelClick }
procedure TFormImageSize.ToolButtonCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
end;
{ @end $61D380 }

{ @routine $61D38C TFormImageSize_RefreshRectInfo }
procedure TFormImageSize.RefreshRectInfo;
begin
  TXFrmTools.SetValue(EditX, FRect.Left);
  TXFrmTools.SetValue(EditY, FRect.Top);
  TXFrmTools.SetValue(EditW, FRect.Right - FRect.Left);
  TXFrmTools.SetValue(EditH, FRect.Bottom - FRect.Top);
end;
{ @end $61D38C }

{ @routine $61D3F8 TFormImageSize_EditXChange }
procedure TFormImageSize.EditXChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FPreviousRect);
  FRect.Left := StrToIntDef(EditX.Text, FRect.Left);
  FRect.Right := FRect.Left + StrToIntDef(EditW.Text, FRect.Right - FRect.Left);
  FPreviousRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;
{ @end $61D3F8 }

{ @routine $61D4F4 TFormImageSize_EditYChange }
procedure TFormImageSize.EditYChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FPreviousRect);
  FRect.Top := StrToIntDef(EditY.Text, FRect.Top);
  FRect.Bottom := FRect.Top + StrToIntDef(EditH.Text, FRect.Bottom - FRect.Top);
  FPreviousRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;
{ @end $61D4F4 }

{ @routine $61D5F0 TFormImageSize_EditWChange }
procedure TFormImageSize.EditWChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FPreviousRect);
  FRect.Right := FRect.Left + StrToIntDef(EditW.Text, FRect.Right - FRect.Left);
  FPreviousRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;
{ @end $61D5F0 }

{ @routine $61D6C4 TFormImageSize_EditHChange }
procedure TFormImageSize.EditHChange(Sender: TObject);
begin
  Image.Canvas.Pen.Color := clWhite;
  Image.Canvas.Brush.Style := bsClear;
  Image.Canvas.Rectangle(FPreviousRect);
  FRect.Bottom := FRect.Top + StrToIntDef(EditH.Text, FRect.Bottom - FRect.Top);
  FPreviousRect := FRect;
  Image.Canvas.Rectangle(FRect);
end;
{ @end $61D6C4 }

end.
