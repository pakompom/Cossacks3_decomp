unit frmTrackPointLibrary;

interface

uses Classes, Forms, Controls, StdCtrls, Menus, Dialogs, XTrackPointPreset;

type
  TFormTrackPointLibrary = class(TForm) // @size $330
  published
    LabelPresetList: TLabel; // @offset $2F8
    ListBoxPreset: TListBox; // @offset $2FC
    EditPresetName: TEdit; // @offset $300
    ButtonAdd: TButton; // @offset $304
    ButtonRemove: TButton; // @offset $308
    MainMenu: TMainMenu; // @offset $30C
    MenuItemFile: TMenuItem; // @offset $310
    MenuItemLoad: TMenuItem; // @offset $314
    MenuItemSave: TMenuItem; // @offset $318
    OpenDialog: TOpenDialog; // @offset $31C
    SaveDialog: TSaveDialog; // @offset $320
    procedure OnControInfoChange(Sender: TObject); // @addr $73A530
    procedure ButtonAddClick(Sender: TObject); // @addr $73A5E0
    procedure ButtonRemoveClick(Sender: TObject); // @addr $73A604
    procedure ListBoxPresetClick(Sender: TObject); // @addr $73A648
    procedure MenuItemLoadClick(Sender: TObject); // @addr $73A650
    procedure MenuItemSaveClick(Sender: TObject); // @addr $73A6C4
    procedure ListBoxPresetDblClick(Sender: TObject); // @addr $73A730
  private
    FLibrary: TXTrackPointLibrary; // @offset $324
    FChanged: Boolean; // @offset $328
    FUpdating: Integer; // @offset $32C
  public
    destructor Destroy; override; // @addr $73A278
    procedure SetSource(Value: TXTrackPointLibrary); // @addr $73A2AC
    procedure RefreshList(Selected: TXTrackPointPreset); // @addr $73A2CC
    function SelectedPreset: TXTrackPointPreset; // @addr $73A538
    procedure BeginUpdate; // @addr $73A50C
    procedure EndUpdate; // @addr $73A514
    function Edit(Value: TXTrackPointLibrary): TFormTrackPointLibrary; // @addr $73A5D0
    procedure RefreshControls; // @addr $73A418
    procedure ApplyControls; // @addr $73A44C
    function ItemText(Value: TXTrackPointPreset): AnsiString; // @addr $73A598
  end;

function FormTrackPointLibrary: TFormTrackPointLibrary; // @addr $73A254

implementation

uses Math, frmTrackPointPreset;

{$R *.dfm}

var
  vFormTrackPointLibrary: TFormTrackPointLibrary; // @addr $A3A730

function FormTrackPointLibrary: TFormTrackPointLibrary;
begin
  if vFormTrackPointLibrary = nil then vFormTrackPointLibrary := TFormTrackPointLibrary.Create(nil);
  Result := vFormTrackPointLibrary;
end;

destructor TFormTrackPointLibrary.Destroy;
begin
  if Self = vFormTrackPointLibrary then vFormTrackPointLibrary := nil;
  inherited Destroy;
end;

procedure TFormTrackPointLibrary.SetSource(Value: TXTrackPointLibrary);
begin
  FLibrary := Value;
  FChanged := False;
  FUpdating := 0;
  RefreshList(nil);
end;

procedure TFormTrackPointLibrary.RefreshList(Selected: TXTrackPointPreset);
var
  Top, Index, I: Integer;
begin
  Top := ListBoxPreset.TopIndex;
  Index := Max(ListBoxPreset.ItemIndex, 0);
  ListBoxPreset.Items.BeginUpdate;
  ListBoxPreset.Clear;
  for I := 0 to FLibrary.GetCount - 1 do
    ListBoxPreset.AddItem(ItemText(FLibrary.GetItemByIndex(I)), FLibrary.GetItemByIndex(I));
  if Selected <> nil then Index := ListBoxPreset.Items.IndexOfObject(Selected);
  ListBoxPreset.ItemIndex := Min(Index, ListBoxPreset.Count - 1);
  ListBoxPreset.TopIndex := Top;
  RefreshControls;
  ListBoxPreset.Items.EndUpdate;
end;

procedure TFormTrackPointLibrary.RefreshControls;
begin
  BeginUpdate;
  if SelectedPreset <> nil then EditPresetName.Text := SelectedPreset.Name;
  EndUpdate;
end;

procedure TFormTrackPointLibrary.ApplyControls;
begin
  if (FUpdating <= 0) and (SelectedPreset <> nil) then
  begin
    SelectedPreset.Name := EditPresetName.Text;
    ListBoxPreset.Items[ListBoxPreset.Items.IndexOfObject(SelectedPreset)] := ItemText(SelectedPreset);
    FChanged := True;
  end;
end;

procedure TFormTrackPointLibrary.BeginUpdate;
begin
  Inc(FUpdating);
end;

procedure TFormTrackPointLibrary.EndUpdate;
begin
  FUpdating := Max(FUpdating - 1, 0);
end;

procedure TFormTrackPointLibrary.OnControInfoChange(Sender: TObject);
begin
  ApplyControls;
end;

function TFormTrackPointLibrary.SelectedPreset: TXTrackPointPreset;
begin
  if Cardinal(ListBoxPreset.ItemIndex) < ListBoxPreset.Count then
    Result := TXTrackPointPreset(ListBoxPreset.Items.Objects[ListBoxPreset.ItemIndex])
  else
    Result := nil;
end;

function TFormTrackPointLibrary.ItemText(Value: TXTrackPointPreset): AnsiString;
begin
  if Value = nil then Result := '<nil>' else Result := Value.Name;
end;

function TFormTrackPointLibrary.Edit(Value: TXTrackPointLibrary): TFormTrackPointLibrary;
begin
  SetSource(Value);
  Result := Self;
end;

procedure TFormTrackPointLibrary.ButtonAddClick(Sender: TObject);
begin
  if FLibrary <> nil then RefreshList(FLibrary.Add);
end;

procedure TFormTrackPointLibrary.ButtonRemoveClick(Sender: TObject);
begin
  if (FLibrary <> nil) and (SelectedPreset <> nil) then
  begin
    FLibrary.Delete(FLibrary.IndexOf(SelectedPreset));
    RefreshList(nil);
  end;
end;

procedure TFormTrackPointLibrary.ListBoxPresetClick(Sender: TObject);
begin
  RefreshControls;
end;

procedure TFormTrackPointLibrary.MenuItemLoadClick(Sender: TObject);
begin
  if OpenDialog.Execute then
  begin
    FLibrary.LoadFromFile(OpenDialog.FileName);
    FChanged := False;
    RefreshList(nil);
  end;
end;

procedure TFormTrackPointLibrary.MenuItemSaveClick(Sender: TObject);
begin
  if SaveDialog.Execute then
  begin
    FLibrary.SaveToFile(SaveDialog.FileName);
    FChanged := False;
  end;
end;

procedure TFormTrackPointLibrary.ListBoxPresetDblClick(Sender: TObject);
begin
  if SelectedPreset <> nil then
  begin
    FormTrackPointPreset.Edit(SelectedPreset).ShowModal;
    SelectedPreset.Resort;
    FChanged := True;
    RefreshControls;
  end;
end;

end.
