unit frmAnimationPreview;

interface

uses Classes, Controls, Forms, StdCtrls, Buttons, ComCtrls, Spin, XGameObject, XProject, XBaseActor, OSWMisc;

type
  TFormAnimationPreview = class(TForm) // @size $360
  published
    TrackBarAnimationFrame: TTrackBar; // @offset $2F8
    ListBoxFramesList: TListBox; // @offset $2FC
    ComboBoxACL_or_AAF: TComboBox; // @offset $300
    SpeedButtonBackward: TSpeedButton; // @offset $304
    SpeedButtonForward: TSpeedButton; // @offset $308
    SpeedButtonNextFrame: TSpeedButton; // @offset $30C
    SpeedButtonPrevFrame: TSpeedButton; // @offset $310
    LabelFPS: TLabel; // @offset $314
    SpinEditFPS: TSpinEdit; // @offset $318
    SpeedButtonAddToList: TSpeedButton; // @offset $31C
    EditRangeFrom: TEdit; // @offset $320
    EditRangeTo: TEdit; // @offset $324
    SpeedButtonDelete: TSpeedButton; // @offset $328
    SpeedButtonUp: TSpeedButton; // @offset $32C
    SpeedButtonDown: TSpeedButton; // @offset $330
    procedure SpeedButtonPrevFrameClick(Sender: TObject); // @addr $73B364
    procedure SpeedButtonNextFrameClick(Sender: TObject); // @addr $73B38C
    procedure ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char); // @addr $73B3F4
    procedure SpeedButtonAddToListClick(Sender: TObject); // @addr $73B44C
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $73B4C8
    procedure SpeedButtonDeleteClick(Sender: TObject); // @addr $73B4D4
    procedure TrackBarAnimationFrameChange(Sender: TObject); // @addr $73B550
  private
    FGameObject: TXGameObject; // @offset $334
    FAnimations: TXAnimations; // @offset $338
    FIndex: Integer; // @offset $33C
    FStart: Integer; // @offset $340
    FEnd: Integer; // @offset $344
    FSavedFrame: Integer; // @offset $348
    FElapsed: Single; // @offset $34C
    FCurrent: TXAnimation; // @offset $350
    FFrame: Integer; // @offset $354
    FProject: TXProject; // @offset $358
    FCadence: TOSWCadenceAbleComponentProxy; // @offset $35C
    procedure DoProgress(const Times: TProgressTimes); // @addr $73AC7C
    procedure AddAnimation(const Value: AnsiString); // @addr $73AE4C
    procedure AddRange(First, Last: Integer); // @addr $73AF00
    function FrameCount: Integer; // @addr $73AFC8
    function FindFrame: Boolean; // @addr $73B008
    procedure SetGameObject(Value: TXGameObject); // @addr $73B0A4
    procedure NextFrame; // @addr $73B2E4
    procedure PrevFrame; // @addr $73B324
    procedure SetProject(Value: TXProject); // @addr $73B3B4
  public
    constructor Create(AOwner: TComponent); override; // @addr $73ABB8
    destructor Destroy; override; // @addr $73AC30
    property Project: TXProject read FProject write SetProject;
    property GameObject: TXGameObject read FGameObject write SetGameObject;
  end;

function FormAnimationPreview: TFormAnimationPreview; // @addr $73AB94

implementation

uses SysUtils, Math, XLODProxyActor;

{$R *.dfm}

var
  vFormAnimationPreview: TFormAnimationPreview; // @addr $A3A738

function FormAnimationPreview: TFormAnimationPreview;
begin
  if vFormAnimationPreview = nil then vFormAnimationPreview := TFormAnimationPreview.Create(nil);
  Result := vFormAnimationPreview;
end;

constructor TFormAnimationPreview.Create(AOwner: TComponent);
begin
  FAnimations := TXAnimations.Create;
  FCadence := TOSWCadenceAbleComponentProxy.Create(nil);
  FCadence.OnProgress := DoProgress;
  inherited Create(AOwner);
