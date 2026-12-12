unit frmResource;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, Dialogs, XProject;

type
  TFormResource = class(TForm) // @size $428
  published
    LabelName: TLabel; // @offset $2F8
    EditName: TEdit; // @offset $2FC
    LabelRacesFileName: TLabel; // @offset $300
    EditRacesFileName: TEdit; // @offset $304
    LabelEnvironmentFileName: TLabel; // @offset $308
    EditEnvironmentFileName: TEdit; // @offset $30C
    LabelDecalCollectionFileName: TLabel; // @offset $310
    EditDecalCollectionFileName: TEdit; // @offset $314
    LabelDecalCollectionMaterialFileName: TLabel; // @offset $318
    EditDecalCollectionMaterialFileName: TEdit; // @offset $31C
    LabelButtonCollectionFileName: TLabel; // @offset $320
    EditButtonCollectionFileName: TEdit; // @offset $324
    LabelButtonCollectionMaterialFileName: TLabel; // @offset $328
    EditButtonCollectionMaterialFileName: TEdit; // @offset $32C
    LabelTileBlockLibraryFileName: TLabel; // @offset $330
    EditTileBlockLibraryFileName: TEdit; // @offset $334
    LabelCliffBlockSetLibraryFileName: TLabel; // @offset $338
    EditCliffBlockSetLibraryFileName: TEdit; // @offset $33C
    LabelCliffBlockSetLibraryMaterialsFileName: TLabel; // @offset $340
    EditCliffBlockSetLibraryMaterialsFileName: TEdit; // @offset $344
    LabelTerrainSetlibraryFileName: TLabel; // @offset $348
    EditTerrainSetlibraryFileName: TEdit; // @offset $34C
    LabelSeasonSetLibraryFileName: TLabel; // @offset $350
    EditSeasonSetLibraryFileName: TEdit; // @offset $354
    LabelSoundLibraryCollectionFileName: TLabel; // @offset $358
    EditSoundLibraryCollectionFileName: TEdit; // @offset $35C
    LabelSoundLibraryAmbientName: TLabel; // @offset $360
    EditSoundLibraryAmbientName: TEdit; // @offset $364
    LabelSoundLibraryVolumesName: TLabel; // @offset $368
    EditSoundLibraryVolumesName: TEdit; // @offset $36C
    LabelPFXCollectionFileName: TLabel; // @offset $370
    EditPFXCollectionFileName: TEdit; // @offset $374
    LabelMaterialLibraryInterfaceCollectionFileName: TLabel; // @offset $378
    EditMaterialLibraryInterfaceCollectionFileName: TEdit; // @offset $37C
    LabelLODActorLibraryFileName: TLabel; // @offset $380
    EditLODActorLibraryFileName: TEdit; // @offset $384
    ButtonRacesFileName: TButton; // @offset $388
    ButtonEnvironmentFileName: TButton; // @offset $38C
    ButtonDecalCollectionFileName: TButton; // @offset $390
    ButtonDecalCollectionMaterialFileName: TButton; // @offset $394
    ButtonButtonCollectionFileName: TButton; // @offset $398
    ButtonButtonCollectionMaterialFileName: TButton; // @offset $39C
    ButtonTileBlockLibraryFileName: TButton; // @offset $3A0
    ButtonCliffBlockSetLibraryFileName: TButton; // @offset $3A4
    ButtonCliffBlockSetLibraryMaterialsFileName: TButton; // @offset $3A8
    ButtonTerrainSetlibraryFileName: TButton; // @offset $3AC
    ButtonSeasonSetLibraryFileName: TButton; // @offset $3B0
    ButtonSoundLibraryCollectionFileName: TButton; // @offset $3B4
    ButtonPFXCollectionFileName: TButton; // @offset $3B8
    ButtonMaterialLibraryInterfaceCollectionFileName: TButton; // @offset $3BC
    ButtonLODActorLibraryFileName: TButton; // @offset $3C0
    LabelFileName: TLabel; // @offset $3C4
    LabelDirPath: TLabel; // @offset $3C8
    OpenDialog: TOpenDialog; // @offset $3CC
    SaveDialog: TSaveDialog; // @offset $3D0
    ButtonOpen: TButton; // @offset $3D4
    ButtonSave: TButton; // @offset $3D8
    LabelCursorCollectionFileName: TLabel; // @offset $3DC
    EditCursorCollectionFileName: TEdit; // @offset $3E0
    LabelFontCollectionFileName: TLabel; // @offset $3E4
    EditFontCollectionFileName: TEdit; // @offset $3E8
    ButtonEditFontCollectionFileName: TButton; // @offset $3EC
    ButtonEditCursorsCollectionFileName: TButton; // @offset $3F0
    LabelProgressBarCollectionFileName: TLabel; // @offset $3F4
    EditProgressBarCollectionFileName: TEdit; // @offset $3F8
    ButtonProgressBarCollectionFileName: TButton; // @offset $3FC
    LabelSelectionBrushFileName: TLabel; // @offset $400
    EditSelectionBrushFileName: TEdit; // @offset $404
    LabelStretchBrushFileName: TLabel; // @offset $408
    EditStretchBrushFileName: TEdit; // @offset $40C
    LabelArrowBrushFileName: TLabel; // @offset $410
    EditArrowBrushFileName: TEdit; // @offset $414
    LabelWaterLibraryFileName: TLabel; // @offset $418
    EditWaterLibraryFileName: TEdit; // @offset $41C
    ButtonReloadTileBlockLibraryFileName: TSpeedButton; // @offset $420
    procedure EditNameChange(Sender: TObject); // @addr $6FC278
    procedure EditRacesFileNameChange(Sender: TObject); // @addr $6FC2DC
    procedure ButtonRacesFileNameClick(Sender: TObject); // @addr $6FC398
    procedure EditEnvironmentFileNameChange(Sender: TObject); // @addr $6FC3CC
    procedure ButtonEnvironmentFileNameClick(Sender: TObject); // @addr $6FC488
    procedure EditDecalCollectionFileNameChange(Sender: TObject); // @addr $6FC4C0
    procedure ButtonDecalCollectionFileNameClick(Sender: TObject); // @addr $6FC57C
    procedure EditDecalCollectionMaterialFileNameChange(Sender: TObject); // @addr $6FC5C8
    procedure ButtonDecalCollectionMaterialFileNameClick(Sender: TObject); // @addr $6FC684
    procedure EditButtonCollectionFileNameChange(Sender: TObject); // @addr $6FC6D0
    procedure ButtonButtonCollectionFileNameClick(Sender: TObject); // @addr $6FC78C
    procedure EditButtonCollectionMaterialFileNameChange(Sender: TObject); // @addr $6FC7D8
    procedure ButtonButtonCollectionMaterialFileNameClick(Sender: TObject); // @addr $6FC894
    procedure EditTileBlockLibraryFileNameChange(Sender: TObject); // @addr $6FC8E0
    procedure ButtonTileBlockLibraryFileNameClick(Sender: TObject); // @addr $6FC99C
    procedure EditCliffBlockSetLibraryFileNameChange(Sender: TObject); // @addr $6FC9A4
    procedure ButtonCliffBlockSetLibraryFileNameClick(Sender: TObject); // @addr $6FCA60
    procedure EditCliffBlockSetLibraryMaterialsFileNameChange(Sender: TObject); // @addr $6FCA68
    procedure ButtonCliffBlockSetLibraryMaterialsFileNameClick(Sender: TObject); // @addr $6FCB24
    procedure EditTerrainSetlibraryFileNameChange(Sender: TObject); // @addr $6FCB2C
    procedure ButtonTerrainSetlibraryFileNameClick(Sender: TObject); // @addr $6FCBE8
    procedure EditSeasonSetLibraryFileNameChange(Sender: TObject); // @addr $6FCBF0
    procedure ButtonSeasonSetLibraryFileNameClick(Sender: TObject); // @addr $6FCCAC
    procedure EditSoundLibraryCollectionFileNameChange(Sender: TObject); // @addr $6FCCB4
    procedure ButtonSoundLibraryCollectionFileNameClick(Sender: TObject); // @addr $6FCD70
    procedure EditSoundLibraryAmbientNameChange(Sender: TObject); // @addr $6FCDA4
    procedure EditSoundLibraryVolumesNameChange(Sender: TObject); // @addr $6FCE00
    procedure EditPFXCollectionFileNameChange(Sender: TObject); // @addr $6FCE5C
    procedure ButtonPFXCollectionFileNameClick(Sender: TObject); // @addr $6FCF18
    procedure EditMaterialLibraryInterfaceCollectionFileNameChange(Sender: TObject); // @addr $6FCF4C
    procedure ButtonMaterialLibraryInterfaceCollectionFileNameClick(Sender: TObject); // @addr $6FD008
    procedure EditLODActorLibraryFileNameChange(Sender: TObject); // @addr $6FD034
    procedure ButtonLODActorLibraryFileNameClick(Sender: TObject); // @addr $6FD0F0
    procedure FormCreate(Sender: TObject); // @addr $6FD11C
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $6FD124
    procedure ButtonOpenClick(Sender: TObject); // @addr $6FD900
    procedure ButtonSaveClick(Sender: TObject); // @addr $6FD9B4
    procedure FormShow(Sender: TObject); // @addr $6FDA24
    procedure EditCursorCollectionFileNameChange(Sender: TObject); // @addr $6FDA2C
    procedure EditFontCollectionFileNameChange(Sender: TObject); // @addr $6FDB10
    procedure ButtonEditFontCollectionFileNameClick(Sender: TObject); // @addr $6FDBF4
    procedure ButtonEditCursorsCollectionFileNameClick(Sender: TObject); // @addr $6FDC44
    procedure EditProgressBarCollectionFileNameChange(Sender: TObject); // @addr $6FDC94
    procedure ButtonProgressBarCollectionFileNameClick(Sender: TObject); // @addr $6FDC98
    procedure EditSelectionBrushFileNameChange(Sender: TObject); // @addr $6FDC9C
    procedure EditStretchBrushFileNameChange(Sender: TObject); // @addr $6FDD60
    procedure EditArrowBrushFileNameChange(Sender: TObject); // @addr $6FDE24
    procedure EditWaterLibraryFileNameChange(Sender: TObject); // @addr $6FDEE8
    procedure ButtonReloadTileBlockLibraryFileNameClick(Sender: TObject); // @addr $6FDEEC
  private
    FProject: TXProject; // @offset $424
    procedure SetProject(Value: TXProject); // @addr $6FD1AC
  public
    property Project: TXProject read FProject write SetProject;
  end;

