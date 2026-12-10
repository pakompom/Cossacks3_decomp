unit SysUtils;
interface
type
  TSearchRec = record // @size $158
    Time: Integer; // @offset $00
    Size: Integer; // @offset $04
    Attr: Integer; // @offset $08
    Name: AnsiString; // @offset $0C
    ExcludeAttr: Integer; // @offset $10
    FindHandle: Cardinal; // @offset $14
    FindData: array[0..319] of Byte; // @offset $18
  end;
  Exception = class(TObject) // @size $0C
  end;
function Format(const Fmt: AnsiString; const Args: array of const): AnsiString; // @addr $40DDF8
function TrimLeft(const S: AnsiString): AnsiString; // @addr $40C1D8
function UpperCase(const S: AnsiString): AnsiString; // @addr $40BCEC
function AnsiLowerCase(const S: AnsiString): AnsiString; // @addr $40BE88
function AnsiUpperCase(const S: AnsiString): AnsiString; // @addr $40BE54
function StrToIntDef(const S: AnsiString; Default: Integer): Integer; // @addr $40C9B4
type
  TReplaceFlags = set of (rfReplaceAll, rfIgnoreCase); // @size $01
function SameText(const S1, S2: AnsiString): Boolean; // @addr $40BE30
function IntToHex(Value, Digits: Integer): AnsiString; // @addr $40C950
function IntToStr(Value: Integer): AnsiString; // @addr $40C758


function LowerCase(const S: AnsiString): AnsiString; // @addr $40BD3C


function StrToBool(const S: AnsiString): Boolean; // @addr $40CAD0

function StrToBoolDef(const S: AnsiString; const Default: Boolean): Boolean; // @addr $40CB04
function BoolToStr(B: Boolean; UseBoolStrs: Boolean): AnsiString; // @addr $40CBFC


function StringReplace(const S, OldPattern, NewPattern: AnsiString; Flags: TReplaceFlags): AnsiString; // @addr $412404

function CompareText(const S1, S2: AnsiString): Integer; // @addr $40BDDC

function Trim(const S: AnsiString): AnsiString; // @addr $40C138

var
  Win32MajorVersion: Integer; // @addr $8F27F4 @indirect $8FC000
  DecimalSeparator: Char; // @addr $8FF8AB @indirect $8FCCD4

function RenameFile(const OldName, NewName: AnsiString): Boolean; // @addr $40CFF8
function DeleteFile(const FileName: AnsiString): Boolean; // @addr $40CFE0
function TimeToStr(const DateTime: TDateTime): AnsiString; // @addr $40FC6C
function FileDateToDateTime(FileDate: Integer): TDateTime; // @addr $40D560
function ExcludeTrailingPathDelimiter(const S: AnsiString): AnsiString; // @addr $411B58
function ExtractFilePath(const FileName: AnsiString): AnsiString; // @addr $40D0A4
function ExtractFileName(const FileName: AnsiString): AnsiString; // @addr $40D1C0

implementation
end.
