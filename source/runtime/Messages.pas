unit Messages;

// Declaration-only Delphi 7 library view. The compiler supplies Messages.dcu.
interface

type
  TMessage = packed record // @size $10
    Msg: Cardinal; // @offset $00
    WParam: LongInt; // @offset $04
    LParam: LongInt; // @offset $08
    Result: LongInt; // @offset $0C
  end;

  TWMKey = packed record // @size $10
    Msg: Cardinal; // @offset $00
    CharCode: Word; // @offset $04
    Unused: Word; // @offset $06
    KeyData: LongInt; // @offset $08
    Result: LongInt; // @offset $0C
  end;
  TWMChar = TWMKey;
  TWMKeyDown = TWMKey;
  TWMKeyUp = TWMKey;
  TWMSysChar = TWMKey;
  TWMSysKeyDown = TWMKey;
  TWMSysKeyUp = TWMKey;

  TWMSysCommand = packed record // @size $10
    Msg: Cardinal; // @offset $00
    CmdType: Cardinal; // @offset $04
    XPos: SmallInt; // @offset $08
    YPos: SmallInt; // @offset $0A
    Result: LongInt; // @offset $0C
  end;

  TWMHotKey = packed record // @size $10
    Msg: Cardinal; // @offset $00
    HotKey: Integer; // @offset $04
    Modifiers: Word; // @offset $08
    VirtualKey: Word; // @offset $0A
    Result: LongInt; // @offset $0C
  end;

implementation
end.
