unit frmPFXAnimatedSprite;

interface

uses Classes, Forms, Controls, StdCtrls, OSWAnimatedSprite;

type
  TFormPFXAnimatedSprite = class(TForm) // @size $314
  published
    LabelManagerName: TLabel; // @offset $2F8
    ButtonMaterialLibrary: TButton; // @offset $2FC
    ComboBoxSorting: TComboBox; // @offset $300
    EditShaderID: TEdit; // @offset $304
    LabelSorting: TLabel; // @offset $308
    LabelShaderID: TLabel; // @offset $30C
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $666744
    procedure ComboBoxSortingChange(Sender: TObject); // @addr $6667B0
    procedure EditShaderIDChange(Sender: TObject); // @addr $6667D8
  private
    FManager: TOSWAnimatedSpriteFXManager; // @offset $310
    procedure SetManager(Value: TOSWAnimatedSpriteFXManager); // @addr $666620
  public
    constructor Create(AOwner: TComponent); override; // @addr $6665B4
    destructor Destroy; override; // @addr $6665EC
  published
    property AnimatedSpriteFXManager: TOSWAnimatedSpriteFXManager read FManager write SetManager;
  end;

function FormPFXAnimatedSprite: TFormPFXAnimatedSprite; // @addr $666574
procedure ReleaseFormPFXAnimatedSprite; // @addr $666598

var
  vFormPFXAnimatedSprite: TFormPFXAnimatedSprite;

implementation

uses SysUtils, Graphics, Dialogs, frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXAnimatedSprite: TFormPFXAnimatedSprite;
begin
  if vFormPFXAnimatedSprite = nil then vFormPFXAnimatedSprite := TFormPFXAnimatedSprite.Create(nil);
  Result := vFormPFXAnimatedSprite;
end;

procedure ReleaseFormPFXAnimatedSprite;
begin
  if vFormPFXAnimatedSprite <> nil then
  begin
    vFormPFXAnimatedSprite.Free;
    vFormPFXAnimatedSprite := nil;
  end;
end;

constructor TFormPFXAnimatedSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXAnimatedSprite.Destroy;
begin
  if Self = vFormPFXAnimatedSprite then vFormPFXAnimatedSprite := nil;
  inherited Destroy;
end;

procedure TFormPFXAnimatedSprite.SetManager(Value: TOSWAnimatedSpriteFXManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FManager.LibManagerName);
    ButtonMaterialLibrary.Enabled := True;
    ComboBoxSorting.Enabled := True;
    ComboBoxSorting.ItemIndex := Ord(FManager.FSorting);
    EditShaderID.Enabled := True;
    EditShaderID.Text := IntToStr(FManager.FShaderID);
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
    ComboBoxSorting.Enabled := False;
    EditShaderID.Enabled := False;
  end;
end;

procedure TFormPFXAnimatedSprite.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if FManager <> nil then
    if FManager.FMaterialLibrary <> nil then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FManager.FMaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else ShowMessage('No material library assigned');
end;

procedure TFormPFXAnimatedSprite.ComboBoxSortingChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FSorting := TAnimatedSpriteFXSorting(ComboBoxSorting.ItemIndex);
end;

procedure TFormPFXAnimatedSprite.EditShaderIDChange(Sender: TObject);
begin
  if FManager <> nil then FManager.SetShaderID(StrToIntDef(EditShaderID.Text, FManager.FShaderID));
end;

initialization
finalization
  ReleaseFormPFXAnimatedSprite;
end.
