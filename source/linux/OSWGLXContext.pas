unit OSWGLXContext;

{$CODEPAGE UTF8}

// Adapted from GLScene GLGLXContext, January 2011 (Mozilla Public License).
// The OSW build configures its legacy GL state globally after making a context current.

interface

uses Classes, SysUtils, LCLType, X, Xlib, XUtil, OSWContext, OSWOpenGLTokens;

type
  TOSWGLXContext = class(TOSWContext)
  private
    FDisplay: PDisplay;
    FCurScreen: Integer;
    FDC: GLXDrawable;
    FRC: GLXContext;
    FShareContext: TOSWGLXContext;
    FHPBUFFER: GLXPBuffer;
    FCurXWindow: HWND;
    FiAttribs: packed array of Integer;
    FFBConfigs: PGLXFBConfig;
    FNewTypeContext: boolean;
    procedure ChooseGLXFormat;
    function CreateTempWnd: TWindow;
    procedure DestroyTmpWnd(AWin: TWindow);
    procedure CreateOldContext;
    procedure CreateNewContext;
    procedure Validate;
    function _glXMakeCurrent(dpy: PDisplay; draw: GLXDrawable; ctx: GLXContext): Boolean;
  protected
    procedure ClearIAttribs;
    procedure FreeIAttribs;
    procedure AddIAttrib(attrib, value: Integer);
    procedure ChangeIAttrib(attrib, newValue: Integer);
    procedure DropIAttrib(attrib: Integer);

    procedure DestructionEarlyWarning(sender: TObject);

    procedure DoGetHandles(outputDevice: HWND; out XWin: HWND); virtual; abstract;
    procedure GetHandles(outputDevice: HWND);
  public
    procedure DoCreateContext(outputDevice: TOSWDeviceContext); override;
    procedure DoCreateMemoryContext(outputDevice: TOSWDeviceContext; width, height:
      Integer; BufferCount: integer = 1); override;
    function DoShareLists(aContext: TOSWContext): Boolean; override;
    procedure DoDestroyContext; override;
    procedure DoActivate; override;
    procedure DoDeactivate; override;

    property DC: GLXDrawable read FDC;
    property RenderingContext: GLXContext read FRC;
    property CurXWindow: HWND read FCurXWindow;
  public
    constructor Create; override;
    destructor Destroy; override;

    function IsValid: Boolean; override;
    procedure SwapBuffers; override;

    function RenderOutputDevice: TOSWDeviceContext; override;
  end;

implementation

uses OSWOpenGL, OSWCrossPlatform;

const
  GL_MULTISAMPLE_FILTER_HINT_NV = $8534;
  GL_DONT_CARE = $1100;
  GL_FASTEST = $1101;
  GL_NICEST = $1102;

resourcestring
  cIncompatibleContexts = 'Incompatible contexts';
  cContextDeactivationFailed = 'Context deactivation failed';
  cContextActivationFailed = 'Context activation failed: %X, %s';
  cForwardContextFailed = 'Can not create OpenGL 3.x Forward Context';

procedure TOSWGLXContext.ClearIAttribs;
begin
  SetLength(FiAttribs, 1);
  FiAttribs[0] := 0;
end;

procedure TOSWGLXContext.FreeIAttribs;
begin
  SetLength(FiAttribs, 0);
end;

procedure TOSWGLXContext.AddIAttrib(attrib, value: Integer);
var
  n: Integer;
begin
  n := Length(FiAttribs);
  SetLength(FiAttribs, n + 2);
  FiAttribs[n - 1] := attrib;
  FiAttribs[n] := value;
  FiAttribs[n + 1] := 0;
end;

procedure TOSWGLXContext.ChangeIAttrib(attrib, newValue: Integer);
var
  i: Integer;
begin
  i := 0;
  while i < Length(FiAttribs) do
  begin
    if FiAttribs[i] = attrib then
    begin
      FiAttribs[i + 1] := newValue;
      Exit;
    end;
    Inc(i, 2);
  end;
  AddIAttrib(attrib, newValue);
end;

procedure TOSWGLXContext.DropIAttrib(attrib: Integer);
var
  i: Integer;
begin
  i := 0;
  while i < Length(FiAttribs) do
  begin
    if FiAttribs[i] = attrib then
    begin
      Inc(i, 2);
      while i < Length(FiAttribs) do
      begin
        FiAttribs[i - 2] := FiAttribs[i];
        Inc(i);
      end;
      SetLength(FiAttribs, Length(FiAttribs) - 2);
      Exit;
    end;
    Inc(i, 2);
  end;
