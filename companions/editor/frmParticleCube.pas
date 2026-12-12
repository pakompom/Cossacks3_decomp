unit frmParticleCube;

interface

uses Classes, Controls, Dialogs, Forms, StdCtrls, XSedimentInterface;

type
  TParticleCubeForm = class(TForm) // @size $35C
  published
    CheckBoxVisible: TCheckBox; // @offset $2F8
    LabelName: TLabel; // @offset $2FC
    EditName: TEdit; // @offset $300
    CheckBoxActive: TCheckBox; // @offset $304
    EditWidth: TEdit; // @offset $308
    EditHeight: TEdit; // @offset $30C
    EditDepth: TEdit; // @offset $310
    LabelWidth: TLabel; // @offset $314
    LabelHeight: TLabel; // @offset $318
    LabelDepth: TLabel; // @offset $31C
    CheckBoxAutoOffsetFromCamera: TCheckBox; // @offset $320
    ButtonPosition: TButton; // @offset $324
    LabelPosition: TLabel; // @offset $328
    EditPosition: TEdit; // @offset $32C
    GroupBoxParticleCollection: TGroupBox; // @offset $330
    ListBoxParticles: TListBox; // @offset $334
    ButtonAdd: TButton; // @offset $338
    ButtonRemove: TButton; // @offset $33C
    ButtonEdit: TButton; // @offset $340
    ButtonSave: TButton; // @offset $344
    ButtonSaveAs: TButton; // @offset $348
    ButtonOpen: TButton; // @offset $34C
    OpenDialog1: TOpenDialog; // @offset $350
    SaveDialog1: TSaveDialog; // @offset $354
    procedure EditNameChange(Sender: TObject); // @addr $6F5CA8
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6F5D14
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6F5D3C
    procedure EditWidthChange(Sender: TObject); // @addr $6F5D64
    procedure EditHeightChange(Sender: TObject); // @addr $6F5DDC
    procedure EditDepthChange(Sender: TObject); // @addr $6F5E54
    procedure CheckBoxAutoOffsetFromCameraClick(Sender: TObject); // @addr $6F5ECC
    procedure ButtonPositionClick(Sender: TObject); // @addr $6F5EF4
    procedure ButtonAddClick(Sender: TObject); // @addr $6F5FA0
    procedure ButtonRemoveClick(Sender: TObject); // @addr $6F5FC4
    procedure ButtonSaveClick(Sender: TObject); // @addr $6F600C
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6F6034
    procedure ButtonOpenClick(Sender: TObject); // @addr $6F60A8
    procedure ButtonEditClick(Sender: TObject); // @addr $6F6120
    procedure ListBoxParticlesDblClick(Sender: TObject); // @addr $6F6190
  private
    FParticleCube: TXParticleCube; // @offset $358
    procedure SetParticleCube(Value: TXParticleCube); // @addr $6F5AF0
  public
    procedure UpdateData; // @addr $6F5AFC
    property ParticleCube: TXParticleCube read FParticleCube write SetParticleCube;
  end;

function ParticleCubeForm: TParticleCubeForm; // @addr $6F5ACC
procedure ReleaseParticleCubeForm; // @addr $6F5AB0

var
  VParticleCubeForm: TParticleCubeForm; // @addr $A3A0A8

implementation

uses SysUtils, OSWGeometry, XMisc, FVectorEditor, frmParticleCubeManager, frmParticleItem;

{$R *.dfm}

procedure ReleaseParticleCubeForm;
begin
  if VParticleCubeForm <> nil then
  begin
    VParticleCubeForm.Free;
    VParticleCubeForm := nil;
  end;
end;

function ParticleCubeForm: TParticleCubeForm;
begin
  if VParticleCubeForm = nil then VParticleCubeForm := TParticleCubeForm.Create(nil);
  Result := VParticleCubeForm;
end;

procedure TParticleCubeForm.SetParticleCube(Value: TXParticleCube);
begin
  FParticleCube := Value;
  UpdateData;
end;

