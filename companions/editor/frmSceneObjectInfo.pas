unit frmSceneObjectInfo;

interface

uses Classes, Controls, Forms, StdCtrls, Buttons, ComCtrls, OSWScene, OSWMisc, OSWCadencer;

type
  TFrmCadenceAble = class(TOSWCadenceAbleComponent) // @size $30
  public
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $68E1E4
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $68E1F0
  end;

  TFormSceneObjectInfo = class(TForm) // @size $3AC
  published
    LabelPositionX: TLabel; // @offset $2F8
    EditPositionX: TEdit; // @offset $2FC
    LabelPositionY: TLabel; // @offset $300
    EditPositionY: TEdit; // @offset $304
    LabelPositionZ: TLabel; // @offset $308
    EditPositionZ: TEdit; // @offset $30C
    LabelUpX: TLabel; // @offset $310
    EditUpX: TEdit; // @offset $314
    LabelUpY: TLabel; // @offset $318
    EditUpY: TEdit; // @offset $31C
    LabelUpZ: TLabel; // @offset $320
    EditUpZ: TEdit; // @offset $324
    LabelDirectionX: TLabel; // @offset $328
    EditDirectionX: TEdit; // @offset $32C
    LabelDirectionY: TLabel; // @offset $330
    EditDirectionY: TEdit; // @offset $334
    LabelDirectionZ: TLabel; // @offset $338
    EditDirectionZ: TEdit; // @offset $33C
    SpeedButtonRefresh: TSpeedButton; // @offset $340
    SpeedButtonApply: TSpeedButton; // @offset $344
    CheckBoxShowAxis: TCheckBox; // @offset $348
    SpeedButtonInteractive: TSpeedButton; // @offset $34C
    TrackBarSpeed: TTrackBar; // @offset $350
    LabelChangeSpeed: TLabel; // @offset $354
    SpeedButtonPositionXY: TSpeedButton; // @offset $358
    SpeedButtonPositionYZ: TSpeedButton; // @offset $35C
    SpeedButtonPositionXZ: TSpeedButton; // @offset $360
    Label1: TLabel; // @offset $364
    SpeedButtonUpXY: TSpeedButton; // @offset $368
    SpeedButtonUpYZ: TSpeedButton; // @offset $36C
    SpeedButtonUpXZ: TSpeedButton; // @offset $370
    Label2: TLabel; // @offset $374
    SpeedButtonDirXY: TSpeedButton; // @offset $378
    SpeedButtonDirYZ: TSpeedButton; // @offset $37C
    SpeedButtonDirXZ: TSpeedButton; // @offset $380
    Label3: TLabel; // @offset $384
    LabelScaleX: TLabel; // @offset $388
    EditScaleX: TEdit; // @offset $38C
    LabelScaleY: TLabel; // @offset $390
    EditScaleY: TEdit; // @offset $394
    LabelScaleZ: TLabel; // @offset $398
    EditScaleZ: TEdit; // @offset $39C
    Label4: TLabel; // @offset $3A0
    procedure EditKeyPress(Sender: TObject; var Key: Char); // @addr $68E1F8
    procedure SpeedButtonRefreshClick(Sender: TObject); // @addr $68E20C
    procedure SpeedButtonApplyClick(Sender: TObject); // @addr $68E4E8
    procedure CheckBoxShowAxisClick(Sender: TObject); // @addr $68E8E4
    procedure EditChange(Sender: TObject); // @addr $68E90C
    procedure SpeedButtonInteractiveClick(Sender: TObject); // @addr $68EEE0
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $68EEE8
  private
    FObject: TOSWBaseSceneObject; // @offset $3A4
    FCadence: TFrmCadenceAble; // @offset $3A8
    procedure DoProgress(const Times: TProgressTimes); // @addr $68E968
  public
    constructor Create(AOwner: TComponent); override; // @addr $68E91C
    destructor Destroy; override; // @addr $68E8A4
    class procedure CatchObject(Value: TOSWBaseSceneObject; Cadencer: TOSWCadencer); // @addr $68E78C
  end;

implementation

uses Windows, Graphics, SysUtils, OSWKeyboard, OSWGeometry, frmTools;

{$R *.dfm}

var
  vFormSceneObjectInfo: TFormSceneObjectInfo; // @addr $A39ACC

procedure TFrmCadenceAble.DoProgress(const Times: TProgressTimes);
begin
  TFormSceneObjectInfo(Owner).DoProgress(Times);
