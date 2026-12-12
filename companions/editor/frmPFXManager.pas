unit frmPFXManager;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XParticleFX;

type
  TFormPFXManager = class(TForm) // @size $340
  published
    LabelPFXManagerList: TLabel; // @offset $2F8
    ListBoxPFXManager: TListBox; // @offset $2FC
    ButtonAddPFX: TButton; // @offset $300
    ButtonRemovePFX: TButton; // @offset $304
    LabelPFXName: TLabel; // @offset $308
    EditPFXName: TEdit; // @offset $30C
    LabelPFXType: TLabel; // @offset $310
    ComboBoxPFXType: TComboBox; // @offset $314
    ButtonEditPFX: TButton; // @offset $318
    ButtonOpen: TButton; // @offset $31C
    ButtonSave: TButton; // @offset $320
    OpenDialog: TOpenDialog; // @offset $324
    SaveDialog: TSaveDialog; // @offset $328
    CheckBoxEnabled: TCheckBox; // @offset $32C
    ButtonMaterialLibrary: TButton; // @offset $330
    ComboBoxAssignFrom: TComboBox; // @offset $334
    ButtonAssignFrom: TButton; // @offset $338
    procedure ListBoxPFXManagerClick(Sender: TObject); // @addr $666F50
    procedure ButtonAddPFXClick(Sender: TObject); // @addr $667084
    procedure ButtonRemovePFXClick(Sender: TObject); // @addr $667180
    procedure EditPFXNameChange(Sender: TObject); // @addr $6671B8
    procedure ComboBoxPFXTypeChange(Sender: TObject); // @addr $667244
    procedure ButtonEditPFXClick(Sender: TObject); // @addr $667270
    procedure ButtonOpenClick(Sender: TObject); // @addr $667764
    procedure ButtonSaveClick(Sender: TObject); // @addr $6677DC
    procedure CheckBoxEnabledClick(Sender: TObject); // @addr $667848
    procedure FormCreate(Sender: TObject); // @addr $667870
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $66789C
    procedure ListBoxPFXManagerDblClick(Sender: TObject); // @addr $66790C
    procedure ButtonAssignFromClick(Sender: TObject); // @addr $667920
    procedure ComboBoxAssignFromChange(Sender: TObject); // @addr $667A18
  private
    FCollection: TXPFXCollection; // @offset $33C
    procedure SetCollection(Value: TXPFXCollection); // @addr $666D98
    function Selected: TXPFXItem; // @addr $666EF0
    function AssignFrom: TXPFXItem; // @addr $666F20
  published
    property PFXCollection: TXPFXCollection read FCollection write SetCollection;
    property SelectedPFXItem: TXPFXItem read Selected;
  end;

function FormPFXManager: TFormPFXManager; // @addr $666D58
procedure ReleaseFormPFXManager; // @addr $666D7C

var
  vFormPFXManager: TFormPFXManager;

implementation

uses SysUtils, frmMaterialLibrary, OSWFireFX, OSWPerlinPFX, XTracerFX, OSWThorFX, OSWFountainFX, OSWTrail, OSWAtmosphere, OSWSpriteFX, OSWAnimatedSprite,
  frmPFXFire, frmPFXPerlin, frmPFXTracer, frmPFXThor, frmPFXFountain, frmPFXTrail, frmPFXAtmosphere, frmPFXSprite, frmPFXAnimatedSprite;

{$R *.dfm}

function FormPFXManager: TFormPFXManager;
begin
  if vFormPFXManager = nil then vFormPFXManager := TFormPFXManager.Create(nil);
  Result := vFormPFXManager;
end;

procedure ReleaseFormPFXManager;
begin
  if vFormPFXManager <> nil then
  begin
    vFormPFXManager.Free;
    vFormPFXManager := nil;
  end;
end;

procedure TFormPFXManager.SetCollection(Value: TXPFXCollection);
var
  I: Integer;