function FormResource: TFormResource; // @addr $6FC238
procedure ReleaseFormResource; // @addr $6FC25C

var
  vFormResource: TFormResource; // @addr $A3A0E4

implementation

uses XMisc, frmTools, frmRaceList, frmEnvironment, frmDecalCollection, frmMaterialLibrary,
  frmButtonCollection, frmSoundCollection, frmPFXManager, frmMaterialLibraryInterfaceCollection,
  frmLODActorLibrary, frmCursorCollection, frmFontCollection;

{$R *.dfm}

resourcestring
  SSaveProject = 'Save changes to project ?';

function FormResource: TFormResource;
begin
  if vFormResource = nil then vFormResource := TFormResource.Create(nil);
  Result := vFormResource;
end;

procedure ReleaseFormResource;
begin
  if vFormResource <> nil then
  begin
    vFormResource.Free;
    vFormResource := nil;
  end;
end;

procedure TFormResource.EditNameChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Resources.Name := EditName.Text;
end;

procedure TFormResource.EditRacesFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.RacesFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditRacesFileName.Text := FProject.Resources.RacesFileName;
  end;
end;

procedure TFormResource.ButtonRacesFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormRaceList.ClassRaces := FProject.Resources.Races;
    FormRaceList.ShowModal;
  end;
