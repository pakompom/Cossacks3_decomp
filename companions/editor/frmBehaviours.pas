unit frmBehaviours;

interface

uses Classes, Controls, Forms, StdCtrls, OSWScene;

type
  TFormBehaviours = class(TForm) // @size $310
  published
    ListBoxBehaviours: TListBox; // @offset $2F8
    ComboBoxBehaviours: TComboBox; // @offset $2FC
    ButtonEdit: TButton; // @offset $300
    ButtonDelete: TButton; // @offset $304
    ButtonCreate: TButton; // @offset $308
    procedure ListBoxBehavioursClick(Sender: TObject); // @addr $6D1478
    procedure ButtonEditClick(Sender: TObject); // @addr $6D14C0
    procedure ButtonDeleteClick(Sender: TObject); // @addr $6D155C
    procedure ButtonCreateClick(Sender: TObject); // @addr $6D1588
  private
    FBehaviours: TOSWBehaviours; // @offset $30C
    procedure SetBehaviours(Value: TOSWBehaviours); // @addr $6D0C20
    function GetSelectedBehaviour: TOSWBehaviour; // @addr $6D124C
    procedure SetSelectedBehaviour(Value: TOSWBehaviour); // @addr $6D12A4
    procedure ApplyChanges(Sender: TObject); // @addr $6D1340
  public
    constructor Create(AOwner: TComponent); override; // @addr $6D0BB4
    destructor Destroy; override; // @addr $6D0BEC
  published
    property Behaviours: TOSWBehaviours read FBehaviours write SetBehaviours;
    property SelectedBehaviour: TOSWBehaviour read GetSelectedBehaviour write SetSelectedBehaviour;
  end;

function FormBehaviours: TFormBehaviours; // @addr $6D0B74
procedure ReleaseFormBehaviours; // @addr $6D0B98

var
  vFormBehaviours: TFormBehaviours; // @addr $A39FD4

implementation

uses SysUtils, Dialogs, OSWCollection, OSWBehaviours, OSWSerializer, XBehaviours, frmMemoEditor;

{$R *.dfm}

function FormBehaviours: TFormBehaviours;
begin
  if vFormBehaviours = nil then vFormBehaviours := TFormBehaviours.Create(nil);
  Result := vFormBehaviours;
end;

procedure ReleaseFormBehaviours;
begin
  if vFormBehaviours <> nil then
  begin
    vFormBehaviours.Free;
    vFormBehaviours := nil;
  end;
end;

constructor TFormBehaviours.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
end;

destructor TFormBehaviours.Destroy;
begin
  if Self = vFormBehaviours then vFormBehaviours := nil;
  inherited Destroy;
end;

procedure TFormBehaviours.SetBehaviours(Value: TOSWBehaviours);
var
  I: Integer;
begin
  FBehaviours := Value;
  if FBehaviours <> nil then
  begin
    ListBoxBehaviours.Clear;
    ListBoxBehaviours.Enabled := True;
    for I := 0 to FBehaviours.FCount - 1 do
      ListBoxBehaviours.Items.Add(FBehaviours.GetBehaviour(I).ClassName + '(' + FBehaviours.GetBehaviour(I).Name + ')');
    ComboBoxBehaviours.Clear;
    ComboBoxBehaviours.Enabled := True;
    ComboBoxBehaviours.Items.Add(TOSWBInertia.ClassName);
    ComboBoxBehaviours.Items.Add(TXRayCastBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXRotationBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTiltBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXProgressChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXPhysicalFallBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTurnObjectBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTLFAnimationBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXThrowBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXTLFAnimationChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXRollBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXThrowUpBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXProgressStateMachineBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXMiniMapPrimitiveBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXConditionMachineBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXMoveRotateWaveBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDecalTransformBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDecalChildrenBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDelayDestroyBehaviour.ClassName);
    ComboBoxBehaviours.Items.Add(TXDelayDestroyListBehaviour.ClassName);
    ComboBoxBehaviours.ItemIndex := 0;
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreate.Enabled := True;
  end
  else
  begin
    ListBoxBehaviours.Clear;
    ListBoxBehaviours.Enabled := False;
    ComboBoxBehaviours.Clear;
    ComboBoxBehaviours.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreate.Enabled := False;
  end;
