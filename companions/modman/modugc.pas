unit modugc;

interface

uses Classes, Forms, Controls, StdCtrls, OSWMod;

type
  TModugc = class(TForm) // @size $368
  published
    LabelPublishedFileId: TLabel; // @offset $2F8
    EditPublishedFileId: TEdit; // @offset $2FC
    LabelContentFolder: TLabel; // @offset $300
    EditContentFolder: TEdit; // @offset $304
    LabelPreviewfile: TLabel; // @offset $308
    EditPreviewfile: TEdit; // @offset $30C
    LabelOwnerSteamId: TLabel; // @offset $310
    EditOwnerSteamId: TEdit; // @offset $314
    LabelVisibility: TLabel; // @offset $318
    ComboBoxVisibility: TComboBox; // @offset $31C
    LabelTitle: TLabel; // @offset $320
    EditTitle: TEdit; // @offset $324
    LabelDescription: TLabel; // @offset $328
    MemoDescription: TMemo; // @offset $32C
    LabelUrl: TLabel; // @offset $330
    EditUrl: TEdit; // @offset $334
    LabelTags: TLabel; // @offset $338
    EditTags: TEdit; // @offset $33C
    CheckBoxAcceptedforuse: TCheckBox; // @offset $340
    CheckBoxBanned: TCheckBox; // @offset $344
    LabelChangenote: TLabel; // @offset $348
    MemoChangenote: TMemo; // @offset $34C
    ButtonOk: TButton; // @offset $350
    ButtonCancel: TButton; // @offset $354
    ButtonClose: TButton; // @offset $358
    LabelDepot: TLabel; // @offset $35C
    MemoDepot: TMemo; // @offset $360
    procedure ButtonOkClick(Sender: TObject); // @addr $7C2344
    procedure ButtonCancelClick(Sender: TObject); // @addr $7C2488
  public
    Data: TOSWModDat; // @offset $364
    procedure SetMod(Item: TOSWModLib; ReadOnly: Boolean); // @addr $7C1E40
  end;

var
  Details: TModugc; // @addr $7D8358

procedure FreeModUGC; // @addr $7C1E00
function GetModUGC: TModugc; // @addr $7C1E1C

implementation

uses SysUtils, OSWFileStream;

{$R *.dfm}

{ @routine $7C1E00 FreeModUGC }
procedure FreeModUGC;
begin
  if Details <> nil then
  begin
    Details.Free;
    Details := nil;
  end;
end;
{ @end $7C1E00 }

{ @routine $7C1E1C GetModUGC }
function GetModUGC: TModugc;
begin
  if Details = nil then Details := TModugc.Create(nil);
  Result := Details;
end;
{ @end $7C1E1C }

{ @routine $7C1E40 TModugc_SetMod }
procedure TModugc.SetMod(Item: TOSWModLib; ReadOnly: Boolean);
var
  Path: AnsiString;
  I: Integer;
begin
  Data := Item.FData;
  if Data <> nil then
  begin
    EditPublishedFileId.Text := IntToStr(Int64(Data.FPublishedFileID));
    EditPublishedFileId.ReadOnly := True;
    EditContentFolder.Text := Data.FContentFolder;
    EditContentFolder.ReadOnly := True;
    if (Data.FPreviewFile <> '') and not Item.IsRoot and
      IsRelativePath(Data.FPreviewFile) and not FastFileExists(Data.FPreviewFile) and
      (Pos(Item.FLibrary.FRootDir + '\', Data.FPreviewFile) = 1) then
    begin
      Path := Data.FPreviewFile;
      Delete(Path, 1, Length(Item.FLibrary.FRootDir + '\'));
      if Pos('\', Path) > 1 then Delete(Path, 1, Pos('\', Path));
      if Item.FileExist(Path) then
      begin
        if FastFileExists(Data.FContentFolder + '\' + Path) then
          Path := Data.FContentFolder + '\' + Path
        else if FastFileExists(Item.FDirectory + '\' + Path) then
          Path := Item.FDirectory + '\' + Path
        else
          Path := Data.FPreviewFile;
      end
      else
        Path := Data.FPreviewFile;
      EditPreviewfile.Text := Path;
    end
    else
      EditPreviewfile.Text := Data.FPreviewFile;
    EditPreviewfile.ReadOnly := ReadOnly;
    EditOwnerSteamId.Text := IntToStr(Int64(Data.FOwnerID));
    EditOwnerSteamId.ReadOnly := True;
    ComboBoxVisibility.ItemIndex := Data.FVisibility;
    ComboBoxVisibility.Enabled := not ReadOnly;
    EditTitle.Text := Data.FTitle;
    EditTitle.ReadOnly := ReadOnly;
    MemoDescription.Text := Data.FDescription;
    MemoDescription.ReadOnly := ReadOnly;
    EditUrl.Text := Data.FURL;
    EditUrl.ReadOnly := ReadOnly;
    EditTags.Text := Data.FTags.CommaText;
    EditTags.ReadOnly := ReadOnly;
    CheckBoxAcceptedforuse.Checked := Data.FAccepted;
    CheckBoxAcceptedforuse.Enabled := False;
    CheckBoxBanned.Checked := Data.FBanned;
    CheckBoxBanned.Enabled := False;
    MemoChangenote.Text := Data.FNote;
    MemoChangenote.ReadOnly := ReadOnly;
    MemoDepot.Clear;
    for I := 0 to Item.GetCountOfFiles - 1 do
      MemoDepot.Lines.Add(Item.GetFileByIndex(I));
    ButtonOk.Enabled := not ReadOnly;
    ButtonOk.Visible := not ReadOnly;
    ButtonCancel.Enabled := not ReadOnly;
    ButtonCancel.Visible := not ReadOnly;
    ButtonClose.Enabled := ReadOnly;
    ButtonClose.Visible := ReadOnly;
  end
  else
  begin
    ButtonOk.Enabled := False;
    ButtonOk.Visible := False;
    ButtonCancel.Enabled := False;
    ButtonCancel.Visible := False;
    ButtonClose.Enabled := True;
    ButtonClose.Visible := True;
  end;
end;
{ @end $7C1E40 }

{ @routine $7C2344 TModugc_ButtonOkClick }
procedure TModugc.ButtonOkClick(Sender: TObject);
begin
  if Data <> nil then
  begin
    Data.FContentFolder := EditContentFolder.Text;
    Data.FPreviewFile := EditPreviewfile.Text;
    Data.FVisibility := ComboBoxVisibility.ItemIndex;
    Data.FTitle := EditTitle.Text;
    Data.FDescription := MemoDescription.Text;
    Data.FURL := EditUrl.Text;
    Data.FTags.CommaText := EditTags.Text;
    Data.FNote := MemoChangenote.Text;
  end;
end;
{ @end $7C2344 }

{ @routine $7C2488 TModugc_ButtonCancelClick }
procedure TModugc.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;
{ @end $7C2488 }

initialization
finalization
  FreeModUGC;
end.
