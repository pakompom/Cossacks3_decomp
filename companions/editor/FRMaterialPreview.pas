unit FRMaterialPreview;

interface

uses Windows, Classes, Forms, Controls, StdCtrls, OSWScene, OSWWin32Viewer, OSWObjects, OSWTexture;

type
  TRMaterialPreview = class(TFrame) // @size $244
  published
    CBObject: TComboBox; // @offset $220
    CBBackground: TComboBox; // @offset $224
    procedure CBObjectChange(Sender: TObject); // @addr $6181BC
    procedure CBBackgroundChange(Sender: TObject); // @addr $618228
  private
    FScene: TOSWScene; // @offset $228
    FViewer: TOSWSceneViewer; // @offset $22C
    FCamera: TOSWCamera; // @offset $230
    FCube: TOSWCube; // @offset $234
    FSphere: TOSWSphere; // @offset $238
    FLight: TOSWLightSource; // @offset $23C
    FBackground: TOSWPlane; // @offset $240
    function GetMaterial: TOSWMaterial; // @addr $61815C
    procedure SetMaterial(Value: TOSWMaterial); // @addr $61818C
  public
    constructor Create(AOwner: TComponent); override; // @addr $617C48
    procedure CreateViewer(AOwner: TComponent; ParentHandle: HWND); // @addr $6180C8
    property Viewer: TOSWSceneViewer read FViewer;
    property Material: TOSWMaterial read GetMaterial write SetMaterial;
  end;

implementation

uses Graphics, OSWMisc;

{$R *.dfm}

constructor TRMaterialPreview.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FScene := TOSWScene.Create(Self);
  FScene.ObjectsSorting := osNone;
  FLight := TOSWLightSource(FScene.Objects.AddNewChild(TOSWLightSource));
  FLight.ConstAttenuation := 1;
  FLight.Position.X := 10;
  FLight.Position.Y := 10;
  FLight.Position.Z := -10;
  FLight.Specular.Red := 1;
  FLight.Specular.Green := 1;
  FLight.Specular.Blue := 1;
  FLight.Specular.Alpha := 1;
  FLight.SpotCutOff := 180;
  FCube := TOSWCube(FScene.Objects.AddNewChild(TOSWCube));
  FCube.TurnAngle := 45;
  FCube.PitchAngle := 45;
  FCube.Material.Texture.MappingTCoordinates.X := 0;
  FCube.Material.Texture.MappingTCoordinates.Y := 1;
  FCube.Material.Texture.MappingTCoordinates.Z := 0;
  FCube.Material.Texture.MappingTCoordinates.W := 0;
  FSphere := TOSWSphere(FScene.Objects.AddNewChild(TOSWSphere));
  FSphere.Radius := 0.8;
  FSphere.Material.Texture.MappingTCoordinates.X := 0;
  FSphere.Material.Texture.MappingTCoordinates.Y := 1;
  FSphere.Material.Texture.MappingTCoordinates.Z := 0;
  FSphere.Material.Texture.MappingTCoordinates.W := 0;
  FBackground := TOSWPlane(FScene.Objects.AddNewChild(TOSWPlane));
  FBackground.Position.X := 0;
  FBackground.Position.Y := 0;
  FBackground.Position.Z := 0;
  FBackground.Material.Texture.Disabled := False;
  FBackground.Material.Texture.MappingTCoordinates.X := 0;
  FBackground.Material.Texture.MappingTCoordinates.Y := 1;
  FBackground.Material.Texture.MappingTCoordinates.Z := 0;
  FBackground.Material.Texture.MappingTCoordinates.W := 0;
  FBackground.Height := 3;
  FBackground.Width := 3;
  FCamera := TOSWCamera(FScene.Objects.AddNewChild(TOSWCamera));
  FCamera.DepthOfView := 100;
  FCamera.FocalLength := 140;
  FCamera.Position.X := 0;
  FCamera.Position.Y := 0;
  FCamera.Position.Z := -10;
  FCamera.TargetObject := FSphere;
  CBObject.ItemIndex := 0;
  CBObjectChange(Self);
  CBBackground.ItemIndex := 0;
  CBBackgroundChange(Self);
end;

procedure TRMaterialPreview.CreateViewer(AOwner: TComponent; ParentHandle: HWND);
begin
  if FViewer = nil then FViewer := TOSWSceneViewer.Create(AOwner);
  FViewer.Left := 2;
  FViewer.Top := 45;
  FViewer.Width := 228;
  FViewer.Height := 193;
  FViewer.ParentWindow := ParentHandle;
  FViewer.RecreateWnd;
  FViewer.Camera := FCamera;
end;

function TRMaterialPreview.GetMaterial: TOSWMaterial;
begin
  if CBObject.ItemIndex = 1 then Result := FSphere.Material
  else Result := FCube.Material;
end;

procedure TRMaterialPreview.SetMaterial(Value: TOSWMaterial);
begin
  FCube.Material.Assign(Value);
  FSphere.Material.Assign(Value);
end;

procedure TRMaterialPreview.CBObjectChange(Sender: TObject);
var
  Index: Integer;
begin
  Index := CBObject.ItemIndex;
  FSphere.Visible := (Index and 1) = 1;
  FCube.Visible := (Index and 1) <> 1;
  if FSphere.Visible then Material := FCube.Material
  else Material := FSphere.Material;
end;

procedure TRMaterialPreview.CBBackgroundChange(Sender: TObject);
var
  Background: TColor;
begin
  case CBBackground.ItemIndex of
    1: Background := clWhite;
    2: Background := clBlack;
    3: Background := clBlue;
    4: Background := clRed;
    5: Background := clGreen;
  else
    Background := clNone;
  end;
  with FBackground.Material do
  begin
    Texture.Disabled := Background <> clNone;
    FrontProperties.Diffuse.Color := ConvertWinColor(Background, 1);
  end;
  if FViewer <> nil then FViewer.Buffer.BackgroundColor := Background;
end;

end.