end;

function TOSWGLXContext.CreateTempWnd: TWindow;
const
  Attribute: array[0..8] of Integer = (
    GLX_RGBA, GL_TRUE,
    GLX_RED_SIZE, 1,
    GLX_GREEN_SIZE, 1,
    GLX_BLUE_SIZE, 1,
    0);
var
  vi: PXvisualInfo;
begin
  Result := XCreateSimpleWindow(FDisplay, XRootWindow(FDisplay, FCurScreen),
    0, 0, 1, 1, 0,
    XBlackPixel(FDisplay, FCurScreen),
    XWhitePixel(FDisplay, FCurScreen));
  XFlush(FDisplay);
  vi := glXChooseVisual(FDisplay, FCurScreen, Attribute);
  if vi <> nil then
    FRC := glXCreateContext(FDisplay, vi, nil, true);
  if FRC <> nil then
    glXMakeCurrent(FDisplay, Result, FRC);
  if vi <> nil then
    Xfree(vi);
end;

procedure TOSWGLXContext.DestroyTmpWnd(AWin: TWindow);
begin
  if FDisplay = nil then
    Exit;

  if FRC <> nil then
  begin
    glXMakeCurrent(FDisplay, 0, nil);
    glXDestroyContext(FDisplay, FRC);
    FRC := nil;
  end;

  if @AWin <> nil then
  begin
    XDestroyWindow(FDisplay, AWin);
    XFlush(FDisplay);
  end;
end;

procedure TOSWGLXContext.CreateOldContext;
var
  vi: PXvisualInfo;
  shareRC: GLXContext;

begin
  ClearIAttribs;
  if FNewTypeContext then
  begin
    AddIAttrib(GLX_X_RENDERABLE, GL_True);
    AddIAttrib(GLX_RENDER_TYPE, GLX_RGBA_BIT);
    AddIAttrib(GLX_DRAWABLE_TYPE, GLX_WINDOW_BIT);
  end;
  ChooseGLXFormat;

  if Assigned(FShareContext) then
    shareRC := FShareContext.FRC
  else
    shareRC := nil;

  try
    if FNewTypeContext then
    begin
      FRC := glXCreateNewContext(FDisplay, FFBConfigs[0], GLX_RGBA_TYPE, shareRC, true);
      if Assigned(shareRC) then
      begin
        if Assigned(FRC) then
        begin
          FSharedContexts.Add(FShareContext);
          PropagateSharedContext;
        end
        else
        begin
          FRC := glXCreateNewContext(FDisplay, FFBConfigs[0], GLX_RGBA_TYPE, nil, true);
        end;
      end;
    end
    else
    begin
      vi := glXChooseVisual(FDisplay, FCurScreen, @FiAttribs[0]);
      if vi = nil then
        raise EOSWContext.Create('Failed to accept attributes');
      FRC := glXCreateContext(FDisplay, vi, shareRC, true);
      if Assigned(shareRC) then
      begin
        if Assigned(FRC) then
        begin
          if Assigned(FShareContext) then
          begin
            FSharedContexts.Add(FShareContext);
            PropagateSharedContext;
          end;
        end
        else
        begin
          FRC := glXCreateContext(FDisplay, vi, nil, true);
        end;
      end;
      XFree(vi);
    end;

    if not GLX_ARB_create_context then
    begin
      // OSW has no separate forward-context state to reset here.
    end;
    Activate;
    ReadGLXExtensions;
    ReadGLXImplementationProperties;
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
      else
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  finally
    if GetActive then
      Deactivate;
    XFree(FFBConfigs);
  end;
end;

procedure TOSWGLXContext.CreateNewContext;
var
  shareRC: GLXContext;
  fnelements: GLInt;
  vFBConfigs: PGLXFBConfig;
