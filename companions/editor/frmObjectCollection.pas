unit frmObjectCollection;

interface

uses Classes, Controls, Forms, StdCtrls, Menus, Dialogs, ExtCtrls, Grids, Buttons, XObjectCollection;

type
  TFormObjectCollection = class(TForm) // @size $340
  published
    MainMenuObjectCollcetion: TMainMenu; // @offset $2F8
    OpenDialogObjectCollection: TOpenDialog; // @offset $2FC
    SaveDialogObjectCollection: TSaveDialog; // @offset $300
    ObjectCollcetionFile: TMenuItem; // @offset $304
    ObjectCollcetionOpen: TMenuItem; // @offset $308
    ObjectCollcetionSaveAs: TMenuItem; // @offset $30C
    StringGridObjectCollection: TStringGrid; // @offset $310
    PanelTop: TPanel; // @offset $314
    SpeedButtonObjectCollectionItemAdd: TSpeedButton; // @offset $318
    SpeedButtonObjectCollectionItemRemove: TSpeedButton; // @offset $31C
    SpeedButtonObjectCollectionItemEditProperties: TSpeedButton; // @offset $320
    SpeedButtonObjectCollectionItemEditLodActor: TSpeedButton; // @offset $324
    ObjectCollcetionSearch: TMenuItem; // @offset $328
    ObjectCollcetionSearchRaceName: TMenuItem; // @offset $32C
    ObjectCollcetionSearchBaseName: TMenuItem; // @offset $330
    procedure ObjectCollcetionOpenClick(Sender: TObject); // @addr $6DEDCC
    procedure ObjectCollcetionSaveAsClick(Sender: TObject); // @addr $6DEEF8
    procedure SpeedButtonObjectCollectionItemAddClick(Sender: TObject); // @addr $6DEF00
    procedure SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject); // @addr $6DEF58
    procedure SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject); // @addr $6DEFF0
    procedure StringGridObjectCollectionClick(Sender: TObject); // @addr $6DF070
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean); // @addr $6DF09C
    procedure SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject); // @addr $6DF10C
    procedure ObjectCollcetionSearchRaceNameClick(Sender: TObject); // @addr $6DF1C4
    procedure ObjectCollcetionSearchBaseNameClick(Sender: TObject); // @addr $6DF2C4

  private
    FFileName: AnsiString; // @offset $334
    FChanged: Boolean; // @offset $338
    FCollection: TXObjectCollection; // @offset $33C
    procedure SaveAs; // @addr $6DE9B4
    procedure Save; // @addr $6DEAE0
    procedure EnableButtons; // @addr $6DEB10
    procedure DisableButtons; // @addr $6DEB3C
    procedure SetClassObjectCollection(Value: TXObjectCollection); // @addr $6DEB68
    procedure UpdateGrid; // @addr $6DEC60
    procedure ClearGrid; // @addr $6DED74
  published
    property ClassObjectCollection: TXObjectCollection read FCollection write SetClassObjectCollection;
    property FileName: AnsiString read FFileName write FFileName;
  end;

function FormObjectCollection: TFormObjectCollection; // @addr $6DE974
procedure ReleaseFormObjectCollection; // @addr $6DE998

var
  vFormObjectCollection: TFormObjectCollection; // @addr $A3A038

implementation

uses Windows, SysUtils, Math, frmProperties, formActorEdit;

{$R *.dfm}

function FormObjectCollection: TFormObjectCollection;
begin
  if vFormObjectCollection = nil then vFormObjectCollection := TFormObjectCollection.Create(nil);
  Result := vFormObjectCollection;
end;

procedure ReleaseFormObjectCollection;
begin
  if vFormObjectCollection <> nil then
  begin
    vFormObjectCollection.Free;
    vFormObjectCollection := nil;
  end;
end;

procedure TFormObjectCollection.SaveAs;
var
  Dir: AnsiString;
begin
  if (FCollection <> nil) and SaveDialogObjectCollection.Execute and
    (SaveDialogObjectCollection.FileName <> '') then
  begin
    FFileName := SaveDialogObjectCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FCollection.SaveToFile(FFileName);
    SetClassObjectCollection(FCollection);
  end;
end;

procedure TFormObjectCollection.Save;
begin
  if FCollection <> nil then FCollection.SaveToFile(FFileName);
  FCollection.FileName := FFileName;
end;

procedure TFormObjectCollection.EnableButtons;
begin
  SpeedButtonObjectCollectionItemRemove.Enabled := True;
  SpeedButtonObjectCollectionItemEditProperties.Enabled := True;
  SpeedButtonObjectCollectionItemEditLodActor.Enabled := True;
end;

procedure TFormObjectCollection.DisableButtons;
begin
  SpeedButtonObjectCollectionItemRemove.Enabled := False;
  SpeedButtonObjectCollectionItemEditProperties.Enabled := False;
  SpeedButtonObjectCollectionItemEditLodActor.Enabled := False;
end;

procedure TFormObjectCollection.SetClassObjectCollection(Value: TXObjectCollection);
begin
  FCollection := Value;
  if FCollection <> nil then
  begin
    DisableButtons;
    FChanged := False;
    FFileName := FCollection.FileName;
    StringGridObjectCollection.Cells[0, 0] := 'Race Name';
    StringGridObjectCollection.Cells[1, 0] := 'Base Name';
    StringGridObjectCollection.Cells[2, 0] := 'Base ID';
    if FCollection.Count <= 0 then ObjectCollcetionSaveAs.Enabled := False
    else ObjectCollcetionSaveAs.Enabled := True;
    ClearGrid;
    UpdateGrid;
  end;
  StringGridObjectCollectionClick(StringGridObjectCollection);