end;

function TFormBehaviours.GetSelectedBehaviour: TOSWBehaviour;
begin
  if (FBehaviours <> nil) and (ListBoxBehaviours.ItemIndex >= 0) and
     (ListBoxBehaviours.ItemIndex < FBehaviours.FCount) then
    Result := FBehaviours.GetBehaviour(ListBoxBehaviours.ItemIndex)
  else
    Result := nil;
end;

procedure TFormBehaviours.SetSelectedBehaviour(Value: TOSWBehaviour);
var
  I: Integer;
  Found: TOSWBehaviour;
begin
  if (FBehaviours <> nil) and (Value <> nil) then
  begin
    Found := nil;
    for I := 0 to FBehaviours.FCount - 1 do
      if Value = FBehaviours.GetBehaviour(I) then
      begin
        Found := FBehaviours.GetBehaviour(I);
        ListBoxBehaviours.ItemIndex := I;
        ButtonEdit.Enabled := True;
        ButtonDelete.Enabled := True;
        Break;
      end;
    if Found = nil then SetBehaviours(FBehaviours);
  end
  else
    SetBehaviours(FBehaviours);
end;

procedure TFormBehaviours.ApplyChanges(Sender: TObject);
var
  Stream: TStringStream;
  Selected: TOSWBehaviour;
  Section: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  if SelectedBehaviour <> nil then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    if Parser.GetCount > 0 then
    begin
      Section := Parser.GetSection(0);
      SelectedBehaviour.LoadFromStruct(Section);
      Selected := SelectedBehaviour;
      SetBehaviours(FBehaviours);
      SelectedBehaviour := Selected;
    end;
    Parser.Free;
    Stream.Free;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormBehaviours.ListBoxBehavioursClick(Sender: TObject);
begin
  if SelectedBehaviour <> nil then
  begin
    ButtonEdit.Enabled := True;
    ButtonDelete.Enabled := True;
  end
  else
  begin
    ButtonEdit.Enabled := False;
    ButtonDelete.Enabled := False;
  end;
end;

procedure TFormBehaviours.ButtonEditClick(Sender: TObject);
var
  Stream: TStringStream;
Parser: TOSWParserEx;
Section: TOSWParserStruct;
begin
  if SelectedBehaviour <> nil then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Section := Parser.AddSection(nil, '', '', '');
    SelectedBehaviour.SaveToStruct(Section);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyChanges;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormBehaviours.ButtonDeleteClick(Sender: TObject);
begin
  if SelectedBehaviour <> nil then
  begin
    SelectedBehaviour.Destroy;
    SetBehaviours(FBehaviours);
  end;
end;

procedure TFormBehaviours.ButtonCreateClick(Sender: TObject);
var
  ItemName, KindName: AnsiString;
Kind: TOSWCollectionItemClass;
begin
  if (FBehaviours <> nil) and (ComboBoxBehaviours.ItemIndex >= 0) and
     (ComboBoxBehaviours.ItemIndex < ComboBoxBehaviours.Items.Count) then
  begin
    KindName := ComboBoxBehaviours.Items[ComboBoxBehaviours.ItemIndex];
    ItemName := KindName + IntToStr(FBehaviours.FCount);
    if InputQuery('Create behaviour', 'uniq name of behaviour', ItemName) then
    begin
      Kind := FindOSWCollectionItemClass(KindName);
      if (Kind <> nil) and Kind.InheritsFrom(TOSWBaseBehaviour) then
      begin
        FBehaviours.AddNew(Kind).Name := ItemName;
        SetBehaviours(FBehaviours);
      end;
    end;
  end;
end;

initialization
finalization
  ReleaseFormBehaviours;
end.
