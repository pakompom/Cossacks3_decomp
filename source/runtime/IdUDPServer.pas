unit IdUDPServer;

interface

uses Classes, IdSocketHandle, IdUDPBase;

type
  TUDPReadEvent = procedure(Sender: TObject; Data: TStream; Binding: TIdSocketHandle) of object;

  TIdUDPServer = class(TIdUDPBase) // @size $A4
  public
    OnUDPRead: TUDPReadEvent; // @offset $98
    constructor Create(AOwner: TComponent); override; // @addr $5B2BB8 @slot $2C
    procedure SetDefaultPort(const Value: Integer); // @addr $5B2D74
    property DefaultPort: Integer write SetDefaultPort;
  end;

implementation

end.
