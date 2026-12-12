unit modapp;

interface

uses Classes, Forms, Controls, Dialogs, ExtCtrls, StdCtrls, CheckLst,
  OSWMod, XLocaleTable, OSWCadencer, steamwraptypes, XDScriptSteamAPP;

type
  TModfrm = class(TForm) // @size $340
  published
    Bevel: TBevel; // @offset $2F8
    Banner: TImage; // @offset $2FC
    ButtonUp: TButton; // @offset $300
    ButtonDn: TButton; // @offset $304
    ButtonCreate: TButton; // @offset $308
    ListMods: TCheckListBox; // @offset $30C
    ButtonCreateWorkshop: TButton; // @offset $310
    ButtonUploadWorkshop: TButton; // @offset $314
    ButtonInfo: TButton; // @offset $318
    ButtonStart: TButton; // @offset $31C
    ButtonDelete: TButton; // @offset $320
    ButtonEnterWorkshop: TButton; // @offset $324
    procedure ListModsClick(Sender: TObject); // @addr $7C2898
    procedure ListModsClickCheck(Sender: TObject); // @addr $7C28B4
    procedure ButtonUpClick(Sender: TObject); // @addr $7C294C
    procedure ButtonDnClick(Sender: TObject); // @addr $7C29FC
    procedure ButtonCreateClick(Sender: TObject); // @addr $7C2AB0
    procedure ButtonCreateWorkshopClick(Sender: TObject); // @addr $7C2D6C
    procedure ButtonUploadWorkshopClick(Sender: TObject); // @addr $7C2E28
    procedure ButtonEnterWorkshopClick(Sender: TObject); // @addr $7C2EAC
    procedure ButtonInfoClick(Sender: TObject); // @addr $7C2FA0
    procedure ButtonStartClick(Sender: TObject); // @addr $7C2FCC
    procedure ButtonDeleteClick(Sender: TObject); // @addr $7C3020
    procedure BannerDblClick(Sender: TObject); // @addr $7C31FC
    procedure BannerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer); // @addr $7C324C
    procedure BannerMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer); // @addr $7C32C4
  private
    SaveToGameRoot: Boolean; // @offset $328
    BuildVersion: AnsiString; // @offset $32C
    Locale: TXLocaleTable; // @offset $330
    Locales: TXLocaleTableList; // @offset $334
    SelectedIndex: Integer; // @offset $338
    Cadencer: TOSWCadencer; // @offset $33C
    function ModMessageDlg(const Title, Msg, YesText, NoText, OKText, CancelText: AnsiString;
      Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer; // @addr $7C33B8
    procedure RefreshMods; // @addr $7C34E0
    procedure SelectMod(Index: Integer); // @addr $7C3510
    procedure PopulateList; // @addr $7C3768
    procedure CreateModDirectory; // @addr $7C3944
  public
    constructor Create(AOwner: TComponent); override; // @addr $7C3984
    destructor Destroy; override; // @addr $7C41A0
    function Text(const Key: AnsiString; Default: AnsiString): AnsiString; // @addr $7C41F0
    function SelectedMod: TOSWModLib; // @addr $7C431C
    function PrepareWorkshop: Boolean; // @addr $7C435C
    procedure WorkshopEvent(Kind: TWorkshopEvent; Status: TResult); // @addr $7C4414
    function InitSteam: Boolean; // @addr $7C47AC
    procedure FreeSteam; // @addr $7C4808
    function SteamRunning: Boolean; // @addr $7C4828
  end;

var
  Modfrm: TModfrm; // @addr $7D8360

implementation

uses Windows, ShellAPI, SysUtils, OSWApplicationFileIO, OSWFileStream, OSWSerializer,
  OSWGraphicsFormats, OSWCrossPlatform, OSWGeometry, XDMScript, XDScriptMisc, steamwrap, modugc;

{$R *.dfm}

{ @routine $7C2898 TModfrm_ListModsClick }
procedure TModfrm.ListModsClick(Sender: TObject);
begin
  SelectMod(ListMods.ItemIndex);
end;
{ @end $7C2898 }

{ @routine $7C28B4 TModfrm_ListModsClickCheck }
procedure TModfrm.ListModsClickCheck(Sender: TObject);
begin
  if (ListMods.ItemIndex >= 0) and (ListMods.ItemIndex < vApplicationFileIO.FMods.GetCount) then
  begin
    vApplicationFileIO.FMods.GetMod(ListMods.ItemIndex).SetDisabled(not ListMods.Checked[ListMods.ItemIndex]);
    vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
  end;
end;
{ @end $7C28B4 }

{ @routine $7C294C TModfrm_ButtonUpClick }
procedure TModfrm.ButtonUpClick(Sender: TObject);
begin
  if (ListMods.ItemIndex > 0) and (ListMods.ItemIndex < vApplicationFileIO.FMods.GetCount) then
  begin
    SelectedIndex := ListMods.ItemIndex;
    vApplicationFileIO.FMods.Exchange(SelectedIndex - 1, SelectedIndex);
    vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
    PopulateList;
    Dec(SelectedIndex);
    ListMods.ItemIndex := SelectedIndex;
    SelectMod(SelectedIndex);
  end;
end;
{ @end $7C294C }

{ @routine $7C29FC TModfrm_ButtonDnClick }
procedure TModfrm.ButtonDnClick(Sender: TObject);
begin
  if (ListMods.ItemIndex >= 0) and (ListMods.ItemIndex < vApplicationFileIO.FMods.GetCount - 1) then
  begin
    SelectedIndex := ListMods.ItemIndex;
    vApplicationFileIO.FMods.Exchange(SelectedIndex + 1, SelectedIndex);
    vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
    PopulateList;
    Inc(SelectedIndex);
    ListMods.ItemIndex := SelectedIndex;
    SelectMod(SelectedIndex);
  end;
end;
{ @end $7C29FC }

{ @routine $7C2AB0 TModfrm_ButtonCreateClick }
procedure TModfrm.ButtonCreateClick(Sender: TObject);
var
  Path: AnsiString;
begin
  try
    Path := 'myownmod' + IntToStr(vApplicationFileIO.FMods.GetCount);
    if InputQuery('', '', Path) and (Path <> '') then
    begin
      Path := StringReplace(OSWDirSeparators(Path), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
      Path := ExcludeTrailingPathDelimiter(Path);
      if (Length(Path) >= 2) and (Path[1] = '.') and (Path[2] = '\') then Delete(Path, 1, 2);
      if (Length(Path) >= 1) and (Path[1] = '\') then Delete(Path, 1, 1);
      if Pos(vApplicationFileIO.FMods.FRootDir + '\', Path) = 1 then
        Delete(Path, 1, Length(vApplicationFileIO.FMods.FRootDir + '\'));
      CreateDirectories(vApplicationFileIO.FMods.FRootDir + '\' + Path);
      if OSWDirectoryExists(vApplicationFileIO.FMods.FRootDir + '\' + Path) then
      begin
        vApplicationFileIO.FMods.AddMod(vApplicationFileIO.FMods.FRootDir + '\' + Path);
        vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
        PopulateList;
        SelectedIndex := vApplicationFileIO.FMods.GetCount - 1;
        ListMods.ItemIndex := SelectedIndex;
        SelectMod(SelectedIndex);
      end;
    end;
  except
  end;
end;
{ @end $7C2AB0 }

{ @routine $7C2D6C TModfrm_ButtonCreateWorkshopClick }
procedure TModfrm.ButtonCreateWorkshopClick(Sender: TObject);
var
  Item: TOSWModLib;
begin
  try
    Item := SelectedMod;
    if (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopCanCreate(Item) then
    begin
      Item.GetOrCreate(0, Item.FDirectory);
      Item.FData.FOwnerID := UInt64(SteamUser_GetSteamID());
      GetModUGC.SetMod(Item, False);
      if GetModUGC.ShowModal = mrOk then
      begin
        SteamCallbacksManager.CreateWorkshopItem(Item);
        RefreshMods;
      end
      else
        Item.FreeDat;
    end;
  except
  end;
end;
{ @end $7C2D6C }

{ @routine $7C2E28 TModfrm_ButtonUploadWorkshopClick }
procedure TModfrm.ButtonUploadWorkshopClick(Sender: TObject);
var
  Item: TOSWModLib;
begin
  try
    Item := SelectedMod;
    if (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopCanUpload(Item) then
    begin
      GetModUGC.SetMod(Item, False);
      if GetModUGC.ShowModal = mrOk then
      begin
        SteamCallbacksManager.UploadWorkshopItem(Item);
        RefreshMods;
      end;
    end;
  except
  end;
end;
{ @end $7C2E28 }

{ @routine $7C2EAC TModfrm_ButtonEnterWorkshopClick }
procedure TModfrm.ButtonEnterWorkshopClick(Sender: TObject);
var
  URL: AnsiString;
begin
  try
    if SteamRunning then
    begin
      URL := Format('http://steamcommunity.com/app/%d/workshop', [SteamUtils_GetAppID()]);
      ShellExecute(Application.Handle, 'open', PChar(URL), nil, nil, SW_SHOWNORMAL);
    end;
  except
  end;
end;
{ @end $7C2EAC }

{ @routine $7C2FA0 TModfrm_ButtonInfoClick }
procedure TModfrm.ButtonInfoClick(Sender: TObject);
var
  Item: TOSWModLib;
begin
  Item := SelectedMod;
  if Item <> nil then
  begin
    GetModUGC.SetMod(Item, True);
    GetModUGC.ShowModal;
  end;
end;
{ @end $7C2FA0 }

{ @routine $7C2FCC TModfrm_ButtonStartClick }
procedure TModfrm.ButtonStartClick(Sender: TObject);
begin
  if Self = Application.MainForm then
  begin
    ShellExecute(0, 'open', 'cossacks.exe', nil, nil, SW_SHOWNORMAL);
    OSWCrossPlatform.Sleep(1000);
  end;
  Close;
end;
{ @end $7C2FCC }

{ @routine $7C3020 TModfrm_ButtonDeleteClick }
procedure TModfrm.ButtonDeleteClick(Sender: TObject);
var
  Item: TOSWModLib;
begin
  Item := SelectedMod;
  if Item <> nil then
    if ModMessageDlg(Text('MODMAN.CAP.CONFIRM', 'Confirmation'), Text('MODMAN.MSG.SURE', 'Are you sure?'),
      Text('MODMAN.BUTTON.YES', 'Yes'), Text('MODMAN.BUTTON.NO', 'No'), '', '',
      mtConfirmation, [mbYes, mbNo]) = mrYes then
    begin
      if (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared and
        (Item.FFileID > 0) and (Item.FData <> nil) then
        SteamUGC_UnsubscribeItem(Item.FFileID);
      vApplicationFileIO.FMods.RemMod(Item);
      RefreshMods;
    end;
end;
{ @end $7C3020 }

{ @routine $7C31FC TModfrm_BannerDblClick }
procedure TModfrm.BannerDblClick(Sender: TObject);
begin
  vApplicationFileIO.FMods.Update;
  vApplicationFileIO.FMods.LoadFromFile(vApplicationFileIO.FMods.FIniFile);
  if SteamRunning then PrepareWorkshop else InitSteam;
  RefreshMods;
end;
{ @end $7C31FC }

{ @routine $7C324C TModfrm_BannerMouseMove }
procedure TModfrm.BannerMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  if (vApplicationFileIO <> nil) and (vApplicationFileIO.FMods <> nil) then
    Banner.Hint := IntToStr(vApplicationFileIO.FMods.FFileCount);
end;
{ @end $7C324C }

{ @routine $7C32C4 TModfrm_BannerMouseDown }
procedure TModfrm.BannerMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  FileName: AnsiString;
  Parser: TOSWParserEx;
  Section: TOSWParserStruct;
begin
  if ssShift in Shift then
    RefreshMods
  else if (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared and
    (ssCtrl in Shift) and OSWCrossPlatform.OpenDialog(FileName, '') then
  begin
    Parser := TOSWParserEx.Create;
    Parser.LoadFromFile(FileName);
    if Parser.GetSection(0) <> nil then
    begin
      Section := Parser.GetSection(0).GetChild('mods');
      if Section = nil then Section := Parser.GetSection(0);
      SteamCallbacksManager.SyncWorkshopItems(Section);
      RefreshMods;
    end;
    Parser.Free;
  end;
end;
{ @end $7C32C4 }

{ @routine $7C33B8 TModfrm_ModMessageDlg }
function TModfrm.ModMessageDlg(const Title, Msg, YesText, NoText, OKText, CancelText: AnsiString;
  Kind: TMsgDlgType; Buttons: TMsgDlgButtons): Integer;
var
  Dialog: TForm;
  I: Integer;
begin
  Dialog := CreateMessageDialog(Msg, Kind, Buttons);
  Dialog.HelpFile := '';
  Dialog.HelpContext := 0;
  Dialog.Caption := Title;
  Dialog.Position := poScreenCenter;
  for I := 0 to Dialog.ComponentCount - 1 do
    if Dialog.Components[I] is TButton then
    begin
      if TButton(Dialog.Components[I]).ModalResult = mrYes then
        TButton(Dialog.Components[I]).Caption := YesText
      else if TButton(Dialog.Components[I]).ModalResult = mrNo then
        TButton(Dialog.Components[I]).Caption := NoText
      else if TButton(Dialog.Components[I]).ModalResult = mrOk then
        TButton(Dialog.Components[I]).Caption := OKText
      else if TButton(Dialog.Components[I]).ModalResult = mrCancel then
        TButton(Dialog.Components[I]).Caption := CancelText;
    end;
  Result := Dialog.ShowModal;
  Dialog.Free;
end;
{ @end $7C33B8 }

{ @routine $7C34E0 TModfrm_RefreshMods }
procedure TModfrm.RefreshMods;
begin
  PopulateList;
  ListMods.ItemIndex := SelectedIndex;
  SelectMod(SelectedIndex);
end;
{ @end $7C34E0 }

{ @routine $7C3510 TModfrm_SelectMod }
procedure TModfrm.SelectMod(Index: Integer);
begin
  SelectedIndex := Index;
  if SteamRunning and (SteamCallbacksManager <> nil) and
    (SteamCallbacksManager.IsWorkshopUploading or SteamCallbacksManager.IsWorkshopDownloading) then
  begin
    ListMods.Enabled := False;
    ButtonCreate.Enabled := False;
    ButtonStart.Enabled := False;
    ButtonUp.Enabled := False;
    ButtonDn.Enabled := False;
    ButtonInfo.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreateWorkshop.Enabled := False;
    ButtonUploadWorkshop.Enabled := False;
    Exit;
  end;
  if (SelectedIndex >= 0) and (SelectedIndex < vApplicationFileIO.FMods.GetCount) then
  begin
    ListMods.Enabled := True;
    ButtonCreate.Enabled := True;
    ButtonStart.Enabled := True;
    ButtonUp.Enabled := SelectedIndex > 0;
    ButtonDn.Enabled := SelectedIndex < vApplicationFileIO.FMods.GetCount - 1;
    ButtonInfo.Enabled := SelectedMod.FData <> nil;
    ButtonDelete.Enabled := True;
    ButtonCreateWorkshop.Enabled := SteamRunning and (SteamCallbacksManager <> nil) and
      SteamCallbacksManager.IsWorkshopCanCreate(SelectedMod);
    ButtonUploadWorkshop.Enabled := SteamRunning and (SteamCallbacksManager <> nil) and
      SteamCallbacksManager.IsWorkshopCanUpload(SelectedMod);
  end
  else
  begin
    ListMods.Enabled := True;
    ButtonCreate.Enabled := True;
    ButtonStart.Enabled := True;
    ButtonUp.Enabled := False;
    ButtonDn.Enabled := False;
    ButtonInfo.Enabled := False;
    ButtonDelete.Enabled := False;
    ButtonCreateWorkshop.Enabled := False;
    ButtonUploadWorkshop.Enabled := False;
  end;
end;
{ @end $7C3510 }

{ @routine $7C3768 TModfrm_PopulateList }
procedure TModfrm.PopulateList;
var
  S: AnsiString;
  I: Integer;
begin
  ListMods.OnClick := nil;
  ListMods.OnClickCheck := nil;
  ListMods.Items.BeginUpdate;
  ListMods.Items.Clear;
  for I := 0 to vApplicationFileIO.FMods.GetCount - 1 do
  begin
    S := vApplicationFileIO.FMods.GetMod(I).Caption;
    if S = '' then
      S := Format('%s - %d', [Text('MODMAN.DOWNLOADING', 'Downloading'), vApplicationFileIO.FMods.GetMod(I).FFileID]);
    ListMods.Items.Add(S);
    ListMods.Checked[I] := not vApplicationFileIO.FMods.GetMod(I).FDisabled;
  end;
  ListMods.Items.EndUpdate;
  ListMods.OnClick := ListModsClick;
  ListMods.OnClickCheck := ListModsClickCheck;
  ListMods.ItemIndex := SelectedIndex;
end;
{ @end $7C3768 }

{ @routine $7C3944 TModfrm_CreateModDirectory }
procedure TModfrm.CreateModDirectory;
begin
  try
    CreateDirectories(vApplicationFileIO.FMods.FRootDir);
  except
  end;
end;
{ @end $7C3944 }

{ @routine $7C3984 TModfrm_Create }
constructor TModfrm.Create(AOwner: TComponent);
const
  HeaderBitmapPath = '.\data\images\header.bmp';
var
  Parser: TOSWParserEx;
  FileName: AnsiString;
begin
  inherited Create(AOwner);
  Cadencer := nil;
  if FileStreamExists(HeaderBitmapPath) then
    TOSWGraphicFormats.LoadPictureFromFileStream(HeaderBitmapPath, Banner.Picture, nil);
  Locale := TXLocaleTable.Create;
  Locales := TXLocaleTableList.Create;
  Locales.FDefaultTable := Locale;
  Locales.FExpandIncludes := True;
  Parser := TOSWParserEx.Create;
  Parser.LoadFromFile('.\data\projects\project.main.prj');
  if Parser.GetCount > 0 then
  begin
    BuildVersion := Trim(Parser.GetSection(0).ReadAsString('BuildVersion', ''));
    SaveToGameRoot := Parser.GetSection(0).ReadAsBoolean('SaveToGameRoot', False);
    FileName := Parser.GetSection(0).ReadAsString('Resource.LoadFromFile', '');
    if not SaveToGameRoot and FileStreamExists(OSWGetAppSaveDirectoryPath + ExtractFileName(FileName)) then
      Parser.LoadFromFile(OSWGetAppSaveDirectoryPath + ExtractFileName(FileName))
    else
      Parser.LoadFromFile(FileName);
    if Parser.GetCount > 0 then
    begin
      gIntRegister0 := Integer(Parser.GetSection(0));
      DMScript.EvaluateFile(Parser.GetSection(0).ReadAsString('OnLoadScriptFileName', ''));
      gIntRegister0 := 0;
      Locale.LoadFromFile(Parser.GetSection(0).ReadAsString('LocaleTableFileName', ''));
      Locales.LoadFromTextFile(Parser.GetSection(0).ReadAsString('LocaleTableListFileName', ''));
    end;
  end;
  Parser.Free;
  Caption := Text('MODMAN.TITLE', 'Mod Manager');
  ButtonUp.Caption := Text('MODMAN.BUTTON.UP', ButtonUp.Caption);
  ButtonDn.Caption := Text('MODMAN.BUTTON.DN', ButtonDn.Caption);
  ButtonCreate.Caption := Text('MODMAN.BUTTON.CREATE', ButtonCreate.Caption);
  ButtonDelete.Caption := Text('MODMAN.BUTTON.DELETE', ButtonDelete.Caption);
  ButtonInfo.Caption := Text('MODMAN.BUTTON.INFO', ButtonInfo.Caption);
  ButtonStart.Caption := Text('MODMAN.BUTTON.START', ButtonStart.Caption);
  ButtonCreateWorkshop.Caption := Text('MODMAN.BUTTON.CREATEWORKSHOP', ButtonCreateWorkshop.Caption);
  ButtonUploadWorkshop.Caption := Text('MODMAN.BUTTON.UPLOADWORKSHOP', ButtonUploadWorkshop.Caption);
  ButtonEnterWorkshop.Caption := Text('MODMAN.BUTTON.ENTERWORKSHOP', ButtonEnterWorkshop.Caption);
  ButtonUp.Enabled := False;
  ButtonDn.Enabled := False;
  ButtonCreate.Enabled := True;
  ButtonDelete.Enabled := False;
  ButtonInfo.Enabled := False;
  ButtonStart.Enabled := True;
  ButtonCreateWorkshop.Enabled := False;
  ButtonUploadWorkshop.Enabled := False;
  ButtonEnterWorkshop.Enabled := False;
  ButtonCreateWorkshop.Visible := False;
  ButtonUploadWorkshop.Visible := False;
  ButtonEnterWorkshop.Visible := False;
  SelectedIndex := -1;
  CreateModDirectory;
  InitSteam;
  PopulateList;
  ButtonCreateWorkshop.Visible := SteamRunning;
  ButtonUploadWorkshop.Visible := SteamRunning;
  ButtonEnterWorkshop.Visible := SteamRunning;
  ButtonEnterWorkshop.Enabled := SteamRunning;
end;
{ @end $7C3984 }

{ @routine $7C41A0 TModfrm_Destroy }
destructor TModfrm.Destroy;
begin
  if SteamRunning then FreeSteam;
  Locale.Free;
  Locales.Free;
  inherited Destroy;
end;
{ @end $7C41A0 }

{ @routine $7C41F0 TModfrm_Text }
function TModfrm.Text(const Key: AnsiString; Default: AnsiString): AnsiString;
begin
  Result := Locale.GetValueByKey(Key);
  if Result = '' then Result := Locales.GetValues('tools', Key, Locales.FExpandIncludes);
  if Result = '' then
    if Default = '' then Result := Key else Result := Default;
  Result := StringReplace(Result, #13#10, ' ', [rfReplaceAll, rfIgnoreCase]);
  Result := StringReplace(Result, #10#13, ' ', [rfReplaceAll, rfIgnoreCase]);
end;
{ @end $7C41F0 }

{ @routine $7C431C TModfrm_SelectedMod }
function TModfrm.SelectedMod: TOSWModLib;
begin
  if (SelectedIndex >= 0) and (SelectedIndex < vApplicationFileIO.FMods.GetCount) then
    Result := vApplicationFileIO.FMods.GetMod(SelectedIndex)
  else
    Result := nil;
end;
{ @end $7C431C }

{ @routine $7C435C TModfrm_PrepareWorkshop }
function TModfrm.PrepareWorkshop: Boolean;
begin
  if SteamRunning then
  begin
    if SteamCallbacksManager = nil then
    begin
      if Cadencer = nil then
      begin
        Cadencer := TOSWCadencer.Create(nil);
        Cadencer.SleepLength := 100;
        Cadencer.Restart;
      end;
      GetOrCreateSteamCallbacksManager(Cadencer);
    end;
    if SteamCallbacksManager <> nil then
    begin
      if not SteamCallbacksManager.IsWorkshopPrepared then
        SteamCallbacksManager.PrepareWorkshop(WorkshopEvent, True)
      else
        SteamCallbacksManager.LoadWorkshopItems;
      SteamCallbacksManager.AutoUpdate := True;
    end;
  end;
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared;
end;
{ @end $7C435C }

{ @routine $7C4414 TModfrm_WorkshopEvent }
procedure TModfrm.WorkshopEvent(Kind: TWorkshopEvent; Status: TResult);
var
  I, Percent: Integer;
begin
  try
    case Kind of
      weOnSteamUGCRequestUGCDetailsResult: RefreshMods;
      weOnCreateItemResult: RefreshMods;
      weOnSubmitItemUpdateResult: RefreshMods;
      weOnGetItemUpdateProgress:
        if EItemUpdateStatus(SteamCallbacksManager.UpdateStatus) = k_EItemUpdateStatusInvalid then RefreshMods
        else if (SteamCallbacksManager.UpdateHandle > 0) and (SteamCallbacksManager.UploadItem <> nil) and
          (SteamCallbacksManager.UpdateBytesTotal > 0) then
        begin
          Percent := OSWGeometry.Round(SteamCallbacksManager.UpdateBytesDone / SteamCallbacksManager.UpdateBytesTotal * 100);
          I := vApplicationFileIO.FMods.IndexOf(SteamCallbacksManager.UploadItem);
          if (I >= 0) and (I < ListMods.Items.Count) then
          begin
            ListMods.Items[I] := Format('%s - %s', [Text('MODMAN.UPLOADING', 'Uploading'),
              vApplicationFileIO.FMods.GetMod(I).Caption]);
          end;
        end;
      weOnWorkshopAutoupdate:
        begin
          if SteamCallbacksManager.SubscribedCount <> SteamCallbacksManager.LoadedCount then
            Caption := Text('MODMAN.TITLE', 'Mod Manager') + ' - ' + Text('MODMAN.UPDATING', 'Updating Workshop ...')
          else
            Caption := Text('MODMAN.TITLE', 'Mod Manager');
          RefreshMods;
        end;
    end;
  except
  end;
end;
{ @end $7C4414 }

{ @routine $7C47AC TModfrm_InitSteam }
function TModfrm.InitSteam: Boolean;
var
  Error: Integer;
begin
  if not IsSteamwrapLoaded and FileExists(DefaultSteamLibrary) then
  begin
    SteamwrapInitSafe(DefaultSteamLibrary, Error);
    PrepareWorkshop;
  end
  else
    PrepareWorkshop;
  Result := SteamRunning;
end;
{ @end $7C47AC }

{ @routine $7C4808 TModfrm_FreeSteam }
procedure TModfrm.FreeSteam;
begin
  if SteamRunning then
  begin
    OSWCrossPlatform.FreeAndNil(Cadencer);
    SteamwrapFree;
  end;
end;
{ @end $7C4808 }

{ @routine $7C4828 TModfrm_SteamRunning }
function TModfrm.SteamRunning: Boolean;
begin
  Result := IsSteamRunning;
end;
{ @end $7C4828 }

end.
