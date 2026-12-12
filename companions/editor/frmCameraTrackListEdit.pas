unit frmCameraTrackListEdit;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, XCameraTrack;

type
  TCameraTrackListEditForm = class(TForm) // @size $330
  published
    ListBoxListBoxCameraTracks: TListBox; // @offset $2F8
    ButtonAdd: TButton; // @offset $2FC
    ButtonDelete: TButton; // @offset $300
    ButtonEdit: TButton; // @offset $304
    ButtonClear: TButton; // @offset $308
    CheckBoxEnable: TCheckBox; // @offset $30C
    ButtonSetCurrent: TButton; // @offset $310
    ButtonLoad: TButton; // @offset $314
    ButtonSave: TButton; // @offset $318
    OpenDialog: TOpenDialog; // @offset $31C
    SaveDialog: TSaveDialog; // @offset $320
    procedure ButtonAddClick(Sender: TObject); // @addr $6DC074
    procedure ButtonDeleteClick(Sender: TObject); // @addr $6DC150
    procedure ButtonEditClick(Sender: TObject); // @addr $6DC1A8
    procedure ButtonClearClick(Sender: TObject); // @addr $6DC1FC
    procedure ButtonSetCurrentClick(Sender: TObject); // @addr $6DC22C
    procedure CheckBoxEnableClick(Sender: TObject); // @addr $6DC268
    procedure ListBoxListBoxCameraTracksClick(Sender: TObject); // @addr $6DC290
    procedure ButtonLoadClick(Sender: TObject); // @addr $6DC2AC
    procedure ButtonSaveClick(Sender: TObject); // @addr $6DC320
    procedure FormActivate(Sender: TObject); // @addr $6DC38C
  private
    FTrackList: TXCameraTrackList; // @offset $324
    FReserved: array[0..7] of Byte; // @offset $328
  public
    procedure SetTrackList(Value: TXCameraTrackList); // @addr $6DBFE0
    procedure RefreshTracks; // @addr $6DBFEC
  published
    property CameraTrackList: TXCameraTrackList read FTrackList write SetTrackList;
  end;

procedure ReleaseCameraTrackListEditForm; // @addr $6DBFA0
function CameraTrackListEditForm: TCameraTrackListEditForm; // @addr $6DBFBC

var
  vCameraTrackListEditForm: TCameraTrackListEditForm; // @addr $A3A018

implementation

uses SysUtils, frmCameraTrackEdit, frmCameraTrackPointEdit;

{$R *.dfm}

procedure ReleaseCameraTrackListEditForm;
begin
  if vCameraTrackListEditForm <> nil then
  begin
    vCameraTrackListEditForm.Free;
    vCameraTrackListEditForm := nil;
  end;
end;

function CameraTrackListEditForm: TCameraTrackListEditForm;
begin
  if vCameraTrackListEditForm = nil then vCameraTrackListEditForm := TCameraTrackListEditForm.Create(nil);
  Result := vCameraTrackListEditForm;
end;

procedure TCameraTrackListEditForm.SetTrackList(Value: TXCameraTrackList);
begin
  FTrackList := Value;
  RefreshTracks;
end;

procedure TCameraTrackListEditForm.RefreshTracks;
var
  I: Integer;
begin
  if FTrackList <> nil then
  begin
    ListBoxListBoxCameraTracks.Clear;
    for I := 0 to FTrackList.Count - 1 do
      ListBoxListBoxCameraTracks.Items.Add(FTrackList.Get(I).Name);
    ListBoxListBoxCameraTracks.ItemIndex := FTrackList.CurrentTrackIndex;
    CheckBoxEnable.Checked := FTrackList.Enable;
  end;
end;

procedure TCameraTrackListEditForm.ButtonAddClick(Sender: TObject);
var
  Track: TXCameraTrack;
begin
  if FTrackList <> nil then
  begin
    Track := FTrackList.Add;
    Track.Name := InputBox('CameraTrack', 'Name', 'CameraTrack' + IntToStr(FTrackList.Count - 1));
    CameraTrackEditForm.SetTrack(Track);
    CameraTrackEditForm.Show;
    RefreshTracks;
  end;
end;

procedure TCameraTrackListEditForm.ButtonDeleteClick(Sender: TObject);
begin
  if (FTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
  begin
    FTrackList.Delete(ListBoxListBoxCameraTracks.ItemIndex);
    CameraTrackEditForm.SetTrack(nil);
    CameraTrackEditForm.Hide;
    RefreshTracks;
  end;
end;

procedure TCameraTrackListEditForm.ButtonEditClick(Sender: TObject);
begin
  if (FTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
  begin
    CameraTrackEditForm.SetTrack(FTrackList.Get(ListBoxListBoxCameraTracks.ItemIndex));
    CameraTrackEditForm.Show;
  end;
end;

procedure TCameraTrackListEditForm.ButtonClearClick(Sender: TObject);
begin
  if FTrackList <> nil then
  begin
    FTrackList.Clear;
    CameraTrackEditForm.RefreshTrack;
    CameraTrackPointEdit.Hide;
    RefreshTracks;
  end;
end;

procedure TCameraTrackListEditForm.ButtonSetCurrentClick(Sender: TObject);
begin
  if (FTrackList <> nil) and (ListBoxListBoxCameraTracks.ItemIndex >= 0) then
    FTrackList.CurrentTrackIndex := ListBoxListBoxCameraTracks.ItemIndex;
end;

procedure TCameraTrackListEditForm.CheckBoxEnableClick(Sender: TObject);
begin
  if FTrackList <> nil then FTrackList.Enable := CheckBoxEnable.Checked;
end;

procedure TCameraTrackListEditForm.ListBoxListBoxCameraTracksClick(Sender: TObject);
begin
  ButtonEditClick(Sender);
  ButtonSetCurrentClick(Sender);
end;

procedure TCameraTrackListEditForm.ButtonLoadClick(Sender: TObject);
begin
  if (FTrackList <> nil) and OpenDialog.Execute then
  begin
    FTrackList.LoadFromBinFile(OpenDialog.FileName);
    RefreshTracks;
  end;
end;

procedure TCameraTrackListEditForm.ButtonSaveClick(Sender: TObject);
begin
  if (FTrackList <> nil) and SaveDialog.Execute then
    FTrackList.SaveToBinFile(SaveDialog.FileName);
end;

procedure TCameraTrackListEditForm.FormActivate(Sender: TObject);
begin
  RefreshTracks;
end;

initialization
finalization
  ReleaseCameraTrackListEditForm;
end.
