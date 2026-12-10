unit SynEditTypes;

interface

type
  TSynSearchOption = (ssoMatchCase, ssoWholeWord, ssoBackwards, ssoEntireScope,
    ssoSelectedOnly, ssoReplace, ssoReplaceAll, ssoPrompt); // @size $01
  TSynSearchOptions = set of TSynSearchOption; // @size $01
  TDisplayCoord = record // @size $08
    Column: Integer; // @offset $00
    Row: Integer; // @offset $04
  end;

  TBufferCoord = record // @size $08
    Char: Integer; // @offset $00
    Line: Integer; // @offset $04
  end;

implementation
end.
