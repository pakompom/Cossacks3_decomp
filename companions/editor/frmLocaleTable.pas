unit frmLocaleTable;

interface

uses Classes, Forms, Controls, Dialogs, Menus, StdCtrls, XLocaleTable;

type
  TFormLocaleTable = class(TForm) // @size $374
  published
    MemoValue: TMemo; // @offset $2F8
    ListBoxTable: TListBox; // @offset $2FC
    EditKey: TEdit; // @offset $300
    ButtonAdd: TButton; // @offset $304
    ButtonRemove: TButton; // @offset $308
    ButtonSearchKey: TButton; // @offset $30C
    ButtonSearchByValue: TButton; // @offset $310
    MainMenu1: TMainMenu; // @offset $314
    MenuItemFile: TMenuItem; // @offset $318
    Save: TMenuItem; // @offset $31C
    Load: TMenuItem; // @offset $320
    OpenDialog: TOpenDialog; // @offset $324
    SaveDialog: TSaveDialog; // @offset $328
    ButtonDown: TButton; // @offset $32C
    ButtonUp: TButton; // @offset $330
    LoadCSV: TMenuItem; // @offset $334
    SaveCSV: TMenuItem; // @offset $338
    SaveAsTXT: TMenuItem; // @offset $33C
    N1: TMenuItem; // @offset $340
    N2: TMenuItem; // @offset $344
    LoadAsTXT: TMenuItem; // @offset $348
    AddFromTXT: TMenuItem; // @offset $34C
    AddFromCSV: TMenuItem; // @offset $350
    N3: TMenuItem; // @offset $354
    FindCyrillic: TMenuItem; // @offset $358
    SaveQuoted: TMenuItem; // @offset $35C
    MergeFrom: TMenuItem; // @offset $360
    procedure ButtonAddClick(Sender: TObject); // @addr $731A84
    procedure ListBoxTableClick(Sender: TObject); // @addr $731978
    procedure ButtonRemoveClick(Sender: TObject); // @addr $731B8C
    procedure ButtonSearchKeyClick(Sender: TObject); // @addr $731C74
    procedure MemoValueChange(Sender: TObject); // @addr $731D9C
    procedure ButtonSearchByValueClick(Sender: TObject); // @addr $731E28
    procedure SaveClick(Sender: TObject); // @addr $731F50
    procedure LoadClick(Sender: TObject); // @addr $731FE4
    procedure EditKeyKeyPress(Sender: TObject; var Key: Char); // @addr $7320C8
    procedure SpeedButtonUpClick(Sender: TObject); // @addr $7321A0
    procedure SpeedButtonDownClick(Sender: TObject); // @addr $732214
    procedure LoadCSVClick(Sender: TObject); // @addr $732294
    procedure SaveCSVClick(Sender: TObject); // @addr $732378
    procedure SaveAsTXTClick(Sender: TObject); // @addr $732414
    procedure LoadAsTXTClick(Sender: TObject); // @addr $7324A8
    procedure AddFromTXTClick(Sender: TObject); // @addr $73258C
    procedure AddFromCSVClick(Sender: TObject); // @addr $73262C
    procedure FindCyrillicClick(Sender: TObject); // @addr $7326CC
    procedure MergeFromClick(Sender: TObject); // @addr $732830
    procedure SaveQuotedClick(Sender: TObject); // @addr $7329C0
  private
    FTable: TXLocaleTable; // @offset $364
    FChanged: Boolean; // @offset $368
    FSearchIndex: Integer; // @offset $36C
    FSearch: AnsiString; // @offset $370
    procedure SetTable(Value: TXLocaleTable); // @addr $731700
    procedure RefreshList; // @addr $73171C
  public
    destructor Destroy; override; // @addr $7316CC
  end;

function FormLocaleTable(Table: TXLocaleTable): TFormLocaleTable; // @addr $731678
procedure ReleaseFormLocaleTable; // @addr $7316B0

implementation

uses SysUtils, Math;

{$R *.dfm}

var
  vFormLocaleTable: TFormLocaleTable; // @addr $A3A6E8

function FormLocaleTable(Table: TXLocaleTable): TFormLocaleTable;
begin
  if vFormLocaleTable = nil then vFormLocaleTable := TFormLocaleTable.Create(Application);
  vFormLocaleTable.SetTable(Table);
  Result := vFormLocaleTable;
end;

procedure ReleaseFormLocaleTable;
begin
  if vFormLocaleTable <> nil then
  begin
    vFormLocaleTable.Free;
    vFormLocaleTable := nil;
  end;
end;

destructor TFormLocaleTable.Destroy;
begin
  if Self = vFormLocaleTable then vFormLocaleTable := nil;
  inherited Destroy;
end;

procedure TFormLocaleTable.SetTable(Value: TXLocaleTable);
begin
  FTable := Value;
  RefreshList;
  FChanged := False;
