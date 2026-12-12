unit frmMapInfo;

interface

uses Classes, Forms, Controls, StdCtrls, XProject;

type
  TFormMapInfo = class(TForm) // @size $304
  published
    Memo: TMemo; // @offset $2F8
    ButtonRefresh: TButton; // @offset $2FC
    procedure ButtonRefreshClick(Sender: TObject); // @addr $7351C8
  private
    FProject: TXProject; // @offset $300
    procedure SetProject(Value: TXProject); // @addr $7343C8
  public
    procedure GetBaseInfo; // @addr $734568
    property Project: TXProject read FProject write SetProject;
  end;

function FormMapInfo(Project: TXProject): TFormMapInfo; // @addr $734394

var
  VFormMapInfo: TFormMapInfo; // @addr $A3A6FC

implementation

uses SysUtils, XPlayer, XGameObject, debug;

{$R *.dfm}

{ @routine $734394 FormMapInfo }
function FormMapInfo(Project: TXProject): TFormMapInfo;
begin
  if VFormMapInfo = nil then VFormMapInfo := TFormMapInfo.Create(nil);
  VFormMapInfo.Project := Project;
  Result := VFormMapInfo;
end;
{ @end $734394 }

{ @routine $7343C8 TFormMapInfo_SetProject }
procedure TFormMapInfo.SetProject(Value: TXProject);
begin
  FProject := Value;
  GetBaseInfo;
end;
{ @end $7343C8 }

{ @routine $734568 TFormMapInfo_GetBaseInfo }
procedure TFormMapInfo.GetBaseInfo;
var
  Names, Keys: TStringList;
  Counts: array of Integer;
  I, J, X, Y: Integer;
  LoadedActors, RequestedMaterials, AllocatedMaterials: Integer;
  DecalCount, DecalMaterials, ObjectCount, TileMaterials: Integer;
  Player: TXPlayer;

  procedure AddUniqMaterials(Obj: TXGameObject); // @addr $7343F8
  var
    Index: Integer;
  begin
    if Obj.GetLibMaterial <> nil then
    begin
      Index := Names.IndexOf(Obj.GetMaterialName);
      if Index = -1 then
      begin
        Names.Add(Obj.GetMaterialName);
        Keys.Add(Obj.GetLibMaterial.Material.Texture.Image.GetKeyName);
      end;
    end;
    for Index := 1 to Obj.GetCount - 1 do
      AddUniqMaterials(TXGameObject(Obj.Get(Index)));
  end;

  procedure IncUniqMaterials(Obj: TXGameObject); // @addr $7344D4
  var
    Index: Integer;
  begin
    if Obj.GetLibMaterial <> nil then
    begin
      Index := Names.IndexOf(Obj.GetMaterialName);
      Inc(Counts[Index]);
    end;
    for Index := 1 to Obj.GetCount - 1 do
      IncUniqMaterials(TXGameObject(Obj.Get(Index)));
  end;

