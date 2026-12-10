unit SynEditHighlighter;

interface

uses Classes, Graphics;

type
  TSynHighlighterAttributes = class(TPersistent) // @size $28
  public
    procedure SetForeground(Value: TColor); // @addr $8A223C
    procedure SetStyle(Value: TFontStyles); // @addr $8A224C
    property Foreground: TColor write SetForeground;
    property Style: TFontStyles write SetStyle;
  end;

  TSynCustomHighlighter = class(TComponent) // @size $68
  end;

implementation
end.
