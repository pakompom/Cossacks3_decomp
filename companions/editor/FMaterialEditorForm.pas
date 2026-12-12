unit FMaterialEditorForm;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls, Buttons, OSWTexture,
  FRFaceEditor, FRTextureEdit, FRMaterialPreview;

type
  TMaterialEditorForm = class(TForm) // @size $348
  published
    PageControl1: TPageControl; // @offset $2F8
    TSFront: TTabSheet; // @offset $2FC
    TSBack: TTabSheet; // @offset $300
    TSTexture: TTabSheet; // @offset $304
    FEFront: TRFaceEditor; // @offset $308
    FEBack: TRFaceEditor; // @offset $30C
    GroupBox1: TGroupBox; // @offset $310
    MPPreview: TRMaterialPreview; // @offset $314
    BBOk: TBitBtn; // @offset $318
    BBCancel: TBitBtn; // @offset $31C
    RTextureEdit: TRTextureEdit; // @offset $320
    CBBlending: TComboBox; // @offset $324
    Label1: TLabel; // @offset $328
    Label2: TLabel; // @offset $32C
    CBFaceCulling: TComboBox; // @offset $330
    Label3: TLabel; // @offset $334
    ChBIgnoreFog: TCheckBox; // @offset $338
    ChBNoLighting: TCheckBox; // @offset $33C
    BBApply: TButton; // @offset $340
    procedure OnMaterialChanged(Sender: TObject); // @addr $61B7AC
    procedure RTextureEditCBImageClassChange(Sender: TObject); // @addr $61B898
    procedure RTextureEditSBEditImageClick(Sender: TObject); // @addr $61B8A4
    procedure MPPreviewCBBackgroundChange(Sender: TObject); // @addr $61B8B0
    procedure BBApplyClick(Sender: TObject); // @addr $61B8BC
  private
    FMaterial: TOSWMaterial; // @offset $344
  public
    constructor Create(AOwner: TComponent); override; // @addr $61B628
    function Execute(Value: TOSWMaterial): Boolean; // @addr $61B6C4
  end;

function MaterialEditorForm: TMaterialEditorForm; // @addr $61B5E8
procedure ReleaseMaterialEditorForm; // @addr $61B60C

implementation

{$R *.dfm}

var
  vMaterialEditorForm: TMaterialEditorForm; // @addr $A39428

function MaterialEditorForm: TMaterialEditorForm;
begin
  if vMaterialEditorForm = nil then vMaterialEditorForm := TMaterialEditorForm.Create(nil);
  Result := vMaterialEditorForm;
end;

procedure ReleaseMaterialEditorForm;
begin
  if vMaterialEditorForm <> nil then
  begin
    vMaterialEditorForm.Free;
    vMaterialEditorForm := nil;
  end;
end;

constructor TMaterialEditorForm.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  MPPreview.CreateViewer(GroupBox1, GroupBox1.Handle);
  FEFront.OnChange := OnMaterialChanged;
  FEBack.OnChange := OnMaterialChanged;
  RTextureEdit.OnChange := OnMaterialChanged;
end;

function TMaterialEditorForm.Execute(Value: TOSWMaterial): Boolean;
begin
  FMaterial := Value;
  FEFront.FaceProperties := Value.FrontProperties;
  FEBack.FaceProperties := Value.BackProperties;
  RTextureEdit.Texture := Value.Texture;
  CBBlending.ItemIndex := Ord(Value.BlendingMode);
  CBFaceCulling.ItemIndex := Ord(Value.FaceCulling);
  if moIgnoreFog in Value.MaterialOptions then ChBIgnoreFog.Checked := True
  else ChBIgnoreFog.Checked := False;
  if moNoLighting in Value.MaterialOptions then ChBNoLighting.Checked := True
  else ChBNoLighting.Checked := False;
  MPPreview.Material := Value;
  Result := ShowModal = mrOk;
  if Result then BBApplyClick(Self);
end;

procedure TMaterialEditorForm.OnMaterialChanged(Sender: TObject);
begin
  with MPPreview.Material do
  begin
    FrontProperties := FEFront.FaceProperties;
    BackProperties := FEBack.FaceProperties;
    Texture := RTextureEdit.Texture;
    BlendingMode := TBlendingMode(CBBlending.ItemIndex);
    FaceCulling := TFaceCulling(CBFaceCulling.ItemIndex);
    MaterialOptions := [];
    if ChBIgnoreFog.Checked then MaterialOptions := MaterialOptions + [moIgnoreFog];
    if ChBNoLighting.Checked then MaterialOptions := MaterialOptions + [moNoLighting];
  end;
  MPPreview.Viewer.Invalidate;
end;

procedure TMaterialEditorForm.RTextureEditCBImageClassChange(Sender: TObject);
begin
  RTextureEdit.CBImageClassChange(Sender);
end;

procedure TMaterialEditorForm.RTextureEditSBEditImageClick(Sender: TObject);
begin
  RTextureEdit.SBEditImageClick(Sender);
end;

procedure TMaterialEditorForm.MPPreviewCBBackgroundChange(Sender: TObject);
begin
  MPPreview.CBBackgroundChange(Sender);
end;

procedure TMaterialEditorForm.BBApplyClick(Sender: TObject);
begin
  with FMaterial do
  begin
    FrontProperties := FEFront.FaceProperties;
    BackProperties := FEBack.FaceProperties;
    Texture := RTextureEdit.Texture;
    BlendingMode := TBlendingMode(CBBlending.ItemIndex);
    FaceCulling := TFaceCulling(CBFaceCulling.ItemIndex);
    MaterialOptions := [];
    if ChBIgnoreFog.Checked then MaterialOptions := MaterialOptions + [moIgnoreFog];
    if ChBNoLighting.Checked then MaterialOptions := MaterialOptions + [moNoLighting];
  end;
end;

initialization
finalization
  ReleaseMaterialEditorForm;
end.
