unit FRColorEditor;

interface

uses Classes, Controls, Dialogs, ExtCtrls, Forms, Graphics, StdCtrls, OSWGeometry;

type
  TColorSlider = (csNone, csRed, csGreen, csBlue, csAlpha);

  TRColorEditor = class(TFrame) // @size $264
  published
    PAPreview: TPanel; // @offset $220
    ColorDialog: TColorDialog; // @offset $224
    ColorEditorPaintBox: TPaintBox; // @offset $228
    RedEdit: TEdit; // @offset $22C
    GreenEdit: TEdit; // @offset $230
    BlueEdit: TEdit; // @offset $234
    AlphaEdit: TEdit; // @offset $238
    procedure TBEChange(Sender: TObject); // @addr $618948
    procedure PAPreviewDblClick(Sender: TObject); // @addr $618AA8
    procedure ColorEditorPaintBoxPaint(Sender: TObject); // @addr $618AFC
    procedure FrameResize(Sender: TObject); // @addr $618C20
    procedure RTrackBarEdit1EditChange(Sender: TObject); // @addr $618CE4
    procedure ColorEditorPaintBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $619A6C
    procedure ColorEditorPaintBoxMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $619CA0
    procedure ColorEditorPaintBoxMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $619CBC
    procedure RedEditChange(Sender: TObject); // @addr $619CD0
    procedure GreenEditChange(Sender: TObject); // @addr $619D60
    procedure BlueEditChange(Sender: TObject); // @addr $619DF0
    procedure AlphaEditChange(Sender: TObject); // @addr $619E80
  private
    FOnChange: TNotifyEvent; // @offset $240
    FUpdating: Boolean; // @offset $248
    FBitmap: TBitmap; // @offset $24C
    FRed, FGreen, FBlue, FAlpha: Integer;
    FSlider: TColorSlider; // @offset $260
    procedure DrawContents; // @addr $618DAC
    procedure DragColorSliderToPosition(Position: Integer); // @addr $619B1C
    procedure ContentsChanged; // @addr $619B80
  public
    constructor Create(AOwner: TComponent); override; // @addr $618B60
    destructor Destroy; override; // @addr $618BF0
    procedure SetColorValueInt(R, G, B, A: Integer); // @addr $618994
    procedure SetColor(const Value: TVector); // @addr $6189C0
    function GetColor: TVector; // @addr $618A44
  published
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses Windows, SysUtils, OSWTexture;

{$R *.dfm}

procedure TRColorEditor.TBEChange(Sender: TObject);
begin
  PAPreview.Color := RGB(FRed, FGreen, FBlue);
  if not FUpdating and Assigned(FOnChange) then FOnChange(Self);
end;

procedure TRColorEditor.SetColorValueInt(R, G, B, A: Integer);
begin
  FRed := R;
  FGreen := G;
  FBlue := B;
  FAlpha := A;
  ContentsChanged;
end;

procedure TRColorEditor.SetColor(const Value: TVector);
begin
  FRed := OSWGeometry.Round(Value[0] * 255);
  FGreen := OSWGeometry.Round(Value[1] * 255);
  FBlue := OSWGeometry.Round(Value[2] * 255);
  FAlpha := OSWGeometry.Round(Value[3] * 1000);
  ContentsChanged;
end;

function TRColorEditor.GetColor: TVector;
begin
  Result := VectorMake(FRed / 255, FGreen / 255, FBlue / 255, FAlpha / 1000);
end;

procedure TRColorEditor.PAPreviewDblClick(Sender: TObject);
begin
  ColorDialog.Color := PAPreview.Color;
  if ColorDialog.Execute then SetColor(ConvertWinColor(ColorDialog.Color, GetColor[3]));
end;

procedure TRColorEditor.ColorEditorPaintBoxPaint(Sender: TObject);
begin
  with ColorEditorPaintBox.Canvas do Draw(0, 0, FBitmap);
  RedEdit.Height := 16;
  GreenEdit.Height := 16;
  BlueEdit.Height := 16;
  AlphaEdit.Height := 16;
end;

constructor TRColorEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBitmap := Graphics.TBitmap.Create;
  FBitmap.PixelFormat := pf24bit;
  FBitmap.HandleType := bmDIB;
  FRed := 200;
  FGreen := 120;
  FBlue := 60;
  FAlpha := 450;
end;

destructor TRColorEditor.Destroy;
begin
  inherited Destroy;
  FBitmap.Free;
end;

