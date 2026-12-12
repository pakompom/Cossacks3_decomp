unit frmDecalConnection;

interface

uses Classes, Forms, Controls, StdCtrls, OSWVectorLists, XDecalSet;

type
  TDecalConnectionForm = class(TForm) // @size $354
  published
    GroupBoxPositions: TGroupBox; // @offset $2F8
    LabelX: TLabel; // @offset $2FC
    LabelZ: TLabel; // @offset $300
    ListBoxPositions: TListBox; // @offset $304
    ButtonLoadPositions: TButton; // @offset $308
    EditX: TEdit; // @offset $30C
    EditZ: TEdit; // @offset $310
    ButtonSavePositions: TButton; // @offset $314
    ButtonEdit: TButton; // @offset $318
    ButtonAdd: TButton; // @offset $31C
    GroupBoxDecals: TGroupBox; // @offset $320
    ListBoxDecals: TListBox; // @offset $324
    ButtonLoadDecals: TButton; // @offset $328
    ButtonPutDecals: TButton; // @offset $32C
    ButtonClearDecals: TButton; // @offset $330
    ButtonDeletePosition: TButton; // @offset $334
    CheckBoxSameRoad: TCheckBox; // @offset $338
    procedure FormCreate(Sender: TObject); // @addr $747C14
    procedure FormDestroy(Sender: TObject); // @addr $747C44
    procedure ButtonLoadPositionsClick(Sender: TObject); // @addr $748028
    procedure ButtonSavePositionsClick(Sender: TObject); // @addr $748040
    procedure ButtonEditClick(Sender: TObject); // @addr $748058
    procedure ListBoxPositionsClick(Sender: TObject); // @addr $748110
    procedure ButtonAddClick(Sender: TObject); // @addr $7481D0
    procedure ButtonLoadDecalsClick(Sender: TObject); // @addr $748298
    procedure ListBoxDecalsClick(Sender: TObject); // @addr $7482C4
    procedure ButtonPutDecalsClick(Sender: TObject); // @addr $7482FC
    procedure ButtonClearDecalsClick(Sender: TObject); // @addr $748398
    procedure ButtonDeletePositionClick(Sender: TObject); // @addr $7483B0
    procedure CheckBoxSameRoadClick(Sender: TObject); // @addr $7483DC
  private
    FProject: TObject; // @offset $33C
    FDecalSet: TXDecalSet; // @offset $340
    FSameRoad: Boolean; // @offset $344
    FRandKey: Int64; // @offset $348
    procedure LoadPositions(FileName: AnsiString); // @addr $747C88
    procedure SavePositions(FileName: AnsiString); // @addr $747D98
    procedure RefreshListBoxPositions; // @addr $747EA8
    procedure RefreshListBoxDecals; // @addr $747FCC
  public
    Positions: TAffineVectorList; // @offset $350
    procedure SetProject(Value: TObject); // @addr $747C54
  published
    property Project: TObject read FProject write SetProject;
    property DecalSet: TXDecalSet read FDecalSet write FDecalSet;
    property SameRoad: Boolean read FSameRoad write FSameRoad;
    property RandKey: Int64 read FRandKey write FRandKey;
  end;

function DecalConnectionForm: TDecalConnectionForm; // @addr $747BF0

var
  vDecalConnectionForm: TDecalConnectionForm; // @addr $A3A77C

implementation

uses SysUtils, OSWGeometry, OSWSerializer, XProject;

{$R *.dfm}

{ @routine $747BF0 DecalConnectionForm }
function DecalConnectionForm: TDecalConnectionForm;
begin
  if vDecalConnectionForm = nil then vDecalConnectionForm := TDecalConnectionForm.Create(nil);
  Result := vDecalConnectionForm;
end;
{ @end $747BF0 }

{ @routine $747C14 TDecalConnectionForm_FormCreate }
procedure TDecalConnectionForm.FormCreate(Sender: TObject);
begin
  Positions := TAffineVectorList.Create;
  DecalSet := nil;
  CheckBoxSameRoad.Checked := False;
