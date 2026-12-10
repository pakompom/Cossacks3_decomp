unit Classes;

// Declaration-only Delphi 7 library view; implementation comes from Classes.dcu.
interface

uses Messages, Types;

type
  TComponentState = set of (csLoading, csReading, csWriting, csDestroying, csDesigning, csAncestor,
    csUpdating, csFixups, csFreeNotification, csInline, csDesignInstance); // @size $02
  TDuplicates = (dupIgnore, dupAccept, dupError); // @size $01
  TComponent = class;
  TComponentName = AnsiString;
  TGetChildProc = procedure(Child: TComponent) of object;
  TShiftState = set of (ssShift, ssAlt, ssCtrl, ssLeft, ssRight, ssMiddle, ssDouble); // @size $01
  TGetStrProc = procedure(const S: AnsiString) of object;
  TNotifyEvent = procedure(Sender: TObject) of object;
  TWndMethod = procedure(var Message: TMessage) of object;
  TSeekOrigin = (soBeginning, soCurrent, soEnd); // @size $01
  TOperation = (opInsert, opRemove); // @size $01
  TAlignment = (taLeftJustify, taRightJustify, taCenter); // @size $01
  TStream = class(TObject) // @size $04
  public
    function Read(var Buffer; Count: Integer): Integer; virtual; abstract; // @slot $0C
    function Write(const Buffer; Count: Integer): Integer; virtual; abstract; // @slot $10
    function Seek(Offset: Longint; Origin: Word): Longint; overload; virtual; // @addr $427D9C @slot $14 @identity Seek32
    function Seek(const Offset: Int64; Origin: TSeekOrigin): Int64; overload; virtual; // @addr $427E20 @slot $18
    function GetPosition: Int64; // @addr $427C64
    procedure SetPosition(const Value: Int64); // @addr $427C84
    procedure ReadBuffer(var Buffer; Count: Integer); // @addr $427E90
    procedure WriteBuffer(const Buffer; Count: Integer); // @addr $427EC8
  end;
  TCustomMemoryStream = class(TStream) // @size $10
  protected
    procedure SetPointer(Ptr: Pointer; Size: Longint); // @addr $428348
  end;
  TMemoryStream = class(TCustomMemoryStream) // @size $14
  public
    procedure LoadFromFile(const FileName: AnsiString); // @addr $428498
    function Realloc(var NewCapacity: Longint): Pointer; virtual; // @addr $428540 @slot $1C
  end;
  TStringStream = class(TStream) // @size $0C
  public
    constructor Create(const AString: AnsiString); // @addr $42861C
  end;
  TPointerList = array[0..$7FFFFFE] of Pointer;
  PPointerList = ^TPointerList;

  TValueType = (vaNull, vaList, vaInt8, vaInt16, vaInt32, vaExtended, vaString,
    vaIdent, vaFalse, vaTrue, vaBinary, vaSet, vaLString, vaNil, vaCollection,
    vaSingle, vaCurrency, vaDate, vaWString, vaInt64, vaUTF8String); // @size $01

  TFiler = class(TObject) // @partial
  end;
  TReader = class(TFiler) // @partial
  public
    procedure Read(var Buffer; Count: Longint); // @addr $4294D4
    function ReadBoolean: Boolean; // @addr $42955C
    function ReadInteger: Longint; // @addr $42A020
    function ReadSingle: Single; // @addr $429E48
    function ReadString: AnsiString; // @addr $42AD70
  end;
  TWriter = class(TFiler) // @partial
  public
    procedure WriteFloat(Value: Extended); // @addr $42C0E4
    procedure Write(const Buffer; Count: Longint); // @addr $42B928
    procedure WriteBoolean(Value: Boolean); // @addr $42BA14
    procedure WriteInteger(Value: Longint); // @addr $42C238
    procedure WriteSingle(Value: Single); // @addr $42C108
    procedure WriteString(const Value: AnsiString); // @addr $42DA78
  end;
  TPersistent = class(TObject) // @size $04
  public
    destructor Destroy; override; // @addr $42566C
    procedure AssignTo(Dest: TPersistent); virtual; // @addr $42577C @slot $00
    procedure DefineProperties(Filer: TFiler); virtual; // @addr $425784 @slot $04
    procedure Assign(Source: TPersistent); virtual; // @addr $425698 @slot $08
  end;

  TComponent = class(TPersistent) // @size $30
  public
    FName: AnsiString; // @offset $08
    FTag: Integer; // @offset $0C
    function GetComponent(Index: Integer): TComponent; // @addr $42E9B8
    function GetComponentCount: Integer; // @addr $42E9E4
    property Components[Index: Integer]: TComponent read GetComponent;
    property ComponentCount: Integer read GetComponentCount;
    property Name: AnsiString read FName;
    property Tag: Integer read FTag;
    constructor Create(AOwner: TComponent); virtual; // @addr $42E3C0 @slot $2C
    destructor Destroy; override; // @addr $42E40C
  end;

  TCollection = class;
  TCollectionItem = class(TPersistent) // @size $0C
  public
    FCollection: TCollection; // @offset $04
    function GetIndex: Integer; // @addr $425A7C
    property Index: Integer read GetIndex;
    function GetDisplayName: AnsiString; virtual; // @addr $425A94 @slot $0C
    constructor Create(Collection: TCollection); virtual; // @addr $4259F0 @slot $1C
    destructor Destroy; override; // @addr $425A28
  end;
  TCollectionItemClass = class of TCollectionItem;
  TCollectionNotification = (cnAdded, cnExtracting, cnDeleting); // @size $01
  TCollection = class(TPersistent) // @size $18
  public
    constructor Create(ItemClass: TCollectionItemClass); // @addr $425BD4
    destructor Destroy; override; // @addr $425C20
    procedure Assign(Source: TPersistent); override; // @addr $425C8C @slot $08
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); virtual; // @addr $426120 @slot $14
    procedure Update(Item: TCollectionItem); virtual; // @addr $4260D8 @slot $1C
    procedure Clear; // @addr $425D38
    procedure Delete(Index: Integer); // @addr $4260DC
    function Add: TCollectionItem; // @addr $425C6C
    function GetItem(Index: Integer): TCollectionItem; // @addr $425DE4
    procedure SetItem(Index: Integer; Value: TCollectionItem); // @addr $4260B4
    property Items[Index: Integer]: TCollectionItem read GetItem;
    procedure BeginUpdate; virtual; // @addr $425D24 @slot $20
    procedure EndUpdate; virtual; // @addr $425DA0 @slot $24
    function GetCount: Integer; // @addr $425DDC
    property Count: Integer read GetCount;
  end;

  TOwnedCollection = class(TCollection) // @size $1C
  public
    constructor Create(AOwner: TPersistent; ItemClass: TCollectionItemClass); // @addr $426144
  end;

  TListNotification = (lnAdded, lnExtracted, lnDeleted); // @size $01

  TList = class(TObject) // @size $10
  public
    List: PPointerList; // @offset $04
    Count: Integer; // @offset $08
    Capacity: Integer; // @offset $0C
    destructor Destroy; override; // @addr $424B84
    procedure Insert(Index: Integer; Item: Pointer); // @addr $424DCC
    procedure Clear; virtual; // @addr $424BD8 @slot $08
    procedure Notify(Item: Pointer; Action: TListNotification); virtual; // @addr $424C54 @slot $0C
    function Add(Item: Pointer): Integer; // @addr $424BA4
    function Remove(Item: Pointer): Integer; // @addr $424EEC
    procedure Delete(Index: Integer); // @addr $424BF0
    function Get(Index: Integer): Pointer; // @addr $424D50
    function IndexOf(Item: Pointer): Integer; // @addr $424DAC
    property Items[Index: Integer]: Pointer read Get; default;
  end;

  TThreadList = class(TObject) // @partial
  public
    constructor Create; // @addr $4252F0
    destructor Destroy; override; // @addr $425344
    function LockList: TList; // @addr $425448
    procedure UnlockList; // @addr $4254AC
  end;

  TStrings = class(TPersistent) // @size $10
  public
    procedure SetCommaText(const Value: AnsiString); // @addr $4270C4
    function Get(Index: Integer): AnsiString; virtual; abstract; // @slot $0C
    function GetCount: Integer; virtual; abstract; // @slot $14
    function Add(const S: AnsiString): Integer; virtual; // @addr $4261BC @slot $38
    procedure Clear; virtual; abstract; // @slot $44
    procedure Delete(Index: Integer); virtual; abstract; // @slot $48
    function IndexOf(const S: AnsiString): Integer; virtual; // @addr $426BB0 @slot $54
    property Count: Integer read GetCount;
    property Strings[Index: Integer]: AnsiString read Get; default;
    function GetCommaText: AnsiString; // @addr $4266CC
  end;
  TStringList = class(TStrings) // @size $30
    procedure SetCaseSensitive(Value: Boolean); // @addr $427C4C
    property CaseSensitive: Boolean write SetCaseSensitive;
  end;

  TThreadMethod = procedure of object;
  TThreadPriority = (tpIdle, tpLowest, tpLower, tpNormal, tpHigher, tpHighest, tpTimeCritical); // @size $01

  TThread = class(TObject) // @size $3C
  private
    FThreadID: Cardinal; // @offset $08
    FTerminated: Boolean; // @offset $0D
    FSuspended: Boolean; // @offset $0E
    FFreeOnTerminate: Boolean; // @offset $0F
    FOnTerminate: TNotifyEvent; // @offset $18
    function GetPriority: TThreadPriority; // @addr $42E098
    procedure SetPriority(Value: TThreadPriority); // @addr $42E0D4
  protected
    procedure DoTerminate; virtual; // @addr $42E084 @slot $00
    procedure Execute; virtual; abstract; // @slot $04
    procedure Synchronize(Method: TThreadMethod); // @addr $42E240
    property Terminated: Boolean read FTerminated;
  public
    constructor Create(CreateSuspended: Boolean); // @addr $42DE98
    destructor Destroy; override; // @addr $42DF68
    procedure Suspend; // @addr $42E280
    procedure Resume; // @addr $42E2EC
    procedure Terminate; // @addr $42E314
    function WaitFor: LongWord; // @addr $42E31C
    property ThreadID: Cardinal read FThreadID;
    property Suspended: Boolean read FSuspended;
    property FreeOnTerminate: Boolean read FFreeOnTerminate write FFreeOnTerminate;
    property Priority: TThreadPriority read GetPriority write SetPriority;
  end;

  TInterfacedPersistent = class(TPersistent) // @size $0C
  end;

  TBasicAction = class(TComponent) // @size $54
  end;

function Rect(Left, Top, Right, Bottom: Integer): TRect; // @addr $4236A8

implementation
end.
