unit frmColorTableViewer;

interface

uses Windows, Classes, Controls, Forms, Grids, XColorTable, frmColorTableInterface;

type
  TFormColorTableViewer = class(TForm) // @size $308
  published
    StringGrid: TStringGrid; // @offset $2F8
    procedure StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState); // @addr $6E58D0
    procedure StringGridDblClick(Sender: TObject); // @addr $6E5EEC
    procedure StringGridClick(Sender: TObject); // @addr $6E6154
  private
    FColorTableInterface: TXColorTableInterface; // @offset $2FC
    FMonth: Integer; // @offset $300
    FOwnerForm: TForm; // @offset $304
    procedure SetColorTableInterface(Value: TXColorTableInterface); // @addr $6E5674
  published
    property ColorTableInterface: TXColorTableInterface read FColorTableInterface write SetColorTableInterface;
    property FormParent: TForm read FOwnerForm write FOwnerForm;
  end;

function FormColorTableViewer: TFormColorTableViewer; // @addr $6E5624

var
  VFormColorTableViewer: TFormColorTableViewer; // @addr $A3A070

implementation

uses Types, Graphics, SysUtils, OSWScene;

{$R *.dfm}

function FormColorTableViewer: TFormColorTableViewer;
begin
  if VFormColorTableViewer = nil then
  begin
    VFormColorTableViewer := TFormColorTableViewer.Create(nil);
    VFormColorTableViewer.StringGrid.DoubleBuffered := True;
    VFormColorTableViewer.FMonth := -1;
    VFormColorTableViewer.FOwnerForm := nil;
  end;
  Result := VFormColorTableViewer;
end;

procedure TFormColorTableViewer.SetColorTableInterface(Value: TXColorTableInterface);
var
  I: Integer;
begin
  FColorTableInterface := Value;
  if Assigned(FColorTableInterface) then
  begin
    StringGrid.RowCount := 25;
    StringGrid.ColCount := 19;
    StringGrid.DefaultRowHeight := Abs(StringGrid.Font.Height) * 12 + 5;
    StringGrid.DefaultColWidth := 150;
    StringGrid.RowHeights[0] := Abs(StringGrid.Font.Height);
    StringGrid.ColWidths[0] := 30;
    for I := 14 to 18 do StringGrid.ColWidths[I] := 50;
  end;
end;

const
  ColumnNames: array[1..18] of string = (
    'SkyDomeHorizon', 'SkyDomeTop', 'Fog', 'Ambient', 'CloudFogColor', 'CloudColor',
    'LSAmbient', 'LSDiffuse', 'LSSpecular', 'MoonAmbient', 'MoonDiffuse', 'MoonSpecular',
    'ShadowBlendingDiffuse', 'FogStart', 'FogEnd', 'FogMode', 'HFogStart', 'HFogMode');
  ModeNames: array[TFogMode] of string = ('fmLinear', 'fmExp', 'fmExp2');

procedure TFormColorTableViewer.StringGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  I: Integer;
  S: string;
  Value: TColorVector4b;