end;

procedure TFormResource.EditEnvironmentFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.EnvironmentFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditEnvironmentFileName.Text := FProject.Resources.EnvironmentFileName;
  end;
end;

procedure TFormResource.ButtonEnvironmentFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    EnvironmentForm.Environment := FProject.Resources.Environment;
    EnvironmentForm.ShowModal;
  end;
end;

procedure TFormResource.EditDecalCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.DecalCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditDecalCollectionFileName.Text := FProject.Resources.DecalCollectionFileName;
  end;
end;

procedure TFormResource.ButtonDecalCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormDecalCollection.DecalCollection := FProject.Resources.DecalCollection;
    FormDecalCollection.Filename := FProject.Resources.DecalCollectionFileName;
    FormDecalCollection.Show;
  end;
end;

procedure TFormResource.EditDecalCollectionMaterialFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.DecalCollectionMaterialFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditDecalCollectionMaterialFileName.Text := FProject.Resources.DecalCollectionMaterialFileName;
  end;
end;

procedure TFormResource.ButtonDecalCollectionMaterialFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibrary.Filename := FProject.Resources.DecalCollectionMaterialFileName;
    FormMaterialLibrary.ClassMaterialLibrary := FProject.Resources.DecalCollection.MaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormResource.EditButtonCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.ButtonCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditButtonCollectionFileName.Text := FProject.Resources.ButtonCollectionFileName;
  end;
