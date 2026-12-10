unit WinSock;

interface

type
  SunB = record // @size $04
    s_b1: Byte; // @offset $00
    s_b2: Byte; // @offset $01
    s_b3: Byte; // @offset $02
    s_b4: Byte; // @offset $03
  end;
  SunW = record // @size $04
    s_w1: Word; // @offset $00
    s_w2: Word; // @offset $02
  end;
  in_addr = record // @size $04
    case Integer of
      0: (S_un_b: SunB; { @offset $00 });
      1: (S_un_w: SunW; { @offset $00 });
      2: (S_addr: Cardinal; { @offset $00 });
  end;
  TInAddr = in_addr;

  TSockAddrIn = packed record // @size $10
    sin_family: Word; // @offset $00
    sin_port: Word; // @offset $02
    sin_addr: TInAddr; // @offset $04
    sin_zero: array[0..7] of Char; // @offset $08
  end;

  WSAData = record // @size $190
    wVersion: Word; // @offset $00
    wHighVersion: Word; // @offset $02
    szDescription: array[0..256] of Char; // @offset $04
    szSystemStatus: array[0..128] of Char; // @offset $105
    iMaxSockets: Word; // @offset $186
    iMaxUdpDg: Word; // @offset $188
    lpVendorInfo: PChar; // @offset $18C
  end;
  TWSAData = WSAData;

implementation
end.
