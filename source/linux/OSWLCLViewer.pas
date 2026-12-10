unit OSWLCLViewer;

// GTK2 viewer adapted from GLScene GLLCLViewer (Mozilla Public License).

interface

uses Classes, Controls, Graphics, LCLType, LMessages, OSWContext, OSWScene;

type
  TOSWSceneViewer = class(TWinControl)
  private
    procedure LMEraseBkgnd(var Message: TLMEraseBkgnd); message LM_ERASEBKGND;
    procedure LMPaint(var Message: TLMPaint); message LM_PAINT;
    procedure LMSize(var Message: TLMSize); message LM_SIZE;
    procedure LMDestroy(var Message: TLMDestroy); message LM_DESTROY;
    procedure CMMouseEnter(var Message: TLMessage); message CM_MOUSEENTER;
    procedure CMMouseLeave(var Message: TLMessage); message CM_MOUSELEAVE;
  protected
    procedure Loaded; override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  public
    FBuffer: TOSWSceneBuffer;
    FDeviceContext: HDC;
    FOnMouseEnter: TNotifyEvent;
    FOnMouseLeave: TNotifyEvent;
    FLastClientOrigin: TPoint;
    FVSyncMode: TVSyncMode;
    FMouseInWindow: Boolean;
    FGLAvailable: Boolean;
    FModeUpdating: Boolean;
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DoBeforeRender(Sender: TObject); virtual;
    procedure DoBufferChange(Sender: TObject); virtual;
    procedure DoBufferStructuralChange(Sender: TObject); virtual;
    procedure BeginUpdate;
    procedure EndUpdate;
    procedure RecreateWnd;
    procedure SetBeforeRender(const Value: TNotifyEvent);
    function GetBeforeRender: TNotifyEvent;
    procedure SetPostRender(const Value: TNotifyEvent);
    function GetPostRender: TNotifyEvent;
    procedure SetAfterRender(const Value: TNotifyEvent);
    function GetAfterRender: TNotifyEvent;
    procedure SetCamera(Value: TOSWCamera);
    function GetCamera: TOSWCamera;
    procedure SetBuffer(Value: TOSWSceneBuffer);
    function GetIsRenderingContextAvailable: Boolean;
    function GetFieldOfView: Single;
    procedure SetFieldOfView(Value: Single);
    procedure Render;
    function FramesPerSecondText(Decimals: Integer = 1): AnsiString;
    function CreateSnapshotBitmap: TBitmap;
    function FrameCount: Integer;
    function LastFrameTime: Single;
    function FramesPerSecond: Single;
    procedure ResetPerformanceMonitor;
    procedure CalcPerformanceMonitor(Count: Integer);
    property RenderDC: HDC read FDeviceContext;
    property MouseInControl: Boolean read FMouseInWindow;
  published
    property Camera: TOSWCamera read GetCamera write SetCamera;
    property VSync: TVSyncMode read FVSyncMode write FVSyncMode default vsmNoSync;
    property BeforeRender: TNotifyEvent read GetBeforeRender write SetBeforeRender;
    property PostRender: TNotifyEvent read GetPostRender write SetPostRender;
    property AfterRender: TNotifyEvent read GetAfterRender write SetAfterRender;
    property Buffer: TOSWSceneBuffer read FBuffer write SetBuffer;
    property FieldOfView: Single read GetFieldOfView write SetFieldOfView;
    property OnMouseLeave: TNotifyEvent read FOnMouseLeave write FOnMouseLeave;
    property OnMouseEnter: TNotifyEvent read FOnMouseEnter write FOnMouseEnter;
    property Align;
    property Anchors;
    property DragCursor;
    property DragMode;
    property Enabled;
    property HelpContext;
    property Hint;
    property PopupMenu;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnStartDrag;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnMouseWheel;
    property OnMouseWheelDown;
    property OnMouseWheelUp;
    property OnKeyDown;
    property OnKeyUp;
    property OnContextPopup;
    property TabStop;
    property TabOrder;
    property OnEnter;
    property OnExit;
  end;