end;

procedure TFormObjectCollection.UpdateGrid;
var
  I: Integer;
begin
  StringGridObjectCollection.RowCount := Max(2, FCollection.Count + 1);
  for I := 0 to FCollection.Count - 1 do
  begin
    StringGridObjectCollection.Cells[0, I + 1] := FCollection.GetObjectItems(I).RaceName;
    StringGridObjectCollection.Cells[1, I + 1] := FCollection.GetObjectItems(I).BaseName;
    StringGridObjectCollection.Cells[2, I + 1] := IntToStr(FCollection.GetObjectItems(I).Priority);
  end;
end;

procedure TFormObjectCollection.ClearGrid;
var
  I: Integer;
begin
  for I := StringGridObjectCollection.RowCount downto 1 do
  begin
    StringGridObjectCollection.Cells[0, I] := '';
    StringGridObjectCollection.Cells[1, I] := '';
    StringGridObjectCollection.Cells[2, I] := '';
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionOpenClick(Sender: TObject);
var
  Dir: AnsiString;
begin
  if (FCollection <> nil) and OpenDialogObjectCollection.Execute then
  begin
    ClearGrid;
    FFileName := OpenDialogObjectCollection.FileName;
    Dir := ExtractFilePath(Application.ExeName);
    if Pos(FFileName, Dir) >= 0 then Delete(FFileName, 1, Length(Dir));
    FFileName := '.\' + FFileName;
    FCollection.LoadFromFile(FFileName);
    UpdateGrid;
    if FCollection.Count > 0 then ObjectCollcetionSaveAs.Enabled := True;
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSaveAsClick(Sender: TObject);
begin
  SaveAs;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemAddClick(Sender: TObject);
begin
  if FCollection <> nil then
  begin
    FCollection.Add;
    ClearGrid;
    UpdateGrid;
    FChanged := True;
    if FCollection.Count > 0 then
    begin
      ObjectCollcetionSaveAs.Enabled := True;
      EnableButtons;
    end
    else DisableButtons;
  end;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemRemoveClick(Sender: TObject);
begin
  if FCollection <> nil then
  begin
    if FCollection.Count <> 0 then FCollection.Delete(StringGridObjectCollection.Row - 1);
    ClearGrid;
    UpdateGrid;
    FChanged := True;
    if FCollection.Count = 0 then ObjectCollcetionSaveAs.Enabled := False;
    if FCollection.Count > 0 then
    begin
      ObjectCollcetionSaveAs.Enabled := True;
      EnableButtons;
    end
    else DisableButtons;
  end;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditPropertiesClick(Sender: TObject);
begin
  if FCollection <> nil then
  begin
    FormProperties.ClassProperties := FCollection.GetObjectItems(StringGridObjectCollection.Row - 1).Properties;
    FormProperties.FileName := FCollection.GetObjectItems(StringGridObjectCollection.Row - 1).PropertiesFileName;
    FormProperties.ShowModal;
    SetClassObjectCollection(FCollection);
  end;
end;

procedure TFormObjectCollection.StringGridObjectCollectionClick(Sender: TObject);
begin
  if FCollection <> nil then
    if FCollection.Count > 0 then EnableButtons else DisableButtons;
end;

procedure TFormObjectCollection.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if (FCollection <> nil) and (FChanged = True) then
    if Application.MessageBox('Save changes ?', 'File changed', MB_YESNO) = IDYES then
      if FFileName = '' then SaveAs else Save;
end;

procedure TFormObjectCollection.SpeedButtonObjectCollectionItemEditLodActorClick(Sender: TObject);
begin
  if FCollection <> nil then
  begin
    FormEditActor.FileName := FCollection.GetObjectItems(StringGridObjectCollection.Row - 1).LODActorFileName;
    FormEditActor.ClassLODActor := FCollection.GetObjectItems(StringGridObjectCollection.Row - 1).LODActor;
    FormEditActor.ShowModal;
    SetClassObjectCollection(FCollection);
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSearchRaceNameClick(Sender: TObject);
var
  Value: AnsiString;
  I: Integer;
begin
  if FCollection <> nil then
  begin
    Value := 'Enter Rase Name';
    if InputQuery('Input Box', 'Prompt', Value) then
      for I := 0 to FCollection.Count - 1 do
        if FCollection.GetObjectItems(I).RaceName = Value then
        begin
          StringGridObjectCollection.Refresh;
          StringGridObjectCollection.Row := I + 1;
        end;
  end;
end;

procedure TFormObjectCollection.ObjectCollcetionSearchBaseNameClick(Sender: TObject);
var
  Value: AnsiString;
  I: Integer;
begin
  if FCollection <> nil then
  begin
    Value := 'Enter Base Name';
    if InputQuery('Input Box', 'Prompt', Value) then
      for I := 0 to FCollection.Count - 1 do
        if FCollection.GetObjectItems(I).BaseName = Value then
        begin
          StringGridObjectCollection.Refresh;
          StringGridObjectCollection.Row := I + 1;
        end;
  end;
end;

initialization
finalization
  ReleaseFormObjectCollection;
end.
