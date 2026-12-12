unit frmLODActorLibrary;

interface

uses Classes, Controls, Forms, StdCtrls, Dialogs, XProject, XLODActorLibrary;

type
  TFormLODActorLibrary = class(TForm) // @size $35C
  published
    ListBoxLODActorLibrary: TListBox; // @offset $2F8
    LabelLODActorName: TLabel; // @offset $2FC
    EditLODActorName: TEdit; // @offset $300
    LabelLODActorFileName: TLabel; // @offset $304
    EditLODActorFileName: TEdit; // @offset $308
    LabelMaterialLibraryInterfaceName: TLabel; // @offset $30C
    EditMaterialLibraryInterfaceName: TEdit; // @offset $310
    ButtonLODActor: TButton; // @offset $314
    ButtonMaterialLibraryInterface: TButton; // @offset $318
    CheckBoxLODActorLoaded: TCheckBox; // @offset $31C
    ButtonAdd: TButton; // @offset $320
    ButtonRemove: TButton; // @offset $324
    ButtonOpen: TButton; // @offset $328
    ButtonSave: TButton; // @offset $32C
    OpenDialog: TOpenDialog; // @offset $330
    SaveDialog: TSaveDialog; // @offset $334
    ButtonReload: TButton; // @offset $338
    CheckBoxImpFBO: TCheckBox; // @offset $33C
    CheckBoxImpPerpCorr: TCheckBox; // @offset $340
    CheckBoxImpMipMap: TCheckBox; // @offset $344
    CheckBoxImpMoreCoronas: TCheckBox; // @offset $348
    ButtonFullReload: TButton; // @offset $34C
    CheckBoxImpRotated: TCheckBox; // @offset $350
    CheckBoxImpLocalLighting: TCheckBox; // @offset $354
    procedure EditLODActorNameChange(Sender: TObject); // @addr $6F7740
    procedure EditLODActorFileNameChange(Sender: TObject); // @addr $6F77A4
    procedure EditMaterialLibraryInterfaceNameChange(Sender: TObject); // @addr $6F7808
    procedure ButtonLODActorClick(Sender: TObject); // @addr $6F786C
    procedure ButtonMaterialLibraryInterfaceClick(Sender: TObject); // @addr $6F7914
    procedure ButtonAddClick(Sender: TObject); // @addr $6F79C0
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6F7AA8
    procedure ButtonOpenClick(Sender: TObject); // @addr $6F7B6C
    procedure ButtonSaveClick(Sender: TObject); // @addr $6F7BF0
    procedure ListBoxLODActorLibraryClick(Sender: TObject); // @addr $6F7C64
    procedure FormClose(Sender: TObject; var Action: TCloseAction); // @addr $6F7D5C
    procedure FormCreate(Sender: TObject); // @addr $6F7DF0
    procedure FormShow(Sender: TObject); // @addr $6F7FFC
    procedure ButtonReloadClick(Sender: TObject); // @addr $6F8004
    procedure CheckBoxImpFBOClick(Sender: TObject); // @addr $6F8218
    procedure ButtonFullReloadClick(Sender: TObject); // @addr $6F80D4
    procedure CheckBoxImpMipMapClick(Sender: TObject); // @addr $6F82E0
    procedure CheckBoxImpPerpCorrClick(Sender: TObject); // @addr $6F83D0
    procedure CheckBoxImpMoreCoronasClick(Sender: TObject); // @addr $6F84C0
    procedure CheckBoxImpRotatedClick(Sender: TObject); // @addr $6F8668
    procedure CheckBoxImpLocalLightingClick(Sender: TObject); // @addr $6F8758
  private
    FProject: TXProject; // @offset $358
    procedure SetProject(Value: TXProject); // @addr $6F7DF8
    function GetSelected: TXLODActorLibItem; // @addr $6F7F24
    procedure UpdateList; // @addr $6F7F58
  published
    property Project: TXProject read FProject write SetProject;
    property Selected: TXLODActorLibItem read GetSelected;
  end;