end;

procedure TFormResource.ButtonButtonCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormButtonCollection.Filename := FProject.Resources.ButtonCollectionFileName;
    FormButtonCollection.ClassButtonCollection := FProject.Resources.ButtonCollection;
    FormButtonCollection.ShowModal;
  end;
end;

procedure TFormResource.EditButtonCollectionMaterialFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.ButtonCollectionMaterialFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditButtonCollectionMaterialFileName.Text := FProject.Resources.ButtonCollectionMaterialFileName;
  end;
end;

procedure TFormResource.ButtonButtonCollectionMaterialFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibrary.Filename := FProject.Resources.ButtonCollectionMaterialFileName;
    FormMaterialLibrary.ClassMaterialLibrary := FProject.Resources.ButtonCollection.MaterialLibraryInterface;
    FormMaterialLibrary.ShowModal;
  end;
end;

procedure TFormResource.EditTileBlockLibraryFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.TileBlockLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditTileBlockLibraryFileName.Text := FProject.Resources.TileBlockLibraryFileName;
  end;
end;

procedure TFormResource.ButtonTileBlockLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditCliffBlockSetLibraryFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.CliffBlockSetLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditCliffBlockSetLibraryFileName.Text := FProject.Resources.CliffBlockSetLibraryFileName;
  end;
end;

procedure TFormResource.ButtonCliffBlockSetLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditCliffBlockSetLibraryMaterialsFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.CliffBlockSetLibraryMaterialsFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditCliffBlockSetLibraryMaterialsFileName.Text := FProject.Resources.CliffBlockSetLibraryMaterialsFileName;
  end;
end;

