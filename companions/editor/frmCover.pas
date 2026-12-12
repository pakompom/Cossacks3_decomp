unit frmCover;

interface

uses Classes, Controls, Dialogs, Forms, StdCtrls, XCover, XProject;

type
  TFormCover = class(TForm) // @size $328
  published
    ButtonOpenCoverLibrary: TButton; // @offset $2F8
    ButtonOpenMeshLibrary: TButton; // @offset $2FC
    ButtonOpenMaterialLibrary: TButton; // @offset $300
    ButtonOpenCoverManager: TButton; // @offset $304
    ButtonEditMaterialLibrary: TButton; // @offset $308
    OpenDialog: TOpenDialog; // @offset $30C
    EditTile: TEdit; // @offset $310
    LabelTile: TLabel; // @offset $314
    MemoTileInfo: TMemo; // @offset $318
    ButtonGetTileInfo: TButton; // @offset $31C
    ButtonGetFullInfo: TButton; // @offset $320
    procedure ButtonEditMaterialLibraryClick(Sender: TObject); // @addr $72EEDC
    procedure ButtonOpenCoverManagerClick(Sender: TObject); // @addr $72EF10
    procedure ButtonOpenMaterialLibraryClick(Sender: TObject); // @addr $72EF80
    procedure ButtonOpenMeshLibraryClick(Sender: TObject); // @addr $72F080
    procedure ButtonOpenCoverLibraryClick(Sender: TObject); // @addr $72F12C
    procedure ButtonGetTileInfoClick(Sender: TObject); // @addr $72F1D8
    procedure ButtonGetFullInfoClick(Sender: TObject); // @addr $730164
  private
    FProject: TXProject; // @offset $324
    function GetCoverManager: TXCoverManager; // @addr $730184
  public
    property Project: TXProject read FProject write FProject;
    property CoverManager: TXCoverManager read GetCoverManager;
  end;

function FormCover: TFormCover; // @addr $72EE9C
procedure ReleaseFormCover; // @addr $72EEC0

var
  VFormCover: TFormCover; // @addr $A3A6D4

implementation

uses SysUtils, OSWSerializer, frmOSWMaterialLibrary;

{$R *.dfm}

function FormCover: TFormCover;
begin
  if VFormCover = nil then VFormCover := TFormCover.Create(nil);
  Result := VFormCover;
end;

procedure ReleaseFormCover;
begin
  if VFormCover <> nil then
  begin
    VFormCover.Free;
    VFormCover := nil;
  end;
end;

procedure TFormCover.ButtonEditMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(CoverManager) then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := CoverManager.MatLib;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TFormCover.ButtonOpenCoverManagerClick(Sender: TObject);
begin
  if Assigned(CoverManager) and OpenDialog.Execute then CoverManager.LoadFromTextFile(OpenDialog.FileName);
end;

procedure TFormCover.ButtonOpenMaterialLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if Assigned(CoverManager) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.GetSection(0)) then
    begin
      CoverManager.MatLibFile := Parser.GetSection(0).ReadAsString('MatLibFile', '');
      CoverManager.MatLib.LoadFromTextFile(CoverManager.MatLibFile);
    end;
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonOpenMeshLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if Assigned(CoverManager) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.GetSection(0)) then
      CoverManager.CoverMeshLibrary.FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonOpenCoverLibraryClick(Sender: TObject);
var
  Parser: TOSWParserEx;
begin
  if Assigned(CoverManager) and OpenDialog.Execute then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(OpenDialog.FileName);
    if Assigned(Parser.GetSection(0)) then
      CoverManager.CoverLibrary.FromParserStruct(Parser.GetSection(0));
    Parser.Destroy;
  end;
end;

procedure TFormCover.ButtonGetTileInfoClick(Sender: TObject);
var
  MatName: string;
  MatIndex: Integer;
  ObjLibrary: TXCoverObjLibrary;
  CoverObj: TXCoverObj;
  I, J, K: Integer;
  MeshIndex: Integer;
  CoverMesh: TXCoverMesh;
  LOD: TXLODData;
