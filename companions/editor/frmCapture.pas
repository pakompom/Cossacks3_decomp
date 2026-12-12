unit frmCapture;

interface

uses Classes, Forms, Controls, Graphics, StdCtrls, Buttons, Spin, Gauges,
  Dialogs, ComCtrls, JPEG, OSWGraphics, OSWSerializer, OSWPersistentClasses,
  XProject;

type
  TCaptureMode = (cmNone, cmCapturing, cmPaused);

  TFormCapture = class(TForm) // @size $3C4
  published
    SpeedButtonCaptureStart: TSpeedButton; // @offset $2F8
    GroupBoxCaptureFormat: TGroupBox; // @offset $2FC
    SpinEditCaptureFrameRate: TSpinEdit; // @offset $300
    LabelCaptureFrameRate: TLabel; // @offset $304
    CheckBoxCaptureGUI: TCheckBox; // @offset $308
    CheckBoxUseBatchFile: TCheckBox; // @offset $30C
    SpinEditCaptureJpegQuality: TSpinEdit; // @offset $310
    RadioButtonCaptureAsJpeg: TRadioButton; // @offset $314
    RadioButtonCaptureAsBitmap: TRadioButton; // @offset $318
    LabelCaptureDestRoot: TLabel; // @offset $31C
    StaticTextCaptureDestRoot: TStaticText; // @offset $320
    SpeedButtonCaptureSelectDestRoot: TSpeedButton; // @offset $324
    SpeedButtonCapturePause: TSpeedButton; // @offset $328
    CapturingGauge: TGauge; // @offset $32C
    OpenDialog: TOpenDialog; // @offset $330
    StatusBar: TStatusBar; // @offset $334
    LabelCaptureScale: TLabel; // @offset $338
    SpinEditCaptureScale: TSpinEdit; // @offset $33C
    CheckBoxCapturingAutoPause: TCheckBox; // @offset $340
    SpinEditCaptureFreeDiskSpace: TSpinEdit; // @offset $344
    ButtonSnapshot: TButton; // @offset $348
    CheckBoxLinearDepth: TCheckBox; // @offset $34C
    CheckBoxDiffuse: TCheckBox; // @offset $350
    CheckBoxCameraInfo: TCheckBox; // @offset $354
    CheckBoxObjectsInfo: TCheckBox; // @offset $358
    ButtonObjectsInfoGetSelected: TButton; // @offset $35C
    LabelObjectsInfoCount: TLabel; // @offset $360
    CheckBoxObjectsMask: TCheckBox; // @offset $364
    ButtonObjectsMaskGetSelected: TButton; // @offset $368
    LabelObjectsMaskCount: TLabel; // @offset $36C
    CheckBoxLight: TCheckBox; // @offset $370
    CheckBoxLightNoShadow: TCheckBox; // @offset $374
    procedure RadioButtonCaptureAsJpegClick(Sender: TObject); // @addr $61046C
    procedure RadioButtonCaptureAsBitmapClick(Sender: TObject); // @addr $61047C
    procedure SpeedButtonCaptureStartClick(Sender: TObject); // @addr $61048C
    procedure SpeedButtonCapturePauseClick(Sender: TObject); // @addr $61053C
    procedure SpeedButtonCaptureSelectDestRootClick(Sender: TObject); // @addr $6104A4
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $612E14
    procedure ButtonSnapshotClick(Sender: TObject); // @addr $612F6C
    procedure ButtonObjectsInfoGetSelectedClick(Sender: TObject); // @addr $612F84
    procedure ButtonObjectsMaskGetSelectedClick(Sender: TObject); // @addr $61305C
  private
    FPixels: TOSWBitmap32; // @offset $378
    FBitmap: TBitmap; // @offset $37C
    FScaled: TBitmap; // @offset $380
    FJpeg: TJPEGImage; // @offset $384
    FFrame: Integer; // @offset $388
    FRoot: AnsiString; // @offset $38C
    FDirectory: AnsiString; // @offset $390
    FDrive: Byte; // @offset $394
    FMode: TCaptureMode; // @offset $395
    FProject: TXProject; // @offset $398
    FLastFrame: Int64; // @offset $3A0
    FSnapshot: Boolean; // @offset $3A8
    FInfo: TOSWParserEx; // @offset $3AC
    FCamera: TOSWParserStruct; // @offset $3B0
    FObjects: TOSWParserStruct; // @offset $3B4
    FInfoList: TPersistentObjectList; // @offset $3B8
    FMaskList: TPersistentObjectList; // @offset $3BC
    FHidden: TPersistentObjectList; // @offset $3C0
    procedure PauseCapture(Value: Boolean); // @addr $61054C
    procedure RenderScene; // @addr $611168
    procedure SaveFrame(const Prefix, TimeName, FrameName: AnsiString); // @addr $611234
    procedure PostRender(Sender: TObject); // @addr $6114B0
    procedure UpdateStatus; // @addr $612E28
  public
    constructor Create(AOwner: TComponent; AProject: TXProject); reintroduce; virtual; // @addr $6102CC @slot $F4
    destructor Destroy; override; // @addr $6103CC
    procedure StartCapture; // @addr $6105D8
    procedure StopCapture; // @addr $610E30
    property Mode: TCaptureMode read FMode;
  end;