end;
{ @end $747C14 }

{ @routine $747C44 TDecalConnectionForm_FormDestroy }
procedure TDecalConnectionForm.FormDestroy(Sender: TObject);
begin
  Positions.Destroy;
end;
{ @end $747C44 }

{ @routine $747C54 TDecalConnectionForm_SetProject }
procedure TDecalConnectionForm.SetProject(Value: TObject);
begin
  if Value <> FProject then
  begin
    FProject := Value;
    LoadPositions(TXProject(Project).GlobalMapGen.DecalPositionsFileName);
    RefreshListBoxPositions;
    RefreshListBoxDecals;
  end;
end;
{ @end $747C54 }

{ @routine $747C88 TDecalConnectionForm_LoadPositions }
procedure TDecalConnectionForm.LoadPositions(FileName: AnsiString);
var
  Parser: TOSWParserEx;
  Node, Item: TOSWParserStruct;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  if Parser.LoadFromFile(FileName) then
  begin
    Node := Parser.GetSection(0);
    Node := Node.GetChild('Positions');
    if Node <> nil then
    begin
      Positions.Clear;
      for I := 0 to Node.GetCount - 1 do
      begin
        Item := Node.GetChildByIndex(I);
        Positions.Add(Item.ReadAsAffineVector('Pos', NullVector, 3));
      end;
    end;
  end;
  Parser.Free;
  RefreshListBoxPositions;
end;
{ @end $747C88 }

{ @routine $747D98 TDecalConnectionForm_SavePositions }
procedure TDecalConnectionForm.SavePositions(FileName: AnsiString);
var
  Node, Item: TOSWParserStruct;
  Parser: TOSWParserEx;
  I: Integer;
begin
  Parser := TOSWParserEx.Create;
  Node := Parser.AddSection(nil, '', '', '');
  Node := Node.AddChild('Positions');
  for I := 0 to Positions.Count - 1 do
  begin
    Item := Node.AddChild('*');
    Item.WriteAsAffineVector('Pos', Positions[I], 3);
  end;
  Parser.SaveToFile(FileName);
  Parser.Free;
  RefreshListBoxPositions;
end;
{ @end $747D98 }

{ @routine $747EA8 TDecalConnectionForm_RefreshListBoxPositions }
procedure TDecalConnectionForm.RefreshListBoxPositions;
var
  I: Integer;
  S: AnsiString;
begin
  ListBoxPositions.Clear;
  for I := 0 to Positions.Count - 1 do
  begin
    S := '(' + FloatToStr(Positions[I][0]) + ' ; ' + FloatToStr(Positions[I][2]) + ')';
    ListBoxPositions.AddItem(S, nil);
  end;
end;
{ @end $747EA8 }

{ @routine $747FCC TDecalConnectionForm_RefreshListBoxDecals }
procedure TDecalConnectionForm.RefreshListBoxDecals;
var
  I: Integer;
  Sets: TXDecalSetList;
begin
  ListBoxDecals.Clear;
  Sets := TXProject(Project).DecalSetManager.DecalSetList;
  for I := 0 to Sets.Count - 1 do
    ListBoxDecals.AddItem(Sets.GetDecalSet(I).Name, nil);
end;
{ @end $747FCC }

{ @routine $748028 TDecalConnectionForm_ButtonLoadPositionsClick }
procedure TDecalConnectionForm.ButtonLoadPositionsClick(Sender: TObject);
begin
  LoadPositions(TXProject(Project).GlobalMapGen.DecalPositionsFileName);
end;
{ @end $748028 }

{ @routine $748040 TDecalConnectionForm_ButtonSavePositionsClick }
procedure TDecalConnectionForm.ButtonSavePositionsClick(Sender: TObject);
begin
  SavePositions(TXProject(Project).GlobalMapGen.DecalPositionsFileName);
end;
{ @end $748040 }