begin
  XSync(FDisplay, False);
  vFBConfigs := glXChooseFBConfig(FDisplay, FCurScreen, @FiAttribs[0], @fnelements);
  if vFBConfigs = nil then
    raise EOSWContext.Create('Failed to accept attributes');

  if FShareContext <> nil then
    shareRC := FShareContext.FRC
  else
    shareRC := nil;

  try
    ClearIAttribs;
    FRC := nil;
    if Assigned(shareRC) then
    begin
      FRC := glXCreateContextAttribsARB(FDisplay, vFBConfigs[0], shareRC, True, @FiAttribs[0]);
      if Assigned(FRC) then
      begin
        if Assigned(FShareContext) then
        begin
          FSharedContexts.Add(FShareContext);
          PropagateSharedContext;
        end;
      end;
    end;

    if not Assigned(FRC) then
    begin
      FRC := glXCreateContextAttribsARB(FDisplay, vFBConfigs[0], nil, True, @FiAttribs[0]);
      if not Assigned(FRC) then
      begin
        Abort;
      end;
    end;

    Activate;
    ReadGLXExtensions;
    ReadGLXImplementationProperties;
    if GL_NV_multisample_filter_hint and GL_ARB_multisample then
      if FAntiAliasing in [aa2xHQ, aa4xHQ] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
      else if FAntiAliasing in [aa2x, aa4x] then
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
      else
        glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
  finally
    if GetActive then
      Deactivate;
    if Assigned(vFBConfigs) then
      XFree(vFBConfigs);
  end;
  XSync(FDisplay, False);
end;

procedure TOSWGLXContext.Validate;
begin
  if FRC = nil then
    raise EOSWContext.Create('Failed to create rendering context');
  if PtrUInt(FRC) = GLX_BAD_CONTEXT then
    raise EOSWContext.Create('Bad context');
end;

function TOSWGLXContext._glXMakeCurrent(dpy: PDisplay; draw: GLXDrawable;
  ctx: GLXContext): boolean;
begin
  if FNewTypeContext then
    Result := glXMakeContextCurrent(dpy, draw, draw, ctx)
  else
    Result := glXMakeCurrent(dpy, draw, ctx);
end;

procedure TOSWGLXContext.ChooseGLXFormat;
var
  vFBConfigs: PGLXFBConfig;
  fnelements: Integer;

  function GetFixedAttribute(Attrib: TGLInt; Param: integer): Integer;
  var
    I, Res, OverRes: integer;
  begin

    Result := -1;
    OverRes := -1;
    for i := 0 to fnelements - 1 do
    begin
      glXGetFBConfigAttrib(FDisplay, vFBConfigs[i], Attrib, @Res);
      if (Res > 0) and (Res <= Param) then
        Result := res;
      if (Res > param) and (OverRes < Res) then
        OverRes := res;
    end;
    if (Result = -1) and (I = fnelements - 1) then
      Result := OverRes;
  end;

  function ChooseFBConfig: Boolean;
  begin
    if Assigned(vFBConfigs) then
      XFree(vFBConfigs);
    vFBConfigs := glXChooseFBConfig(FDisplay, FCurScreen, @FiAttribs[0],
      @fnelements);
    Result := Assigned(vFBConfigs);
  end;

const
  cAAToSamples: array[TOSWAntiAliasing] of Integer = (0, 0, 2, 2, 4, 4);

begin
  vFBConfigs := nil;
  if not ChooseFBConfig then
    raise EOSWContext.Create('Failed to accept attributes');

  try
    SetColorBits(GetFixedAttribute(GLX_BUFFER_SIZE, FColorBits));
    AddIAttrib(GLX_BUFFER_SIZE, FColorBits);

    if FAlphaBits > 0 then
    begin
      SetAlphaBits(GetFixedAttribute(GLX_ALPHA_SIZE, FAlphaBits));
      AddIAttrib(GLX_ALPHA_SIZE, FAlphaBits);
    end
    else
      AddIAttrib(GLX_ALPHA_SIZE, 0);

    SetDepthBits(GetFixedAttribute(GLX_DEPTH_SIZE, FDepthBits));
    AddIAttrib(GLX_DEPTH_SIZE, FDepthBits);

    if FAuxBuffers > 0 then
    begin
      SetAuxBuffers(GetFixedAttribute(GLX_AUX_BUFFERS, FAuxBuffers));
      AddIAttrib(GLX_AUX_BUFFERS, FAuxBuffers);
    end;

    if rcoDoubleBuffered in FOptions then
    begin
      AddIAttrib(GLX_DOUBLEBUFFER, GL_TRUE);
    end;

    if rcoStereo in FOptions then
    begin
      AddIAttrib(GLX_STEREO, GL_TRUE);
    end;

    if FStencilBits > 0 then
    begin
      SetStencilBits(GetFixedAttribute(GLX_STENCIL_SIZE, FStencilBits));
      AddIAttrib(GLX_STENCIL_SIZE, FStencilBits);
    end;

    if FAccumBits > 0 then
      SetAccumBits(GetFixedAttribute(GLX_ACCUM_RED_SIZE, FAccumBits div 4) +
        GetFixedAttribute(GLX_ACCUM_GREEN_SIZE, FAccumBits div 4) +
        GetFixedAttribute(GLX_ACCUM_BLUE_SIZE, FAccumBits div 4) +
        GetFixedAttribute(GLX_ACCUM_ALPHA_SIZE, FAccumBits div 4));

    if FAccumBits > 0 then
    begin
      AddIAttrib(GLX_ACCUM_RED_SIZE, GetFixedAttribute(GLX_ACCUM_RED_SIZE,
        FAccumBits div 4));
      AddIAttrib(GLX_ACCUM_GREEN_SIZE, GetFixedAttribute(GLX_ACCUM_GREEN_SIZE,
        FAccumBits div 4));
      AddIAttrib(GLX_ACCUM_BLUE_SIZE, GetFixedAttribute(GLX_ACCUM_BLUE_SIZE,
        FAccumBits div 4));
      AddIAttrib(GLX_ACCUM_ALPHA_SIZE, GetFixedAttribute(GLX_ACCUM_ALPHA_SIZE,
        FAccumBits div 4));
    end;

    if GLX_ARB_multisample then
      if FAntiAliasing <> aaDefault then
      begin
        if FAntiAliasing <> aaNone then
        begin
          AddIAttrib(GLX_SAMPLE_BUFFERS_ARB, GL_TRUE);
          AddIAttrib(GLX_SAMPLES_ARB, GetFixedAttribute(GLX_SAMPLES_ARB,
            cAAToSamples[FAntiAliasing]));
        end
        else
          AddIAttrib(GLX_SAMPLE_BUFFERS_ARB, GL_FALSE);
      end;
  finally
    if Assigned(vFBConfigs) then
      XFree(vFBConfigs);
  end;

  FFBConfigs := glXChooseFBConfig(FDisplay, FCurScreen, @FiAttribs[0], @fnelements);
  if FFBConfigs = nil then
    raise EOSWContext.Create('Failed to accept attributes');