begin
  if Assigned(CoverManager) then
  begin
    MemoTileInfo.Lines.Clear;
    MemoTileInfo.Lines.Add('Current view statistic');
    MemoTileInfo.Lines.Add('RenderMeshCount : ' + IntToStr(CoverManager.CoverMeshLibrary.ObjectsRendered));
    MemoTileInfo.Lines.Add('RenderTrisCount : ' + IntToStr(CoverManager.CoverMeshLibrary.TrianglesRendered));
    MatName := EditTile.Text;
    MatIndex := Project.RenderTree.Terrain.HeightField.MaterialLibrary.Materials.GetIndexMaterialByName(MatName);
    if (MatIndex >= 0) and (MatIndex < Project.RenderTree.Terrain.HeightField.MaterialLibrary.Materials.Count) then
    begin
      if MatIndex < CoverManager.CoverLibrary.Count then ObjLibrary := CoverManager.CoverLibrary.Get(MatIndex)
      else ObjLibrary := nil;
      if Assigned(ObjLibrary) then
      begin
        MemoTileInfo.Lines.Add('');
        MemoTileInfo.Lines.Add('LibMaterialName=' + MatName);
        MemoTileInfo.Lines.Add('LibMaterialIndex=' + IntToStr(MatIndex) +
          ' (Index of Tiles structure in the cover parser data)');
        MemoTileInfo.Lines.Add('coverobjlibrary.Count = ' + IntToStr(ObjLibrary.Count));
        if ObjLibrary.Count = 0 then MemoTileInfo.Lines.Add('Error : Empty coverobjlibrary data');
        for I := 0 to ObjLibrary.Count - 1 do
        begin
          CoverObj := ObjLibrary.Get(I);
          MemoTileInfo.Lines.Add('CoverObj Index : ' + IntToStr(I));
          MemoTileInfo.Lines.Add('coverobj.MaxFreq = ' + FloatToStr(CoverObj.MaxFreq));
          MemoTileInfo.Lines.Add('coverobj.MinFreq = ' + FloatToStr(CoverObj.MinFreq));
          MemoTileInfo.Lines.Add('coverobj.LerpPower = ' + FloatToStr(CoverObj.LerpPower));
          MemoTileInfo.Lines.Add('coverobj.Depth = ' + FloatToStr(CoverObj.Depth));
          MemoTileInfo.Lines.Add('coverobj.Rand = ' + FloatToStr(CoverObj.Rand));
          MemoTileInfo.Lines.Add('coverobj.Season = ' + IntToStr(CoverObj.Season));
          MemoTileInfo.Lines.Add('coverobj.MeshIndices.Count = ' + IntToStr(CoverObj.MeshIndices.Count));
          if CoverObj.MeshIndices.Count = 0 then MemoTileInfo.Lines.Add('Error : Empty MeshIndices data');
          for J := 0 to CoverObj.MeshIndices.Count - 1 do
          begin
            MeshIndex := CoverObj.MeshIndices.Get(J);
            MemoTileInfo.Lines.Add('coverobj.MeshIndices[]=' + IntToStr(MeshIndex));
            if (MeshIndex >= 0) and (MeshIndex < CoverManager.CoverMeshLibrary.Count) then
            begin
              CoverMesh := CoverManager.CoverMeshLibrary.Get(MeshIndex);
              MemoTileInfo.Lines.Add('covermesh.DMax=' + FloatToStr(CoverMesh.DMax));
              MemoTileInfo.Lines.Add('covermesh.FadeScale=' + BoolToStr(CoverMesh.FadeScale, True));
              MemoTileInfo.Lines.Add('covermesh.FadeDMin=' + FloatToStr(CoverMesh.FadeDMin));
              MemoTileInfo.Lines.Add('covermesh.FadePower=' + FloatToStr(CoverMesh.FadePower));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleX=' + FloatToStr(CoverMesh.FadeMaxScaleX));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleX=' + FloatToStr(CoverMesh.FadeMinScaleX));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleY=' + FloatToStr(CoverMesh.FadeMaxScaleY));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleY=' + FloatToStr(CoverMesh.FadeMinScaleY));
              MemoTileInfo.Lines.Add('covermesh.FadeMaxScaleZ=' + FloatToStr(CoverMesh.FadeMaxScaleZ));
              MemoTileInfo.Lines.Add('covermesh.FadeMinScaleZ=' + FloatToStr(CoverMesh.FadeMinScaleZ));
              MemoTileInfo.Lines.Add('covermesh.LODDataList.Count = ' + IntToStr(CoverMesh.LODs.Count));
              if CoverMesh.LODs.Count = 0 then MemoTileInfo.Lines.Add('Error : Empty LODDataList data');
              for K := 0 to CoverMesh.LODs.Count - 1 do
              begin
                LOD := CoverMesh.LODs.Get(K);
                MemoTileInfo.Lines.Add('covermesh.LODData[].FileName = ' + LOD.FileName);
              end;
            end
            else
              MemoTileInfo.Lines.Add('Error : Invalid mesh index');
          end;
          MemoTileInfo.Lines.Add('coverobj.MaterialIndices.Count = ' + IntToStr(CoverObj.MaterialIndices.Count));
          if CoverObj.MaterialIndices.Count = 0 then MemoTileInfo.Lines.Add('Error : Empty MaterialIndices data');
          for J := 0 to CoverObj.MaterialIndices.Count - 1 do
          begin
            MatIndex := CoverObj.MaterialIndices.Get(J);
            MemoTileInfo.Lines.Add('coverobj.MaterialIndices[]=' + IntToStr(MatIndex));
          end;
        end;
      end
      else
        MemoTileInfo.Lines.Add('Error in CoverLibrary (Does not exists index of Tiles structure in the cover parser data) : LibMaterialName=' +
          MatName + ' LibMaterialIndex=' + IntToStr(MatIndex));
    end
    else
      MemoTileInfo.Lines.Add('Error in MaterialLibrary (Does not exists) : LibMaterialName=' + MatName);
  end;
end;

procedure TFormCover.ButtonGetFullInfoClick(Sender: TObject);
begin
  if Assigned(CoverManager) then ButtonGetTileInfoClick(Sender);
end;

function TFormCover.GetCoverManager: TXCoverManager;
begin
  if Assigned(Project) then Result := Project.Map.CoverManager else Result := nil;
end;

initialization
finalization
  ReleaseFormCover;

end.