{ @routine $748058 TDecalConnectionForm_ButtonEditClick }
procedure TDecalConnectionForm.ButtonEditClick(Sender: TObject);
var
  I: Integer;
  P: TAffineVector;
begin
  I := ListBoxPositions.ItemIndex;
  if I <> -1 then
  begin
    P := AffineVectorMake(StrToFloat(EditX.Text), 0, StrToFloat(EditZ.Text));
    Positions[I] := P;
    RefreshListBoxPositions;
  end;
end;
{ @end $748058 }

{ @routine $748110 TDecalConnectionForm_ListBoxPositionsClick }
procedure TDecalConnectionForm.ListBoxPositionsClick(Sender: TObject);
var
  I: Integer;
begin
  I := ListBoxPositions.ItemIndex;
  if I <> -1 then
  begin
    EditX.Text := FloatToStr(Positions[I][0]);
    EditZ.Text := FloatToStr(Positions[I][2]);
  end;
end;
{ @end $748110 }

{ @routine $7481D0 TDecalConnectionForm_ButtonAddClick }
procedure TDecalConnectionForm.ButtonAddClick(Sender: TObject);
var
  P: TAffineVector;
begin
  if (EditX.Text <> '') and (EditZ.Text <> '') then
  begin
    P := AffineVectorMake(StrToFloat(EditX.Text), 0, StrToFloat(EditZ.Text));
    Positions.Add(P);
    RefreshListBoxPositions;
  end;
end;
{ @end $7481D0 }

{ @routine $748298 TDecalConnectionForm_ButtonLoadDecalsClick }
procedure TDecalConnectionForm.ButtonLoadDecalsClick(Sender: TObject);
begin
  with TXProject(Project) do
    DecalSetManager.DecalSetList.LoadFromFile(Resources.DecalSetListFileName);
  RefreshListBoxDecals;
end;
{ @end $748298 }

{ @routine $7482C4 TDecalConnectionForm_ListBoxDecalsClick }
procedure TDecalConnectionForm.ListBoxDecalsClick(Sender: TObject);
var
  I: Integer;
begin
  I := ListBoxDecals.ItemIndex;
  if I <> -1 then DecalSet := TXProject(Project).DecalSetManager.DecalSetList.GetDecalSet(I);
end;
{ @end $7482C4 }

{ @routine $7482FC TDecalConnectionForm_ButtonPutDecalsClick }
procedure TDecalConnectionForm.ButtonPutDecalsClick(Sender: TObject);
begin
  if DecalSet <> nil then
  begin
    if SameRoad then TXProject(Project).GlobalMapGen.RandKey := RandKey;
    RandKey := TXProject(Project).GlobalMapGen.RandKey;
    with TXProject(Project) do
    begin
      DecalSetManager.BuildConnections(DecalSet.Name, Positions, nil, nil, False, False);
      RenderTree.HorizonRender.UpdateHorizonTexture;
    end;
  end;
end;
{ @end $7482FC }

{ @routine $748398 TDecalConnectionForm_ButtonClearDecalsClick }
procedure TDecalConnectionForm.ButtonClearDecalsClick(Sender: TObject);
begin
  TXProject(Project).DecalManager.Clear;
end;
{ @end $748398 }

{ @routine $7483B0 TDecalConnectionForm_ButtonDeletePositionClick }
procedure TDecalConnectionForm.ButtonDeletePositionClick(Sender: TObject);
var
  I: Integer;
begin
  I := ListBoxPositions.ItemIndex;
  if I <> -1 then
  begin
    Positions.Delete(I);
    RefreshListBoxPositions;
  end;
end;
{ @end $7483B0 }

{ @routine $7483DC TDecalConnectionForm_CheckBoxSameRoadClick }
procedure TDecalConnectionForm.CheckBoxSameRoadClick(Sender: TObject);
begin
  SameRoad := CheckBoxSameRoad.Checked;
end;
{ @end $7483DC }

end.
