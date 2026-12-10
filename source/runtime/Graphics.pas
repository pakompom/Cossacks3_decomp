unit Graphics;

// Declaration-only Delphi 7 library view. The compiler supplies Graphics.dcu.
interface
uses Classes;

type
  TBrushStyle = (bsSolid, bsClear, bsHorizontal, bsVertical, bsFDiagonal, bsBDiagonal, bsCross,
    bsDiagCross); // @size $01
  TFillStyle = (fsSurface, fsBorder); // @size $01
  TColor = Longint;
  TFontName = type AnsiString; // @size $04
  TFontCharset = 0..255; // @size $01
  TPixelFormat = (pfDevice, pf1bit, pf4bit, pf8bit, pf15bit, pf16bit, pf24bit, pf32bit, pfCustom); // @size $01
  TFontStyle = (fsBold, fsItalic, fsUnderline, fsStrikeOut); // @size $01
  TFontStyles = set of TFontStyle; // @size $01

  TGraphicsObject = class(TPersistent) // @partial
  end;
  TCanvas = class(TPersistent) // @partial
  public
    function GetPixel(X, Y: Integer): TColor; // @addr $432BBC
    property Pixels[X, Y: Integer]: TColor read GetPixel;
  end;
  TFont = class(TGraphicsObject) // @partial
  public
    procedure SetCharset(Value: TFontCharset); // @addr $431B7C
    procedure SetName(const Value: TFontName); // @addr $431A74
    function GetStyle: TFontStyles; // @addr $431B0C
    procedure SetStyle(Value: TFontStyles); // @addr $431B18
    property Charset: TFontCharset write SetCharset;
    property Name: TFontName write SetName;
    property Style: TFontStyles read GetStyle write SetStyle;
  end;

  TGraphic = class(TInterfacedPersistent) // @size $28
  public
    function GetHeight: Integer; virtual; abstract; // @slot $20
    function GetWidth: Integer; virtual; abstract; // @slot $2C
    procedure LoadFromFile(const FileName: AnsiString); virtual; // @addr $434410 @slot $4C
    procedure LoadFromStream(Stream: TStream); virtual; abstract; // @slot $54
    procedure SaveToStream(Stream: TStream); virtual; abstract; // @slot $58
    property Height: Integer read GetHeight;
    property Width: Integer read GetWidth;
  end;

  TGraphicClass = class of TGraphic;

  TBitmap = class(TGraphic) // @size $3C
  public
    constructor Create; virtual; // @addr $437030 @slot $48
    function GetCanvas: TCanvas; // @addr $437600
    property Canvas: TCanvas read GetCanvas;
  end;

  TPicture = class(TInterfacedPersistent) // @size $2C
  public
    Graphic: TGraphic; // @offset $0C
    OnChange: TNotifyEvent; // @offset $10
    constructor Create; // @addr $434D58
  end;

implementation
end.
