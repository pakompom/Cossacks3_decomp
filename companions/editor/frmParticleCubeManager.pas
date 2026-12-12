unit frmParticleCubeManager;

interface

uses Classes, Controls, Dialogs, Forms, StdCtrls, XSedimentInterface;

type
  TParticleCubeManagerForm = class(TForm) // @size $324
  published
    ListBoxParticleCubes: TListBox; // @offset $2F8
    ButtonAdd: TButton; // @offset $2FC
    ButtonRemove: TButton; // @offset $300
    ButtonEdit: TButton; // @offset $304
    ButtonSave: TButton; // @offset $308
    ButtonSaveAs: TButton; // @offset $30C
    ButtonOpen: TButton; // @offset $310
    OpenDialog1: TOpenDialog; // @offset $314
    SaveDialog1: TSaveDialog; // @offset $318
    ButtonMatLib: TButton; // @offset $31C
    procedure ButtonAddClick(Sender: TObject); // @addr $6F65B8
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6F65D4
    procedure ButtonSaveClick(Sender: TObject); // @addr $6F6618
    procedure ButtonOpenClick(Sender: TObject); // @addr $6F6638
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6F66AC
    procedure ButtonMatLibClick(Sender: TObject); // @addr $6F6718
    procedure ButtonEditClick(Sender: TObject); // @addr $6F6744
    procedure ListBoxParticleCubesDblClick(Sender: TObject); // @addr $6F6798
  private
    FParticleCubeManager: TXParticleCubeManager; // @offset $320
    procedure SetParticleCubeManager(Value: TXParticleCubeManager); // @addr $6F654C
  public
    procedure UpdateData; // @addr $6F6558
    property ParticleCubeManager: TXParticleCubeManager read FParticleCubeManager write SetParticleCubeManager;
  end;

function ParticleCubeManagerForm: TParticleCubeManagerForm; // @addr $6F6528
procedure ReleaseParticleCubeManagerForm; // @addr $6F650C

var
  VParticleCubeManagerForm: TParticleCubeManagerForm; // @addr $A3A0B0

implementation

uses frmParticleCube, frmMaterialLibrary;

{$R *.dfm}

procedure ReleaseParticleCubeManagerForm;
begin
  if VParticleCubeManagerForm <> nil then
  begin
    VParticleCubeManagerForm.Free;
    VParticleCubeManagerForm := nil;
  end;
end;

function ParticleCubeManagerForm: TParticleCubeManagerForm;
begin
  if VParticleCubeManagerForm = nil then VParticleCubeManagerForm := TParticleCubeManagerForm.Create(nil);
  Result := VParticleCubeManagerForm;
end;

procedure TParticleCubeManagerForm.SetParticleCubeManager(Value: TXParticleCubeManager);
begin
  FParticleCubeManager := Value;
  UpdateData;
end;

procedure TParticleCubeManagerForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(ParticleCubeManager) then
  begin
    ListBoxParticleCubes.Clear;
    for I := 0 to ParticleCubeManager.Count - 1 do
      ListBoxParticleCubes.Items.Add(ParticleCubeManager.GetParticleCubeProp(I).Name);
  end;
end;

procedure TParticleCubeManagerForm.ButtonAddClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) then
  begin
    ParticleCubeManager.AddParticleCube;
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonRemoveClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) and (ListBoxParticleCubes.ItemIndex >= 0) then
  begin
    ParticleCubeManager.DeleteParticleCube(ListBoxParticleCubes.ItemIndex);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) then
  begin
    ParticleCubeManager.SaveToFile(ParticleCubeManager.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) and OpenDialog1.Execute then
  begin
    ParticleCubeManager.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) and SaveDialog1.Execute then ParticleCubeManager.SaveToFile(SaveDialog1.FileName);
end;

procedure TParticleCubeManagerForm.ButtonMatLibClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) then
  begin
    FormMaterialLibrary.ClassMaterialLibrary := ParticleCubeManager.MaterialLibraryInterface;
    FormMaterialLibrary.Show;
  end;
end;

procedure TParticleCubeManagerForm.ButtonEditClick(Sender: TObject);
begin
  if Assigned(ParticleCubeManager) and (ListBoxParticleCubes.ItemIndex >= 0) then
  begin
    ParticleCubeForm.ParticleCube := ParticleCubeManager.GetParticleCubeProp(ListBoxParticleCubes.ItemIndex);
    ParticleCubeForm.Show;
  end;
end;

procedure TParticleCubeManagerForm.ListBoxParticleCubesDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

initialization
finalization
  ReleaseParticleCubeManagerForm;

end.