begin
  with StringGrid.Canvas do
    if (ACol = 0) and (ARow > 0) then
    begin
      if StringGrid.Row = ARow then Brush.Color := clGray
      else Brush.Color := StringGrid.FixedColor;
      FillRect(Rect);
      TextRect(Rect, Rect.Left + 5, Rect.Top + 50, IntToStr(ARow - 1));
    end
    else if (ACol > 0) and (ARow = 0) then
    begin
      Brush.Color := StringGrid.FixedColor;
      FillRect(Rect);
      TextRect(Rect, Rect.Left + 5, Rect.Top, ColumnNames[ACol]);
    end
    else if (ACol > 0) and (ARow > 0) then
    begin
      Brush.Color := clWhite;
      FillRect(Rect);
      Brush.Style := bsClear;
      for I := 0 to 11 do
      begin
        if I = FMonth then
        begin
          Brush.Color := clSilver;
          Brush.Style := bsSolid;
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left, Rect.Top + I * Abs(StringGrid.Font.Height),
            Rect.Right, Rect.Top + (I + 1) * Abs(StringGrid.Font.Height)));
          Brush.Style := bsClear;
        end;
        S := '';
        Brush.Style := bsClear;
        TextRect(Rect, Rect.Left + 2, Rect.Top + I * Abs(StringGrid.Font.Height), IntToStr(I) + ' : ');
        case ACol - 1 of
          0: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).SkyDomeTop;
          1: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).SkyDomeHorizon;
          2: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).Fog;
          3: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).Ambient;
          4: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).CloudFogColor;
          5: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).CloudColor;
          6: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).LSAmbient;
          7: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).LSDiffuse;
          8: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).LSSpecular;
          9: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).MoonAmbient;
          10: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).MoonDiffuse;
          11: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).MoonSpecular;
          12: Value := ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).ShadowBlendingDiffuse;
          13: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FogStart);
          14: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FogEnd);
          15: S := ModeNames[ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).FogMode];
          16: S := IntToStr(ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).HFogStart);
          17: S := ModeNames[ColorTableInterface.GetColorTable(I).GetColorTableItem(ARow - 1).HFogMode];
        end;
        if ACol <= 13 then
        begin
          S := VectorAsString2(Value);
          TextRect(Rect, Rect.Left + 25, Rect.Top + I * Abs(StringGrid.Font.Height), S);
          Brush.Style := bsSolid;
          Brush.Color := RGB(Value[0], Value[1], Value[2]);
          Pen.Color := clBlack;
          Rectangle(Types.Rect(Rect.Left + 120, Rect.Top + I * Abs(StringGrid.Font.Height) + 2,
            Rect.Right - 5, Rect.Top + (I + 1) * Abs(StringGrid.Font.Height) - 2));
        end
        else
          TextRect(Rect, Rect.Left + 25, Rect.Top + I * Abs(StringGrid.Font.Height), S);
      end;
    end;
end;

procedure TFormColorTableViewer.StringGridDblClick(Sender: TObject);
var
  P: TPoint;
  R: TRect;
  Month, I: Integer;
begin
  P := StringGrid.ScreenToClient(Mouse.CursorPos);
  R := StringGrid.CellRect(StringGrid.Col, StringGrid.Row);
  Month := (P.Y - R.Top) div Abs(StringGrid.Font.Height);
  if (Month >= 0) and (Month < 12) and (StringGrid.Row > 0) and (StringGrid.Col > 0) then
  begin
    FMonth := Month;
    if (GetAsyncKeyState(VK_CONTROL) < 0) and Assigned(FormParent) then
    begin
      TColorTableInterfaceForm(FormParent).ListBoxMonth.ItemIndex := Month;
      if TColorTableInterfaceForm(FormParent).ListBoxMonth.MultiSelect then
        for I := 0 to TColorTableInterfaceForm(FormParent).ListBoxMonth.Items.Count - 1 do
          TColorTableInterfaceForm(FormParent).ListBoxMonth.Selected[I] := False;
      TColorTableInterfaceForm(FormParent).ListBoxMonth.Selected[Month] := True;
      if StringGrid.Row < 24 then
      begin
        TColorTableInterfaceForm(FormParent).ListBoxHour.ItemIndex := StringGrid.Row - 1;
        if TColorTableInterfaceForm(FormParent).ListBoxHour.MultiSelect then
          for I := 0 to TColorTableInterfaceForm(FormParent).ListBoxHour.Items.Count - 1 do
            TColorTableInterfaceForm(FormParent).ListBoxHour.Selected[I] := False;
        TColorTableInterfaceForm(FormParent).ListBoxHour.Selected[StringGrid.Row - 1] := True;
      end;
      if StringGrid.Col < 13 then
      begin
        TColorTableInterfaceForm(FormParent).ListBoxType.ItemIndex := StringGrid.Col - 1;
        if TColorTableInterfaceForm(FormParent).ListBoxType.MultiSelect then
          for I := 0 to TColorTableInterfaceForm(FormParent).ListBoxType.Items.Count - 1 do
            TColorTableInterfaceForm(FormParent).ListBoxType.Selected[I] := False;
        TColorTableInterfaceForm(FormParent).ListBoxType.Selected[StringGrid.Col - 1] := True;
      end;
      TColorTableInterfaceForm(FormParent).UpdateData;
    end;
  end;
  StringGrid.Invalidate;
end;

procedure TFormColorTableViewer.StringGridClick(Sender: TObject);
begin
  StringGrid.Invalidate;
end;

end.
