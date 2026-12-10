unit IdUDPClient;

interface

uses IdUDPBase;

type
  TIdUDPClient = class(TIdUDPBase) // @size $88
  public
    procedure SendBuffer(var Buffer; const Count: Integer); // @addr $5B31C8
    property Host: AnsiString read FHost write FHost;
    property Port: Integer read FPort write FPort;
  end;

implementation

end.