function FormLODActorLibrary: TFormLODActorLibrary; // @addr $6F7700
procedure ReleaseFormLODActorLibrary; // @addr $6F7724

var
  vFormLODActorLibrary: TFormLODActorLibrary; // @addr $A3A0C0

implementation

uses SysUtils, OSWImposter, OSWMisc, XResource, XLODActor, XPlayer, XGameObject,
  frmMaterialLibrary, formActorEdit;

{$R *.dfm}

resourcestring
  SSaveProject = 'Save changes to project ?';

function FormLODActorLibrary: TFormLODActorLibrary;
begin
  if vFormLODActorLibrary = nil then vFormLODActorLibrary := TFormLODActorLibrary.Create(nil);
  Result := vFormLODActorLibrary;
end;

procedure ReleaseFormLODActorLibrary;
begin
  if vFormLODActorLibrary <> nil then
  begin
    vFormLODActorLibrary.Free;
    vFormLODActorLibrary := nil;
  end;
end;

procedure TFormLODActorLibrary.EditLODActorNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.LibActorName := EditLODActorName.Text;
end;

procedure TFormLODActorLibrary.EditLODActorFileNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.LODActorFileName := EditLODActorFileName.Text;
end;

procedure TFormLODActorLibrary.EditMaterialLibraryInterfaceNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.MaterialLibraryInterfaceName := EditMaterialLibraryInterfaceName.Text;
end;

procedure TFormLODActorLibrary.ButtonLODActorClick(Sender: TObject);
begin
  if (Selected <> nil) and (Selected.LODActor <> nil) then
    if not Selected.LODActorLoaded then
    begin
      Selected.LODActorLoaded := True;
      FormEditActor.ClassLODActor := Selected.LODActor;
      FormEditActor.ShowModal;
      FormEditActor.ClassLODActor := nil;
      Selected.LODActorLoaded := False;
    end
    else
    begin
      FormEditActor.ClassLODActor := Selected.LODActor;
      FormEditActor.ShowModal;
    end;
end;

procedure TFormLODActorLibrary.ButtonMaterialLibraryInterfaceClick(Sender: TObject);
begin
  if (Selected <> nil) and (Selected.MaterialLibraryInterface <> nil) then
    if not Selected.LODActorLoaded then
    begin
      Selected.LODActorLoaded := True;
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
      FormMaterialLibrary.ClassMaterialLibrary := nil;
      Selected.LODActorLoaded := False;
    end
    else
    begin
      FormMaterialLibrary.ClassMaterialLibrary := Selected.MaterialLibraryInterface;
      FormMaterialLibrary.ShowModal;
    end;
end;

procedure TFormLODActorLibrary.ButtonAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if FProject <> nil then
  begin
    S := 'LODActorName' + IntToStr(FProject.Resources.LODActorLibrary.Count);
    if InputQuery('Input Box', 'Prompt', S) then
    begin
      FProject.Resources.LODActorLibrary.Add.LibActorName := S;
      UpdateList;
    end;
  end;
end;

procedure TFormLODActorLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FProject.Resources.LODActorLibrary.Delete(Selected.Index);
    UpdateList;
    EditLODActorName.Text := '';
    EditLODActorName.Enabled := False;
    EditLODActorFileName.Text := '';
    EditLODActorFileName.Enabled := False;
    EditMaterialLibraryInterfaceName.Text := '';
    EditMaterialLibraryInterfaceName.Enabled := False;
    CheckBoxLODActorLoaded.Checked := False;
    ButtonLODActor.Enabled := False;
    ButtonMaterialLibraryInterface.Enabled := False;
    ButtonRemove.Enabled := False;
  end;
end;

procedure TFormLODActorLibrary.ButtonOpenClick(Sender: TObject);
begin
  if (FProject <> nil) and OpenDialog.Execute then
  begin
    FProject.Resources.LODActorLibrary.LoadFromFile(OpenDialog.FileName);
    SetProject(FProject);
  end;