end;

procedure TFrmCadenceAble.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
end;

procedure TFormSceneObjectInfo.EditKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TFormSceneObjectInfo.SpeedButtonRefreshClick(Sender: TObject);
begin
  if FObject <> nil then
  begin
    EditPositionX.Color := clWindow;
    EditPositionY.Color := clWindow;
    EditPositionZ.Color := clWindow;
    EditScaleX.Color := clWindow;
    EditScaleY.Color := clWindow;
    EditScaleZ.Color := clWindow;
    EditUpX.Color := clWindow;
    EditUpY.Color := clWindow;
    EditUpZ.Color := clWindow;
    EditDirectionX.Color := clWindow;
    EditDirectionY.Color := clWindow;
    EditDirectionZ.Color := clWindow;
    TXFrmTools.SetValue(EditPositionX, FObject.Position.X, '%0.4f');
    TXFrmTools.SetValue(EditPositionY, FObject.Position.Y, '%0.4f');
    TXFrmTools.SetValue(EditPositionZ, FObject.Position.Z, '%0.4f');
    TXFrmTools.SetValue(EditScaleX, FObject.Scale.X, '%0.4f');
    TXFrmTools.SetValue(EditScaleY, FObject.Scale.Y, '%0.4f');
    TXFrmTools.SetValue(EditScaleZ, FObject.Scale.Z, '%0.4f');
    TXFrmTools.SetValue(EditUpX, FObject.Up.X, '%0.4f');
    TXFrmTools.SetValue(EditUpY, FObject.Up.Y, '%0.4f');
    TXFrmTools.SetValue(EditUpZ, FObject.Up.Z, '%0.4f');
    TXFrmTools.SetValue(EditDirectionX, FObject.Direction.X, '%0.4f');
    TXFrmTools.SetValue(EditDirectionY, FObject.Direction.Y, '%0.4f');
    TXFrmTools.SetValue(EditDirectionZ, FObject.Direction.Z, '%0.4f');
    TXFrmTools.SetValue(CheckBoxShowAxis, FObject.ShowAxes);
  end;
end;

procedure TFormSceneObjectInfo.SpeedButtonApplyClick(Sender: TObject);
begin
  if FObject <> nil then
  begin
    FObject.Position.X := TXFrmTools.GetValue(EditPositionX, FObject.Position.X);
    FObject.Position.Y := TXFrmTools.GetValue(EditPositionY, FObject.Position.Y);
    FObject.Position.Z := TXFrmTools.GetValue(EditPositionZ, FObject.Position.Z);
    FObject.Scale.X := TXFrmTools.GetValue(EditScaleX, FObject.Scale.X);
    FObject.Scale.Y := TXFrmTools.GetValue(EditScaleY, FObject.Scale.Y);
    FObject.Scale.Z := TXFrmTools.GetValue(EditScaleZ, FObject.Scale.Z);
    FObject.Up.X := TXFrmTools.GetValue(EditUpX, FObject.Up.X);
    FObject.Up.Y := TXFrmTools.GetValue(EditUpY, FObject.Up.Y);
    FObject.Up.Z := TXFrmTools.GetValue(EditUpZ, FObject.Up.Z);
    FObject.Direction.X := TXFrmTools.GetValue(EditDirectionX, FObject.Direction.X);
    FObject.Direction.Y := TXFrmTools.GetValue(EditDirectionY, FObject.Direction.Y);
    FObject.Direction.Z := TXFrmTools.GetValue(EditDirectionZ, FObject.Direction.Z);
    SpeedButtonRefresh.Click;
  end;
end;

class procedure TFormSceneObjectInfo.CatchObject(Value: TOSWBaseSceneObject; Cadencer: TOSWCadencer);
begin
  if Value = nil then vFormSceneObjectInfo.Free
  else
  begin
    if vFormSceneObjectInfo = nil then vFormSceneObjectInfo := TFormSceneObjectInfo.Create(nil);
    Cadencer.Subscribe(vFormSceneObjectInfo.FCadence);
    vFormSceneObjectInfo.FObject := Value;
    vFormSceneObjectInfo.SpeedButtonRefresh.Click;
    vFormSceneObjectInfo.Caption := 'Catch Object - [' + Value.ToString + ']';
    vFormSceneObjectInfo.SpeedButtonInteractive.Down := False;
    vFormSceneObjectInfo.Show;
  end;