begin
  FCollection := Value;
  ListBoxPFXManager.Enabled := False;
  ListBoxPFXManager.Clear;
  EditPFXName.Enabled := False;
  EditPFXName.Text := '';
  ComboBoxPFXType.Enabled := False;
  ButtonAddPFX.Enabled := False;
  ButtonRemovePFX.Enabled := False;
  ButtonEditPFX.Enabled := False;
  ButtonAssignFrom.Enabled := False;
  ComboBoxAssignFrom.Enabled := False;
  ComboBoxAssignFrom.Clear;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
  if FCollection <> nil then
  begin
    ListBoxPFXManager.Enabled := True;
    for I := 0 to FCollection.Count - 1 do
    begin
      ListBoxPFXManager.Items.Add(FCollection.GetItems(I).Name);
      ComboBoxAssignFrom.Items.Add(FCollection.GetItems(I).Name);
    end;
    ButtonAddPFX.Enabled := True;
    ButtonOpen.Enabled := True;
    ButtonSave.Enabled := True;
  end;
end;

function TFormPFXManager.Selected: TXPFXItem;
begin
  if FCollection <> nil then Result := FCollection.GetItems(ListBoxPFXManager.ItemIndex)
  else Result := nil;
end;

function TFormPFXManager.AssignFrom: TXPFXItem;
begin
  if FCollection <> nil then Result := FCollection.GetItems(ComboBoxAssignFrom.ItemIndex)
  else Result := nil;
end;

procedure TFormPFXManager.ListBoxPFXManagerClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    ButtonRemovePFX.Enabled := True;
    EditPFXName.Text := Selected.Name;
    EditPFXName.Enabled := True;
    CheckBoxEnabled.Checked := FCollection.FEnabled;
    ButtonEditPFX.Enabled := True;
    ButtonAssignFrom.Enabled := AssignFrom <> nil;
    ComboBoxAssignFrom.Enabled := True;
    ComboBoxPFXType.Enabled := True;
    ComboBoxPFXType.ItemIndex := Ord(Selected.PFXType);
  end
  else
  begin
    ButtonRemovePFX.Enabled := False;
    EditPFXName.Text := '';
    EditPFXName.Enabled := False;
    CheckBoxEnabled.Checked := False;
    ButtonEditPFX.Enabled := False;
    ButtonAssignFrom.Enabled := False;
    ComboBoxAssignFrom.Enabled := False;
    ComboBoxPFXType.Enabled := False;
    ComboBoxPFXType.ItemIndex := -1;
  end;
end;

procedure TFormPFXManager.ButtonAddPFXClick(Sender: TObject);
var
  Index: Integer;
  Item: TXPFXItem;
  S: string;
begin
  if FCollection <> nil then
  begin
    S := 'PFX' + IntToStr(FCollection.Count);
    if not InputQuery('Input Name', 'Prompt', S) then Exit;
    Item := FCollection.Add;
    Item.Name := S;
    SetCollection(FCollection);
    Index := Item.Index;
    ListBoxPFXManager.ItemIndex := Index;
    ListBoxPFXManagerClick(Sender);
  end;
end;

procedure TFormPFXManager.ButtonRemovePFXClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FCollection.Delete(ListBoxPFXManager.ItemIndex);
    SetCollection(FCollection);
  end;
end;

procedure TFormPFXManager.EditPFXNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := EditPFXName.Text;
    with ListBoxPFXManager do Items[ItemIndex] := Self.Selected.Name;
  end;
end;

procedure TFormPFXManager.ComboBoxPFXTypeChange(Sender: TObject);
begin
  if Selected <> nil then Selected.PFXType := TXPFXType(ComboBoxPFXType.ItemIndex);
end;