end;

procedure TOSWGLXContext.DestructionEarlyWarning(sender: TObject);
begin
  DestroyContext;
end;

procedure TOSWGLXContext.GetHandles(outputDevice: HWND);
begin
  DoGetHandles(outputDevice, FCurXWindow);
end;

procedure TOSWGLXContext.DoCreateContext(outputDevice: TOSWDeviceContext);
var
  tempWnd: TWindow;
begin
  if not InitOpenGL then
    RaiseLastOSError;

  FDisplay := XOpenDisplay(nil);

  if FDisplay = nil then
    raise EOSWContext.Create('Failed connect to XServer');

  FCurScreen := XDefaultScreen(FDisplay);

  tempWnd := CreateTempWnd;
  ReadExtensions;
  ReadImplementationProperties;
  FNewTypeContext := GLX_VERSION_1_2 or GLX_VERSION_1_3 or GLX_VERSION_1_4;

  DestroyTmpWnd(tempWnd);

  GetHandles(outputDevice);
  FDC := CurXWindow;

  FAcceleration := chaHardware;

  if GLX_ARB_create_context then
    CreateNewContext
  else
    CreateOldContext;
  Validate;
end;

procedure TOSWGLXContext.DoCreateMemoryContext(outputDevice: TOSWDeviceContext; width,
  height: Integer; BufferCount: integer);
var
  TempW, TempH: Integer;
  tempWnd: TWindow;
  shareRC: GLXContext;
