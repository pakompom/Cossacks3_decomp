unit frmPFXThor;

interface

uses Classes, Forms, Controls, StdCtrls, OSWThorFX;

type
  TFormPFXThor = class(TForm) // @size $304
  published
    LabelMaxPoints: TLabel; // @offset $2F8
    EditMaxPoints: TEdit; // @offset $2FC
    procedure EditFloatKeyPress(Sender: TObject; var Key: Char); // @addr $663334
    procedure EditIntKeyPress(Sender: TObject; var Key: Char); // @addr $663348
    procedure EditChange(Sender: TObject); // @addr $663360
  private
    FManager: TOSWThorFXManager; // @offset $300
    procedure SetManager(Value: TOSWThorFXManager); // @addr $6633E8
  public
    constructor Create(AOwner: TComponent); override; // @addr $6632C8
    destructor Destroy; override; // @addr $663300
  published
    property ThorFXManager: TOSWThorFXManager read FManager write SetManager;
  end;

function FormPFXThor: TFormPFXThor; // @addr $663288
procedure ReleaseFormPFXThor; // @addr $6632AC

var
  vFormPFXThor: TFormPFXThor;

implementation

uses SysUtils, Graphics, Dialogs, frmTools;

{$R *.dfm}

function FormPFXThor: TFormPFXThor;
begin
  if vFormPFXThor = nil then vFormPFXThor := TFormPFXThor.Create(nil);
  Result := vFormPFXThor;
end;

procedure ReleaseFormPFXThor;
begin
  if vFormPFXThor <> nil then
  begin
    vFormPFXThor.Free;
    vFormPFXThor := nil;
  end;
end;

constructor TFormPFXThor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXThor.Destroy;
begin
  if Self = vFormPFXThor then vFormPFXThor := nil;
  inherited Destroy;
end;

procedure TFormPFXThor.EditFloatKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TFormPFXThor.EditIntKeyPress(Sender: TObject; var Key: Char);
begin
  if not (Key in ['0'..'9']) then
  begin
    Key := #0;
    TEdit(Sender).Color := clRed;
  end;
end;

procedure TFormPFXThor.EditChange(Sender: TObject);
begin
  if Sender is TEdit then TEdit(Sender).Color := clMedGray
  else if Sender is TComboBox then TComboBox(Sender).Color := clMedGray;
  if Sender = EditMaxPoints then
  begin
    FManager.MaxPoints := TXFrmTools.GetIntValue(EditMaxPoints, FManager.MaxPoints);
    TXFrmTools.SetIntValue(EditMaxPoints, FManager.MaxPoints);
  end;
end;

procedure TFormPFXThor.SetManager(Value: TOSWThorFXManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    TXFrmTools.SetIntValue(EditMaxPoints, FManager.MaxPoints);
    EditMaxPoints.Enabled := True;
  end
  else
  begin
    EditMaxPoints.Text := '';
    EditMaxPoints.Enabled := False;
  end;
end;

initialization
finalization
  ReleaseFormPFXThor;
end.
