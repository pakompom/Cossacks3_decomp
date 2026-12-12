unit frmLocaleTableList;

interface

uses Classes, Forms, Controls, Dialogs, Menus, StdCtrls, XLocaleTable;

type
  TFormLocaleTableList = class(TForm) // @size $350
  published
    ListBoxTable: TListBox; // @offset $2F8
    ButtonAdd: TButton; // @offset $2FC
    ButtonRemove: TButton; // @offset $300
    MainMenu: TMainMenu; // @offset $304
    MenuItemFile: TMenuItem; // @offset $308
    MenuItemSave: TMenuItem; // @offset $30C
    MenuItemLoad: TMenuItem; // @offset $310
    OpenDialog: TOpenDialog; // @offset $314
    SaveDialog: TSaveDialog; // @offset $318
    LabelFileName: TLabel; // @offset $31C
    EditFileName: TEdit; // @offset $320
    LabelID: TLabel; // @offset $324
    EditID: TEdit; // @offset $328
    ButtonEdit: TButton; // @offset $32C
    ButtonReloadSelected: TButton; // @offset $330
    ButtonMain: TButton; // @offset $334
    ButtonFullReload: TButton; // @offset $338
    ButtonOptimizeTables: TButton; // @offset $33C
    ButtonSaveAllAsTxt: TButton; // @offset $340
    procedure ButtonAddClick(Sender: TObject); // @addr $749CC4
    procedure ListBoxTableClick(Sender: TObject); // @addr $749B98
    procedure ButtonRemoveClick(Sender: TObject); // @addr $749DB4
    procedure MenuItemSaveClick(Sender: TObject); // @addr $749E88
    procedure MenuItemLoadClick(Sender: TObject); // @addr $749F24
    procedure EditFileNameChange(Sender: TObject); // @addr $74A008
    procedure EditIDChange(Sender: TObject); // @addr $74A074
    procedure ButtonEditClick(Sender: TObject); // @addr $74A0E0
    procedure ButtonReloadSelectedClick(Sender: TObject); // @addr $74A104
    procedure ButtonFullReloadClick(Sender: TObject); // @addr $74A140
    procedure ButtonMainClick(Sender: TObject); // @addr $74A1CC
    procedure ButtonOptimizeTablesClick(Sender: TObject); // @addr $74A1EC
    procedure ButtonSaveAllAsTxtClick(Sender: TObject); // @addr $74A26C
  private
    FTables: TXLocaleTableList; // @offset $344
    FMain: TXLocaleTable; // @offset $348
    FChanged: Boolean; // @offset $34C
    procedure SetTables(Value: TXLocaleTableList); // @addr $749874
    procedure SetMain(Value: TXLocaleTable); // @addr $749890
    procedure RefreshList; // @addr $7498AC
    function Selected: TXLocaleTable; // @addr $749B34
  end;

function FormLocaleTableList(Main: TXLocaleTable; Tables: TXLocaleTableList): TFormLocaleTableList; // @addr $749810
procedure ReleaseFormLocaleTableList; // @addr $749858

var
  vFormLocaleTableList: TFormLocaleTableList; // @addr $A3A78C

implementation

uses SysUtils, OSWApplicationFileIO, XMisc, frmLocaleTable;

{$R *.dfm}

function FormLocaleTableList(Main: TXLocaleTable; Tables: TXLocaleTableList): TFormLocaleTableList;
begin
  if vFormLocaleTableList = nil then
    vFormLocaleTableList := TFormLocaleTableList.Create(Application);
  vFormLocaleTableList.SetMain(Main);
  vFormLocaleTableList.SetTables(Tables);
  Result := vFormLocaleTableList;
end;

procedure ReleaseFormLocaleTableList;
begin
  if vFormLocaleTableList <> nil then
  begin
    vFormLocaleTableList.Free;
    vFormLocaleTableList := nil;
  end;
end;

procedure TFormLocaleTableList.SetTables(Value: TXLocaleTableList);
begin
  FTables := Value;
  RefreshList;
  FChanged := False;
end;

procedure TFormLocaleTableList.SetMain(Value: TXLocaleTable);
begin
  FMain := Value;
  RefreshList;
  FChanged := False;
end;

procedure TFormLocaleTableList.RefreshList;
var
  OldTop, Index, I: Integer;
begin
  OldTop := ListBoxTable.TopIndex;
  Index := ListBoxTable.ItemIndex;
  ListBoxTable.Items.BeginUpdate;
  ListBoxTable.Clear;
  if FTables <> nil then
  begin
    for I := 0 to FTables.Count - 1 do
      ListBoxTable.AddItem(FTables.Get(I).FID, nil);
    ButtonAdd.Enabled := True;
    ButtonRemove.Enabled := False;
    ListBoxTable.Enabled := FTables.Count > 0;
    MenuItemFile.Enabled := True;
    MenuItemSave.Enabled := True;
    MenuItemLoad.Enabled := True;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    EditID.Text := '';
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
    ButtonFullReload.Enabled := True;
    ButtonMain.Enabled := FMain <> nil;
  end
  else
  begin
    ButtonAdd.Enabled := False;
    ButtonRemove.Enabled := False;
    ListBoxTable.Enabled := False;
    MenuItemFile.Enabled := False;
    MenuItemSave.Enabled := False;
    MenuItemLoad.Enabled := False;
    EditFileName.Text := '';
    EditFileName.Enabled := False;
    EditID.Text := '';
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
    ButtonFullReload.Enabled := False;
    ButtonMain.Enabled := False;
  end;
  if Index < 0 then Index := 0;
  if Index >= ListBoxTable.Count then Index := ListBoxTable.Count - 1;
  ListBoxTable.ItemIndex := Index;
  ListBoxTable.TopIndex := OldTop;
  ListBoxTableClick(ListBoxTable);
  ListBoxTable.Items.EndUpdate;
