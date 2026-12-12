unit FRTextureEdit;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, OSWTexture;

type
  TRTextureEdit = class(TFrame) // @size $2A4
  published
    Label2: TLabel; // @offset $220
    SBEditImage: TSpeedButton; // @offset $224
    CBMagFilter: TComboBox; // @offset $228
    Label3: TLabel; // @offset $22C
    Label4: TLabel; // @offset $230
    CBMinFilter: TComboBox; // @offset $234
    CBTextureMode: TComboBox; // @offset $238
    Label1: TLabel; // @offset $23C
    Label5: TLabel; // @offset $240
    CBTextureWrap: TComboBox; // @offset $244
    CBDisabled: TCheckBox; // @offset $248
    CBImageClass: TComboBox; // @offset $24C
    CBImageAlpha: TComboBox; // @offset $250
    Label6: TLabel; // @offset $254
    Label7: TLabel; // @offset $258
    Label8: TLabel; // @offset $25C
    Label9: TLabel; // @offset $260
    Label10: TLabel; // @offset $264
    Label11: TLabel; // @offset $268
    Label12: TLabel; // @offset $26C
    CBCompression: TComboBox; // @offset $270
    CBFilteringQuality: TComboBox; // @offset $274
    CBMappingMode: TComboBox; // @offset $278
    EDMapS: TEdit; // @offset $27C
    SBMapSEdit: TSpeedButton; // @offset $280
    EDMapT: TEdit; // @offset $284
    SBMapTEdit: TSpeedButton; // @offset $288
    CBTextureFormat: TComboBox; // @offset $28C
    procedure CBMagFilterChange(Sender: TObject); // @addr $61AE98
    procedure CBMinFilterChange(Sender: TObject); // @addr $61AEC4
    procedure CBTextureModeChange(Sender: TObject); // @addr $61AEF0
    procedure CBTextureWrapChange(Sender: TObject); // @addr $61AF1C
    procedure CBDisabledClick(Sender: TObject); // @addr $61AF48
    procedure SBEditImageClick(Sender: TObject); // @addr $61AF74
    procedure CBImageClassChange(Sender: TObject); // @addr $61AE00
    procedure CBImageAlphaChange(Sender: TObject); // @addr $61AE6C
    procedure CBCompressionChange(Sender: TObject); // @addr $61AF84
    procedure CBFilteringQualityChange(Sender: TObject); // @addr $61AFB0
    procedure CBMappingModeChange(Sender: TObject); // @addr $61AFDC
    procedure SBMapSEditClick(Sender: TObject); // @addr $61B008
    procedure SBMapTEditClick(Sender: TObject); // @addr $61B104
    procedure CBTextureFormatChange(Sender: TObject); // @addr $61B200
  private
    FTexture: TOSWTexture; // @offset $290
    FOnChange: TNotifyEvent; // @offset $298
    FUpdating: Boolean; // @offset $2A0
    procedure SetTexture(Value: TOSWTexture); // @addr $61AB94
  protected
    procedure DoChange; virtual; // @addr $61ADD8
  public
    constructor Create(AOwner: TComponent); override; // @addr $61AAF4
    destructor Destroy; override; // @addr $61AB64
    property Texture: TOSWTexture read FTexture write SetTexture;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses OSWMisc, FVectorEditor;

{$R *.dfm}

constructor TRTextureEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FTexture := TOSWTexture.Create(Self);
  SetTexture(FTexture);
  SetOSWTextureImageClassesToStrings(CBImageClass.Items);
end;

destructor TRTextureEdit.Destroy;
begin
  FTexture.Free;
  inherited Destroy;
end;

