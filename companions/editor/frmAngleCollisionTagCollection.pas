unit frmAngleCollisionTagCollection;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, ComCtrls, XCollisionTags;

type
  TAngleCollisionTagCollectionForm = class(TForm) // @size $340
  published
    ListBoxAngleCollisionTagCollection: TListBox; // @offset $2F8
    EditTag: TEdit; // @offset $2FC
    UpDownTag: TUpDown; // @offset $300
    LabelTag: TLabel; // @offset $304
    ButtonAdd: TButton; // @offset $308
    ButtonRemove: TButton; // @offset $30C
    ButtonSave: TButton; // @offset $310
    EditStartAngle: TEdit; // @offset $314
    UpDownStartAngle: TUpDown; // @offset $318
    Label1: TLabel; // @offset $31C
    EditEndAngle: TEdit; // @offset $320
    UpDownEndAngle: TUpDown; // @offset $324
    Label2: TLabel; // @offset $328
    ButtonLoad: TButton; // @offset $32C
    OpenDialog1: TOpenDialog; // @offset $330
    SaveDialog1: TSaveDialog; // @offset $334
    ButtonSaveAs: TButton; // @offset $338
    procedure ButtonAddClick(Sender: TObject); // @addr $7035E4
    procedure ButtonRemoveClick(Sender: TObject); // @addr $703600
    procedure ButtonSaveClick(Sender: TObject); // @addr $703640
    procedure EditTagChange(Sender: TObject); // @addr $703660
    procedure EditStartAngleChange(Sender: TObject); // @addr $7036B8
    procedure EditEndAngleChange(Sender: TObject); // @addr $703718
    procedure ListBoxAngleCollisionTagCollectionClick(Sender: TObject); // @addr $703778
    procedure ButtonLoadClick(Sender: TObject); // @addr $7038A4
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $703918
  private
    FTags: TXAngleCollisionTagCollection; // @offset $33C
  public
    procedure RefreshTags; // @addr $703410
    procedure SetTags(Value: TXAngleCollisionTagCollection); // @addr $7035D8
  end;

procedure ReleaseAngleCollisionTagCollectionForm; // @addr $7033D0
function AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm; // @addr $7033EC

var
  vAngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm; // @addr $A3A114

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseAngleCollisionTagCollectionForm;
begin
  if vAngleCollisionTagCollectionForm <> nil then
  begin
    vAngleCollisionTagCollectionForm.Free;
    vAngleCollisionTagCollectionForm := nil;
  end;
end;

function AngleCollisionTagCollectionForm: TAngleCollisionTagCollectionForm;
begin
  if vAngleCollisionTagCollectionForm = nil then vAngleCollisionTagCollectionForm := TAngleCollisionTagCollectionForm.Create(nil);
  Result := vAngleCollisionTagCollectionForm;
end;

procedure TAngleCollisionTagCollectionForm.RefreshTags;
var
  S: AnsiString;
  Index, I: Integer;
begin
  if FTags <> nil then
  begin
    Index := ListBoxAngleCollisionTagCollection.ItemIndex;
    ListBoxAngleCollisionTagCollection.Clear;
    for I := 0 to FTags.Count - 1 do
    begin
      S := '(';
      S := S + FloatToStr(Round(FTags.GetAngleCollisionTag(I).StartAngle * 1000) / 1000);
      S := S + ';';
      S := S + FloatToStr(Round(FTags.GetAngleCollisionTag(I).EndAngle * 1000) / 1000);
      S := S + ') - ';
      S := S + IntToStr(FTags.GetAngleCollisionTag(I).Tag);
      ListBoxAngleCollisionTagCollection.Items.Add(S);
    end;
    ListBoxAngleCollisionTagCollection.ItemIndex := Index;
  end;
end;

procedure TAngleCollisionTagCollectionForm.SetTags(Value: TXAngleCollisionTagCollection);
begin
  FTags := Value;
  RefreshTags;
end;

procedure TAngleCollisionTagCollectionForm.ButtonAddClick(Sender: TObject);
begin
  if FTags <> nil then
  begin
    FTags.AddAngleCollisionTag;
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonRemoveClick(Sender: TObject);
begin
  if FTags <> nil then
  begin
    FTags.Delete(ListBoxAngleCollisionTagCollection.ItemIndex);
    ListBoxAngleCollisionTagCollection.DeleteSelected;
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveClick(Sender: TObject);
begin
  if FTags <> nil then
  begin
    FTags.SaveToFile(FTags.FileName);
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditTagChange(Sender: TObject);
begin
  if FTags <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).Tag := UpDownTag.Position;
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditStartAngleChange(Sender: TObject);
begin
  if FTags <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).StartAngle := UpDownStartAngle.Position;
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.EditEndAngleChange(Sender: TObject);
begin
  if FTags <> nil then
  begin
    if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
      FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).EndAngle := UpDownEndAngle.Position;
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ListBoxAngleCollisionTagCollectionClick(Sender: TObject);
begin
  if ListBoxAngleCollisionTagCollection.ItemIndex >= 0 then
  begin
    EditStartAngle.OnChange := nil;
    UpDownStartAngle.Position := Round(FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).StartAngle);
    EditStartAngle.OnChange := EditStartAngleChange;
    EditEndAngle.OnChange := nil;
    UpDownEndAngle.Position := Round(FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).EndAngle);
    EditEndAngle.OnChange := EditEndAngleChange;
    EditTag.OnChange := nil;
    UpDownTag.Position := Round(FTags.GetAngleCollisionTag(ListBoxAngleCollisionTagCollection.ItemIndex).Tag);
    EditTag.OnChange := EditTagChange;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonLoadClick(Sender: TObject);
begin
  if (FTags <> nil) and OpenDialog1.Execute then
  begin
    FTags.LoadFromFile(OpenDialog1.FileName);
    RefreshTags;
  end;
end;

procedure TAngleCollisionTagCollectionForm.ButtonSaveAsClick(Sender: TObject);
begin
  if (FTags <> nil) and SaveDialog1.Execute then FTags.SaveToFile(SaveDialog1.FileName);
end;

initialization
finalization
  ReleaseAngleCollisionTagCollectionForm;
end.
