unit Registry;

// Declaration-only Delphi 7 library view. The compiler supplies Registry.dcu.
interface

uses Windows;

type
  TRegDataType = (rdUnknown, rdString, rdExpandString, rdInteger, rdBinary); // @size $01
  TRegistry = class(TObject) // @partial
  public
    FCurrentKey: Cardinal; // @offset $04
    FLazyWrite: Boolean; // @offset $0C
    property CurrentKey: Cardinal read FCurrentKey;
    property LazyWrite: Boolean read FLazyWrite write FLazyWrite;
  end;

implementation
end.