end;

destructor TFormSceneObjectInfo.Destroy;
begin
  if Self = vFormSceneObjectInfo then vFormSceneObjectInfo := nil;
  FCadence.Free;
  inherited Destroy;
end;

procedure TFormSceneObjectInfo.CheckBoxShowAxisClick(Sender: TObject);
begin
  if FObject <> nil then FObject.ShowAxes := CheckBoxShowAxis.Checked;
end;

procedure TFormSceneObjectInfo.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

constructor TFormSceneObjectInfo.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCadence := TFrmCadenceAble.Create(Self);
end;

procedure TFormSceneObjectInfo.DoProgress(const Times: TProgressTimes);
var
  X, Y: Single;
  Changed: Boolean;
begin
  if not SpeedButtonInteractive.Down then Exit;
  if FObject = nil then
  begin
    SpeedButtonInteractive.Down := False;
    Exit;
  end;
  TOSWKeyboard.UpdateKeys;
  X := 0;
  Y := 0;
  Changed := False;
  if TOSWKeyboard.IsKeyDown(VK_LEFT) then X := X - TrackBarSpeed.Position / 100;
  if TOSWKeyboard.IsKeyDown(VK_RIGHT) then X := X + TrackBarSpeed.Position / 100;
  if TOSWKeyboard.IsKeyDown(VK_DOWN) then Y := Y - TrackBarSpeed.Position / 100;
  if TOSWKeyboard.IsKeyDown(VK_UP) then Y := Y + TrackBarSpeed.Position / 100;
  X := X * Times.DeltaTime;
  Y := Y * Times.DeltaTime;
  if TOSWKeyboard.IsKeyDown(VK_CONTROL) and TOSWKeyboard.IsKeyDown(VK_SHIFT) then
  begin
    Changed := True;
    FObject.Scale.X := FObject.Scale.X + Y;
    FObject.Scale.Y := FObject.Scale.Y + Y;
    FObject.Scale.Z := FObject.Scale.Z + Y;
  end
  else if TOSWKeyboard.IsKeyDown(VK_CONTROL) then
  begin
    if SpeedButtonPositionXY.Down then
    begin
      Changed := True;
      FObject.Position.X := FObject.Position.X + X;
      FObject.Position.Y := FObject.Position.Y + Y;
    end
    else if SpeedButtonPositionYZ.Down then
    begin
      Changed := True;
      FObject.Position.Y := FObject.Position.Y + X;
      FObject.Position.Z := FObject.Position.Z + Y;
    end
    else if SpeedButtonPositionXZ.Down then
    begin
      Changed := True;
      FObject.Position.X := FObject.Position.X + X;
      FObject.Position.Z := FObject.Position.Z + Y;
    end;
  end
  else if TOSWKeyboard.IsKeyDown(VK_SHIFT) then
  begin
    if SpeedButtonUpXY.Down then
    begin
      Changed := True;
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, XVector, X);
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, YVector, Y);
    end
    else if SpeedButtonUpYZ.Down then
    begin
      Changed := True;
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, YVector, X);
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, ZVector, Y);
    end
    else if SpeedButtonUpXZ.Down then
    begin
      Changed := True;
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, XVector, X);
      FObject.Up.AsVector := VectorRotate(FObject.Up.AsVector, ZVector, Y);
    end;
  end
  else if TOSWKeyboard.IsKeyDown(VK_MENU) then
  begin
    if SpeedButtonDirXY.Down then
    begin
      Changed := True;
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, XVector, X);
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, YVector, Y);
    end
    else if SpeedButtonDirYZ.Down then
    begin
      Changed := True;
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, YVector, X);
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, ZVector, Y);
    end
    else if SpeedButtonDirXZ.Down then
    begin
      Changed := True;
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, XVector, X);
      FObject.Direction.AsVector := VectorRotate(FObject.Direction.AsVector, ZVector, Y);
    end;
  end;
  if Changed then
  begin
    SpeedButtonRefresh.Click;
    ActiveControl := nil;
  end;
end;

procedure TFormSceneObjectInfo.SpeedButtonInteractiveClick(Sender: TObject);
begin
  ActiveControl := nil;
end;

procedure TFormSceneObjectInfo.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FObject := nil;
  SpeedButtonInteractive.Down := False;
  Action := caFree;
end;

end.
