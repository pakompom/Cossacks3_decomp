unit frmAnimationsLibrary;

interface

uses Classes, Controls, Forms, StdCtrls, Menus, Dialogs, XAnimation;

type
  TFormAnimationsLibrary = class(TForm) // @size $338
  published
    ListBoxCycles: TListBox; // @offset $2F8
    LabelAnimationCyclesLists: TLabel; // @offset $2FC
    LabelAnimationCyclesName: TLabel; // @offset $300
    EditAnimationCyclesName: TEdit; // @offset $304
    LabelAnimationCyclesFileName: TLabel; // @offset $308
    EditAnimationCyclesFileName: TEdit; // @offset $30C
    ButtonAdd: TButton; // @offset $310
    ButtonRemove: TButton; // @offset $314
    MainMenu1: TMainMenu; // @offset $318
    MenuItemFile: TMenuItem; // @offset $31C
    MenuItemLoad: TMenuItem; // @offset $320
    MeniItemSave: TMenuItem; // @offset $324
    OpenDialog: TOpenDialog; // @offset $328
    SaveDialog: TSaveDialog; // @offset $32C
    ButtonAnimationCyclesEdit: TButton; // @offset $330
    procedure ListBoxCyclesClick(Sender: TObject); // @addr $732EB4
    procedure MenuItemLoadClick(Sender: TObject); // @addr $732F6C
    procedure MeniItemSaveClick(Sender: TObject); // @addr $733014
    procedure EditAnimationCyclesNameChange(Sender: TObject); // @addr $7330B4
    procedure EditAnimationCyclesFileNameChange(Sender: TObject); // @addr $733158
    procedure ButtonAnimationCyclesLoadClick(Sender: TObject); // @addr $7331D4
    procedure ButtonAddClick(Sender: TObject); // @addr $733278
    procedure ButtonRemoveClick(Sender: TObject); // @addr $733334
    procedure ButtonAnimationCyclesEditClick(Sender: TObject); // @addr $733490
  private
    FLibrary: TXAnimationsLibrary; // @offset $334
    procedure UpdateList; // @addr $733360
    function GetSelected: TXAnimationCyclesList; // @addr $733454
  public
    destructor Destroy; override; // @addr $732E74
    procedure SetAnimationsLibrary(Value: TXAnimationsLibrary); // @addr $732EA8
    property Selected: TXAnimationCyclesList read GetSelected;
  end;

function FormAnimationsLibrary: TFormAnimationsLibrary; // @addr $732E4C

implementation

uses frmAnimationCycles, SysUtils, Math, XMisc, frmTools;

{$R *.dfm}

var
  vFormAnimationsLibrary: TFormAnimationsLibrary; // @addr $A3A6F0

function FormAnimationsLibrary: TFormAnimationsLibrary;
begin
  if vFormAnimationsLibrary = nil then
    vFormAnimationsLibrary := TFormAnimationsLibrary.Create(Application);
  Result := vFormAnimationsLibrary;
end;

destructor TFormAnimationsLibrary.Destroy;
begin
  if Self = vFormAnimationsLibrary then vFormAnimationsLibrary := nil;
  inherited Destroy;
end;

procedure TFormAnimationsLibrary.SetAnimationsLibrary(Value: TXAnimationsLibrary);
begin
  FLibrary := Value;
  UpdateList;
end;

procedure TFormAnimationsLibrary.ListBoxCyclesClick(Sender: TObject);
begin
  EditAnimationCyclesName.Enabled := Selected <> nil;
  LabelAnimationCyclesName.Enabled := Selected <> nil;
  EditAnimationCyclesFileName.Enabled := Selected <> nil;
  LabelAnimationCyclesFileName.Enabled := Selected <> nil;
  ButtonAnimationCyclesEdit.Enabled := Selected <> nil;
  if Selected <> nil then
  begin
    TXFrmTools.SetValue(EditAnimationCyclesName, Selected.Name);
    TXFrmTools.SetValue(EditAnimationCyclesFileName, Selected.FileName);
  end;
end;

procedure TFormAnimationsLibrary.MenuItemLoadClick(Sender: TObject);
begin
  if FLibrary <> nil then
  begin
    if OpenDialog.Execute then FLibrary.LoadFromFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
    UpdateList;
  end;
end;

procedure TFormAnimationsLibrary.MeniItemSaveClick(Sender: TObject);
begin
  if (FLibrary <> nil) and SaveDialog.Execute then
    FLibrary.SaveToFile(OptimizeFilePath(Application.ExeName, SaveDialog.FileName));
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.Name := Trim(EditAnimationCyclesName.Text);
    ListBoxCycles.Items[ListBoxCycles.ItemIndex] := Selected.Name;
  end;
end;

procedure TFormAnimationsLibrary.EditAnimationCyclesFileNameChange(Sender: TObject);
begin
  if Selected <> nil then Selected.FileName := Trim(EditAnimationCyclesFileName.Text);
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesLoadClick(Sender: TObject);
begin
  if (Selected <> nil) and OpenDialog.Execute then
    Selected.LoadFromFile(OptimizeFilePath(Application.ExeName, OpenDialog.FileName));
end;

procedure TFormAnimationsLibrary.ButtonAddClick(Sender: TObject);
var
  Item: TXAnimationCyclesList;
begin
  if FLibrary <> nil then
  begin
    Item := FLibrary.Add('cycle' + IntToStr(FLibrary.GetCount));
    UpdateList;
    ListBoxCycles.ItemIndex := ListBoxCycles.Items.IndexOfObject(Item);
    ListBoxCyclesClick(ListBoxCycles);
  end;
end;

procedure TFormAnimationsLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FLibrary.Remove(Selected);
    UpdateList;
  end;
end;

procedure TFormAnimationsLibrary.UpdateList;
var
  TopIndex, SelectedIndex, I: Integer;
begin
  TopIndex := ListBoxCycles.TopIndex;
  SelectedIndex := ListBoxCycles.ItemIndex;
  ListBoxCycles.Items.BeginUpdate;
  ListBoxCycles.Items.Clear;
  if FLibrary <> nil then
    for I := 0 to FLibrary.GetCount - 1 do
      ListBoxCycles.AddItem(FLibrary.GetAnimationCyclesListByIndex(I).Name,
        FLibrary.GetAnimationCyclesListByIndex(I));
  ListBoxCycles.Items.EndUpdate;
  ListBoxCycles.ItemIndex := Min(SelectedIndex, ListBoxCycles.Count - 1);
  ListBoxCycles.TopIndex := TopIndex;
  ListBoxCyclesClick(ListBoxCycles);
end;

function TFormAnimationsLibrary.GetSelected: TXAnimationCyclesList;
begin
  if ListBoxCycles.ItemIndex >= 0 then
    Result := TXAnimationCyclesList(ListBoxCycles.Items.Objects[ListBoxCycles.ItemIndex])
  else
    Result := nil;
end;

procedure TFormAnimationsLibrary.ButtonAnimationCyclesEditClick(Sender: TObject);
begin
  if Selected <> nil then
  begin
    FormAnimationCycles.SetCycles(Selected);
    FormAnimationCycles.ShowModal;
    UpdateList;
  end;
end;

end.
