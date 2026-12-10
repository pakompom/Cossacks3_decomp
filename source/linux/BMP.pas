unit bmp;

interface

uses Classes, Graphics, OSWGraphics, SysUtils;

type
  TBMPImage = class(TBitmap)
  private
    FDeltaX, FDeltaY: Integer;
    FReadSize: Integer;
    FLine: PByte;
    FRedMask, FGreenMask, FBlueMask: LongWord;
    FRedShift, FGreenShift, FBlueShift: ShortInt;
    function CountBits(Value: Byte): ShortInt;
    function ShiftCount(Mask: LongWord): ShortInt;
    function ExpandColor(Value: LongWord): TOSWPixel32;
    function Monochrome(Column: Integer): Integer;
    function Quadrochrome(Column: Integer): Integer;
    function Octochrome(Column: Integer): Integer;
    procedure ExpandRLE4ScanLine(Row: Integer; Stream: TStream);
    procedure ExpandRLE8ScanLine(Row: Integer; Stream: TStream);
  public
    constructor Create; override;
    destructor Destroy; override;
    procedure LoadFromFile(const FileName: AnsiString); override;
    procedure LoadFromStream(Stream: TStream); override;
    procedure SaveToStream(Stream: TStream); override;
  end;

  ETGAException = class(Exception)
  end;

implementation

uses BMPComn, GraphType, OSWApplicationFileIO, OSWGraphicsFormats;

function TBMPImage.CountBits(Value: Byte): ShortInt;
var
  I, Count: ShortInt;
begin
  Count := 0;
  for I := 0 to 7 do
  begin
    if Value mod 2 <> 0 then Inc(Count);
    Value := Value shr 1;
  end;
  Result := Count;
end;

function TBMPImage.ShiftCount(Mask: LongWord): ShortInt;
var
  Shift: ShortInt;
begin
  Shift := 0;
  if Mask = 0 then Exit(0);
  while (Mask and 1) = 0 do
  begin
    Inc(Shift);
    Mask := Mask shr 1;
  end;
  Result := Shift - (8 - CountBits(Mask and $FF));
end;

function TBMPImage.ExpandColor(Value: LongWord): TOSWPixel32;
var
  R, G, B: LongWord;
begin
  R := Value and FRedMask;
  G := Value and FGreenMask;
  B := Value and FBlueMask;
  if FRedShift < 0 then Result.R := Byte(R shl -FRedShift)
  else Result.R := Byte(R shr FRedShift);
  if FGreenShift < 0 then Result.G := Byte(G shl -FGreenShift)
  else Result.G := Byte(G shr FGreenShift);
  if FBlueShift < 0 then Result.B := Byte(B shl -FBlueShift)
  else Result.B := Byte(B shr FBlueShift);
end;

function TBMPImage.Monochrome(Column: Integer): Integer;
begin
  Result := (FLine[Column div 8] shr (7 - (Column and 7))) and 1;
end;

function TBMPImage.Quadrochrome(Column: Integer): Integer;
begin
  Result := (FLine[Column div 2] shr (((Column + 1) and 1) * 4)) and 15;
end;

function TBMPImage.Octochrome(Column: Integer): Integer;
begin
  Result := FLine[Column];
end;

constructor TBMPImage.Create;
begin
  inherited Create;
end;

destructor TBMPImage.Destroy;
begin
  inherited Destroy;
end;

procedure TBMPImage.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TBMPImage.LoadFromStream(Stream: TStream);
type
  TIndexAt = function(Column: Integer): Integer of object;
var
  FileHeader: BMPComn.TBitmapFileHeader;
  Info: BMPComn.TBitmapInfoHeader;
  Start, EndOfHeader, SourceStride, OutputStride: Int64;
  TopDown: Boolean;
  Palette: array of TColorRGBA;
  PaletteCount, Row: Integer;
  IndexAt: TIndexAt;
  Raw: TRawImage;

  procedure ReadScanLine;
  var
    I, Index: Integer;
    Dest: PByte;
    Color: TOSWPixel32;
  begin
    Dest := Raw.GetLineStart(Row);
    case Info.Compression of
      BI_RLE4: ExpandRLE4ScanLine(Row, Stream);
      BI_RLE8: ExpandRLE8ScanLine(Row, Stream);
    else
      Stream.ReadBuffer(FLine^, FReadSize);
    end;
    if Assigned(IndexAt) then
      for I := Info.Width - 1 downto 0 do
      begin
        Index := IndexAt(I);
        PColorRGBA(Dest)[I] := Palette[Index];
      end
    else if (Info.BitCount = 16) or (Info.Compression = BI_BITFIELDS) then
      for I := Info.Width - 1 downto 0 do
      begin
        if Info.BitCount = 16 then Color := ExpandColor(PWord(FLine)[I])
        else Color := ExpandColor(PLongWord(FLine)[I]);
        with PColorRGBA(Dest)[I] do
        begin
          R := Color.R;
          G := Color.G;
          B := Color.B;
          A := 255;
        end;
      end
    else
      Move(FLine^, Dest^, FReadSize);
  end;