implementation

uses SysUtils, FileCtrl, OSWApplicationFileIO, OSWGeometry, OSWScene,
  OSWCadencer, OSWTexture, OSWOpenGL, XGameObject, XTypes, XHeightField;

{$R *.dfm}

constructor TFormCapture.Create(AOwner: TComponent; AProject: TXProject);
begin
  inherited Create(AOwner);
  FPixels := TOSWBitmap32.Create;
  FBitmap := TBitmap.Create;
  FScaled := TBitmap.Create;
  FJpeg := TJPEGImage.Create;
  FFrame := 0;
  FProject := AProject;
  FProject.Viewer.Buffer.PostRender := PostRender;
  FInfo := TOSWParserEx.Create;
  FInfoList := TPersistentObjectList.Create;
  FMaskList := TPersistentObjectList.Create;
  FHidden := TPersistentObjectList.Create;
  UpdateStatus;
end;

destructor TFormCapture.Destroy;
begin
  FPixels.Free;
  FBitmap.Free;
  FScaled.Free;
  FJpeg.Free;
  FInfo.Free;
  FInfoList.Free;
  FMaskList.Free;
  FHidden.Free;
  if Assigned(FProject) then FProject.Viewer.Buffer.PostRender := nil;
  inherited;
end;

procedure TFormCapture.RadioButtonCaptureAsJpegClick(Sender: TObject);
begin
  SpinEditCaptureJpegQuality.Enabled := True;
end;

procedure TFormCapture.RadioButtonCaptureAsBitmapClick(Sender: TObject);
begin
  SpinEditCaptureJpegQuality.Enabled := False;
end;

procedure TFormCapture.SpeedButtonCaptureStartClick(Sender: TObject);
begin
  if FMode = cmNone then StartCapture else StopCapture;
end;

procedure TFormCapture.SpeedButtonCaptureSelectDestRootClick(Sender: TObject);
begin
  if FMode = cmNone then
  begin
    SelectDirectory('Select root for capturing', FRoot, FRoot);
    StaticTextCaptureDestRoot.Caption := FRoot;
  end;
end;

procedure TFormCapture.SpeedButtonCapturePauseClick(Sender: TObject);
begin
  PauseCapture(FMode = cmCapturing);
end;

procedure TFormCapture.PauseCapture(Value: Boolean);
begin
  if FMode = cmNone then Exit;
  if (FMode = cmCapturing) and Value then
  begin
    FMode := cmPaused;
    SpeedButtonCapturePause.Down := True;
    FProject.RenderTree.RenderGUI := True;
  end
  else if (FMode = cmPaused) and not Value then
  begin
    FMode := cmCapturing;
    SpeedButtonCapturePause.Down := False;
    FProject.RenderTree.RenderGUI := CheckBoxCaptureGUI.Checked;
  end;
  UpdateStatus;
