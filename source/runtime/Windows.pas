unit Windows;

// Declaration-only Delphi 7 library view. The compiler supplies Windows.dcu.
interface

type
  TPixelFormatDescriptor = packed record // @size $28
    nSize: Word; // @offset $00
    nVersion: Word; // @offset $02
    dwFlags: Cardinal; // @offset $04
    iPixelType: Byte; // @offset $08
    cColorBits: Byte; // @offset $09
    cRedBits: Byte; // @offset $0A
    cRedShift: Byte; // @offset $0B
    cGreenBits: Byte; // @offset $0C
    cGreenShift: Byte; // @offset $0D
    cBlueBits: Byte; // @offset $0E
    cBlueShift: Byte; // @offset $0F
    cAlphaBits: Byte; // @offset $10
    cAlphaShift: Byte; // @offset $11
    cAccumBits: Byte; // @offset $12
    cAccumRedBits: Byte; // @offset $13
    cAccumGreenBits: Byte; // @offset $14
    cAccumBlueBits: Byte; // @offset $15
    cAccumAlphaBits: Byte; // @offset $16
    cDepthBits: Byte; // @offset $17
    cStencilBits: Byte; // @offset $18
    cAuxBuffers: Byte; // @offset $19
    iLayerType: Byte; // @offset $1A
    bReserved: Byte; // @offset $1B
    dwLayerMask: Cardinal; // @offset $1C
    dwVisibleMask: Cardinal; // @offset $20
    dwDamageMask: Cardinal; // @offset $24
  end;
  TWndClass = packed record // @size $28
    Style: Cardinal; // @offset $00
    lpfnWndProc: Pointer; // @offset $04
    cbClsExtra: Integer; // @offset $08
    cbWndExtra: Integer; // @offset $0C
    hInstance: Cardinal; // @offset $10
    hIcon: Cardinal; // @offset $14
    hCursor: Cardinal; // @offset $18
    hbrBackground: Cardinal; // @offset $1C
    lpszMenuName: PChar; // @offset $20
    lpszClassName: PChar; // @offset $24
  end;
  TPaletteEntry = packed record // @size $04
    peRed: Byte; // @offset $00
    peGreen: Byte; // @offset $01
    peBlue: Byte; // @offset $02
    peFlags: Byte; // @offset $03
  end;
  _SYSTEM_INFO = record // @size $24
    case Integer of
      0: (dwOemId: LongWord; { @offset $00 });
      1: (wProcessorArchitecture: Word; { @offset $00 }
          wReserved: Word; { @offset $02 }
          dwPageSize: LongWord; { @offset $04 }
          lpMinimumApplicationAddress: Pointer; { @offset $08 }
          lpMaximumApplicationAddress: Pointer; { @offset $0C }
          dwActiveProcessorMask: LongWord; { @offset $10 }
          dwNumberOfProcessors: LongWord; { @offset $14 }
          dwProcessorType: LongWord; { @offset $18 }
          dwAllocationGranularity: LongWord; { @offset $1C }
          wProcessorLevel: Word; { @offset $20 }
          wProcessorRevision: Word; { @offset $22 });
  end;
  TSystemInfo = _SYSTEM_INFO;
  TSecurityAttributes = record // @size $0C
    nLength: LongWord; // @offset $00
    lpSecurityDescriptor: Pointer; // @offset $04
    bInheritHandle: LongBool; // @offset $08
  end;
  PSecurityAttributes = ^TSecurityAttributes;
  HWND = type LongWord;
  HMENU = type LongWord;
  TKeyboardState = array[0..255] of Byte; // @size $100
  PKeyboardState = ^TKeyboardState;
  TOwnerDrawState = set of (odSelected, odGrayed, odDisabled, odChecked, odFocused, odDefault,
    odHotLight, odInactive, odNoAccel, odNoFocusRect, odReserved1, odReserved2, odComboBoxEdit); // @size $02
  TPointFloat = record // @size $08
    X: Single; // @offset $00
    Y: Single; // @offset $04
  end;
  TGlyphMetricsFloat = record // @size $18
    gmfBlackBoxX: Single; // @offset $00
    gmfBlackBoxY: Single; // @offset $04
    gmfptGlyphOrigin: TPointFloat; // @offset $08
    gmfCellIncX: Single; // @offset $10
    gmfCellIncY: Single; // @offset $14
  end;
  TDevMode = packed record // @size $9C
    dmSize: Word; // @offset $24
    dmFields: Cardinal; // @offset $28
    dmBitsPerPel: Cardinal; // @offset $68
    dmPelsWidth: Cardinal; // @offset $6C
    dmPelsHeight: Cardinal; // @offset $70
    dmDisplayFrequency: Cardinal; // @offset $78
  end;

function CreateMutex(lpMutexAttributes: PSecurityAttributes; bInitialOwner: LongBool;
  lpName: PChar): THandle; stdcall; // @addr $408154
function CreateWindowEx(dwExStyle: LongWord; lpClassName, lpWindowName: PChar;
  dwStyle: LongWord; X, Y, nWidth, nHeight: Integer; hWndParent: HWND;
  hMenu: HMENU; hInstance: HINST; lpParam: Pointer): HWND; // @addr $40901C

implementation
end.
