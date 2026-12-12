unit frmCollision;

interface

uses Classes, Forms, Controls, StdCtrls, XMap;

type
  TCollisionForm = class(TForm) // @size $318
  published
    ButtonClearWorld: TButton; // @offset $2F8
    ButtonTileCollisionTag: TButton; // @offset $2FC
    ButtonAngleCollisionTag: TButton; // @offset $300
    Button1: TButton; // @offset $304
    CheckBoxWorldView: TCheckBox; // @offset $308
    EditOffset: TEdit; // @offset $30C
    LabelOffset: TLabel; // @offset $310
    procedure ButtonClearWorldClick(Sender: TObject); // @addr $71A3C8
    procedure ButtonTileCollisionTagClick(Sender: TObject); // @addr $71A3DC
    procedure ButtonAngleCollisionTagClick(Sender: TObject); // @addr $71A42C
    procedure Button1Click(Sender: TObject); // @addr $71A464
    procedure CheckBoxWorldViewClick(Sender: TObject); // @addr $71A47C
    procedure EditOffsetChange(Sender: TObject); // @addr $71A4B0
  private
    FMap: TXMap; // @offset $314
  public
    property Map: TXMap read FMap write FMap;
  end;

procedure ReleaseCollisionForm; // @addr $71A388
function CollisionForm: TCollisionForm; // @addr $71A3A4

var
  vCollisionForm: TCollisionForm; // @addr $A3A178

implementation

uses SysUtils, XProject, frmTileCollisionTagCollection, frmAngleCollisionTagCollection;

{$R *.dfm}

procedure ReleaseCollisionForm;
begin
  if vCollisionForm <> nil then
  begin
    vCollisionForm.Free;
    vCollisionForm := nil;
  end;
end;

function CollisionForm: TCollisionForm;
begin
  if vCollisionForm = nil then vCollisionForm := TCollisionForm.Create(nil);
  Result := vCollisionForm;
end;

procedure TCollisionForm.ButtonClearWorldClick(Sender: TObject);
begin
  if FMap <> nil then FMap.World.ClearTags;
end;

procedure TCollisionForm.ButtonTileCollisionTagClick(Sender: TObject);
begin
  if FMap <> nil then
  begin
    TileCollisionTagCollectionForm.SetTiles(FMap.Resource.TileBlockLibrary);
    TileCollisionTagCollectionForm.SetTags(FMap.Resource.TileCollisionTagCollection);
    TileCollisionTagCollectionForm.Show;
  end;
end;

procedure TCollisionForm.ButtonAngleCollisionTagClick(Sender: TObject);
begin
  if FMap <> nil then
  begin
    AngleCollisionTagCollectionForm.SetTags(FMap.Resource.AngleCollisionTagCollection);
    AngleCollisionTagCollectionForm.Show;
  end;
end;

procedure TCollisionForm.Button1Click(Sender: TObject);
begin
  if FMap <> nil then FMap.World.UpdateMapData(FMap);
end;

procedure TCollisionForm.CheckBoxWorldViewClick(Sender: TObject);
begin
  if FMap <> nil then FMap.RenderTree.WorldViewer.Visible := CheckBoxWorldView.Checked;
end;

procedure TCollisionForm.EditOffsetChange(Sender: TObject);
var
  Offset: Extended;
begin
  if TryStrToFloat(EditOffset.Text, Offset) then
    TXProject(FMap.Project).RenderTree.WorldViewer.Offset := Offset;
end;

initialization
finalization
  ReleaseCollisionForm;
end.