procedure TRColorEditor.FrameResize(Sender: TObject);
begin
  FBitmap.Width := ColorEditorPaintBox.Width;
  FBitmap.Height := ColorEditorPaintBox.Height;
  with FBitmap.Canvas do
  begin
    Pen.Color := clLime;
    MoveTo(0, 0);
    LineTo(Width - 1, Height - 1);
    MoveTo(Width - 1, 0);
    LineTo(0, Height - 1);
  end;
  DrawContents;
  RedEdit.Height := 18;
  GreenEdit.Height := 18;
  BlueEdit.Height := 18;
  AlphaEdit.Height := 18;
end;

procedure TRColorEditor.RTrackBarEdit1EditChange(Sender: TObject);
begin
end;

function ColorValueToColorViewPosition(Value: Integer): Integer; // @addr $618CE8
begin
  Result := OSWGeometry.Round(Value * (126 / 256));
end;

function AlphaValueToColorViewPosition(Value: Integer): Integer; // @addr $618D08
begin
  Result := OSWGeometry.Round(Value * (126 / 1001));
end;

function ColorViewPositionToColorValue(Position: Integer): Integer; // @addr $618D34
begin
  if Position < 0 then Position := 0;
  if Position > 126 then Position := 126;
  Result := OSWGeometry.Round(Position / (126 / 255));
end;

function ColorViewPositionToAlphaValue(Position: Integer): Integer; // @addr $618D70
begin
  if Position < 0 then Position := 0;
  if Position > 126 then Position := 126;
  Result := OSWGeometry.Round(Position / (126 / 1000));
end;

procedure TRColorEditor.DrawContents;
const
  RedShift = 0;
  GreenShift = 8;
  BlueShift = 16;
var
  X, Y, V, P: Integer;
  R, G, B, A, Light, Dark: TColor;
  Alpha: Single;
begin
  with FBitmap.Canvas do
  begin
    Brush.Color := clBtnFace;
    FillRect(Rect(0, 0, FBitmap.Width, FBitmap.Height));
    Font.Color := clBlack;
    Font.Name := 'Arial';
    Font.Height := 14;
    TextOut(6, 5, 'Red');
    TextOut(6, 26, 'Green');
    TextOut(6, 48, 'Blue');
    TextOut(6, 70, 'Alpha');
    Brush.Color := clBlack;
    FrameRect(Rect(40, 8, 168, 15));
    FrameRect(Rect(40, 30, 168, 37));
    FrameRect(Rect(40, 52, 168, 59));
    FrameRect(Rect(40, 74, 168, 81));
    Pen.Color := clBtnShadow;
    Polyline([Point(39, 15), Point(39, 7), Point(169, 7)]);
    Polyline([Point(39, 37), Point(39, 29), Point(169, 29)]);
    Polyline([Point(39, 59), Point(39, 51), Point(169, 51)]);
    Polyline([Point(39, 81), Point(39, 73), Point(169, 73)]);
    Pen.Color := clBtnHighlight;
    Polyline([Point(40, 15), Point(168, 15), Point(168, 8)]);
    Polyline([Point(40, 37), Point(168, 37), Point(168, 30)]);
    Polyline([Point(40, 59), Point(168, 59), Point(168, 52)]);
    Polyline([Point(40, 81), Point(168, 81), Point(168, 74)]);
    Pen.Color := clBlack;
    P := ColorValueToColorViewPosition(FRed) + 40;
    Polyline([Point(P, 17), Point(P + 6, 23), Point(P - 6, 23), Point(P, 17)]);
    P := ColorValueToColorViewPosition(FGreen) + 40;
    Polyline([Point(P, 39), Point(P + 6, 45), Point(P - 6, 45), Point(P, 39)]);
    P := ColorValueToColorViewPosition(FBlue) + 40;
    Polyline([Point(P, 61), Point(P + 6, 67), Point(P - 6, 67), Point(P, 61)]);
    P := AlphaValueToColorViewPosition(FAlpha) + 40;
    Polyline([Point(P, 83), Point(P + 6, 89), Point(P - 6, 89), Point(P, 83)]);
    for X := 1 to 126 do
    begin
      V := X * 256 div 128;
      A := V shl GreenShift + V shl RedShift + V shl BlueShift;
      R := FGreen shl GreenShift + V shl RedShift + FBlue shl BlueShift;
      G := FRed shl RedShift + V shl GreenShift + FBlue shl BlueShift;
      B := FRed shl RedShift + FGreen shl GreenShift + V shl BlueShift;
      for Y := 1 to 5 do
      begin
        Pixels[X + 40, Y + 8] := R;
        Pixels[X + 40, Y + 30] := G;
        Pixels[X + 40, Y + 52] := B;
        Pixels[X + 40, Y + 74] := A;
      end;
    end;
    Pen.Color := clBtnShadow;
    Polyline([Point(215, 84), Point(215, 9), Point(281, 9)]);
    Pen.Color := clBtnHighlight;
    Polyline([Point(216, 84), Point(281, 84), Point(281, 10)]);
    Brush.Color := FRed + FGreen shl 8 + FBlue shl 16;
    Pen.Color := clBlack;
    Rectangle(Rect(216, 10, 281, 47));
    Polyline([Point(216, 46), Point(216, 83), Point(280, 83), Point(280, 46)]);
    Alpha := FAlpha / 1000;
    Dark := OSWGeometry.Round(FRed * Alpha) + OSWGeometry.Round(FGreen * Alpha) shl 8 +
      OSWGeometry.Round(FBlue * Alpha) shl 16;
    Light := OSWGeometry.Round(FRed * Alpha + (1 - Alpha) * 255) +
      OSWGeometry.Round(FGreen * Alpha + (1 - Alpha) * 255) shl 8 +
      OSWGeometry.Round(FBlue * Alpha + (1 - Alpha) * 255) shl 16;
    for Y := 0 to 3 do
      for X := 0 to 6 do
      begin
        if not Odd(X + Y) then Brush.Color := Dark else Brush.Color := Light;
        FillRect(Rect(217 + X * 9, 47 + Y * 9, 217 + (X + 1) * 9, 47 + (Y + 1) * 9));
      end;
  end;
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FSlider := csNone;
  if Button = mbLeft then
  begin
    if (X > 35) and (X < 171) then
    begin
      if (Y > 8) and (Y < 24) then FSlider := csRed;
      if (Y > 30) and (Y < 46) then FSlider := csGreen;
      if (Y > 52) and (Y < 68) then FSlider := csBlue;
      if (Y > 74) and (Y < 90) then FSlider := csAlpha;
      if FSlider <> csNone then DragColorSliderToPosition(X - 40 - 1);
    end
    else if (X > 216) and (X < 281) then
      if ssDouble in Shift then
        if (Y > 10) and (Y < 84) then PAPreviewDblClick(PAPreview);
  end;
