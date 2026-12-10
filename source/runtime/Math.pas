unit Math;
interface

type
  TFPURoundingMode = (rmNearest, rmDown, rmUp, rmTruncate); // @size $01

function Max(A, B: Integer): Integer; // @addr $43A1F4
function SameValue(const A, B, Epsilon: Extended): Boolean; // @addr $43A2F4
function RandomRange(const AFrom, ATo: Integer): Integer; // @addr $43A394
function InRange(const AValue, AMin, AMax: Integer): Boolean; // @addr $43A3BC
implementation
end.
