unit IdSocketHandle;

interface

uses Classes;

type
  TIdSocketHandle = class(TCollectionItem) // @size $2C
  public
    PeerIP: AnsiString; // @offset $18
    Port: Integer; // @offset $1C
  end;

implementation

end.
