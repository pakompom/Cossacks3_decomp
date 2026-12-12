unit FRTrackBarEdit;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls;

type
  TRTrackBarEdit = class(TFrame) // @size $228
  published
    TrackBar: TTrackBar; // @offset $220
    Edit: TEdit; // @offset $224
    procedure TrackBarChange(Sender: TObject); // @addr $6184D0
    procedure EditChange(Sender: TObject); // @addr $61852C
  private
    procedure SetPosition(Value: Integer); // @addr $6185AC
    function GetPosition: Integer; // @addr $6185B8
  public
    property Position: Integer read GetPosition write SetPosition;
  end;

implementation

uses SysUtils;

{$R *.dfm}

procedure TRTrackBarEdit.TrackBarChange(Sender: TObject);
begin
  Edit.Text := IntToStr(TrackBar.Position);
end;

procedure TRTrackBarEdit.EditChange(Sender: TObject);
var
  Value: Integer;
begin
  try
    Value := StrToInt(Edit.Text);
    TrackBar.Position := Value;
  except
    // Keep the last slider position while the input is incomplete.
  end;
end;

procedure TRTrackBarEdit.SetPosition(Value: Integer);
begin
  TrackBar.Position := Value;
end;

function TRTrackBarEdit.GetPosition: Integer;
begin
  Result := TrackBar.Position;
end;

end.