end;

procedure TFormLocaleTable.RefreshList;
var
  OldTop, Index, I: Integer;
begin
  OldTop := ListBoxTable.TopIndex;
  Index := ListBoxTable.ItemIndex;
  ListBoxTable.Items.BeginUpdate;
  ListBoxTable.Clear;
  if FTable <> nil then
  begin
    for I := 0 to FTable.GetCount - 1 do
      ListBoxTable.AddItem(FTable.GetKeyByIndex(I), nil);
    ButtonAdd.Enabled := True;
    ButtonRemove.Enabled := FTable.GetCount > 0;
    ButtonSearchKey.Enabled := FTable.GetCount > 0;
    ButtonSearchByValue.Enabled := FTable.GetCount > 0;
    MemoValue.Enabled := FTable.GetCount > 0;
    EditKey.Enabled := FTable.GetCount > 0;
    ListBoxTable.Enabled := FTable.GetCount > 0;
  end
  else
  begin
    ButtonAdd.Enabled := False;
    ButtonRemove.Enabled := False;
    ButtonSearchKey.Enabled := False;
    ButtonSearchByValue.Enabled := False;
    MemoValue.Enabled := False;
    EditKey.Enabled := False;
    ListBoxTable.Enabled := False;
  end;
  if Index < 0 then Index := 0;
  if Index >= ListBoxTable.Count then Index := ListBoxTable.Count - 1;
  ListBoxTable.ItemIndex := Index;
  ListBoxTable.TopIndex := OldTop;
  ListBoxTableClick(ListBoxTable);
  ListBoxTable.Items.EndUpdate;
  FSearchIndex := ListBoxTable.ItemIndex;
end;

