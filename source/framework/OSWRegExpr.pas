unit OSWRegExpr;

interface

type
  TRegExpr = class(TObject) // @size $150
  public
    constructor Create; // @addr $4AB874
    procedure SetExpression(const Value: AnsiString); // @addr $4AB9EC
    function GetSubExprMatchCount: Integer; // @addr $4ABA94
    property SubExprMatchCount: Integer read GetSubExprMatchCount;
    function GetMatch(Index: Integer): AnsiString; // @addr $4ABB24
    function Exec(const Input: AnsiString): Boolean; // @addr $4AEBFC
    function ExecNext: Boolean; // @addr $4AEDA0
    function GetMatchPos(Index: Integer): Integer; // @addr $4ABAC0
    function GetMatchLen(Index: Integer): Integer; // @addr $4ABAF4
    function ExecPos(Offset: Integer): Boolean; // @addr $4AEDE0
    procedure SetInputString(const Value: AnsiString); // @addr $4AEDE8
    property MatchPos[Index: Integer]: Integer read GetMatchPos;
    property MatchLen[Index: Integer]: Integer read GetMatchLen;
    property InputString: AnsiString write SetInputString;
    property Expression: AnsiString write SetExpression;
    property Match[Index: Integer]: AnsiString read GetMatch;
  end;

implementation
end.