procedure TFormResource.ButtonCliffBlockSetLibraryMaterialsFileNameClick(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditTerrainSetlibraryFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.TerrainSetlibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditTerrainSetlibraryFileName.Text := FProject.Resources.TerrainSetlibraryFileName;
  end;
end;

procedure TFormResource.ButtonTerrainSetlibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditSeasonSetLibraryFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.SeasonSetLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditSeasonSetLibraryFileName.Text := FProject.Resources.SeasonSetLibraryFileName;
  end;
end;

procedure TFormResource.ButtonSeasonSetLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditSoundLibraryCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.SoundLibraryCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditSoundLibraryCollectionFileName.Text := FProject.Resources.SoundLibraryCollectionFileName;
  end;
end;

procedure TFormResource.ButtonSoundLibraryCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormSoundCollection.ClassSoundCollection := FProject.Resources.SoundLibraryCollection;
    FormSoundCollection.ShowModal;
  end;
end;

procedure TFormResource.EditSoundLibraryAmbientNameChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Resources.SoundLibraryAmbientName := EditSoundLibraryAmbientName.Text;
end;

procedure TFormResource.EditSoundLibraryVolumesNameChange(Sender: TObject);
begin
  if FProject <> nil then FProject.Resources.SoundLibraryVolumesName := EditSoundLibraryVolumesName.Text;
end;

procedure TFormResource.EditPFXCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.PFXCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditPFXCollectionFileName.Text := FProject.Resources.PFXCollectionFileName;
  end;
end;

procedure TFormResource.ButtonPFXCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormPFXManager.PFXCollection := FProject.Resources.PFXCollection;
    FormPFXManager.ShowModal;
  end;
end;

procedure TFormResource.EditMaterialLibraryInterfaceCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.MaterialLibraryInterfaceCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditMaterialLibraryInterfaceCollectionFileName.Text := FProject.Resources.MaterialLibraryInterfaceCollectionFileName;
  end;
end;

procedure TFormResource.ButtonMaterialLibraryInterfaceCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormMaterialLibraryInterfaceCollection.Project := FProject;
    FormMaterialLibraryInterfaceCollection.ShowModal;
  end;
end;

procedure TFormResource.EditLODActorLibraryFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.LODActorLibraryFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditLODActorLibraryFileName.Text := FProject.Resources.LODActorLibraryFileName;
  end;
end;

procedure TFormResource.ButtonLODActorLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormLODActorLibrary.Project := FProject;
    FormLODActorLibrary.ShowModal;
  end;
end;

procedure TFormResource.FormCreate(Sender: TObject);
begin
  Project := nil;
end;

procedure TFormResource.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
    case MessageDlg(SSaveProject, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FProject.Resources.SaveToFile(FProject.Resources.FileName);
      mrCancel: Action := caNone;
    end;
end;

procedure TFormResource.SetProject(Value: TXProject);
begin
  FProject := nil;
  EditName.Enabled := False;
  EditRacesFileName.Enabled := False;
  EditEnvironmentFileName.Enabled := False;
  EditDecalCollectionFileName.Enabled := False;
  EditDecalCollectionMaterialFileName.Enabled := False;
  EditButtonCollectionFileName.Enabled := False;
  EditButtonCollectionMaterialFileName.Enabled := False;
  EditTileBlockLibraryFileName.Enabled := False;
  EditCliffBlockSetLibraryFileName.Enabled := False;
  EditCliffBlockSetLibraryMaterialsFileName.Enabled := False;
  EditTerrainSetlibraryFileName.Enabled := False;
  EditSeasonSetLibraryFileName.Enabled := False;
  EditSoundLibraryCollectionFileName.Enabled := False;
  EditSoundLibraryAmbientName.Enabled := False;
  EditSoundLibraryVolumesName.Enabled := False;
  EditPFXCollectionFileName.Enabled := False;
  EditMaterialLibraryInterfaceCollectionFileName.Enabled := False;
  EditLODActorLibraryFileName.Enabled := False;
  EditCursorCollectionFileName.Enabled := False;
  EditFontCollectionFileName.Enabled := False;
  EditSelectionBrushFileName.Enabled := False;
  EditStretchBrushFileName.Enabled := False;
  EditArrowBrushFileName.Enabled := False;
  EditWaterLibraryFileName.Enabled := False;
  EditName.Text := '';
  EditRacesFileName.Text := '';
  EditEnvironmentFileName.Text := '';
  EditDecalCollectionFileName.Text := '';
  EditDecalCollectionMaterialFileName.Text := '';
  EditButtonCollectionFileName.Text := '';
  EditButtonCollectionMaterialFileName.Text := '';
  EditTileBlockLibraryFileName.Text := '';
  EditCliffBlockSetLibraryFileName.Text := '';
  EditCliffBlockSetLibraryMaterialsFileName.Text := '';
  EditTerrainSetlibraryFileName.Text := '';
  EditSeasonSetLibraryFileName.Text := '';
  EditSoundLibraryCollectionFileName.Text := '';
  EditSoundLibraryAmbientName.Text := '';
  EditSoundLibraryVolumesName.Text := '';
  EditPFXCollectionFileName.Text := '';
  EditMaterialLibraryInterfaceCollectionFileName.Text := '';
  EditLODActorLibraryFileName.Text := '';
  EditCursorCollectionFileName.Text := '';
  EditFontCollectionFileName.Text := '';
  LabelFileName.Caption := '';
  LabelDirPath.Caption := '';
  EditSelectionBrushFileName.Text := '';
  EditStretchBrushFileName.Text := '';
  EditArrowBrushFileName.Text := '';
  EditWaterLibraryFileName.Text := '';
  ButtonRacesFileName.Enabled := False;
  ButtonEnvironmentFileName.Enabled := False;
  ButtonDecalCollectionFileName.Enabled := False;
  ButtonDecalCollectionMaterialFileName.Enabled := False;
  ButtonButtonCollectionFileName.Enabled := False;
  ButtonButtonCollectionMaterialFileName.Enabled := False;
  ButtonTileBlockLibraryFileName.Enabled := False;
  ButtonCliffBlockSetLibraryFileName.Enabled := False;
  ButtonCliffBlockSetLibraryMaterialsFileName.Enabled := False;
  ButtonTerrainSetlibraryFileName.Enabled := False;
  ButtonSeasonSetLibraryFileName.Enabled := False;
  ButtonSoundLibraryCollectionFileName.Enabled := False;
  ButtonPFXCollectionFileName.Enabled := False;
  ButtonMaterialLibraryInterfaceCollectionFileName.Enabled := False;
  ButtonLODActorLibraryFileName.Enabled := False;
  if Value <> nil then
  begin
    EditName.Enabled := True;
    EditRacesFileName.Enabled := True;
    EditEnvironmentFileName.Enabled := True;
    EditDecalCollectionFileName.Enabled := True;
    EditDecalCollectionMaterialFileName.Enabled := True;
    EditButtonCollectionFileName.Enabled := True;
    EditButtonCollectionMaterialFileName.Enabled := True;
    EditTileBlockLibraryFileName.Enabled := True;
    EditCliffBlockSetLibraryFileName.Enabled := True;
    EditCliffBlockSetLibraryMaterialsFileName.Enabled := True;
    EditTerrainSetlibraryFileName.Enabled := True;
    EditSeasonSetLibraryFileName.Enabled := True;
    EditSoundLibraryCollectionFileName.Enabled := True;
    EditSoundLibraryAmbientName.Enabled := True;
    EditSoundLibraryVolumesName.Enabled := True;
    EditPFXCollectionFileName.Enabled := True;
    EditMaterialLibraryInterfaceCollectionFileName.Enabled := True;
    EditLODActorLibraryFileName.Enabled := True;
    EditCursorCollectionFileName.Enabled := True;
    EditFontCollectionFileName.Enabled := True;
    EditSelectionBrushFileName.Enabled := True;
    EditStretchBrushFileName.Enabled := True;
    EditArrowBrushFileName.Enabled := True;
    EditWaterLibraryFileName.Enabled := True;
    EditName.Text := Value.Resources.Name;
    EditRacesFileName.Text := Value.Resources.RacesFileName;
    EditEnvironmentFileName.Text := Value.Resources.EnvironmentFileName;
    EditDecalCollectionFileName.Text := Value.Resources.DecalCollectionFileName;
    EditDecalCollectionMaterialFileName.Text := Value.Resources.DecalCollectionMaterialFileName;
    EditButtonCollectionFileName.Text := Value.Resources.ButtonCollectionFileName;
    EditButtonCollectionMaterialFileName.Text := Value.Resources.ButtonCollectionMaterialFileName;
    EditTileBlockLibraryFileName.Text := Value.Resources.TileBlockLibraryFileName;
    EditCliffBlockSetLibraryFileName.Text := Value.Resources.CliffBlockSetLibraryFileName;
    EditCliffBlockSetLibraryMaterialsFileName.Text := Value.Resources.CliffBlockSetLibraryMaterialsFileName;
    EditTerrainSetlibraryFileName.Text := Value.Resources.TerrainSetlibraryFileName;
    EditSeasonSetLibraryFileName.Text := Value.Resources.SeasonSetLibraryFileName;
    EditSoundLibraryCollectionFileName.Text := Value.Resources.SoundLibraryCollectionFileName;
    EditSoundLibraryAmbientName.Text := Value.Resources.SoundLibraryAmbientName;
    EditSoundLibraryVolumesName.Text := Value.Resources.SoundLibraryVolumesName;
    EditPFXCollectionFileName.Text := Value.Resources.PFXCollectionFileName;
    EditMaterialLibraryInterfaceCollectionFileName.Text := Value.Resources.MaterialLibraryInterfaceCollectionFileName;
    EditLODActorLibraryFileName.Text := Value.Resources.LODActorLibraryFileName;
    LabelFileName.Caption := Value.Resources.FileName;
    LabelDirPath.Caption := Value.Resources.DirPath;
    EditCursorCollectionFileName.Text := Value.Resources.CursorsFileName;
    EditFontCollectionFileName.Text := Value.Resources.FontCollectionFileName;
    TXFrmTools.SetValue(EditSelectionBrushFileName, Value.Resources.SelectionBrushFileName);
    TXFrmTools.SetValue(EditStretchBrushFileName, Value.Resources.StretchBrushFileName);
    TXFrmTools.SetValue(EditArrowBrushFileName, Value.Resources.ArrowBrushFileName);
    TXFrmTools.SetValue(EditWaterLibraryFileName, Value.Resources.WaterLibraryFileName);
    ButtonRacesFileName.Enabled := True;
    ButtonEnvironmentFileName.Enabled := True;
    ButtonDecalCollectionFileName.Enabled := True;
    ButtonDecalCollectionMaterialFileName.Enabled := True;
    ButtonButtonCollectionFileName.Enabled := True;
    ButtonButtonCollectionMaterialFileName.Enabled := True;
    ButtonTileBlockLibraryFileName.Enabled := True;
    ButtonCliffBlockSetLibraryFileName.Enabled := True;
    ButtonCliffBlockSetLibraryMaterialsFileName.Enabled := True;
    ButtonTerrainSetlibraryFileName.Enabled := True;
    ButtonSeasonSetLibraryFileName.Enabled := True;
    ButtonSoundLibraryCollectionFileName.Enabled := True;
    ButtonPFXCollectionFileName.Enabled := True;
    ButtonMaterialLibraryInterfaceCollectionFileName.Enabled := True;
    ButtonLODActorLibraryFileName.Enabled := True;
    FProject := Value;
  end;
end;

procedure TFormResource.ButtonOpenClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.FileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    Project := FProject;
  end;
end;

procedure TFormResource.ButtonSaveClick(Sender: TObject);
begin
  if (FProject <> nil) and SaveDialog.Execute then
    FProject.Resources.SaveToFile(SaveDialog.FileName);
end;

procedure TFormResource.FormShow(Sender: TObject);
begin
  if FProject <> nil then begin end;
end;

procedure TFormResource.EditCursorCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.CursorsFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditCursorCollectionFileName.OnChange := nil;
    EditCursorCollectionFileName.Text := FProject.Resources.CursorsFileName;
    EditCursorCollectionFileName.OnChange := EditCursorCollectionFileNameChange;
  end;
end;

procedure TFormResource.EditFontCollectionFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.FontCollectionFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    EditFontCollectionFileName.OnChange := nil;
    EditFontCollectionFileName.Text := FProject.Resources.FontCollectionFileName;
    EditFontCollectionFileName.OnChange := EditFontCollectionFileNameChange;
  end;
end;

procedure TFormResource.ButtonEditFontCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormFontCollection.FontCollection := FProject.Resources.FontCollection;
    FormFontCollection.FileName := FProject.Resources.FontCollectionFileName;
    FormFontCollection.Show;
  end;
end;

procedure TFormResource.ButtonEditCursorsCollectionFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FormCursorCollection.CursorCollection := FProject.Resources.CursorsCollection;
    FormCursorCollection.FileName := FProject.Resources.CursorsFileName;
    FormCursorCollection.Show;
  end;
end;

procedure TFormResource.EditProgressBarCollectionFileNameChange(Sender: TObject);
begin
end;

procedure TFormResource.ButtonProgressBarCollectionFileNameClick(Sender: TObject);
begin
end;

procedure TFormResource.EditSelectionBrushFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.SelectionBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXFrmTools.SetValue(EditSelectionBrushFileName, FProject.Resources.SelectionBrushFileName);
  end;
end;

procedure TFormResource.EditStretchBrushFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.StretchBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXFrmTools.SetValue(EditStretchBrushFileName, FProject.Resources.StretchBrushFileName);
  end;
end;

procedure TFormResource.EditArrowBrushFileNameChange(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.ArrowBrushFileName := OptimizeFilePath(Application.ExeName, OpenDialog.FileName);
    TXFrmTools.SetValue(EditArrowBrushFileName, FProject.Resources.ArrowBrushFileName);
  end;
end;

procedure TFormResource.EditWaterLibraryFileNameChange(Sender: TObject);
begin
end;

procedure TFormResource.ButtonReloadTileBlockLibraryFileNameClick(Sender: TObject);
begin
  if FProject <> nil then
  begin
    FProject.Resources.TileBlockLibrary.LoadFromFile(FProject.Resources.DirPath +
      FProject.Resources.TileBlockLibraryFileName, True);
    FProject.Terrain.Update;
  end;
end;

initialization
finalization
  ReleaseFormResource;
end.