end;

procedure TFormLODActorLibrary.ButtonSaveClick(Sender: TObject);
begin
  if (FProject <> nil) and SaveDialog.Execute then
    FProject.Resources.LODActorLibrary.SaveToFile(SaveDialog.FileName);
end;

procedure TFormLODActorLibrary.ListBoxLODActorLibraryClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    EditLODActorName.Text := Selected.LibActorName;
    EditLODActorFileName.Text := Selected.LODActorFileName;
    EditMaterialLibraryInterfaceName.Text := Selected.MaterialLibraryInterfaceName;
    CheckBoxLODActorLoaded.Checked := Selected.LODActorLoaded;
    ButtonRemove.Enabled := True;
    EditLODActorName.Enabled := True;
    EditLODActorFileName.Enabled := True;
    EditMaterialLibraryInterfaceName.Enabled := True;
    ButtonLODActor.Enabled := True;
    ButtonMaterialLibraryInterface.Enabled := True;
  end;
end;

procedure TFormLODActorLibrary.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if FProject <> nil then
    case MessageDlg(SSaveProject, mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
      mrYes: FProject.Resources.LODActorLibrary.SaveToFile(FProject.Resources.FLODActorLibraryFileName);
      mrCancel: Action := caNone;
    end;
end;

procedure TFormLODActorLibrary.FormCreate(Sender: TObject);
begin
  SetProject(nil);
end;

procedure TFormLODActorLibrary.SetProject(Value: TXProject);
begin
  FProject := nil;
  ListBoxLODActorLibrary.Clear;
  EditLODActorName.Text := '';
  EditLODActorFileName.Text := '';
  EditMaterialLibraryInterfaceName.Text := '';
  CheckBoxLODActorLoaded.Checked := False;
  ListBoxLODActorLibrary.Enabled := False;
  EditLODActorName.Enabled := False;
  EditLODActorFileName.Enabled := False;
  EditMaterialLibraryInterfaceName.Enabled := False;
  CheckBoxLODActorLoaded.Enabled := False;
  ButtonLODActor.Enabled := False;
  ButtonMaterialLibraryInterface.Enabled := False;
  ButtonAdd.Enabled := False;
  ButtonRemove.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  if Value <> nil then
  begin
    ListBoxLODActorLibrary.Enabled := True;
    ButtonAdd.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
    FProject := Value;
    UpdateList;
  end;
end;

function TFormLODActorLibrary.GetSelected: TXLODActorLibItem;
begin
  if FProject <> nil then
    Result := FProject.Resources.LODActorLibrary.GetLibItems(ListBoxLODActorLibrary.ItemIndex)
  else
    Result := nil;
end;

procedure TFormLODActorLibrary.UpdateList;
var
  I: Integer;
begin
  ListBoxLODActorLibrary.Clear;
  if FProject <> nil then
    for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
      ListBoxLODActorLibrary.Items.Add(FProject.Resources.LODActorLibrary.GetLibItems(I).LibActorName);
end;

procedure TFormLODActorLibrary.FormShow(Sender: TObject);
begin
  if FProject <> nil then Exit;
end;

procedure TFormLODActorLibrary.ButtonReloadClick(Sender: TObject);
var
  I, J: Integer;
Obj: TXGameObject;
begin
  if (Selected <> nil) and (Selected.LODActor <> nil) then
  begin
    Selected.Load;
    if FProject <> nil then
      for I := 0 to FProject.FPlayers.Count - 1 do
        for J := 0 to FProject.FPlayers.GetPlayer(I).CountOfGameObject - 1 do
        begin
          Obj := FProject.FPlayers.GetPlayer(I).GetGameObject(J);
          if Obj.GetLODActor = Selected.LODActor then
          begin
            Obj.UnRequestPools;
            Obj.RequestPools;
          end;
        end;
  end;
end;

procedure TFormLODActorLibrary.ButtonFullReloadClick(Sender: TObject);
var
  I, J, K: Integer;
begin
  for I := 0 to FProject.FPlayers.Count - 1 do
    for J := 0 to FProject.FPlayers.GetPlayer(I).CountOfGameObject - 1 do
      FProject.FPlayers.GetPlayer(I).GetGameObject(J).UnRequestPools;
  for K := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(K).LODActorLoaded then
    begin
      FProject.Resources.LODActorLibrary.GetLibItems(K).Unload;
      FProject.Resources.LODActorLibrary.GetLibItems(K).Load;
    end;
  for I := 0 to FProject.FPlayers.Count - 1 do
    for J := 0 to FProject.FPlayers.GetPlayer(I).CountOfGameObject - 1 do
      FProject.FPlayers.GetPlayer(I).GetGameObject(J).RequestPools;
end;

procedure TFormLODActorLibrary.CheckBoxImpFBOClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          Actor.GetActor(J).ImposterBuilder.FBOEnable := CheckBoxImpFBO.Checked;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpMipMapClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          if CheckBoxImpMipMap.Checked then
            Actor.GetActor(J).ImposterBuilder.MinFilter := miLinearMipmapLinear
          else
            Actor.GetActor(J).ImposterBuilder.MinFilter := miLinear;
          Actor.GetActor(J).ImposterBuilder.NotifyChange(Self);
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpPerpCorrClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
Options: TImposterOptions;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          Options := Actor.GetActor(J).ImposterBuilder.ImposterOptions;
          if CheckBoxImpPerpCorr.Checked then
            Include(Options, impoPerspectiveCorrection)
          else
            Exclude(Options, impoPerspectiveCorrection);
          Actor.GetActor(J).ImposterBuilder.ImposterOptions := Options;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpMoreCoronasClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          Actor.GetActor(J).ImposterBuilder.Coronas.Clear;
          Actor.GetActor(J).ImposterBuilder.Coronas.Add;
          Actor.GetActor(J).ImposterBuilder.Coronas[0].Samples := 8;
          if CheckBoxImpMoreCoronas.Checked then
          begin
            Actor.GetActor(J).ImposterBuilder.Coronas.Add(15, 24);
            Actor.GetActor(J).ImposterBuilder.Coronas.Add(30, 24);
            Actor.GetActor(J).ImposterBuilder.Coronas.Add(45, 16);
            Actor.GetActor(J).ImposterBuilder.Coronas.Add(60, 16);
            Actor.GetActor(J).ImposterBuilder.Coronas.Add(85, 16);
          end;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpRotatedClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
Options: TImposterOptions;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          Options := Actor.GetActor(J).ImposterBuilder.ImposterOptions;
          if CheckBoxImpRotated.Checked then
            Include(Options, impoRotated)
          else
            Exclude(Options, impoRotated);
          Actor.GetActor(J).ImposterBuilder.ImposterOptions := Options;
        end;
    end;
end;

procedure TFormLODActorLibrary.CheckBoxImpLocalLightingClick(Sender: TObject);
var
  I, J: Integer;
Actor: TXLODActor;
begin
  for I := 0 to FProject.Resources.LODActorLibrary.Count - 1 do
    if FProject.Resources.LODActorLibrary.GetLibItems(I).LODActorLoaded then
    begin
      Actor := FProject.Resources.LODActorLibrary.GetLibItems(I).LODActor;
      for J := 0 to Actor.ActorCount - 1 do
        if Actor.GetActor(J).Impostored then
        begin
          if CheckBoxImpLocalLighting.Checked then
            Actor.GetActor(J).ImposterBuilder.Lighting := siblLocalLighting
          else
            Actor.GetActor(J).ImposterBuilder.Lighting := siblStaticLighting;
        end;
    end;
end;

initialization
finalization
  ReleaseFormLODActorLibrary;
end.