begin
  Start := Stream.Position;
  Stream.ReadBuffer(FileHeader, SizeOf(FileHeader));
  Stream.ReadBuffer(Info.Size, SizeOf(Info.Size));
  if (FileHeader.bfType <> BMmagic) or (Info.Size < SizeOf(Info)) then
  begin
    Stream.Position := Start;
    inherited LoadFromStream(Stream);
    Exit;
  end;
  Stream.ReadBuffer(Info.Width, SizeOf(Info) - SizeOf(Info.Size));
  if not (Info.BitCount in [1, 4, 8, 16, 24, 32]) or
     not (Info.Compression in [BI_RGB, BI_RLE4, BI_RLE8, BI_BITFIELDS]) or
     ((Info.Compression = BI_RLE4) and (Info.BitCount <> 4)) or
     ((Info.Compression = BI_RLE8) and (Info.BitCount <> 8)) or
     ((Info.Compression = BI_BITFIELDS) and not (Info.BitCount in [16, 32])) then
  begin
    Stream.Position := Start;
    inherited LoadFromStream(Stream);
    Exit;
  end;
  TopDown := Info.Height < 0;
  if TopDown and not (Info.Compression in [BI_RGB, BI_BITFIELDS]) then
    raise EInvalidGraphic.Create('Top-down bitmaps cannot be compressed');
  if (Info.Height = Low(Integer)) or (Info.Width <= 0) or (Info.Height = 0) then
    raise EInvalidGraphic.Create('Invalid BMP dimensions');
  Info.Height := Abs(Info.Height);
  SourceStride := ((Int64(Info.Width) * Info.BitCount + 31) div 32) * 4;
  if Info.BitCount = 24 then OutputStride := SourceStride
  else OutputStride := Int64(Info.Width) * 4;
  if (SourceStride > MaxInt) or (OutputStride > MaxInt div Info.Height) then
    raise EInvalidGraphic.Create('BMP dimensions exceed address space');

  EndOfHeader := Start + SizeOf(FileHeader) + Info.Size;
  if Info.Compression = BI_BITFIELDS then
  begin
    Stream.ReadBuffer(FRedMask, SizeOf(FRedMask));
    Stream.ReadBuffer(FGreenMask, SizeOf(FGreenMask));
    Stream.ReadBuffer(FBlueMask, SizeOf(FBlueMask));
    FRedShift := ShiftCount(FRedMask);
    FGreenShift := ShiftCount(FGreenMask);
    FBlueShift := ShiftCount(FBlueMask);
    if EndOfHeader < Stream.Position then EndOfHeader := Stream.Position;
  end
  else if Info.BitCount = 16 then
  begin
    FRedMask := $7C00; FRedShift := 7;
    FGreenMask := $03E0; FGreenShift := 2;
    FBlueMask := $001F; FBlueShift := -3;
  end;
  Stream.Position := EndOfHeader;
  IndexAt := nil;
  case Info.BitCount of
    1: IndexAt := Monochrome;
    4: IndexAt := Quadrochrome;
    8: IndexAt := Octochrome;
  end;
  if Assigned(IndexAt) then
  begin
    SetLength(Palette, 1 shl Info.BitCount);
    PaletteCount := Info.ClrUsed;
    if PaletteCount = 0 then PaletteCount := Length(Palette);
    if (PaletteCount < 0) or (PaletteCount > Length(Palette)) then
      raise EInvalidGraphic.Create('Invalid BMP palette size');
    Stream.ReadBuffer(Palette[0], PaletteCount * SizeOf(TColorRGBA));
  end;
  if Start + FileHeader.bfOffset < Stream.Position then
    raise EInvalidGraphic.Create('Invalid BMP pixel offset');
  Stream.Position := Start + FileHeader.bfOffset;

  Raw.Init;
  if Info.BitCount = 24 then Raw.Description.Init_BPP24_B8G8R8_BIO_TTB(Info.Width, Info.Height)
  else Raw.Description.Init_BPP32_B8G8R8A8_BIO_TTB(Info.Width, Info.Height);
  if TopDown then Raw.Description.LineOrder := riloTopToBottom
  else Raw.Description.LineOrder := riloBottomToTop;
  Raw.CreateData(True);
  try
    FReadSize := Integer(SourceStride);
    GetMem(FLine, FReadSize);
    try
      FDeltaX := -1;
      FDeltaY := -1;
      for Row := 0 to Info.Height - 1 do ReadScanLine;
      LoadFromRawImage(Raw, False);
    finally
      FreeMem(FLine);
      FLine := nil;
    end;
  finally
    Raw.FreeData;
  end;
