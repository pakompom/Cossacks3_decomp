unit frmPFXAtmosphere;

interface

uses Classes, Forms, Controls, StdCtrls, OSWAtmosphere;

type
  TFormPFXAtmosphere = class(TForm) // @size $300
  published
    LabelManagerName: TLabel; // @offset $2F8
  private
    FManager: TOSWAtmosphereFXManager; // @offset $2FC
    procedure SetManager(Value: TOSWAtmosphereFXManager); // @addr $665D40
  public
    constructor Create(AOwner: TComponent); override; // @addr $665CD4
    destructor Destroy; override; // @addr $665D0C
  published
    property AtmosphereFXManager: TOSWAtmosphereFXManager read FManager write SetManager;
  end;

function FormPFXAtmosphere: TFormPFXAtmosphere; // @addr $665C94
procedure ReleaseFormPFXAtmosphere; // @addr $665CB8

var
  vFormPFXAtmosphere: TFormPFXAtmosphere;

implementation

uses SysUtils, Graphics, Dialogs, frmTools;

{$R *.dfm}

function FormPFXAtmosphere: TFormPFXAtmosphere;
begin
  if vFormPFXAtmosphere = nil then vFormPFXAtmosphere := TFormPFXAtmosphere.Create(nil);
  Result := vFormPFXAtmosphere;
end;

procedure ReleaseFormPFXAtmosphere;
begin
  if vFormPFXAtmosphere <> nil then
  begin
    vFormPFXAtmosphere.Free;
    vFormPFXAtmosphere := nil;
  end;
end;

constructor TFormPFXAtmosphere.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXAtmosphere.Destroy;
begin
  if Self = vFormPFXAtmosphere then vFormPFXAtmosphere := nil;
  inherited Destroy;
end;

procedure TFormPFXAtmosphere.SetManager(Value: TOSWAtmosphereFXManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FManager.LibManagerName);
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
  end;
end;

initialization
finalization
  ReleaseFormPFXAtmosphere;
end.