end;

function TFormLocaleTableList.Selected: TXLocaleTable;
begin
  if (FTables <> nil) and (ListBoxTable.ItemIndex >= 0) and
    (ListBoxTable.ItemIndex < FTables.Count) then
    Result := FTables.Get(ListBoxTable.ItemIndex)
  else Result := nil;
end;

procedure TFormLocaleTableList.ListBoxTableClick(Sender: TObject);
begin
  EditFileName.OnChange := nil;
  EditID.OnChange := nil;
  if Selected <> nil then
  begin
    EditFileName.Text := Selected.FileName;
    EditID.Text := Selected.FID;
    ButtonRemove.Enabled := True;
    EditFileName.Enabled := True;
    EditID.Enabled := True;
    ButtonEdit.Enabled := True;
    ButtonReloadSelected.Enabled := True;
  end
  else
  begin
    EditFileName.Text := '';
    EditID.Text := '';
    ButtonRemove.Enabled := False;
    EditFileName.Enabled := False;
    EditID.Enabled := False;
    ButtonEdit.Enabled := False;
    ButtonReloadSelected.Enabled := False;
  end;
  EditFileName.OnChange := EditFileNameChange;
  EditID.OnChange := EditIDChange;
end;

procedure TFormLocaleTableList.ButtonAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if (FTables <> nil) and InputQuery('Add locale table', 'ID', S) and (S <> '') then
  begin
    S := Trim(S);
    FTables.Add.FID := S;
    FChanged := True;
    RefreshList;
    ListBoxTable.ItemIndex := FTables.Count - 1;
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTableList.ButtonRemoveClick(Sender: TObject);
begin
  if (Selected <> nil) and
    (MessageDlg('Delete locale table ''' + Selected.FID + '''', mtConfirmation,
      [mbYes, mbNo], 0) = mrYes) then
  begin
    FTables.Delete(ListBoxTable.ItemIndex);
    FChanged := True;
    RefreshList;
  end;
end;

procedure TFormLocaleTableList.MenuItemSaveClick(Sender: TObject);
begin
  if FTables <> nil then
  begin
    SaveDialog.DefaultExt := 'cfg';
    if (FTables <> nil) and SaveDialog.Execute then
    begin
      FTables.SaveToTextFile(SaveDialog.FileName);
      FChanged := False;
    end;
  end;
end;

procedure TFormLocaleTableList.MenuItemLoadClick(Sender: TObject);
begin
  if FTables <> nil then
  begin
    OpenDialog.DefaultExt := 'cfg';
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      MenuItemSave.Click;
    if OpenDialog.Execute then
    begin
      FTables.LoadFromTextFile(OpenDialog.FileName);
      SetTables(FTables);
    end;
  end;
end;

procedure TFormLocaleTableList.EditFileNameChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.FileName := EditFileName.Text;
    FChanged := True;
  end;
end;

procedure TFormLocaleTableList.EditIDChange(Sender: TObject);
begin
  if Selected <> nil then
  begin
    Selected.FID := EditID.Text;
    FChanged := True;
  end;
end;

procedure TFormLocaleTableList.ButtonEditClick(Sender: TObject);
begin
  if Selected <> nil then FormLocaleTable(Selected).ShowModal;
end;

procedure TFormLocaleTableList.ButtonReloadSelectedClick(Sender: TObject);
begin
  if (Selected <> nil) and FileStreamExists(Selected.FileName) then
    Selected.LoadFromFile(Selected.FileName);
end;

procedure TFormLocaleTableList.ButtonFullReloadClick(Sender: TObject);
var
  I: Integer;
begin
  if FTables <> nil then
  begin
    for I := 0 to FTables.Count - 1 do
      if FileStreamExists(FTables.Get(I).FileName) then
        FTables.Get(I).LoadFromFile(FTables.Get(I).FileName);
    if (FMain <> nil) and FileStreamExists(FMain.FileName) then
      FMain.LoadFromFile(FMain.FileName);
  end;
end;

procedure TFormLocaleTableList.ButtonMainClick(Sender: TObject);
begin
  if FMain <> nil then FormLocaleTable(FMain).ShowModal;
end;

procedure TFormLocaleTableList.ButtonOptimizeTablesClick(Sender: TObject);
var
  Count: Integer;
begin
  if FTables <> nil then
  begin
    Count := FTables.OptimizeTables;
    ShowMessage(IntToStr(Count) + ' keys optimized');
  end;
end;

procedure TFormLocaleTableList.ButtonSaveAllAsTxtClick(Sender: TObject);
var
  I: Integer;
  Table: TXLocaleTable;
  Path: AnsiString;
begin
  for I := 0 to FTables.Count - 1 do
  begin
    Table := FTables.Get(I);
    Path := Table.FileName;
    Table.SaveToTXTFile(ExtractFilePath(Path) + XMisc.ExtractFileName(Path) + '.txt');
  end;
end;

initialization
finalization
  ReleaseFormLocaleTableList;
end.