begin
  Memo.Lines.Clear;
  if Project = nil then Exit;

  SetLength(Counts, Project.Terrain.HeightField.MaterialLibrary.Materials.Count);
  for I := 0 to Project.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
    Counts[I] := 0;

  LoadedActors := 0;
  RequestedMaterials := 0;
  AllocatedMaterials := 0;
  DecalMaterials := 0;
  TileMaterials := 0;
  for I := 0 to Project.Resource.LODActorLibrary.Count - 1 do
    if Project.Resource.LODActorLibrary.GetLibItems(I).LODActorLoaded then
      Inc(LoadedActors);
  for I := 0 to Project.Resource.MaterialLibraryInterfaceCollection.Count - 1 do
    for J := 0 to Project.Resource.MaterialLibraryInterfaceCollection.GetItems(I).
      MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
    begin
      if Project.Resource.MaterialLibraryInterfaceCollection.GetItems(I).
        MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(J).Requested then
        Inc(RequestedMaterials);
      if Project.Resource.MaterialLibraryInterfaceCollection.GetItems(I).
        MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(J).Material.Texture.IsHandleAllocated then
        Inc(AllocatedMaterials);
    end;

  ObjectCount := Project.SpacePartition.GetCount;
  DecalCount := Project.Resource.DecalManager.Count;
  for I := 0 to Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
    if Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).
      Material.Texture.IsHandleAllocated then
      Inc(DecalMaterials);

  for X := 0 to Project.Terrain.Width - 1 do
    for Y := 0 to Project.Terrain.Height - 1 do
      if Project.Terrain.HeightField.GetTileBlock(X, Y) <> nil then
        Inc(Counts[Project.Terrain.HeightField.GetTileBlock(X, Y).LibMatIndex]);

  Memo.Lines.Add('LODActor loaded: ' + IntToStr(LoadedActors));
  Memo.Lines.Add('Material requested: ' + IntToStr(RequestedMaterials));
  Memo.Lines.Add('Material allocated: ' + IntToStr(AllocatedMaterials));
  Memo.Lines.Add('Decal: ' + IntToStr(DecalCount));
  Memo.Lines.Add('Decal material: ' + IntToStr(DecalMaterials));
  Memo.Lines.Add('Total object: ' + IntToStr(ObjectCount));

  for I := 0 to Project.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
    if Counts[I] > 0 then Inc(TileMaterials);
  Memo.Lines.Add('Tile material: ' + IntToStr(TileMaterials));
  Memo.Lines.Add('');
  Memo.Lines.Add('Tiles by materials');
  for I := 0 to Project.Terrain.HeightField.MaterialLibrary.Materials.Count - 1 do
    if Counts[I] > 0 then
      Memo.Lines.Add(Project.Terrain.HeightField.MaterialLibrary.Materials.GetItems(I).Name +
        ': ' + IntToStr(Counts[I]) + ': ' +
        Project.Terrain.HeightField.MaterialLibrary.Materials.GetItems(I).Material.Texture.Image.GetKeyName);

  Memo.Lines.Add('');
  Memo.Lines.Add('Decals by materials');
  SetLength(Counts, Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count);
  for I := 0 to Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
    Counts[I] := 0;
  for I := 0 to Project.Resource.DecalManager.Count - 1 do
    if Project.Resource.DecalManager.GetDecal(I).Material.LibMaterial <> nil then
      Inc(Counts[Project.Resource.DecalManager.GetDecal(I).Material.LibMaterial.Index])
    else
      eLog('Decal ' + Project.Resource.DecalManager.GetDecal(I).Name + ': warning invalid material');
  for I := 0 to Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.Count - 1 do
    if Counts[I] > 0 then
      Memo.Lines.Add(Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).Name +
        ': ' + IntToStr(Counts[I]) + ': ' +
        Project.Resource.DecalCollection.MaterialLibraryInterface.MaterialLibrary.Materials.GetItems(I).
          Material.Texture.Image.GetKeyName);

  Keys := TStringList.Create;
  Names := TStringList.Create;
  Memo.Lines.Add('');
  Memo.Lines.Add('Objects by players\materials');
  for I := 0 to Project.Players.Count - 1 do
  begin
    Keys.Clear;
    Names.Clear;
    Player := Project.Players.GetPlayer(I);
    Memo.Lines.Add('');
    Memo.Lines.Add('Player: ' + Player.FCurrentPlayerName);
    for J := 0 to Player.CountOfGameObject - 1 do
      AddUniqMaterials(Player.GetGameObject(J));
    SetLength(Counts, Names.Count);
    for J := 0 to Names.Count - 1 do Counts[J] := 0;
    for J := 0 to Player.CountOfGameObject - 1 do
      IncUniqMaterials(Player.GetGameObject(J));
    for J := 0 to Names.Count - 1 do
      Memo.Lines.Add(Names[J] + ': ' + IntToStr(Counts[J]) + ': ' + Keys[J]);
  end;
  Keys.Free;
  Names.Free;
  Counts := nil;
end;
{ @end $734568 }

{ @routine $7351C8 TFormMapInfo_ButtonRefreshClick }
procedure TFormMapInfo.ButtonRefreshClick(Sender: TObject);
begin
  GetBaseInfo;
end;
{ @end $7351C8 }

end.