implementation

uses SysUtils, LCLIntf, OSWOpenGL, OSWViewer, OSWWidgetContext;

constructor TOSWSceneViewer.Create(AOwner: TComponent);
begin
  FGLAvailable := InitOpenGL;
  inherited Create(AOwner);
  ControlStyle := [csCaptureMouse, csClickEvents, csOpaque, csDoubleClicks];
  if csDesigning in ComponentState then ControlStyle := ControlStyle + [csFramed];
  Width := 100;
  Height := 100;
  FVSyncMode := vsmNoSync;
  FBuffer := TOSWSceneBuffer.Create(Self);
  FBuffer.FOnViewerBeforeRender := DoBeforeRender;
  FBuffer.FOnChange := DoBufferChange;
  FBuffer.FOnStructuralChange := DoBufferStructuralChange;
  FModeUpdating := False;
end;

destructor TOSWSceneViewer.Destroy;
begin
  FBuffer.Free;
  FBuffer := nil;
  inherited Destroy;
end;

procedure TOSWSceneViewer.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (FBuffer <> nil) and (AComponent = FBuffer.Camera) then
    SetCamera(nil);
  inherited Notification(AComponent, Operation);
end;

procedure TOSWSceneViewer.RecreateWnd;
begin
  // The GTK2 viewer keeps its widget. Callers still dispatch this no-op.
  Exit;
end;

procedure TOSWSceneViewer.SetBeforeRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnBeforeRender := Value;
end;

function TOSWSceneViewer.GetBeforeRender: TNotifyEvent;
begin
  Result := FBuffer.FOnBeforeRender;
end;

procedure TOSWSceneViewer.SetPostRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnPostRender := Value;
end;

function TOSWSceneViewer.GetPostRender: TNotifyEvent;
begin
  Result := FBuffer.FOnPostRender;
end;

procedure TOSWSceneViewer.SetAfterRender(const Value: TNotifyEvent);
begin
  FBuffer.FOnAfterRender := Value;
end;

function TOSWSceneViewer.GetAfterRender: TNotifyEvent;
begin
  Result := FBuffer.FOnAfterRender;
end;

procedure TOSWSceneViewer.SetCamera(Value: TOSWCamera);
begin
  FBuffer.SetCamera(Value);
end;

function TOSWSceneViewer.GetCamera: TOSWCamera;
begin
  Result := FBuffer.Camera;
end;

procedure TOSWSceneViewer.SetBuffer(Value: TOSWSceneBuffer);
begin
  FBuffer.Assign(Value);
end;

procedure TOSWSceneViewer.CreateWnd;
begin
  inherited CreateWnd;
  if FGLAvailable and not FModeUpdating then
  begin
    FBuffer.Resize(Width, Height);
    FDeviceContext := GetDC(Handle);
    FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
end;

procedure TOSWSceneViewer.DestroyWnd;
begin
  if FBuffer <> nil then
    FBuffer.DestroyRC;
  if FDeviceContext <> 0 then
  begin
    ReleaseDC(Handle, FDeviceContext);
    FDeviceContext := 0;
  end;
  inherited DestroyWnd;
end;

procedure TOSWSceneViewer.LMEraseBkgnd(var Message: TLMEraseBkgnd);
begin
  if FGLAvailable then
    Message.Result := 1
  else
    inherited;
end;

procedure TOSWSceneViewer.LMSize(var Message: TLMSize);
begin
  inherited;
  FBuffer.Resize(Message.Width, Message.Height);
end;

procedure TOSWSceneViewer.LMPaint(var Message: TLMPaint);
var
  Paint: TPaintStruct;
  Origin: TPoint;
begin
  Origin := ClientToScreen(Point(0, 0));
  if (Origin.X <> FLastClientOrigin.X) or (Origin.Y <> FLastClientOrigin.Y) then
  begin
    if FBuffer.RCInstantiated then
      PostMessage(Handle, LM_SIZE, 0, Width + (Height shl 16));
    FLastClientOrigin := Origin;
  end;
  BeginPaint(Handle, Paint);
  try
    if GetIsRenderingContextAvailable and (Width > 0) and (Height > 0) then
      FBuffer.Render(nil);
  finally
    EndPaint(Handle, Paint);
    Message.Result := 0;
  end;
