unit System;

// Declaration-only Delphi 7 library view; implementation comes from System.dcu.
interface

type
  TDateTime = Double;
  THandle = LongWord;
  HINST = THandle;
  TObject = class;
  TClass = class of TObject;
  PInteger = ^Integer;
  PBoolean = ^Boolean;
  PByte = ^Byte;
  PWord = ^Word;
  PSingle = ^Single;
  PDouble = ^Double;
  PChar = ^Char;
  PPChar = ^PChar;
  PWideChar = ^WideChar;
  TTextRec = packed record // @size $1CC
    Handle: Integer; // @offset $00
    Mode: Word; // @offset $04
    Flags: Word; // @offset $06
    BufSize: Cardinal; // @offset $08
    BufPos: Cardinal; // @offset $0C
    BufEnd: Cardinal; // @offset $10
    BufPtr: PChar; // @offset $14
    OpenFunc: Pointer; // @offset $18
    InOutFunc: Pointer; // @offset $1C
    FlushFunc: Pointer; // @offset $20
    CloseFunc: Pointer; // @offset $24
    UserData: array[1..32] of Byte; // @offset $28
    Name: array[0..259] of Char; // @offset $48
    Buffer: array[0..127] of Char; // @offset $14C
  end;
  TextFile = TTextRec;
  HResult = Longint;
  TGUID = packed record // @size $10
    D1: LongWord; // @offset $00
    D2: Word; // @offset $04
    D3: Word; // @offset $06
    D4: array[0..7] of Byte; // @offset $08
  end;

  IInterface = interface
    ['{00000000-0000-0000-C000-000000000046}']
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;
  end;

  IDispatch = interface(IInterface)
    ['{00020400-0000-0000-C000-000000000046}']
    function GetTypeInfoCount(out Count: Integer): HResult; stdcall;
    function GetTypeInfo(Index, LocaleID: Integer; out TypeInfo): HResult; stdcall;
    function GetIDsOfNames(const IID: TGUID; Names: Pointer;
      NameCount, LocaleID: Integer; DispIDs: Pointer): HResult; stdcall;
    function Invoke(DispID: Integer; const IID: TGUID; LocaleID: Integer;
      Flags: Word; var Params; VarResult, ExcepInfo, ArgErr: Pointer): HResult; stdcall;
  end;
  TVarRec = record // @size $08
    VInteger: Integer; // @offset $00
    VType: Byte; // @offset $04
  end;
  TObject = class // @size $04
  public
    function ClassType: TClass; // @addr $4044B8
    constructor Create; // @addr $404544
    destructor Destroy; virtual; // @addr $404564
    procedure Free; // @addr $404574
  end;

implementation
end.
