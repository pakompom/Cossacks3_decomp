unit frmSecondViewer;

interface

uses Windows, Messages, Classes, Controls, Forms, Menus, Types, OSWWin32Viewer,
  OSWObjects, XProject, XCamera;

type
  TFormSecondViewer = class;

  TXSecondSceneViewer = class(TOSWSceneViewer) // @size $254
  private
    procedure WMPaint(var Message: TMessage); message WM_PAINT; // @addr $730FB4
  public
    FForm: TFormSecondViewer; // @offset $250
  end;

  TFormSecondViewer = class(TForm) // @size $33C
  published
    PopupMenu: TPopupMenu; // @offset $2F8
    MenuItemCameras: TMenuItem; // @offset $2FC
    MenuItemCameraMain: TMenuItem; // @offset $300
    MenuItemCameraSecond: TMenuItem; // @offset $304
    N1: TMenuItem; // @offset $308
    SecondCopyfromMain1: TMenuItem; // @offset $30C
    procedure FormResize(Sender: TObject); // @addr $730960
    procedure MenuItemCameraMainClick(Sender: TObject); // @addr $730A00
    procedure MenuItemCameraSecondClick(Sender: TObject); // @addr $730A54
    procedure PopupMenuPopup(Sender: TObject); // @addr $730998
    procedure FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $730B94
    procedure FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $730BC4
    procedure FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $730E7C
    procedure FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer; MousePos: TPoint; var Handled: Boolean); // @addr $730ED8
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $730FB0
    procedure SecondCopyfromMain1Click(Sender: TObject); // @addr $730A80
  private
    FViewer: TXSecondSceneViewer; // @offset $310
    FTarget: TOSWDummyCube; // @offset $314
    FSecondCamera: TXCamera; // @offset $318
    FProject: TXProject; // @offset $31C
    FCamera: TXCamera; // @offset $320
    FDeltaY: Integer; // @offset $324
    FDeltaX: Integer; // @offset $328
    FPrevious: TPoint; // @offset $32C
    FMouseDown: TPoint; // @offset $334
    function InitViewer: Boolean; // @addr $730730
    function GetSecondCamera: TXCamera; // @addr $730B18
  public
    constructor Create(AOwner: TComponent); override; // @addr $7306AC
    destructor Destroy; override; // @addr $7306E4
  end;

function FormSecondViewer(Project: TXProject): TFormSecondViewer; // @addr $730644
function SecondViewerExists: Boolean; // @addr $730684
procedure ReleaseSecondViewer; // @addr $730690

implementation

uses Math, OSWScene, OSWGeometry, OSWVectorTypes, OSWTexture, XViewer, XGui, XRenderer;

{$R *.dfm}

var
  SecondViewer: TFormSecondViewer; // @addr $A3A6E0

function FormSecondViewer(Project: TXProject): TFormSecondViewer;
begin
  if not Assigned(SecondViewer) then
  begin
    Application.CreateForm(TFormSecondViewer, SecondViewer);
    SecondViewer.FProject := Project;
    SecondViewer.InitViewer;
  end;
  Result := SecondViewer;
end;

function SecondViewerExists: Boolean;
begin
  Result := Assigned(SecondViewer);
end;

procedure ReleaseSecondViewer;
begin
  if Assigned(SecondViewer) then
  begin
    SecondViewer.Free;
    SecondViewer := nil;
  end;
end;

constructor TFormSecondViewer.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormSecondViewer.Destroy;
begin
  if Self = SecondViewer then SecondViewer := nil;
  FViewer.Free;
  FTarget.Free;
  inherited Destroy;
end;

function TFormSecondViewer.InitViewer: Boolean;
begin
  if not Assigned(FViewer) and Assigned(FProject) then
  begin
    FCamera := FProject.Render.Tree.FCameras.FCamera;
    FViewer := TXSecondSceneViewer.Create(Self);
    FViewer.FForm := Self;
    FViewer.ParentWindow := Handle;
    FViewer.Camera := FCamera;
    FViewer.Align := alClient;
    FViewer.Visible := True;
    FViewer.RecreateWnd;
    FViewer.OnMouseDown := FormMouseDown;
    FViewer.OnMouseMove := FormMouseMove;
    FViewer.OnMouseUp := FormMouseUp;
    FViewer.Buffer.FogEnvironment.FogStart := FProject.Viewer.GetBuffer.FogEnvironment.FogStart;
    FViewer.Buffer.FogEnvironment.FogEnd := FProject.Viewer.GetBuffer.FogEnvironment.FogEnd;
    FViewer.Buffer.FogEnvironment.FogDistance := FProject.Viewer.GetBuffer.FogEnvironment.FogDistance;
    FViewer.Buffer.BackgroundColor := FProject.Viewer.GetBuffer.BackgroundColor;
    FViewer.Buffer.AmbientColor.SetColorVector(FProject.Viewer.GetBuffer.AmbientColor.Channels);
    FViewer.Buffer.FogEnable := FProject.Viewer.GetBuffer.FogEnable;
    FViewer.Buffer.ShadeModel := FProject.Viewer.GetBuffer.ShadeModel;
    FViewer.Buffer.ContextOptions := FProject.Viewer.GetBuffer.ContextOptions;
  end;
  // The editor tests the viewer twice before returning.
  if Assigned(FViewer) then ;
  Result := Assigned(FViewer);
