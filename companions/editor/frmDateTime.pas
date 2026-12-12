unit frmDateTime;

interface

uses Forms;

var
  FormDateTime: TForm; // @addr $A39FF8

procedure ReleaseDateTimeForm; // @addr $6D771C

implementation

{$R *.dfm}

procedure ReleaseDateTimeForm;
begin
  if FormDateTime <> nil then
  begin
    FormDateTime.Free;
    FormDateTime := nil;
  end;
end;

initialization
finalization
  ReleaseDateTimeForm;
end.
