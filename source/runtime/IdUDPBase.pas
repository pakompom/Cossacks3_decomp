unit IdUDPBase;

interface

uses Classes, IdSocketHandle;

type
  TIdUDPBase = class(TComponent) // @size $84
  public
    FHost: AnsiString; // @offset $74
    FPort: Integer; // @offset $78
    constructor Create(AOwner: TComponent); override; // @addr $5B2650 @slot $2C
    procedure SetActive(const Value: Boolean); // @addr $5B27CC
    procedure SetBroadcastEnabled(const Value: Boolean); // @addr $5B2808
    function GetBinding: TIdSocketHandle; virtual; // @addr $5B26E0 @slot $44
    property Binding: TIdSocketHandle read GetBinding;
    property Active: Boolean write SetActive;
    property BroadcastEnabled: Boolean write SetBroadcastEnabled;
  end;

implementation

end.