end;

procedure TFormSecondViewer.FormResize(Sender: TObject);
begin
  if InitViewer then
  begin
    FViewer.Width := ClientWidth;
    FViewer.Height := ClientHeight;
  end;
end;

procedure TFormSecondViewer.PopupMenuPopup(Sender: TObject);
begin
  if InitViewer then
    if FCamera = FProject.Render.Tree.FCameras.FCamera then
    begin
      MenuItemCameraMain.Checked := True;
      MenuItemCameraSecond.Checked := False;
    end
    else
    begin
      MenuItemCameraMain.Checked := False;
      MenuItemCameraSecond.Checked := True;
    end;
end;

procedure TFormSecondViewer.MenuItemCameraMainClick(Sender: TObject);
begin
  if InitViewer then
    if FCamera <> FProject.Render.Tree.FCameras.FCamera then
      FCamera := FProject.Render.Tree.FCameras.FCamera;
end;

procedure TFormSecondViewer.MenuItemCameraSecondClick(Sender: TObject);
begin
  if InitViewer then
    if FCamera <> GetSecondCamera then FCamera := GetSecondCamera;
end;

procedure TFormSecondViewer.SecondCopyfromMain1Click(Sender: TObject);
var
  Info: TXCameraInfo;
begin
  if InitViewer then
  begin
    FProject.Camera.SetPropertiesToInfo(@Info);
    GetSecondCamera.SetPropertiesFromInfo(@Info);
    if FCamera <> GetSecondCamera then FCamera := GetSecondCamera;
  end;
end;

function TFormSecondViewer.GetSecondCamera: TXCamera;
begin
  if not Assigned(FSecondCamera) then
  begin
    FTarget := TOSWDummyCube(FProject.Render.Tree.AddNewChild(TOSWDummyCube));
    FSecondCamera := TXCamera(FTarget.AddNewChild(TXCamera));
    FSecondCamera.TargetObject := FTarget;
    FSecondCamera.FOwner := FProject.Render.Tree.FCameras;
  end;
  Result := FSecondCamera;
end;

procedure TFormSecondViewer.FormMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  FMouseDown := Point(X, Y);
end;

procedure TFormSecondViewer.FormMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  W, H: Integer;
  Previous, Current: TVector;
begin
  FDeltaX := FPrevious.X - X;
  FDeltaY := FPrevious.Y - Y;
  if InitViewer and (FCamera = GetSecondCamera) then
  begin
    if ssMiddle in Shift then GetSecondCamera.MoveAroundParentTarget(FDeltaY * 0.5 * 0.5, FDeltaX * 0.5 * 0.5);
    if ssRight in Shift then
    begin
      W := FProject.Terrain.FWidth div 2;
      H := FProject.Terrain.FHeight div 2;
      FViewer.Buffer.ScreenVectorIntersectWithPlaneXZ(VectorMake(X, FViewer.Height - Y, 0, 0), 0, Current);
      Current[0] := Max(Min(Current[0], W), -W);
      Current[2] := Max(Min(Current[2], H), -H);
      FViewer.Buffer.ScreenVectorIntersectWithPlaneXZ(VectorMake(FPrevious.X, FViewer.Height - FPrevious.Y, 0, 0), 0, Previous);
      Previous[0] := Max(Min(Previous[0], W), -W);
      Previous[2] := Max(Min(Previous[2], H), -H);
      GetSecondCamera.SetTargetX(GetSecondCamera.GetTargetX + (Current[0] - Previous[0]));
      GetSecondCamera.SetTargetY(GetSecondCamera.GetTargetY + (Current[2] - Previous[2]));
    end;
  end;
  FPrevious := Point(X, Y);
end;

procedure TFormSecondViewer.FormMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if (FMouseDown.X = X) and (FMouseDown.Y = Y) and (Button = mbRight) then
    PopupMenu.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TFormSecondViewer.FormMouseWheel(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
  MousePos: TPoint; var Handled: Boolean);
begin
  if InitViewer and (FCamera = GetSecondCamera) then
    if ssCtrl in Shift then
      FTarget.FPosition.SetCoordinate(1, FTarget.FPosition.FCoords[1] + OSWGeometry.Power(1.1, -WheelDelta / 120) * 0.01)
    else
      GetSecondCamera.AdjustDistanceToTarget(OSWGeometry.Power(1.1, -WheelDelta / 120));
end;

procedure TFormSecondViewer.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TXSecondSceneViewer.WMPaint(var Message: TMessage);
var
  GuiVisible: Boolean;
begin
  if Assigned(FForm) and Assigned(FForm.FProject) then
  begin
    try
      FForm.FProject.Scene.BeginLock;
      GuiVisible := FForm.FProject.GuiBaseControl.FVisible;
      FForm.FProject.GuiBaseControl.SetVisible(False);
      Buffer.FRendering := True;
      Buffer.SetCamera(FForm.FCamera);
      Buffer.FRendering := False;
      inherited;
    finally
      FForm.FProject.GuiBaseControl.SetVisible(GuiVisible);
      Buffer.FRendering := True;
      FForm.FProject.Viewer.GetBuffer.SetCamera(FForm.FProject.Camera);
      Buffer.FRendering := False;
      FForm.FProject.Scene.EndLock;
    end;
  end
  else inherited;
end;

end.