end;

destructor TFormAnimationPreview.Destroy;
begin
  if Self = vFormAnimationPreview then vFormAnimationPreview := nil;
  FAnimations.Free;
  FCadence.Free;
  inherited Destroy;
end;

procedure TFormAnimationPreview.DoProgress(const Times: TProgressTimes);
var
  Item: TXAnimation;
begin
  if FGameObject <> nil then
  begin
    FElapsed := FElapsed + StrToIntDef(SpinEditFPS.Text, 0) * Times.DeltaTime;
    while FElapsed >= 1 do
    begin
      FElapsed := FElapsed - 1;
      if SpeedButtonForward.Down then NextFrame
      else if SpeedButtonBackward.Down then PrevFrame;
    end;
    FGameObject.FActor.FIntervalFactor := 0;
    if FindFrame then
    begin
      Item := FGameObject.FActor.FMasterObject.Animations.FindName(FCurrent.Name);
      if Item <> nil then
      begin
        if (FGameObject.FActor.AnimationStartFrame <> Item.StartFrame) or
           (FGameObject.FActor.AnimationEndFrame <> Item.EndFrame) then
          FGameObject.FActor.SwitchToAnimation(Item.Index, False);
      end
      else
      begin
        FGameObject.FActor.AnimationStartFrame := Min(FCurrent.StartFrame, FGameObject.FActor.FrameCount);
        FGameObject.FActor.AnimationEndFrame := Min(FCurrent.EndFrame, FGameObject.FActor.FrameCount);
      end;
      FGameObject.FActor.FCurrentFrame := FFrame;
    end;
  end;
end;

procedure TFormAnimationPreview.AddAnimation(const Value: AnsiString);
var
  Source, Item: TXAnimation;
begin
  Source := FGameObject.FActor.FMasterObject.Animations.FindName(Value);
  if Source <> nil then
  begin
    Item := FAnimations.Add;
    Item.Assign(Source);
    ListBoxFramesList.AddItem(Item.DisplayName, Item);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := FrameCount;
  end;
end;

procedure TFormAnimationPreview.AddRange(First, Last: Integer);
var
  Item: TXAnimation;
begin
  if First <> Last then
  begin
    Item := FAnimations.Add;
    Item.Name := '';
    Item.StartFrame := Min(First, Last);
    Item.EndFrame := Max(First, Last);
    ListBoxFramesList.AddItem(Item.DisplayName, Item);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := FrameCount;
  end;
end;

function TFormAnimationPreview.FrameCount: Integer;
var
  I: Integer;
begin
  Result := 0;
  for I := 0 to FAnimations.Count - 1 do
    with FAnimations.GetItems(I) do Inc(Result, EndFrame - StartFrame);
end;

function TFormAnimationPreview.FindFrame: Boolean;
var
  I: Integer;
begin
  FFrame := 0;
  for I := 0 to FAnimations.Count - 1 do
  begin
    FCurrent := FAnimations.GetItems(I);
    if FFrame + (FCurrent.EndFrame - FCurrent.StartFrame) >= TrackBarAnimationFrame.Position then
    begin
      FFrame := FCurrent.StartFrame + (TrackBarAnimationFrame.Position - FFrame);
      Result := True;
      Exit;
    end;
    Inc(FFrame, FCurrent.EndFrame - FCurrent.StartFrame);
  end;
  FCurrent := nil;
  FFrame := 0;
  Result := False;
end;

procedure TFormAnimationPreview.SetGameObject(Value: TXGameObject);
var
  I: Integer;