end;

procedure TRColorEditor.DragColorSliderToPosition(Position: Integer);
begin
  case FSlider of
    csRed: FRed := ColorViewPositionToColorValue(Position);
    csGreen: FGreen := ColorViewPositionToColorValue(Position);
    csBlue: FBlue := ColorViewPositionToColorValue(Position);
    csAlpha: FAlpha := ColorViewPositionToAlphaValue(Position);
  end;
  ContentsChanged;
end;

procedure TRColorEditor.ContentsChanged;
begin
  if not FUpdating then
  begin
    FUpdating := True;
    DrawContents;
    ColorEditorPaintBox.Canvas.Draw(0, 0, FBitmap);
    RedEdit.Text := IntToStr(FRed);
    GreenEdit.Text := IntToStr(FGreen);
    BlueEdit.Text := IntToStr(FBlue);
    AlphaEdit.Text := IntToStr(FAlpha);
    PAPreview.Color := FRed + FGreen shl 8 + FBlue shl 16;
    FUpdating := False;
    TBEChange(Self);
  end;
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if FSlider <> csNone then DragColorSliderToPosition(X - 40 - 1);
end;

procedure TRColorEditor.ColorEditorPaintBoxMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = mbLeft then FSlider := csNone;
end;

procedure TRColorEditor.RedEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(RedEdit.Text, -1);
  if (Value < 0) or (Value > 255) then RedEdit.Color := clRed
  else
  begin
    RedEdit.Color := clWindow;
    FRed := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.GreenEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(GreenEdit.Text, -1);
  if (Value < 0) or (Value > 255) then GreenEdit.Color := clRed
  else
  begin
    GreenEdit.Color := clWindow;
    FGreen := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.BlueEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(BlueEdit.Text, -1);
  if (Value < 0) or (Value > 255) then BlueEdit.Color := clRed
  else
  begin
    BlueEdit.Color := clWindow;
    FBlue := Value;
    ContentsChanged;
  end;
end;

procedure TRColorEditor.AlphaEditChange(Sender: TObject);
var
  Value: Integer;
begin
  Value := StrToIntDef(AlphaEdit.Text, -1);
  if (Value < 0) or (Value > 1000) then AlphaEdit.Color := clRed
  else
  begin
    AlphaEdit.Color := clWindow;
    FAlpha := Value;
    ContentsChanged;
  end;
end;

end.
