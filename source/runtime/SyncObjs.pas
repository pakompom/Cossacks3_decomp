unit SyncObjs;

interface

type
  TSynchroObject = class(TObject) // @size $04
  public
    procedure Acquire; virtual; // @addr $43C54C @slot $00
    procedure Release; virtual; // @addr $43C550 @slot $04
  end;

  TCriticalSection = class(TSynchroObject) // @size $1C
  public
    constructor Create; // @addr $43C67C
    destructor Destroy; override; // @addr $43C6BC
    procedure Acquire; override; // @addr $43C6EC @slot $00
    procedure Release; override; // @addr $43C6F8 @slot $04
  end;

implementation
end.
