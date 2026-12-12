unit frmPFXFountain;

interface

uses Classes, Forms, Controls, StdCtrls, OSWFountainFX;

type
  TFormPFXFountain = class(TForm) // @size $304
  published
    LabelManagerName: TLabel; // @offset $2F8
    ButtonMaterialLibrary: TButton; // @offset $2FC
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $665600
  private
    FManager: TOSWFountainFXManager; // @offset $300
    procedure SetManager(Value: TOSWFountainFXManager); // @addr $665554
  public
    constructor Create(AOwner: TComponent); override; // @addr $6654E8
    destructor Destroy; override; // @addr $665520
  published
    property FountainFXManager: TOSWFountainFXManager read FManager write SetManager;
  end;

function FormPFXFountain: TFormPFXFountain; // @addr $6654A8
procedure ReleaseFormPFXFountain; // @addr $6654CC

var
  vFormPFXFountain: TFormPFXFountain;

implementation

uses SysUtils, Graphics, Dialogs, frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXFountain: TFormPFXFountain;
begin
  if vFormPFXFountain = nil then vFormPFXFountain := TFormPFXFountain.Create(nil);
  Result := vFormPFXFountain;
end;

procedure ReleaseFormPFXFountain;
begin
  if vFormPFXFountain <> nil then
  begin
    vFormPFXFountain.Free;
    vFormPFXFountain := nil;
  end;
end;

constructor TFormPFXFountain.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXFountain.Destroy;
begin
  if Self = vFormPFXFountain then vFormPFXFountain := nil;
  inherited Destroy;
end;

procedure TFormPFXFountain.SetManager(Value: TOSWFountainFXManager);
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

procedure TFormPFXFountain.ButtonMaterialLibraryClick(Sender: TObject);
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
  ReleaseFormPFXFountain;
end.
