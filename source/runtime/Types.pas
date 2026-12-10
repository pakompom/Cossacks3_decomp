unit Types;
interface

type
  TPoint = packed record // @size $08
    X: LongInt; // @offset $00
    Y: LongInt; // @offset $04
  end;
  TSmallPoint = packed record // @size $04
    X: SmallInt; // @offset $00
    Y: SmallInt; // @offset $02
  end;
  TRect = packed record // @size $10
    Left: Longint; // @offset $00
    Top: Longint; // @offset $04
    Right: Longint; // @offset $08
    Bottom: Longint; // @offset $0C
  end;
  TBooleanDynArray = array of Boolean;

implementation
end.