procedure TFormPFXManager.ButtonEditPFXClick(Sender: TObject);
begin
  if Selected <> nil then
    if Selected.PFXType = pfxFire then
    begin
      FormPFXFire.FireFXManager := TOSWFireFXManager(Selected.Manager);
      FormPFXFire.Caption := 'PFXFire editor [' + Selected.Name + ']';
      FormPFXFire.Show;
    end
    else if Selected.PFXType = pfxPerlin then
    begin
      FormPFXPerlin.PerlinPFXManager := TOSWPerlinPFXManager(Selected.Manager);
      FormPFXPerlin.Caption := 'PFXPerlin editor [' + Selected.Name + ']';
      FormPFXPerlin.Show;
    end
    else if Selected.PFXType = pfxTracer then
    begin
      FormPFXTracer.Manager := TXTracerFXManager(Selected.Manager);
      FormPFXTracer.Caption := 'PFXTracer editor [' + Selected.Name + ']';
      FormPFXTracer.Show;
    end
    else if Selected.PFXType = pfxThor then
    begin
      FormPFXThor.ThorFXManager := TOSWThorFXManager(Selected.Manager);
      FormPFXThor.Caption := 'PFXThor editor [' + Selected.Name + ']';
      FormPFXThor.Show;
    end
    else if Selected.PFXType = pfxFountain then
    begin
      FormPFXFountain.FountainFXManager := TOSWFountainFXManager(Selected.Manager);
      FormPFXFountain.Caption := 'PFXFountain editor [' + Selected.Name + ']';
      FormPFXFountain.Show;
    end
    else if Selected.PFXType = pfxTrail then
    begin
      FormPFXTrail.TrailFXManager := TOSWTrailFXManager(Selected.Manager);
      FormPFXTrail.Caption := 'PFXTrail editor [' + Selected.Name + ']';
      FormPFXTrail.Show;
    end
    else if Selected.PFXType = pfxAtmosphere then
    begin
      FormPFXAtmosphere.AtmosphereFXManager := TOSWAtmosphereFXManager(Selected.Manager);
      FormPFXAtmosphere.Caption := 'PFXAtmosphere editor [' + Selected.Name + ']';
      FormPFXAtmosphere.Show;
    end
    else if Selected.PFXType = pfxSprite then
    begin
      FormPFXSprite.SpriteFXManager := TOSWSpriteFXManager(Selected.Manager);
      FormPFXSprite.Caption := 'PFXSprite editor [' + Selected.Name + ']';
      FormPFXSprite.Show;
    end
    else if Selected.PFXType = pfxAnimatedSprite then
    begin
      FormPFXAnimatedSprite.AnimatedSpriteFXManager := TOSWAnimatedSpriteFXManager(Selected.Manager);
      FormPFXAnimatedSprite.Caption := 'PFXAnimatedSprite editor [' + Selected.Name + ']';
      FormPFXAnimatedSprite.Show;
    end;
end;

procedure TFormPFXManager.ButtonOpenClick(Sender: TObject);
begin
  if (FCollection <> nil) and OpenDialog.Execute then
  begin
    FCollection.LoadFromFile(OpenDialog.FileName);
    SetCollection(FCollection);
  end;
end;

procedure TFormPFXManager.ButtonSaveClick(Sender: TObject);
begin
  if (FCollection <> nil) and SaveDialog.Execute then FCollection.SaveToFile(SaveDialog.FileName);
end;

procedure TFormPFXManager.CheckBoxEnabledClick(Sender: TObject);
begin
  if FCollection <> nil then FCollection.FEnabled := CheckBoxEnabled.Checked;
end;

procedure TFormPFXManager.FormCreate(Sender: TObject);
var
  Kind: TXPFXType;
begin
  for Kind := Low(TXPFXType) to High(TXPFXType) do
    ComboBoxPFXType.AddItem(cTXPFXType[Kind], nil);
end;

procedure TFormPFXManager.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if FCollection <> nil then
    if FCollection.GetMaterialLibrary <> nil then
    begin
      FormMaterialLibrary.ClassMaterialLibrary := FCollection.FMaterialInterface;
      FormMaterialLibrary.ShowModal;
    end
    else ShowMessage('No material library assigned');
end;

procedure TFormPFXManager.ListBoxPFXManagerDblClick(Sender: TObject);
begin
  ButtonEditPFX.Click;
end;

procedure TFormPFXManager.ButtonAssignFromClick(Sender: TObject);
var
  Dest, Src: TXPFXItem;
  S: string;
begin
  if (Selected <> nil) and (AssignFrom <> nil) and (Selected <> AssignFrom) then
  begin
    Dest := Selected;
    Src := AssignFrom;
    S := Dest.Name;
    Dest.Assign(Src);
    Dest.Name := S;
    SetCollection(FCollection);
    ListBoxPFXManager.ItemIndex := Dest.Index;
    ListBoxPFXManagerClick(Sender);
    ComboBoxAssignFrom.ItemIndex := Src.Index;
    ComboBoxAssignFromChange(Self);
  end;
end;

procedure TFormPFXManager.ComboBoxAssignFromChange(Sender: TObject);
begin
  ButtonAssignFrom.Enabled := AssignFrom <> nil;
end;

initialization
finalization
  ReleaseFormPFXManager;
end.