procedure TParticleCubeForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(ParticleCube) then
  begin
    EditName.Text := ParticleCube.Name;
    CheckBoxVisible.Checked := ParticleCube.Visible;
    CheckBoxActive.Checked := ParticleCube.Active;
    EditWidth.Text := FloatToStr(ParticleCube.Width);
    EditHeight.Text := FloatToStr(ParticleCube.Height);
    EditDepth.Text := FloatToStr(ParticleCube.Depth);
    CheckBoxAutoOffsetFromCamera.Checked := ParticleCube.AutoOffsetFromCamera;
    EditPosition.Text := VectorAsString(ParticleCube.FPosition.AsAffineVector);
    ListBoxParticles.Clear;
    for I := 0 to ParticleCube.ParticleCollection.Count - 1 do
      ListBoxParticles.Items.Add(ParticleCube.ParticleCollection.Particles[I].Name);
  end;
end;

procedure TParticleCubeForm.EditNameChange(Sender: TObject);
begin
  if Assigned(ParticleCube) then
  begin
    ParticleCube.Name := EditName.Text;
    ParticleCubeManagerForm.UpdateData;
  end;
end;

procedure TParticleCubeForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.Visible := CheckBoxVisible.Checked;
end;

procedure TParticleCubeForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.Active := CheckBoxActive.Checked;
end;

procedure TParticleCubeForm.EditWidthChange(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.Width := StrToFloatDef(EditWidth.Text, ParticleCube.Width);
end;

procedure TParticleCubeForm.EditHeightChange(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.Height := StrToFloatDef(EditHeight.Text, ParticleCube.Height);
end;

procedure TParticleCubeForm.EditDepthChange(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.Depth := StrToFloatDef(EditDepth.Text, ParticleCube.Depth);
end;

procedure TParticleCubeForm.CheckBoxAutoOffsetFromCameraClick(Sender: TObject);
begin
  if Assigned(ParticleCube) then ParticleCube.AutoOffsetFromCamera := CheckBoxAutoOffsetFromCamera.Checked;
end;

procedure TParticleCubeForm.ButtonPositionClick(Sender: TObject);
var
  X, Y, Z: Single;
  V: TAffineVector;
begin
  if Assigned(ParticleCube) then
  begin
    X := ParticleCube.FPosition.AsAffineVector[0];
    Y := ParticleCube.FPosition.AsAffineVector[1];
    Z := ParticleCube.FPosition.AsAffineVector[2];
    if VectorEditorForm.Execute(X, Y, Z) then
    begin
      SetVector(V, X, Y, Z);
      ParticleCube.FPosition.AsAffineVector := V;
      UpdateData;
    end;
  end;
end;

procedure TParticleCubeForm.ButtonAddClick(Sender: TObject);
begin
  if Assigned(ParticleCube) then
  begin
    ParticleCube.ParticleCollection.AddParticleItem;
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonRemoveClick(Sender: TObject);
begin
  if Assigned(ParticleCube) and (ListBoxParticles.ItemIndex >= 0) then
  begin
    ParticleCube.ParticleCollection.DeleteParticleItem(ListBoxParticles.ItemIndex);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(ParticleCube) then
  begin
    ParticleCube.ParticleCollection.SaveToFile(ParticleCube.ParticleCollection.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(ParticleCube) and SaveDialog1.Execute then ParticleCube.ParticleCollection.SaveToFile(SaveDialog1.FileName);
end;

procedure TParticleCubeForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(ParticleCube) and OpenDialog1.Execute then
  begin
    ParticleCube.ParticleCollection.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TParticleCubeForm.ButtonEditClick(Sender: TObject);
begin
  if Assigned(ParticleCube) and (ListBoxParticles.ItemIndex >= 0) then
  begin
    ParticleItemForm.ParticleItem := ParticleCube.ParticleCollection.Particles[ListBoxParticles.ItemIndex];
    ParticleItemForm.MaterialLibraryInterface := ParticleCube.ParticleCubeManager.MaterialLibraryInterface;
    ParticleItemForm.Show;
  end;
end;

procedure TParticleCubeForm.ListBoxParticlesDblClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
end;

initialization
finalization
  ReleaseParticleCubeForm;

end.