end;

procedure TOSWSceneViewer.LMDestroy(var Message: TLMDestroy);
begin
  if FBuffer <> nil then
  begin
    FBuffer.DestroyRC;
    if FDeviceContext <> 0 then
    begin
      ReleaseDC(Handle, FDeviceContext);
      FDeviceContext := 0;
    end;
  end;
  inherited;
end;

procedure TOSWSceneViewer.CMMouseEnter(var Message: TLMessage);
begin
  inherited;
  FMouseInWindow := True;
  if Assigned(OnMouseEnter) then
    OnMouseEnter(Self);
end;

procedure TOSWSceneViewer.CMMouseLeave(var Message: TLMessage);
begin
  inherited;
  FMouseInWindow := False;
  if Assigned(OnMouseLeave) then
    OnMouseLeave(Self);
end;

procedure TOSWSceneViewer.Loaded;
begin
  inherited Loaded;
end;

procedure TOSWSceneViewer.DoBeforeRender(Sender: TObject);
begin
  SetupVSync(FVSyncMode);
end;

procedure TOSWSceneViewer.DoBufferChange(Sender: TObject);
begin
  if not FBuffer.FRendering then Invalidate;
end;

procedure TOSWSceneViewer.DoBufferStructuralChange(Sender: TObject);
begin
  DestroyWnd;
  CreateWnd;
end;

procedure TOSWSceneViewer.Render;
begin
  FBuffer.Render(nil);
end;

function TOSWSceneViewer.FrameCount: Integer;
begin
  Result := FBuffer.FFrameCount;
end;

function TOSWSceneViewer.LastFrameTime: Single;
begin
  Result := FBuffer.FLastFrameSeconds;
end;

function TOSWSceneViewer.FramesPerSecond: Single;
begin
  Result := FBuffer.FFramesPerSecond;
end;

function TOSWSceneViewer.FramesPerSecondText(Decimals: Integer): AnsiString;
begin
  Result := Format('%.*f FPS', [Decimals, FBuffer.FFramesPerSecond]);
end;

procedure TOSWSceneViewer.ResetPerformanceMonitor;
begin
  FBuffer.ResetPerformanceMonitor;
end;

procedure TOSWSceneViewer.CalcPerformanceMonitor(Count: Integer);
begin
  FBuffer.CalcPerformanceMonitor(Count);
end;

function TOSWSceneViewer.CreateSnapshotBitmap: TBitmap;
begin
  // The Linux viewer has no window-device bitmap snapshot.
  Result := nil;
end;

function TOSWSceneViewer.GetFieldOfView: Single;
begin
  if GetCamera = nil then
    Result := 0
  else
  begin
    if Width < Height then
      Result := GetCamera.GetFieldOfView(Width)
    else
      Result := GetCamera.GetFieldOfView(Height);
  end;
end;

function TOSWSceneViewer.GetIsRenderingContextAvailable: Boolean;
begin
  Result := FBuffer.RCInstantiated and FBuffer.RenderingContext.IsValid;
end;

procedure TOSWSceneViewer.SetFieldOfView(Value: Single);
begin
  if GetCamera <> nil then
  begin
    if Width < Height then
      GetCamera.SetFieldOfView(Value, Width)
    else
      GetCamera.SetFieldOfView(Value, Height);
  end;
end;

procedure TOSWSceneViewer.BeginUpdate;
begin
  FModeUpdating := True;
end;

procedure TOSWSceneViewer.EndUpdate;
begin
  FModeUpdating := False;
  if FGLAvailable then
  begin
    FBuffer.Resize(Width, Height);
    FDeviceContext := GetDC(Handle);
    FBuffer.CreateRC(FDeviceContext, False, 1);
  end;
end;

initialization
end.
