unit SynHighlighterPas;

interface

uses Classes, SynEditHighlighter;

type
  TSynPasSyn = class(TSynCustomHighlighter) // @size $EC4
  public
    StringAttri: TSynHighlighterAttributes; // @offset $E90
    NumberAttri: TSynHighlighterAttributes; // @offset $E98
    FloatAttri: TSynHighlighterAttributes; // @offset $E9C
    CommentAttri: TSynHighlighterAttributes; // @offset $EB0
    constructor Create(AOwner: TComponent); override; // @addr $8BF208 @slot $2C
  end;

implementation
end.
