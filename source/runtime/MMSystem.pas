unit MMSystem;

// Declaration-only Delphi 7 library view. The compiler supplies MMSystem.dcu.
interface

type
  HWAVEOUT = Cardinal; // @size $04
  TWaveFormatEx = packed record // @size $12
    wFormatTag: Word; // @offset $00
    nChannels: Word; // @offset $02
    nSamplesPerSec: Cardinal; // @offset $04
    nAvgBytesPerSec: Cardinal; // @offset $08
    nBlockAlign: Word; // @offset $0C
    wBitsPerSample: Word; // @offset $0E
    cbSize: Word; // @offset $10
  end;

implementation
end.
