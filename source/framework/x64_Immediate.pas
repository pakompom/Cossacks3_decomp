unit x64_Immediate;

interface

uses x64_Types;

type
  TX64_Immediate = packed object // @size $04
    Bytes: array[0..3] of Byte; // @offset $00
    procedure Reset; // @addr $51B4CC
    procedure SetValue(Value: Cardinal); // @unbound
    function GetValue: Cardinal; // @unbound
    procedure SetSignedValue(Value: Integer); // @addr $51B4DC
    function GetSignedValue: Integer; // @addr $51B4EC
    function MinSize(Signed: Boolean): TX64_Size; // @addr $51B46C
  end;

function x64_ToString(const Immediate: TX64_Immediate; Signed: Boolean): AnsiString; // @unbound

implementation

uses SysUtils;

function x64_ToString(const Immediate: TX64_Immediate; Signed: Boolean): AnsiString;
begin
  Result := '+';
  if Signed then
  begin
    if Immediate.GetSignedValue < 0 then Result := '-';
    case Immediate.MinSize(Signed) of
      x64size_8: Result := Result + IntToHex(Abs(Immediate.GetSignedValue), 2);
      x64size_16: Result := Result + IntToHex(Abs(Immediate.GetSignedValue), 4);
      x64size_32: Result := Result + IntToHex(Abs(Immediate.GetSignedValue), 8);
    end;
  end
  else
    case Immediate.MinSize(Signed) of
      x64size_8:
        Result := Result + IntToHex(Immediate.Bytes[0], 2);
      x64size_16:
        begin
          Result := Result + IntToHex(Immediate.Bytes[0], 2);
          Result := Result + IntToHex(Immediate.Bytes[1], 2);
        end;
      x64size_32:
        begin
          Result := Result + IntToHex(Immediate.Bytes[0], 2);
          Result := Result + IntToHex(Immediate.Bytes[1], 2);
          Result := Result + IntToHex(Immediate.Bytes[2], 2);
          Result := Result + IntToHex(Immediate.Bytes[3], 2);
        end;
    end;
end;

{ @routine $51B46C TX64_Immediate_MinSize }
function TX64_Immediate.MinSize(Signed: Boolean): TX64_Size;
begin
  if Signed then
  begin
    if Integer(Self) = 0 then
      Result := x64size_0
    else if (Integer(Self) < 128) and (Integer(Self) >= -128) then
      Result := x64size_8
    else if (Integer(Self) < 32768) and (Integer(Self) >= -32768) then
      Result := x64size_16
    else
      Result := x64size_32;
  end
  else
    if Integer(Self) = 0 then
      Result := x64size_0
    else if Cardinal(Self) <= 255 then
      Result := x64size_8
    else if Integer(Self) <= 65535 then
      Result := x64size_16
    else
      Result := x64size_32;
end;
{ @end $51B46C }

{ @routine $51B4CC TX64_Immediate_Reset }
procedure TX64_Immediate.Reset;
begin
  Bytes[0] := 0;
  Bytes[1] := 0;
  Bytes[2] := 0;
  Bytes[3] := 0;
end;
{ @end $51B4CC }

procedure TX64_Immediate.SetValue(Value: Cardinal);
begin
  Self := TX64_Immediate(Value);
end;

{ @routine $51B4DC TX64_Immediate_SetSignedValue }
procedure TX64_Immediate.SetSignedValue(Value: Integer);
begin
  Self := TX64_Immediate(Value);
end;
{ @end $51B4DC }

function TX64_Immediate.GetValue: Cardinal;
begin
  Result := Cardinal(Self);
end;

{ @routine $51B4EC TX64_Immediate_GetSignedValue }
function TX64_Immediate.GetSignedValue: Integer;
begin
  Result := Integer(Self);
end;
{ @end $51B4EC }

// @unit-initialization $51B520
// @unit-finalization $51B4F0
initialization
finalization
end.
