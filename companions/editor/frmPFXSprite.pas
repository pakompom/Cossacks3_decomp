unit frmPFXSprite;

interface

uses Classes, Forms, Controls, StdCtrls, OSWSpriteFX;

type
  TFormPFXSprite = class(TForm) // @size $308
  published
    LabelManagerName: TLabel; // @offset $2F8
    ButtonMaterialLibrary: TButton; // @offset $2FC
    ComboBoxSorting: TComboBox; // @offset $300
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $6661E4
    procedure ComboBoxSortingChange(Sender: TObject); // @addr $666250
  private
    FManager: TOSWSpriteFXManager; // @offset $304
    procedure SetManager(Value: TOSWSpriteFXManager); // @addr $666104
  public
    constructor Create(AOwner: TComponent); override; // @addr $666098
    destructor Destroy; override; // @addr $6660D0
  published
    property SpriteFXManager: TOSWSpriteFXManager read FManager write SetManager;
  end;

function FormPFXSprite: TFormPFXSprite; // @addr $666058
procedure ReleaseFormPFXSprite; // @addr $66607C

var
  vFormPFXSprite: TFormPFXSprite;

implementation

uses SysUtils, Graphics, Dialogs, frmTools, frmOSWMaterialLibrary;

{$R *.dfm}

function FormPFXSprite: TFormPFXSprite;
begin
  if vFormPFXSprite = nil then vFormPFXSprite := TFormPFXSprite.Create(nil);
  Result := vFormPFXSprite;
end;

procedure ReleaseFormPFXSprite;
begin
  if vFormPFXSprite <> nil then
  begin
    vFormPFXSprite.Free;
    vFormPFXSprite := nil;
  end;
end;

constructor TFormPFXSprite.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormPFXSprite.Destroy;
begin
  if Self = vFormPFXSprite then vFormPFXSprite := nil;
  inherited Destroy;
end;

procedure TFormPFXSprite.SetManager(Value: TOSWSpriteFXManager);
begin
  FManager := Value;
  if FManager <> nil then
  begin
    TXFrmTools.SetValue(LabelManagerName, 'ManagerName : ' + FManager.LibManagerName);
    ButtonMaterialLibrary.Enabled := True;
    ComboBoxSorting.Enabled := True;
    ComboBoxSorting.ItemIndex := Ord(FManager.FSorting);
  end
  else
  begin
    LabelManagerName.Caption := 'ManagerName : ';
    ButtonMaterialLibrary.Enabled := False;
    ComboBoxSorting.Enabled := False;
  end;
end;

procedure TFormPFXSprite.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if FManager <> nil then
    if FManager.FMaterialLibrary <> nil then
    begin
      FormOSWMaterialLibrary.ClassMaterialLibrary := FManager.FMaterialLibrary;
      FormOSWMaterialLibrary.ShowModal;
    end
    else ShowMessage('No material library assigned');
end;

procedure TFormPFXSprite.ComboBoxSortingChange(Sender: TObject);
begin
  if FManager <> nil then FManager.FSorting := TSpriteFXSorting(ComboBoxSorting.ItemIndex);
end;

initialization
finalization
  ReleaseFormPFXSprite;
end.