end;

procedure TFormCapture.StartCapture;
var
  Drive: AnsiString;
  I: Integer;
  Obj: TXGameObject;
  Node: TOSWParserStruct;
begin
  if FMode <> cmNone then Exit;
  ButtonSnapshot.Enabled := False;
  CheckBoxLinearDepth.Enabled := False;
  CheckBoxDiffuse.Enabled := False;
  CheckBoxLight.Enabled := False;
  CheckBoxLightNoShadow.Enabled := False;
  CheckBoxCameraInfo.Enabled := False;
  CheckBoxObjectsInfo.Enabled := False;
  ButtonObjectsInfoGetSelected.Enabled := False;
  CheckBoxObjectsMask.Enabled := False;
  ButtonObjectsMaskGetSelected.Enabled := False;
  GroupBoxCaptureFormat.Enabled := False;
  RadioButtonCaptureAsBitmap.Enabled := False;
  RadioButtonCaptureAsJpeg.Enabled := False;
  SpinEditCaptureJpegQuality.Enabled := False;
  SpinEditCaptureFrameRate.Enabled := False;
  LabelCaptureFrameRate.Enabled := SpinEditCaptureFrameRate.Enabled;
  SpinEditCaptureScale.Enabled := False;
  LabelCaptureScale.Enabled := SpinEditCaptureScale.Enabled;
  CheckBoxCaptureGUI.Enabled := False;
  CheckBoxUseBatchFile.Enabled := False;
  StaticTextCaptureDestRoot.Enabled := False;
  SpeedButtonCaptureStart.Enabled := True;
  SpeedButtonCaptureStart.Down := True;
  SpeedButtonCapturePause.Enabled := True;
  SpeedButtonCapturePause.Down := False;
  SpeedButtonCaptureSelectDestRoot.Enabled := False;

  FMode := cmCapturing;
  FFrame := 0;
  if FRoot = '' then
    FDirectory := ExtractFilePath(Application.ExeName) + '\' + 'capturings' + '\'
  else
    FDirectory := FRoot;
  if FSnapshot then
    FDirectory := ExpandFileName(FDirectory + '\')
  else
    FDirectory := ExpandFileName(FDirectory + '\' + FormatDateTime('yy.mm.dd.hh.nn.ss', Now) + '\');
  Drive := LowerCase(ExtractFileDrive(FDirectory));
  if Length(Drive) = 2 then FDrive := Ord(Drive[1]) - Ord('a') + 1
  else FDrive := 0;
  CreateDirectories(FDirectory);
  StaticTextCaptureDestRoot.Caption := FDirectory;
  StatusBar.Panels[2].Text := ExtractFileName(ExcludeTrailingPathDelimiter(FDirectory));

  FProject.Cadencer.Mode := cmASAP;
  FProject.Cadencer.FFixedFrameRate := SpinEditCaptureFrameRate.Value;
  FLastFrame := FProject.Cadencer.FFrameCount - 1;
  FJpeg.CompressionQuality := SpinEditCaptureJpegQuality.Value;
  FInfo.Clear;
  FCamera := nil;
  FObjects := nil;
  try
    FInfo.AddSection(nil, '', '', '');
    FInfo.GetSection(0).WriteAsString('FrameRate', SpinEditCaptureFrameRate.Text);
    if RadioButtonCaptureAsBitmap.Checked then
      FInfo.GetSection(0).WriteAsString('CapturingMode', 'Bitmap')
    else
    begin
      FInfo.GetSection(0).WriteAsString('CapturingMode', 'Jpeg');
      FInfo.GetSection(0).WriteAsString('CapturingMode.Quality', SpinEditCaptureJpegQuality.Text);
    end;
    FInfo.GetSection(0).WriteAsString('Scale', SpinEditCaptureScale.Text);
    if CheckBoxCameraInfo.Checked then FCamera := FInfo.GetSection(0).AddChild('Camera');
    if CheckBoxObjectsInfo.Checked then
    begin
      FObjects := FInfo.GetSection(0).AddChild('Objects');
      for I := 0 to FInfoList.Count - 1 do
      begin
        Obj := TXGameObject(FInfoList.List^[I]);
        Node := FObjects.AddChild('*');
        Node.WriteAsInteger('Index', I);
        Node.WriteAsInteger('UniqId', Obj.FUniqueID);
        Node.WriteAsString('CustomName', Obj.GetCustomName);
        Node.WriteAsString('BaseName', Obj.GetBaseName);
        Node.WriteAsString('PlayerName', Obj.GetPlayerName);
        Node.AddChild('Frames');
      end;
    end;
  finally
  end;
  FProject.RenderTree.RenderGUI := CheckBoxCaptureGUI.Checked;
  UpdateStatus;
end;

procedure TFormCapture.StopCapture;
begin
  if FMode = cmNone then Exit;
  ButtonSnapshot.Enabled := True;
  CheckBoxLinearDepth.Enabled := True;
  CheckBoxDiffuse.Enabled := True;
  CheckBoxLight.Enabled := True;
  CheckBoxLightNoShadow.Enabled := True;
  CheckBoxCameraInfo.Enabled := True;
  CheckBoxObjectsInfo.Enabled := True;
  ButtonObjectsInfoGetSelected.Enabled := True;
  CheckBoxObjectsMask.Enabled := True;
  ButtonObjectsMaskGetSelected.Enabled := True;
  GroupBoxCaptureFormat.Enabled := True;
  RadioButtonCaptureAsBitmap.Enabled := True;
  RadioButtonCaptureAsJpeg.Enabled := True;
  SpinEditCaptureJpegQuality.Enabled := RadioButtonCaptureAsJpeg.Checked;
  SpinEditCaptureFrameRate.Enabled := True;
  LabelCaptureFrameRate.Enabled := SpinEditCaptureFrameRate.Enabled;
  SpinEditCaptureScale.Enabled := True;
  LabelCaptureScale.Enabled := SpinEditCaptureScale.Enabled;
  CheckBoxCaptureGUI.Enabled := True;
  CheckBoxUseBatchFile.Enabled := True;
  StaticTextCaptureDestRoot.Enabled := True;
  SpeedButtonCaptureStart.Enabled := True;
  SpeedButtonCaptureStart.Down := False;
  SpeedButtonCapturePause.Enabled := True;
  SpeedButtonCapturePause.Down := False;
  SpeedButtonCaptureSelectDestRoot.Enabled := True;

  FSnapshot := False;
  FMode := cmNone;
  FProject.Cadencer.Mode := cmASAP;
  FProject.Cadencer.FFixedFrameRate := -1;
  FProject.RenderTree.RenderGUI := True;
  FHidden.Clear;
  try
    FInfo.GetSection(0).WriteAsInteger('FrameCount', FFrame);
    FInfo.SaveToFile(FDirectory + 'frames.cfg');
  finally
    FInfo.Clear;
    FCamera := nil;
    FObjects := nil;
  end;
  UpdateStatus;
end;

procedure TFormCapture.RenderScene;
var
  Background: TVector;
begin
  FProject.Viewer.Buffer.SetupRenderingContext;
  Background := ConvertWinColor(FProject.Viewer.Buffer.BackgroundColor, FProject.Viewer.Buffer.BackgroundAlpha);
  glClearColor(Background[0], Background[1], Background[2], Background[3]);
  FProject.Viewer.Buffer.ClearBuffers;
  FProject.Viewer.Buffer.DoBaseRender(FProject.Viewer.Buffer.Viewport, FProject.Viewer.Buffer.PixelsPerInch,
    FProject.Viewer.Buffer.DrawState, nil);
end;

procedure TFormCapture.SaveFrame(const Prefix, TimeName, FrameName: AnsiString);
begin
  if RadioButtonCaptureAsJpeg.Checked then
  begin
    if SpinEditCaptureScale.Value < 99 then
    begin
      FScaled.Canvas.StretchDraw(Rect(0, 0, FScaled.Width, FScaled.Height), FBitmap);
      FJpeg.Assign(FScaled);
    end
    else FJpeg.Assign(FBitmap);
    if FSnapshot then FJpeg.SaveToFile(FDirectory + Prefix + TimeName + '.jpg')
    else FJpeg.SaveToFile(FDirectory + Prefix + FrameName + '.jpg');
  end
  else if SpinEditCaptureScale.Value < 99 then
  begin
    FScaled.Canvas.StretchDraw(Rect(0, 0, FScaled.Width - 1, FScaled.Height - 1), FBitmap);
    if FSnapshot then FScaled.SaveToFile(FDirectory + Prefix + TimeName + '.bmp')
    else FScaled.SaveToFile(FDirectory + Prefix + FrameName + '.bmp');
  end
  else if FSnapshot then FBitmap.SaveToFile(FDirectory + Prefix + TimeName + '.bmp')
  else FBitmap.SaveToFile(FDirectory + Prefix + FrameName + '.bmp');
end;

procedure TFormCapture.PostRender(Sender: TObject);
var
  TimeName, FrameName: AnsiString;
  I: Integer;
  SavedPostRender: TNotifyEvent;
  HDR: TXHDRType;
  Shadows, Shader, Lighting, Fog: Boolean;
  Node, Rows, ObjectNode, Frames: TOSWParserStruct;
  Dimension, FOV, VAperture, HAperture: Single;
  Obj: TXGameObject;
  TerrainMode: TXTerrainDrawMode;
  TerrainVisible, Cover, Horizon: Boolean;
  V: TAffineVector;
  Matrix, Projection, ModelView: TMatrix;
begin
  if (FMode = cmCapturing) and (FProject.Cadencer.FFrameCount >= FLastFrame) then
  try
    Inc(FFrame);
    TimeName := FormatDateTime('yy.mm.dd.hh.nn.ss', Now);
    FrameName := Format('%.8d', [FFrame]);
    FLastFrame := FProject.Cadencer.FFrameCount;
    FPixels.SetWidth(FProject.Viewer.Buffer.Viewport.Right);
    FPixels.SetHeight(FProject.Viewer.Buffer.Viewport.Bottom);
    FScaled.PixelFormat := pf32bit;
    FScaled.Width := OSWGeometry.Round(SpinEditCaptureScale.Value * FPixels.FWidth / 100);
    FScaled.Height := OSWGeometry.Round(SpinEditCaptureScale.Value * FPixels.FHeight / 100);
    FPixels.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
    FPixels.Create32BitsBitmap(FBitmap);
    SaveFrame('', TimeName, FrameName);

    if CheckBoxLinearDepth.Checked or CheckBoxDiffuse.Checked or CheckBoxLight.Checked or
       CheckBoxLightNoShadow.Checked or (CheckBoxObjectsMask.Checked and (FMaskList.Count > 0)) then
    begin
      SavedPostRender := FProject.Viewer.Buffer.PostRender;
      FProject.Viewer.Buffer.PostRender := nil;
      HDR := FProject.RenderTree.HDRType;
      Shadows := FProject.RenderTree.ShadowEnable;
      Shader := FProject.RenderTree.ShadowMap.LightShader.Enabled;
      Lighting := FProject.Viewer.Buffer.Lighting;
      Fog := FProject.Viewer.Buffer.FogEnable;
      if CheckBoxLinearDepth.Checked or CheckBoxDiffuse.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := False;
        FProject.Viewer.Buffer.Lighting := False;
        FProject.Viewer.Buffer.FogEnable := False;
        RenderScene;
        if CheckBoxLinearDepth.Checked then
        begin
          FPixels.ReadDepth(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
          FPixels.DepthToLinearized(FProject.Camera.GetZNear, FProject.Camera.GetZFar);
          FPixels.Create32BitsBitmap(FBitmap);
          SaveFrame('depth.', TimeName, FrameName);
        end;
        if CheckBoxDiffuse.Checked then
        begin
          FPixels.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
          FPixels.Create32BitsBitmap(FBitmap);
          SaveFrame('diffuse.', TimeName, FrameName);
        end;
      end;
      if CheckBoxLight.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := Shadows;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := Shader;
        FProject.Viewer.Buffer.Lighting := Lighting;
        FProject.Viewer.Buffer.FogEnable := Fog;
        RenderScene;
        FPixels.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
        FPixels.Create32BitsBitmap(FBitmap);
        SaveFrame('light.', TimeName, FrameName);
      end;
      if CheckBoxLightNoShadow.Checked then
      begin
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := Shader;
        FProject.Viewer.Buffer.Lighting := Lighting;
        FProject.Viewer.Buffer.FogEnable := Fog;
        RenderScene;
        FPixels.ReadPixels(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
        FPixels.Create32BitsBitmap(FBitmap);
        SaveFrame('lightnoshadow.', TimeName, FrameName);
      end;
      if CheckBoxObjectsMask.Checked and (FMaskList.Count > 0) then
      begin
        FHidden.Clear;
        for I := 0 to FProject.SpacePartition.GetCount - 1 do
          if not FProject.SpacePartition.Get(I).Visible then
            FHidden.Add(FProject.SpacePartition.Get(I))
          else
            FProject.SpacePartition.Get(I).Visible := False;
        for I := 0 to FMaskList.Count - 1 do
          TXGameObject(FMaskList.List^[I]).Visible := True;
        TerrainMode := FProject.Terrain.HeightField.TerrainMode;
        TerrainVisible := FProject.Terrain.HeightField.Visible;
        Cover := FProject.RenderTree.Terrain.HeightField.FCoverEnabled;
        Horizon := FProject.RenderTree.HorizonRender.Enabled;
        FProject.Terrain.HeightField.TerrainMode := tdmHidden;
        FProject.Terrain.HeightField.Visible := False;
        FProject.RenderTree.Terrain.HeightField.FCoverEnabled := False;
        FProject.RenderTree.HorizonRender.Enabled := False;
        FProject.RenderTree.HDRType := htNone;
        FProject.RenderTree.ShadowEnable := False;
        FProject.RenderTree.ShadowMap.LightShader.Enabled := False;
        FProject.Viewer.Buffer.Lighting := False;
        FProject.Viewer.Buffer.FogEnable := False;
        RenderScene;
        FProject.Terrain.HeightField.TerrainMode := TerrainMode;
        FProject.Terrain.HeightField.Visible := TerrainVisible;
        FProject.RenderTree.Terrain.HeightField.FCoverEnabled := Cover;
        FProject.RenderTree.HorizonRender.Enabled := Horizon;
        FPixels.ReadDepth(Rect(0, 0, FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom));
        FPixels.DepthToLinearized(FProject.Camera.GetZNear, FProject.Camera.GetZFar);
        FPixels.LinearizedDepthToMask;
        FPixels.Create32BitsBitmap(FBitmap);
        SaveFrame('mask.', TimeName, FrameName);
        for I := 0 to FProject.SpacePartition.GetCount - 1 do
          FProject.SpacePartition.Get(I).Visible := True;
        for I := 0 to FHidden.Count - 1 do
          TOSWBaseSceneObject(FHidden.List^[I]).Visible := False;
      end;
      FProject.RenderTree.HDRType := HDR;
      FProject.RenderTree.ShadowEnable := Shadows;
      FProject.RenderTree.ShadowMap.LightShader.Enabled := Shader;
      FProject.Viewer.Buffer.Lighting := Lighting;
      FProject.Viewer.Buffer.FogEnable := Fog;
      RenderScene;
      FProject.Viewer.Buffer.PostRender := SavedPostRender;
    end;

    if Assigned(FCamera) then
    begin
      Node := FCamera.AddChild('*');
      Node.WriteAsInteger('Frame', FFrame - 1);
      SetVector(V, FProject.Camera.GetAbsolutePosition);
      Node.WriteAsAffineVector('Position', V, 3);
      SetVector(V, FProject.Camera.GetAbsoluteAngleX, FProject.Camera.GetAbsoluteAngleY, FProject.Camera.GetAbsoluteAngleZ);
      Node.WriteAsAffineVector('Rotation', V, 3);
      Node.WriteAsVector('Direction', FProject.Camera.GetAbsoluteDirection, 4);
      Node.WriteAsVector('Up', FProject.Camera.GetAbsoluteUp, 4);
      Node.WriteAsVector('Right', FProject.Camera.AbsoluteRight, 4);
      Node.WriteAsVector('DirectionToTarget', FProject.Camera.AbsoluteVectorToTarget, 4);
      Node.WriteAsVector('UpToTarget', FProject.Camera.AbsoluteUpVectorToTarget, 4);
      Node.WriteAsVector('RightToTarget', FProject.Camera.AbsoluteRightVectorToTarget, 4);
      SetVector(V, FProject.Camera.TargetObject.GetAbsolutePosition);
      Node.WriteAsAffineVector('TargetPosition', V, 3);
      Dimension := MinInteger(FProject.Viewer.Buffer.Viewport.Right, FProject.Viewer.Buffer.Viewport.Bottom);
      Node.WriteAsSingle('ViewportDimension', Dimension);
      Node.WriteAsInteger('ViewPortWidth', FProject.Viewer.Buffer.Viewport.Right);
      Node.WriteAsInteger('ViewPortHeight', FProject.Viewer.Buffer.Viewport.Bottom);
      FOV := FProject.Camera.GetFieldOfView(Dimension);
      Node.WriteAsSingle('FieldOfView', FOV);
      Node.WriteAsSingle('ZNear', FProject.Camera.GetZNear);
      Node.WriteAsSingle('ZFar', FProject.Camera.GetZFar);
      Node.WriteAsSingle('DepthOfView', FProject.Camera.DepthOfView);
      Node.WriteAsSingle('FocalLength', FProject.Camera.FocalLength);
      Node.WriteAsSingle('SceneScaleX', FProject.Camera.SceneScaleX);
      Node.WriteAsSingle('SceneScaleY', FProject.Camera.SceneScaleY);
      Node.WriteAsSingle('NearPlaneBias', FProject.Camera.NearPlaneBias);
      Node.WriteAsSingle('NearPlane', FProject.Camera.NearPlane);
      VAperture := FProject.Camera.FocalLength * 2 * Tan(FOV / 2 / 180 / Pi);
      HAperture := VAperture / (MaxInteger(FProject.Viewer.Buffer.Viewport.Right,
        FProject.Viewer.Buffer.Viewport.Bottom) / Dimension);
      Node.WriteAsSingle('VAperture', VAperture);
      Node.WriteAsSingle('HAperture', HAperture);
      Matrix := FProject.Camera.AbsoluteMatrix;
      Rows := Node.AddChild('Matrix');
      Rows.WriteAsVector('row0', Matrix[0], 4);
      Rows.WriteAsVector('row1', Matrix[1], 4);
      Rows.WriteAsVector('row2', Matrix[2], 4);
      Rows.WriteAsVector('row3', Matrix[3], 4);
      glGetFloatv(GL_PROJECTION_MATRIX, @Projection);
      glGetFloatv(GL_MODELVIEW_MATRIX, @ModelView);
      Rows := Node.AddChild('ModelViewMatrix');
      Rows.WriteAsVector('row0', ModelView[0], 4);
      Rows.WriteAsVector('row1', ModelView[1], 4);
      Rows.WriteAsVector('row2', ModelView[2], 4);
      Rows.WriteAsVector('row3', ModelView[3], 4);
      Rows := Node.AddChild('ProjectionMatrix');
      Rows.WriteAsVector('row0', Projection[0], 4);
      Rows.WriteAsVector('row1', Projection[1], 4);
      Rows.WriteAsVector('row2', Projection[2], 4);
      Rows.WriteAsVector('row3', Projection[3], 4);
    end;

    if Assigned(FObjects) then
      for I := 0 to FObjects.GetCount - 1 do
      begin
        ObjectNode := FObjects.GetChildByIndex(I);
        if Assigned(ObjectNode) and (I < FInfoList.Count) then
        begin
          Obj := TXGameObject(FInfoList.List^[I]);
          Frames := ObjectNode.GetChild('Frames');
          if Assigned(Frames) and Assigned(Obj) then
          begin
            Node := Frames.AddChild('*');
            Node.WriteAsInteger('Frame', FFrame - 1);
            SetVector(V, Obj.GetAbsolutePosition);
            Node.WriteAsAffineVector('Position', V, 3);
            SetVector(V, Obj.GetAbsoluteAngleX, Obj.GetAbsoluteAngleY, Obj.GetAbsoluteAngleZ);
            Node.WriteAsAffineVector('Rotation', V, 3);
            Node.WriteAsVector('Direction', Obj.GetAbsoluteDirection, 4);
            Node.WriteAsVector('Up', Obj.GetAbsoluteUp, 4);
            Node.WriteAsVector('Right', Obj.AbsoluteRight, 4);
            SetVector(V, Obj.GetAbsoluteScale);
            Node.WriteAsAffineVector('Scale', V, 3);
            Matrix := Obj.AbsoluteMatrix;
            Rows := Node.AddChild('Matrix');
            Rows.WriteAsVector('row0', Matrix[0], 4);
            Rows.WriteAsVector('row1', Matrix[1], 4);
            Rows.WriteAsVector('row2', Matrix[2], 4);
            Rows.WriteAsVector('row3', Matrix[3], 4);
          end;
        end;
      end;

    if CheckBoxCapturingAutoPause.Checked and (FDrive > 0) and
       (DiskFree(FDrive) div 1024 < StrToInt64Def(SpinEditCaptureFreeDiskSpace.Text, 20) * 1024) then
    begin
      PauseCapture(True);
      ShowMessage('!! AutoPause low disk space !!');
    end;
    UpdateStatus;
    if FSnapshot then StopCapture;
  except
    StopCapture;
    ShowMessage('Exception occure while capturing.'#13'!! Stop capturing !!');
  end;
end;

procedure TFormCapture.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FMode <> cmNone then Action := caNone else Action := caHide;
end;

procedure TFormCapture.UpdateStatus;
begin
  case FMode of
    cmCapturing: StatusBar.Panels[0].Text := 'Mode: cmCapturing';
    cmPaused: StatusBar.Panels[0].Text := 'Mode: cmPaused';
  else
    StatusBar.Panels[0].Text := 'Mode: cmNone';
  end;
  StatusBar.Panels[1].Text := 'Frame: ' + IntToStr(FFrame);
end;

procedure TFormCapture.ButtonSnapshotClick(Sender: TObject);
begin
  if FMode = cmNone then
  begin
    FSnapshot := True;
    StartCapture;
  end;
end;

procedure TFormCapture.ButtonObjectsInfoGetSelectedClick(Sender: TObject);
var
  I: Integer;
begin
  FInfoList.Clear;
  for I := 0 to FProject.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
    if TObject(FProject.EditManager.FPickedObjects.FItems.Get(I)) is TXGameObject then
      FInfoList.Add(FProject.EditManager.FPickedObjects.FItems.Get(I));
  LabelObjectsInfoCount.Caption := IntToStr(FInfoList.Count);
end;

procedure TFormCapture.ButtonObjectsMaskGetSelectedClick(Sender: TObject);
var
  I: Integer;
begin
  FMaskList.Clear;
  for I := 0 to FProject.EditManager.FPickedObjects.CountOfPickedObjects - 1 do
    if TObject(FProject.EditManager.FPickedObjects.FItems.Get(I)) is TXGameObject then
      FMaskList.Add(FProject.EditManager.FPickedObjects.FItems.Get(I));
  LabelObjectsMaskCount.Caption := IntToStr(FMaskList.Count);
end;

end.