procedure TRTextureEdit.SetTexture(Value: TOSWTexture);
begin
  FTexture.Assign(Value);
  FUpdating := True;
  try
    with CBImageClass do ItemIndex := Items.IndexOfObject(TObject(FTexture.ClassType));
    CBImageAlpha.ItemIndex := Ord(FTexture.ImageAlpha);
    CBMagFilter.ItemIndex := Ord(FTexture.MagFilter);
    CBMinFilter.ItemIndex := Ord(FTexture.MinFilter);
    CBTextureMode.ItemIndex := Ord(FTexture.TextureMode);
    CBTextureWrap.ItemIndex := Ord(FTexture.TextureWrap);
    CBDisabled.Checked := FTexture.Disabled;
    CBCompression.ItemIndex := Ord(FTexture.Compression);
    CBFilteringQuality.ItemIndex := Ord(FTexture.FilteringQuality);
    CBMappingMode.ItemIndex := Ord(FTexture.MappingMode);
    EDMapS.Text := FTexture.MappingSCoordinates.AsString;
    EDMapT.Text := FTexture.MappingTCoordinates.AsString;
    CBTextureFormat.ItemIndex := Ord(FTexture.TextureFormat);
  finally
    FUpdating := False;
    DoChange;
  end;
end;

procedure TRTextureEdit.DoChange;
begin
  if not FUpdating and Assigned(FOnChange) then FOnChange(Self);
end;

procedure TRTextureEdit.CBImageClassChange(Sender: TObject);
var
  ImageClass: TOSWTextureImageClass;
  Image: TOSWTextureImage;
begin
  if not FUpdating then
  begin
    with CBImageClass do ImageClass := TOSWTextureImageClass(Items.Objects[ItemIndex]);
    if ImageClass <> FTexture.Image.ClassType then
    begin
      Image := ImageClass.Create(Self);
      FTexture.Image := Image;
      Image.Free;
    end;
    DoChange;
  end;
end;

procedure TRTextureEdit.CBImageAlphaChange(Sender: TObject);
begin
  FTexture.ImageAlpha := TOSWTextureImageAlpha(CBImageAlpha.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBMagFilterChange(Sender: TObject);
begin
  FTexture.MagFilter := TGLMagFilter(CBMagFilter.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBMinFilterChange(Sender: TObject);
begin
  FTexture.MinFilter := TGLMinFilter(CBMinFilter.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBTextureModeChange(Sender: TObject);
begin
  FTexture.TextureMode := TOSWTextureMode(CBTextureMode.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBTextureWrapChange(Sender: TObject);
begin
  FTexture.TextureWrap := TOSWTextureWrap(CBTextureWrap.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBDisabledClick(Sender: TObject);
begin
  FTexture.Disabled := CBDisabled.Checked;
  DoChange;
end;

procedure TRTextureEdit.SBEditImageClick(Sender: TObject);
begin
  FTexture.Image.Edit;
end;

procedure TRTextureEdit.CBCompressionChange(Sender: TObject);
begin
  FTexture.Compression := TOSWTextureCompression(CBCompression.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBFilteringQualityChange(Sender: TObject);
begin
  FTexture.FilteringQuality := TOSWTextureFilteringQuality(CBFilteringQuality.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.CBMappingModeChange(Sender: TObject);
begin
  FTexture.MappingMode := TOSWTextureMappingMode(CBMappingMode.ItemIndex);
  DoChange;
end;

procedure TRTextureEdit.SBMapSEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTexture.MappingSCoordinates.X;
  Y := FTexture.MappingSCoordinates.Y;
  Z := FTexture.MappingSCoordinates.Z;
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    FTexture.MappingSCoordinates.X := X;
    FTexture.MappingSCoordinates.Y := Y;
    FTexture.MappingSCoordinates.Z := Z;
    EDMapS.Text := FTexture.MappingSCoordinates.AsString;
  end;
  DoChange;
end;

procedure TRTextureEdit.SBMapTEditClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  X := FTexture.MappingTCoordinates.X;
  Y := FTexture.MappingTCoordinates.Y;
  Z := FTexture.MappingTCoordinates.Z;
  if VectorEditorForm.Execute(X, Y, Z) then
  begin
    FTexture.MappingTCoordinates.X := X;
    FTexture.MappingTCoordinates.Y := Y;
    FTexture.MappingTCoordinates.Z := Z;
    EDMapT.Text := FTexture.MappingTCoordinates.AsString;
  end;
  DoChange;
end;

procedure TRTextureEdit.CBTextureFormatChange(Sender: TObject);
begin
  FTexture.TextureFormat := TOSWTextureFormat(CBTextureFormat.ItemIndex);
  DoChange;
end;

end.
