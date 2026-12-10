unit ScktComp;

// Declaration view of the Delphi 7 socket classes used by game packets.
interface

uses Classes, WinSock;

type
  TCustomWinSocket = class(TObject) // @size $58
  private
    FSocket: Cardinal; // @offset $04
    FConnected: Boolean; // @offset $08
    FData: Pointer; // @offset $48
  public
    function SendBuf(var Buf; Count: Integer): Integer; // @addr $5ABDB0
    property Connected: Boolean read FConnected;
    property Data: Pointer read FData write FData;
    procedure Close; // @addr $5AB334
    function GetLocalAddress: AnsiString; // @addr $5AB624
    function GetRemoteAddr: TSockAddrIn; // @addr $5AB6B0
    property SocketHandle: Cardinal read FSocket;
    function ReceiveBuf(var Buf; Count: Integer): Integer; // @addr $5ABF38
    property RemoteAddr: TSockAddrIn read GetRemoteAddr;
    property LocalAddress: AnsiString read GetLocalAddress;
  end;

  TSocketNotifyEvent = procedure(Sender: TObject; Socket: TCustomWinSocket) of object;
  TErrorEvent = (eeGeneral, eeSend, eeReceive, eeConnect, eeDisconnect, eeAccept, eeLookup); // @size $01
  TSocketErrorEvent = procedure(Sender: TObject; Socket: TCustomWinSocket;
    ErrorEvent: TErrorEvent; var ErrorCode: Integer) of object;

  TClientWinSocket = class(TCustomWinSocket) // @size $5C
  private
    FClientSocket: TObject; // @offset $58
  end;

  TServerWinSocket = class(TCustomWinSocket) // @size $B8
  private
    function GetActiveConnections: Integer; // @addr $5AC674
    function GetConnections(Index: Integer): TCustomWinSocket; // @addr $5AC67C
  public
    property ActiveConnections: Integer read GetActiveConnections;
    property Connections[Index: Integer]: TCustomWinSocket read GetConnections;
  end;

  TAbstractSocket = class(TComponent) // @size $44
  private
    FActive: Boolean; // @offset $30
    FPort: Integer; // @offset $34
    FHost: AnsiString; // @offset $3C
    procedure SetHost(Value: AnsiString); // @addr $5AD12C
    procedure SetPort(Value: Integer); // @addr $5AD1AC
  public
    procedure Open; // @addr $5AD258
    procedure Close; // @addr $5AD260
    property Active: Boolean read FActive;
    property Host: AnsiString read FHost write SetHost;
    property Port: Integer read FPort write SetPort;
  end;

  TCustomSocket = class(TAbstractSocket) // @size $90
  public
    OnConnect: TSocketNotifyEvent; // @offset $50
    OnDisconnect: TSocketNotifyEvent; // @offset $60
    OnRead: TSocketNotifyEvent; // @offset $78
    OnError: TSocketErrorEvent; // @offset $88
  end;

  TClientSocket = class(TCustomSocket) // @size $94
  private
    FClientSocket: TClientWinSocket; // @offset $90
  public
    constructor Create(AOwner: TComponent); override; // @addr $5AD394 @slot $2C
    property Socket: TClientWinSocket read FClientSocket;
  end;

  TCustomServerSocket = class(TCustomSocket) // @size $94
  private
    FServerSocket: TServerWinSocket; // @offset $90
    procedure SetOnClientError(Value: TSocketErrorEvent); // @addr $5AD70C
  public
    procedure SetOnClientEvent(Index: Integer; Value: TSocketNotifyEvent); // @addr $5AD678
    property OnClientConnect: TSocketNotifyEvent index 2 write SetOnClientEvent;
    property OnClientDisconnect: TSocketNotifyEvent index 3 write SetOnClientEvent;
    property OnClientRead: TSocketNotifyEvent index 0 write SetOnClientEvent;
    property Socket: TServerWinSocket read FServerSocket;
    property OnClientError: TSocketErrorEvent write SetOnClientError;
  end;

  TServerSocket = class(TCustomServerSocket) // @size $98
  public
    constructor Create(AOwner: TComponent); override; // @addr $5AD72C @slot $2C
  end;

implementation

end.
