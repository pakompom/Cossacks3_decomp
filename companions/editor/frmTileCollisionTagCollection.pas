unit frmTileCollisionTagCollection;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, ComCtrls, XCollisionTags, XTile;

type
  TTileCollisionTagCollectionForm = class(TForm) // @size $330
  published
    ListBoxTileBlockLibrary: TListBox; // @offset $2F8
    ButtonAdd: TButton; // @offset $2FC
    ButtonRemove: TButton; // @offset $300
    ListBoxTileCollisionTagCollection: TListBox; // @offset $304
    EditTag: TEdit; // @offset $308
    UpDownTag: TUpDown; // @offset $30C
    LabelTag: TLabel; // @offset $310
    ButtonSave: TButton; // @offset $314
    SaveDialog1: TSaveDialog; // @offset $318
    OpenDialog1: TOpenDialog; // @offset $31C
    ButtonSaveAs: TButton; // @offset $320
    ButtonLoad: TButton; // @offset $324
    procedure ButtonAddClick(Sender: TObject); // @addr $70620C
    procedure ButtonRemoveClick(Sender: TObject); // @addr $706388
    procedure ButtonSaveClick(Sender: TObject); // @addr $7063EC
    procedure EditTagChange(Sender: TObject); // @addr $706404
    procedure ListBoxTileCollisionTagCollectionClick(Sender: TObject); // @addr $706468
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $7064CC
    procedure ButtonLoadClick(Sender: TObject); // @addr $706538
  private
    FTags: TXTileCollisionTagCollection; // @offset $328
    FTiles: TXTileBlockLibrary; // @offset $32C
  public
    procedure RefreshTags; // @addr $70614C
    procedure SetTags(Value: TXTileCollisionTagCollection); // @addr $7061F4
    procedure SetTiles(Value: TXTileBlockLibrary); // @addr $706200
  end;

procedure ReleaseTileCollisionTagCollectionForm; // @addr $70610C
function TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm; // @addr $706128

var
  vTileCollisionTagCollectionForm: TTileCollisionTagCollectionForm; // @addr $A3A124

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseTileCollisionTagCollectionForm;
begin
  if vTileCollisionTagCollectionForm <> nil then
  begin
    vTileCollisionTagCollectionForm.Free;
    vTileCollisionTagCollectionForm := nil;
  end;
end;

function TileCollisionTagCollectionForm: TTileCollisionTagCollectionForm;
begin
  if vTileCollisionTagCollectionForm = nil then vTileCollisionTagCollectionForm := TTileCollisionTagCollectionForm.Create(nil);
  Result := vTileCollisionTagCollectionForm;
end;

procedure TTileCollisionTagCollectionForm.RefreshTags;
var
  I: Integer;
begin
  if FTiles <> nil then
  begin
    ListBoxTileBlockLibrary.Clear;
    for I := 0 to FTiles.Count - 1 do
      ListBoxTileBlockLibrary.Items.Add(FTiles.GetTileBlock(I).FTileBlockName);
  end;
  if FTags <> nil then
  begin
    ListBoxTileCollisionTagCollection.Clear;
    for I := 0 to FTags.Count - 1 do
      ListBoxTileCollisionTagCollection.Items.Add(FTags.GetTileCollisionTag(I).TileBlock);
  end;
end;

procedure TTileCollisionTagCollectionForm.SetTags(Value: TXTileCollisionTagCollection);
begin
  FTags := Value;
  RefreshTags;
end;

procedure TTileCollisionTagCollectionForm.SetTiles(Value: TXTileBlockLibrary);
begin
  FTiles := Value;
  RefreshTags;
end;

procedure TTileCollisionTagCollectionForm.ButtonAddClick(Sender: TObject);
var
  I, J: Integer;
  Found: Boolean;
begin
  if FTags <> nil then
  begin
    for I := 0 to ListBoxTileBlockLibrary.Count - 1 do
      if ListBoxTileBlockLibrary.Selected[I] then
      begin
        Found := False;
        for J := 0 to ListBoxTileCollisionTagCollection.Count - 1 do
          if SameText(ListBoxTileBlockLibrary.Items[I], ListBoxTileCollisionTagCollection.Items[J]) then
          begin
            Found := True;
            Break;
          end;
        if not Found then
        begin
          FTags.AddTileCollisionTag;
          FTags.GetTileCollisionTag(FTags.Count - 1).TileBlock := ListBoxTileBlockLibrary.Items[I];
          FTags.GetTileCollisionTag(FTags.Count - 1).Tag := 100;
        end;
      end;
  end;
  RefreshTags;
end;

procedure TTileCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject);
var
  I, J: Integer;
begin
  if FTags <> nil then
  begin
    I := 0;
    J := 0;
    while I < ListBoxTileCollisionTagCollection.Count do
    begin
      if ListBoxTileCollisionTagCollection.Selected[I] then FTags.Delete(J) else Inc(J);
      Inc(I);
    end;
    ListBoxTileCollisionTagCollection.DeleteSelected;
    RefreshTags;
  end;
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if FTags <> nil then FTags.SaveToFile(FTags.FileName);
end;

procedure TTileCollisionTagCollectionForm.EditTagChange(Sender: TObject);
var
  I: Integer;
begin
  if FTags <> nil then
    for I := 0 to ListBoxTileCollisionTagCollection.Count - 1 do
      if ListBoxTileCollisionTagCollection.Selected[I] then
        FTags.GetTileCollisionTag(I).Tag := UpDownTag.Position;
end;

procedure TTileCollisionTagCollectionForm.ListBoxTileCollisionTagCollectionClick(Sender: TObject);
begin
  if FTags <> nil then
  begin
    EditTag.OnChange := nil;
    UpDownTag.Position := FTags.GetTileCollisionTag(ListBoxTileCollisionTagCollection.ItemIndex).Tag;
    EditTag.OnChange := EditTagChange;
  end;
end;

procedure TTileCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FTags <> nil) and SaveDialog1.Execute then FTags.SaveToFile(SaveDialog1.FileName);
end;

procedure TTileCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject);
begin
  if (FTags <> nil) and OpenDialog1.Execute then
  begin
    FTags.LoadFromFile(OpenDialog1.FileName);
    RefreshTags;
  end;
end;

initialization
finalization
  ReleaseTileCollisionTagCollectionForm;
end.