end;

procedure TBMPImage.SaveToStream(Stream: TStream);
begin
  inherited SaveToStream(Stream);
end;

procedure TBMPImage.ExpandRLE4ScanLine(Row: Integer; Stream: TStream);
var
  X, I, Count, Position, Capacity: Integer;
  Run, Value, PackedByte, Index: Byte;
begin
  FillChar(FLine^, FReadSize, 0);
  if Row < FDeltaY then Exit;
  Capacity := FReadSize * 2;
  X := 0;
  if FDeltaY = Row then
  begin
    X := FDeltaX;
    FDeltaY := -1;
  end;
  repeat
    Stream.ReadBuffer(Run, 1);
    Stream.ReadBuffer(Value, 1);
    if Run = 0 then
      case Value of
        0: Exit;
        1: begin FDeltaY := MaxInt; Exit; end;
        2: begin
             Stream.ReadBuffer(Run, 1);
             Stream.ReadBuffer(Value, 1);
             if Run > Capacity - X then Break;
             Inc(X, Run);
             if Value > 0 then
             begin
               FDeltaX := X;
               FDeltaY := Row + Value;
               Exit;
             end;
             Continue;
           end;
      end;
    if Run = 0 then Count := Value else Count := Run;
    if Count > Capacity - X then Break;
    PackedByte := Value;
    for I := 0 to Count - 1 do
    begin
      Position := X + I;
      if (Run = 0) and not Odd(I) then Stream.ReadBuffer(PackedByte, 1);
      if Odd(I) then Index := PackedByte and $0F else Index := PackedByte shr 4;
      if Odd(Position) then FLine[Position div 2] := FLine[Position div 2] or Index
      else FLine[Position div 2] := Index shl 4;
    end;
    if (Run = 0) and Odd((Count + 1) div 2) then Stream.ReadBuffer(PackedByte, 1);
    Inc(X, Count);
  until False;
  raise EInvalidGraphic.Create('Bad BMP RLE chunk at row ' + IntToStr(Row) +
      ', col ' + IntToStr(X) + ', file offset $' + IntToHex(Stream.Position, 16));
end;

procedure TBMPImage.ExpandRLE8ScanLine(Row: Integer; Stream: TStream);
var
  X, I, Count: Integer;
  Run, Value, Padding: Byte;
begin
  FillChar(FLine^, FReadSize, 0);
  if Row < FDeltaY then Exit;
  X := 0;
  if FDeltaY = Row then
  begin
    X := FDeltaX;
    FDeltaY := -1;
  end;
  repeat
    Stream.ReadBuffer(Run, 1);
    Stream.ReadBuffer(Value, 1);
    if Run = 0 then
      case Value of
        0: Exit;
        1: begin FDeltaY := MaxInt; Exit; end;
        2: begin
             Stream.ReadBuffer(Run, 1);
             Stream.ReadBuffer(Value, 1);
             if Run > FReadSize - X then Break;
             Inc(X, Run);
             if Value > 0 then
             begin
               FDeltaX := X;
               FDeltaY := Row + Value;
               Exit;
             end;
             Continue;
           end;
      end;
    if Run = 0 then Count := Value else Count := Run;
    if Count > FReadSize - X then Break;
    if Run <> 0 then
      FillChar(FLine[X], Count, Value)
    else
    begin
      for I := 0 to Count - 1 do Stream.ReadBuffer(FLine[X + I], 1);
      if Odd(Count) then Stream.ReadBuffer(Padding, 1);
    end;
    Inc(X, Count);
  until False;
  raise EInvalidGraphic.Create('Bad BMP RLE chunk at row ' + IntToStr(Row) +
      ', col ' + IntToStr(X) + ', file offset $' + IntToHex(Stream.Position, 16));
end;

initialization
  TOSWGraphicFormats.RegisterFileFormat('bmp', 'Bitmap Image File', TBMPImage);
finalization
  TOSWGraphicFormats.UnregisterGraphicClass(TBMPImage);
end.