begin
  if Value = FGameObject then Exit;
  Caption := 'No GameObject Attached';
  ComboBoxACL_or_AAF.Clear;
  ListBoxFramesList.Clear;
  FAnimations.Clear;
  if FGameObject <> nil then
  begin
    FGameObject.FActor.SwitchToAnimation(FIndex, False);
    FGameObject.FActor.AnimationStartFrame := FStart;
    FGameObject.FActor.AnimationEndFrame := FEnd;
    FGameObject.FActor.FCurrentFrame := FSavedFrame;
    FGameObject.FActor.FIntervalFactor := 1;
  end;
  FGameObject := Value;
  if FGameObject <> nil then
  begin
    Caption := FGameObject.ToString;
    for I := 0 to FGameObject.FActor.FMasterObject.Animations.Count - 1 do
      ComboBoxACL_or_AAF.AddItem(FGameObject.FActor.FMasterObject.Animations.GetItems(I).Name,
        FGameObject.FActor.FMasterObject.Animations.GetItems(I));
    FIndex := FGameObject.FActor.CurrentAnimationIndex;
    FStart := FGameObject.FActor.AnimationStartFrame;
    FEnd := FGameObject.FActor.AnimationEndFrame;
    FSavedFrame := FGameObject.FActor.FCurrentFrame;
    FGameObject.FActor.FIntervalFactor := 0;
    AddAnimation(FGameObject.FActor.GetFrameAnimationName);
    TrackBarAnimationFrame.Position := 0;
    FElapsed := 0;
  end;
end;

procedure TFormAnimationPreview.NextFrame;
begin
  if TrackBarAnimationFrame.Position + 1 >= FrameCount then
  begin
    TrackBarAnimationFrame.Position := 0;
    Exit;
  end;
  TrackBarAnimationFrame.Position := TrackBarAnimationFrame.Position + 1;
end;

procedure TFormAnimationPreview.PrevFrame;
begin
  if TrackBarAnimationFrame.Position = 0 then TrackBarAnimationFrame.Position := Max(0, FrameCount - 1)
  else TrackBarAnimationFrame.Position := TrackBarAnimationFrame.Position - 1;
end;

procedure TFormAnimationPreview.SpeedButtonPrevFrameClick(Sender: TObject);
begin
  SpeedButtonBackward.Down := False;
  SpeedButtonForward.Down := False;
  PrevFrame;
end;

procedure TFormAnimationPreview.SpeedButtonNextFrameClick(Sender: TObject);
begin
  SpeedButtonBackward.Down := False;
  SpeedButtonForward.Down := False;
  NextFrame;
end;

procedure TFormAnimationPreview.SetProject(Value: TXProject);
begin
  if Value <> FProject then
  begin
    if FProject <> nil then FProject.Cadencer.Unsubscribe(FCadence);
    FProject := Value;
    if FProject <> nil then FProject.Cadencer.Subscribe(FCadence);
  end;
end;

procedure TFormAnimationPreview.ComboBoxACL_or_AAFKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    Key := #0;
    AddAnimation(ComboBoxACL_or_AAF.Text);
  end;
end;

procedure TFormAnimationPreview.SpeedButtonAddToListClick(Sender: TObject);
begin
  AddRange(StrToIntDef(EditRangeFrom.Text, 0), StrToIntDef(EditRangeTo.Text, 0));
end;

procedure TFormAnimationPreview.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caHide;
  SetGameObject(nil);
end;

procedure TFormAnimationPreview.SpeedButtonDeleteClick(Sender: TObject);
begin
  if ListBoxFramesList.ItemIndex >= 0 then
  begin
    ListBoxFramesList.Items.Objects[ListBoxFramesList.ItemIndex].Free;
    ListBoxFramesList.Items.Delete(ListBoxFramesList.ItemIndex);
    TrackBarAnimationFrame.Min := 0;
    TrackBarAnimationFrame.Max := FrameCount;
  end;
end;

procedure TFormAnimationPreview.TrackBarAnimationFrameChange(Sender: TObject);
begin
  if FindFrame then
  begin
    ListBoxFramesList.ItemIndex := ListBoxFramesList.Items.IndexOfObject(FCurrent);
    if FGameObject = nil then Caption := 'No GameObject Attached  [Frame: ' + IntToStr(FFrame) + ']'
    else Caption := FGameObject.ToString + '  [Frame: ' + IntToStr(FFrame) + ']';
  end;
end;

end.
