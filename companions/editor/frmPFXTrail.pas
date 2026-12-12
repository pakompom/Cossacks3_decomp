unit frmPFXTrail;

interface

uses Classes, Forms, Controls, StdCtrls, OSWTrail;

type
  TFormPFXTrail = class(TForm) // @size $304
  published
    LabelManagerName: TLabel; // @offset $2F8
    ButtonMaterialLibrary: TButton; // @offset $2FC
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $665A0C
  private
    FManager: TOSWTrailFXManager; // @offset $300
    procedure SetManager(Value: TOSWTrailFXManager); // @addr $665960
  public
    constructor Create(AOwner: TComponent); override; // @addr $6658F4
    destructor Destroy; override; // @addr $66592C
  published
    property TrailFXManager: TOSWTrailFXManager read FManager write SetManager;
  end;

function FormPFXTrail: TFormPFXTrail; // @addr $6658B4
procedure ReleaseFormPFXTrail; // @addr $6658D8

var
  vFormPFXTrail: TFormPFXTrail;

implementation

uses SysUtils, Graphics, Dialogs, frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXTrail: TFormPFXTrail;
begin
  if vFormPFXTrail = nil then vFormPFXTrail := TFormPFXTrail.Create(nil);
  Result := vFormPFXTrail;
end;

procedure ReleaseFormPFXTrail;
begin
  if vFormPFXTrail <> nil then
  begin
    vFormPFXTrail.Free;
    vFormPFXTrail := nil;
  end;
end;

constructor TFormPFXTrail.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXTrail.Destroy;
begin
  if Self = vFormPFXTrail then vFormPFXTrail := nil;
  inherited Destroy;
end;

procedure TFormPFXTrail.SetManager(Value: TOSWTrailFXManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FManager.LibManagerName);
    ButtonMaterialLibrary.Enabled := True;
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
  end;
end;

procedure TFormPFXTrail.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if FManager <> nil then
    if FManager.FMaterialLibrary <> nil then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FManager.FMaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else ShowMessage('No material library assigned');
end;

initialization
finalization
  ReleaseFormPFXTrail;
end.