begin
  if not InitOpenGL then
    RaiseLastOSError;

  FDisplay := XOpenDisplay(nil);

  if FDisplay = nil then
  begin
    raise EOSWContext.Create('Failed connect to XServer');
    Exit;
  end;

  FCurScreen := XDefaultScreen(FDisplay);

  tempWnd := CreateTempWnd;
  ReadExtensions;
  ReadImplementationProperties;
  FNewTypeContext := GLX_VERSION_1_3 or GLX_VERSION_1_4;
  DestroyTmpWnd(tempWnd);

  if FShareContext <> nil then
    shareRC := FShareContext.FRC
  else
    shareRC := nil;

  if FNewTypeContext then
  begin
    ClearIAttribs;
    AddIAttrib(GLX_X_RENDERABLE, GL_True);
    AddIAttrib(GLX_RENDER_TYPE, GLX_RGBA_BIT);
    AddIAttrib(GLX_DRAWABLE_TYPE, GLX_PBUFFER_BIT);
    ChooseGLXFormat;
    try
      glXGetFBConfigAttrib(FDisplay, FFBConfigs[0], GLX_MAX_PBUFFER_HEIGHT, @TempW);
      glXGetFBConfigAttrib(FDisplay, FFBConfigs[0], GLX_MAX_PBUFFER_WIDTH, @TempH);
      if Width <= TempW then
        TempW := Width;
      if Height <= TempH then
        TempH := Height;
      ClearIAttribs;
      AddIAttrib(GLX_PBUFFER_WIDTH, TempW);
      AddIAttrib(GLX_PBUFFER_HEIGHT, TempH);
      AddIAttrib(GLX_LARGEST_BUFFER, 0);
      FHPBUFFER := glXCreatePbuffer(FDisplay, FFBConfigs[0], @FiAttribs[0]);
      if FHPBUFFER = 0 then
        raise Exception.Create('Unabled to create pbuffer.');
      FDC := FHPBUFFER;

      FAcceleration := chaHardware;

      FRC := glXCreateNewContext(FDisplay, FFBConfigs[0], GLX_RGBA_TYPE, shareRC, true);
      if Assigned(shareRC) then
      begin
        if Assigned(FRC) then
        begin
          FSharedContexts.Add(FShareContext);
          PropagateSharedContext;
        end
        else
        begin
          FRC := glXCreateNewContext(FDisplay, FFBConfigs[0], GLX_RGBA_TYPE, nil, true);
        end;
      end;
      Validate;

      if not GLX_ARB_create_context then
      begin
        // OSW has no separate forward-context state to reset here.
      end;
      Activate;
      ReadGLXExtensions;
      ReadGLXImplementationProperties;
      if GL_NV_multisample_filter_hint and GL_ARB_multisample then
        if FAntiAliasing in [aa2xHQ, aa4xHQ] then
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_NICEST)
        else if FAntiAliasing in [aa2x, aa4x] then
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_FASTEST)
        else
          glHint(GL_MULTISAMPLE_FILTER_HINT_NV, GL_DONT_CARE);
      if BufferCount > 1 then
        glDrawBuffersARB(BufferCount, @MRT_BUFFERS);
    finally
      if GetActive then
        Deactivate;
      XFree(FFBConfigs);
    end;
  end
  else
    raise EOSWContext.Create('For PBuffer Context required GLX above 1.2');
end;

function TOSWGLXContext.DoShareLists(aContext: TOSWContext): Boolean;
var
  otherRC: GLXContext;
begin
  Result := False;
  if aContext is TOSWGLXContext then
  begin
    otherRC := TOSWGLXContext(aContext).RenderingContext;
    if RenderingContext <> nil then
    begin
      if (RenderingContext <> otherRC) then
      begin
        DestroyContext;
        FShareContext := TOSWGLXContext(aContext);
        Result := True;
      end;
    end
    else
    begin
      FShareContext := TOSWGLXContext(aContext);
      Result := False;
    end;
  end
  else
    raise Exception.Create(cIncompatibleContexts);
end;

procedure TOSWGLXContext.DoDestroyContext;
begin
  if not Assigned(FDisplay) then
    raise EOSWContext.Create('Lost connection XServer');
  if (glXGetCurrentContext() = FRC) and
    (not _glXMakeCurrent(FDisplay, 0, nil)) then
    raise EOSWContext.Create(cContextDeactivationFailed);
  glXDestroyContext(FDisplay, FRC);
  if FHPBUFFER <> 0 then
  begin
    glXDestroyPbuffer(FDisplay, FHPBUFFER);
    FHPBUFFER := 0;
  end;
  FRC := nil;
  FDC := 0;
  FShareContext := nil;
  XCloseDisplay(FDisplay);
  FCurScreen := 0;
end;

procedure TOSWGLXContext.DoActivate;
begin
  if not _glXMakeCurrent(FDisplay, FDC, FRC) then
    raise EOSWContext.Create(cContextActivationFailed);
  XSync(FDisplay, False);
end;

procedure TOSWGLXContext.DoDeactivate;
begin
  if not _glXMakeCurrent(FDisplay, 0, nil) then
    raise EOSWContext.Create(cContextDeactivationFailed);
end;

constructor TOSWGLXContext.Create;
begin
  inherited Create;
  ClearIAttribs;
end;

destructor TOSWGLXContext.Destroy;
begin
  inherited Destroy;
end;

function TOSWGLXContext.IsValid: Boolean;
begin
  Result := (FRC <> nil);
end;

procedure TOSWGLXContext.SwapBuffers;
begin
  if (FDC <> 0) and (rcoDoubleBuffered in FOptions) then
    glXSwapBuffers(FDisplay, FDC);
end;

function TOSWGLXContext.RenderOutputDevice: TOSWDeviceContext;
begin
  Result := 0;
end;

end.
