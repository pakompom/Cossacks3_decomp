unit FRFaceEditor;

interface

uses Classes, Forms, Controls, StdCtrls, ComCtrls, ImgList, OSWTexture, FRColorEditor, FRTrackBarEdit;

type
  TRFaceEditor = class(TFrame) // @size $268
  published
    PageControl: TPageControl; // @offset $220
    TSAmbient: TTabSheet; // @offset $224
    TSDiffuse: TTabSheet; // @offset $228
    TSEmission: TTabSheet; // @offset $22C
    TSSpecular: TTabSheet; // @offset $230
    CEAmbiant: TRColorEditor; // @offset $234
    Label1: TLabel; // @offset $238
    TBEShininess: TRTrackBarEdit; // @offset $23C
    ImageList: TImageList; // @offset $240
    CEDiffuse: TRColorEditor; // @offset $244
    CEEmission: TRColorEditor; // @offset $248
    CESpecular: TRColorEditor; // @offset $24C
    Label2: TLabel; // @offset $250
    CBPolygonMode: TComboBox; // @offset $254
    procedure TBEShininessTrackBarChange(Sender: TObject); // @addr $61A4A4
    procedure CBPolygonModeChange(Sender: TObject); // @addr $61A4F0
  private
    FOnChange: TNotifyEvent; // @offset $258
    FUpdating: Boolean; // @offset $260
    FFaceProperties: TOSWFaceProperties; // @offset $264
    procedure ColorChange(Sender: TObject); // @addr $61A31C
    procedure SetFaceProperties(Value: TOSWFaceProperties); // @addr $61A534
  public
    constructor Create(AOwner: TComponent); override; // @addr $61A1EC
    destructor Destroy; override; // @addr $61A29C
    property FaceProperties: TOSWFaceProperties read FFaceProperties write SetFaceProperties;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

implementation

uses Windows, Graphics, OSWState;

{$R *.dfm}

constructor TRFaceEditor.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FFaceProperties := TOSWFaceProperties.Create(nil);
  CEAmbiant.OnChange := ColorChange;
  CEDiffuse.OnChange := ColorChange;
  CEEmission.OnChange := ColorChange;
  CESpecular.OnChange := ColorChange;
  PageControl.DoubleBuffered := True;
end;

destructor TRFaceEditor.Destroy;
begin
  FFaceProperties.Free;
  inherited Destroy;
end;

procedure TRFaceEditor.ColorChange(Sender: TObject);
var
  Bitmap: Graphics.TBitmap;
  Bounds: TRect;

  procedure AddSwatch(Editor: TRColorEditor);
  begin
    with Bitmap.Canvas do
    begin
      Brush.Color := Editor.PAPreview.Color;
      FillRect(Bounds);
    end;
    ImageList.Add(Bitmap, nil);
  end;

begin
  if not FUpdating then
  begin
    Bitmap := Graphics.TBitmap.Create;
    try
      Bitmap.Width := 16;
      Bitmap.Height := 16;
      Bounds := Rect(0, 0, 16, 16);
      ImageList.Clear;
      AddSwatch(CEAmbiant);
      FFaceProperties.Ambient.Color := CEAmbiant.GetColor;
      AddSwatch(CEDiffuse);
      FFaceProperties.Diffuse.Color := CEDiffuse.GetColor;
      AddSwatch(CEEmission);
      FFaceProperties.Emission.Color := CEEmission.GetColor;
      AddSwatch(CESpecular);
      FFaceProperties.Specular.Color := CESpecular.GetColor;
    finally
      Bitmap.Free;
    end;
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;

procedure TRFaceEditor.TBEShininessTrackBarChange(Sender: TObject);
begin
  if not FUpdating then
  begin
    TBEShininess.TrackBarChange(Sender);
    FFaceProperties.Shininess := TBEShininess.Position;
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;

procedure TRFaceEditor.CBPolygonModeChange(Sender: TObject);
begin
  if not FUpdating then
  begin
    FFaceProperties.PolygonMode := TPolygonMode(CBPolygonMode.ItemIndex);
    if Assigned(FOnChange) then FOnChange(Self);
  end;
end;

procedure TRFaceEditor.SetFaceProperties(Value: TOSWFaceProperties);
begin
  FUpdating := True;
  try
    CEAmbiant.SetColor(Value.Ambient.Color);
    CEDiffuse.SetColor(Value.Diffuse.Color);
    CEEmission.SetColor(Value.Emission.Color);
    CESpecular.SetColor(Value.Specular.Color);
    TBEShininess.Position := Value.Shininess;
    CBPolygonMode.ItemIndex := Ord(Value.PolygonMode);
  finally
    FUpdating := False;
  end;
  ColorChange(Self);
  TBEShininessTrackBarChange(Self);
  CBPolygonModeChange(Self);
end;

end.