procedure TFormLocaleTable.ListBoxTableClick(Sender: TObject);
begin
  MemoValue.OnChange := nil;
  if (FTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
  begin
    EditKey.Text := FTable.GetKeyByIndex(ListBoxTable.ItemIndex);
    MemoValue.Text := FTable.GetValueByIndex(ListBoxTable.ItemIndex);
  end
  else
  begin
    EditKey.Text := '';
    MemoValue.Text := '';
  end;
  MemoValue.OnChange := MemoValueChange;
  FSearchIndex := ListBoxTable.ItemIndex;
end;

procedure TFormLocaleTable.ButtonAddClick(Sender: TObject);
var
  S: AnsiString;
begin
  if (FTable <> nil) and InputQuery('Add locale item', 'Key name', S) and (S <> '') then
  begin
    S := Trim(S);
    FTable.SetValueByKey(S, FTable.GetValueByKey(S));
    FChanged := True;
    RefreshList;
    ListBoxTable.ItemIndex := FTable.IndexOfKey(S);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.ButtonRemoveClick(Sender: TObject);
begin
  if (FTable <> nil) and
    (MessageDlg('Delete key ''' + FTable.GetKeyByIndex(ListBoxTable.ItemIndex) + '''',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    FTable.Delete(ListBoxTable.ItemIndex);
    FChanged := True;
    RefreshList;
  end;
end;

procedure TFormLocaleTable.ButtonSearchKeyClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if (FTable <> nil) and InputQuery('Search locale item', 'Key (sub)name', FSearch) and
    (FSearch <> '') then
  begin
    S := UpperCase(FSearch);
    for I := FSearchIndex + 1 to FTable.GetCount - 1 do
      if Pos(S, UpperCase(FTable.GetKeyByIndex(I))) > 0 then
      begin
        ListBoxTable.ItemIndex := I;
        ListBoxTableClick(ListBoxTable);
        FSearchIndex := I;
        Break;
      end;
  end;
end;

procedure TFormLocaleTable.MemoValueChange(Sender: TObject);
begin
  if (FTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
    FTable.SetValueByKey(EditKey.Text, MemoValue.Text);
end;

procedure TFormLocaleTable.ButtonSearchByValueClick(Sender: TObject);
var
  S: AnsiString;
  I: Integer;
begin
  if (FTable <> nil) and InputQuery('Search locale item', 'Value (sub)name', FSearch) and
    (FSearch <> '') then
  begin
    S := UpperCase(FSearch);
    for I := FSearchIndex + 1 to FTable.GetCount - 1 do
      if Pos(S, UpperCase(FTable.GetValueByIndex(I))) > 0 then
      begin
        ListBoxTable.ItemIndex := I;
        ListBoxTableClick(ListBoxTable);
        FSearchIndex := I;
        Break;
      end;
  end;
end;

procedure TFormLocaleTable.SaveClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'lng';
  if (FTable <> nil) and SaveDialog.Execute then
  begin
    FTable.SaveToFile(SaveDialog.FileName);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.LoadClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'lng';
  if FTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      FTable.LoadFromFile(OpenDialog.FileName);
      SetTable(FTable);
    end;
  end;
end;

procedure TFormLocaleTable.EditKeyKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (FTable <> nil) and (ListBoxTable.ItemIndex >= 0) then
    if FTable.IndexOfKey(EditKey.Text) >= 0 then ShowMessage('Key is busy')
    else
    begin
      FTable.SetKeyByIndex(ListBoxTable.ItemIndex, EditKey.Text);
      RefreshList;
    end;
end;

procedure TFormLocaleTable.SpeedButtonUpClick(Sender: TObject);
begin
  if FTable <> nil then
  begin
    FTable.Swap(ListBoxTable.ItemIndex, ListBoxTable.ItemIndex - 1);
    RefreshList;
    ListBoxTable.ItemIndex := Max(ListBoxTable.ItemIndex - 1, 0);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.SpeedButtonDownClick(Sender: TObject);
begin
  if FTable <> nil then
  begin
    FTable.Swap(ListBoxTable.ItemIndex, ListBoxTable.ItemIndex + 1);
    RefreshList;
    ListBoxTable.ItemIndex := Min(ListBoxTable.ItemIndex + 1, ListBoxTable.Count - 1);
    ListBoxTableClick(ListBoxTable);
  end;
end;

procedure TFormLocaleTable.LoadCSVClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'csv';
  if FTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveCSV.Click;
    if OpenDialog.Execute then
    begin
      FTable.LoadFromCSVFile(OpenDialog.FileName, False);
      SetTable(FTable);
    end;
  end;
end;

procedure TFormLocaleTable.SaveCSVClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'csv';
  if (FTable <> nil) and SaveDialog.Execute then
  begin
    FTable.SaveToCSVFile(SaveDialog.FileName, SaveQuoted.Checked);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.SaveAsTXTClick(Sender: TObject);
begin
  SaveDialog.DefaultExt := 'txt';
  if (FTable <> nil) and SaveDialog.Execute then
  begin
    FTable.SaveToTXTFile(SaveDialog.FileName);
    FChanged := False;
  end;
end;

procedure TFormLocaleTable.LoadAsTXTClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'txt';
  if FTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      FTable.LoadFromTXTFile(OpenDialog.FileName, False);
      SetTable(FTable);
    end;
  end;
end;

procedure TFormLocaleTable.AddFromTXTClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'txt';
  if (FTable <> nil) and OpenDialog.Execute then
  begin
    FTable.LoadFromTXTFile(OpenDialog.FileName, True);
    SetTable(FTable);
    FChanged := True;
  end;
end;

procedure TFormLocaleTable.AddFromCSVClick(Sender: TObject);
begin
  OpenDialog.DefaultExt := 'csv';
  if (FTable <> nil) and OpenDialog.Execute then
  begin
    FTable.LoadFromCSVFile(OpenDialog.FileName, True);
    SetTable(FTable);
    FChanged := True;
  end;
end;

procedure TFormLocaleTable.FindCyrillicClick(Sender: TObject);
const
  // The editor's search string at $7327E0 contains these literal question marks.
  SearchChars = '???'#$A6#$A7'??'#$AB'??????AAAAAA?CEEEEIIII?NOOOOO?OUUUUY??aaaaaa?ceeeeiiii?nooooo?ouuuuy?y';
var
  I, J: Integer;
  S: AnsiString;
begin
  if FTable <> nil then
    for I := FSearchIndex + 1 to FTable.GetCount - 1 do
    begin
      S := FTable.GetValueByIndex(I);
      for J := Length(S) downto 1 do
        if Pos(S[J], SearchChars) > 0 then
        begin
          ListBoxTable.ItemIndex := ListBoxTable.Items.IndexOf(FTable.GetKeyByIndex(I));
          ListBoxTableClick(ListBoxTable);
          FSearchIndex := I;
          Exit;
        end;
    end;
end;

procedure TFormLocaleTable.MergeFromClick(Sender: TObject);
var
  Source: TXLocaleTable;
  I: Integer;
begin
  OpenDialog.DefaultExt := 'lng';
  if FTable <> nil then
  begin
    if FChanged and (MessageDlg('Save changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      Save.Click;
    if OpenDialog.Execute then
    begin
      Source := TXLocaleTable.Create;
      Source.LoadFromFile(OpenDialog.FileName);
      for I := 0 to FTable.GetCount - 1 do
        if Source.IndexOfKey(FTable.GetKeyByIndex(I)) >= 0 then
          FTable.SetValueByKey(FTable.GetKeyByIndex(I), Source.GetValueByKey(FTable.GetKeyByIndex(I)));
      Source.Free;
      SetTable(FTable);
    end;
  end;
end;

procedure TFormLocaleTable.SaveQuotedClick(Sender: TObject);
begin
  SaveQuoted.Checked := not SaveQuoted.Checked;
end;

initialization
finalization
  ReleaseFormLocaleTable;
end.
