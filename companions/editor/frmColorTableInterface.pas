unit frmColorTableInterface;

interface

uses Buttons, Classes, ComCtrls, Controls, Dialogs, Forms, StdCtrls, XColorTable,
  XDateTimeManager, XEnvironment;

type
  TColorTableInterfaceForm = class(TForm) // @size $3CC
  published
    R: TLabel; // @offset $2F8
    G: TLabel; // @offset $2FC
    B: TLabel; // @offset $300
    LabelA: TLabel; // @offset $304
    ButtonGlobalTime: TButton; // @offset $308
    EditR: TEdit; // @offset $30C
    EditG: TEdit; // @offset $310
    EditB: TEdit; // @offset $314
    EditA: TEdit; // @offset $318
    UpDownR: TUpDown; // @offset $31C
    UpDownG: TUpDown; // @offset $320
    UpDownB: TUpDown; // @offset $324
    UpDownA: TUpDown; // @offset $328
    ButtonSaveCurrent: TButton; // @offset $32C
    ButtonSaveAll: TButton; // @offset $330
    ButtonColorCustom: TButton; // @offset $334
    ListBoxMonth: TListBox; // @offset $338
    ListBoxHour: TListBox; // @offset $33C
    ListBoxType: TListBox; // @offset $340
    ColorDialogAll: TColorDialog; // @offset $344
    ButtonApply: TButton; // @offset $348
    LabelFogStart: TLabel; // @offset $34C
    EditFogStart: TEdit; // @offset $350
    UpDownFogStart: TUpDown; // @offset $354
    EditFogEnd: TEdit; // @offset $358
    UpDownFogEnd: TUpDown; // @offset $35C
    LabelFogEnd: TLabel; // @offset $360
    CheckBoxAutoUpdate: TCheckBox; // @offset $364
    SpeedButtonStayOnTop: TSpeedButton; // @offset $368
    LabelFogMode: TLabel; // @offset $36C
    ComboBoxFogMode: TComboBox; // @offset $370
    LabelHFogStart: TLabel; // @offset $374
    EditHFogStart: TEdit; // @offset $378
    UpDownHFogStart: TUpDown; // @offset $37C
    LabelHFogMode: TLabel; // @offset $380
    ComboBoxHFogMode: TComboBox; // @offset $384
    ButtonViewTable: TButton; // @offset $388
    ComboBoxCopyFromMonth: TComboBox; // @offset $38C
    ButtonCopyFromMonth: TButton; // @offset $390
    ComboBoxTables: TComboBox; // @offset $394
    LabelFogDepthFactor: TLabel; // @offset $398
    EditFogDepthFactor: TEdit; // @offset $39C
    LabelCurrentTable: TLabel; // @offset $3A0
    ButtonAddTable: TButton; // @offset $3A4
    ButtonDeleteTable: TButton; // @offset $3A8
    ButtonEditTable: TButton; // @offset $3AC
    ButtonSaveFull: TButton; // @offset $3B0
    ButtonSaveCurrentTable: TButton; // @offset $3B4
    ButtonCurrentLightToTable: TButton; // @offset $3B8
    ButtonGetSkyAmbToFog: TButton; // @offset $3BC
    EditFogExpDepthFactor: TEdit; // @offset $3C0
    LabelFogExpDepthFactor: TLabel; // @offset $3C4
    procedure ButtonColorCustomClick(Sender: TObject); // @addr $6E6B4C
    procedure ButtonApplyClick(Sender: TObject); // @addr $6E70EC
    procedure ButtonGlobalTimeClick(Sender: TObject); // @addr $6E7858
    procedure ButtonSaveCurrentClick(Sender: TObject); // @addr $6E78C4
    procedure ButtonSaveAllClick(Sender: TObject); // @addr $6E792C
    procedure ListBoxTypeClick(Sender: TObject); // @addr $6E7984
    procedure ListBoxHourClick(Sender: TObject); // @addr $6E798C
    procedure ListBoxMonthClick(Sender: TObject); // @addr $6E7994
    procedure EditRChange(Sender: TObject); // @addr $6E799C
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $6E811C
    procedure ButtonViewTableClick(Sender: TObject); // @addr $6E813C
    procedure ButtonCopyFromMonthClick(Sender: TObject); // @addr $6E816C
    procedure ButtonAddTableClick(Sender: TObject); // @addr $6E8818
    procedure ComboBoxTablesChange(Sender: TObject); // @addr $6E891C
    procedure ButtonDeleteTableClick(Sender: TObject); // @addr $6E8950
    procedure ButtonEditTableClick(Sender: TObject); // @addr $6E899C
    procedure ButtonSaveFullClick(Sender: TObject); // @addr $6E8A50
    procedure ButtonCurrentLightToTableClick(Sender: TObject); // @addr $6E8A78
    procedure ButtonSaveCurrentTableClick(Sender: TObject); // @addr $6E8D78
    procedure ButtonGetSkyAmbToFogClick(Sender: TObject); // @addr $6E8DA0
  private
    FEnvironment: TXEnvironment; // @offset $3C8
    function GetColorTableItem: TXColorTableItem; // @addr $6E6AB8
    procedure SetEnvironment(Value: TXEnvironment); // @addr $6E6BE8
    function GetColorTableInterface: TXColorTableInterface; // @addr $6E6BF0
    function GetDateTimeManager: TXDateTimeManager; // @addr $6E6C04
  public
    procedure UpdateData; // @addr $6E6C18
  published
    property Environment: TXEnvironment read FEnvironment write SetEnvironment;
    property ColorTableInterface: TXColorTableInterface read GetColorTableInterface;
    property DateTimeManager: TXDateTimeManager read GetDateTimeManager;
    property SelectedColorTableItem: TXColorTableItem read GetColorTableItem;
  end;

function ColorTableInterfaceForm: TColorTableInterfaceForm; // @addr $6E6A94
procedure ReleaseColorTableInterfaceForm; // @addr $6E6A78

var
  VColorTableInterfaceForm: TColorTableInterfaceForm; // @addr $A3A078

implementation

uses Windows, Graphics, SysUtils, OSWScene, OSWTexture, frmColorTableViewer;

{$R *.dfm}

procedure ReleaseColorTableInterfaceForm;
begin
  if VColorTableInterfaceForm <> nil then
  begin
    VColorTableInterfaceForm.Free;
    VColorTableInterfaceForm := nil;
  end;
end;

function ColorTableInterfaceForm: TColorTableInterfaceForm;
begin
  if VColorTableInterfaceForm = nil then VColorTableInterfaceForm := TColorTableInterfaceForm.Create(nil);
  Result := VColorTableInterfaceForm;
end;

function TColorTableInterfaceForm.GetColorTableItem: TXColorTableItem;
begin
  if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    Result := ColorTableInterface.StaticTables.Get(ComboBoxTables.ItemIndex - 1)
  else
    Result := ColorTableInterface.GetColorTable(ListBoxMonth.ItemIndex).GetColorTableItem(ListBoxHour.ItemIndex);
end;

procedure TColorTableInterfaceForm.ButtonColorCustomClick(Sender: TObject);
begin
  ColorDialogAll.Color := RGB(UpDownR.Position, UpDownG.Position, UpDownB.Position);
  if ColorDialogAll.Execute then
  begin
    UpDownR.Position := GetRValue(ColorDialogAll.Color);
    UpDownG.Position := GetGValue(ColorDialogAll.Color);
    UpDownB.Position := GetBValue(ColorDialogAll.Color);
  end;
end;

procedure TColorTableInterfaceForm.SetEnvironment(Value: TXEnvironment);
begin
  FEnvironment := Value;
end;

function TColorTableInterfaceForm.GetColorTableInterface: TXColorTableInterface;
begin
  if Assigned(Environment) then Result := Environment.ColorTableInterface else Result := nil;
end;

function TColorTableInterfaceForm.GetDateTimeManager: TXDateTimeManager;
begin
  if Assigned(Environment) then Result := Environment.DateTimeManager else Result := nil;
end;

procedure TColorTableInterfaceForm.UpdateData;
var
  Value: TColorVector4b;
  I: Integer;
begin
  case ListBoxType.ItemIndex of
    0: Value := SelectedColorTableItem.SkyDomeTop;
    1: Value := SelectedColorTableItem.SkyDomeHorizon;
    2: Value := SelectedColorTableItem.Fog;
    3: Value := SelectedColorTableItem.Ambient;
    4: Value := SelectedColorTableItem.CloudFogColor;
    5: Value := SelectedColorTableItem.CloudColor;
    6: Value := SelectedColorTableItem.LSAmbient;
    7: Value := SelectedColorTableItem.LSDiffuse;
    8: Value := SelectedColorTableItem.LSSpecular;
    9: Value := SelectedColorTableItem.MoonAmbient;
    10: Value := SelectedColorTableItem.MoonDiffuse;
    11: Value := SelectedColorTableItem.MoonSpecular;
    12: Value := SelectedColorTableItem.ShadowBlendingDiffuse;
    13: Value := SelectedColorTableItem.FogBack;
    14: Value := SelectedColorTableItem.CloudFogBackColor;
  end;
  EditR.OnChange := nil;
  UpDownR.Position := Value[0];
  EditR.OnChange := EditRChange;
  EditG.OnChange := nil;
  UpDownG.Position := Value[1];
  EditG.OnChange := EditRChange;
  EditB.OnChange := nil;
  UpDownB.Position := Value[2];
  EditB.OnChange := EditRChange;
  EditA.OnChange := nil;
  UpDownA.Position := Value[3];
  EditA.OnChange := EditRChange;
  EditFogStart.OnChange := nil;
  UpDownFogStart.Position := SelectedColorTableItem.FogStart;
  EditFogStart.OnChange := EditRChange;
  EditFogEnd.OnChange := nil;
  UpDownFogEnd.Position := SelectedColorTableItem.FogEnd;
  EditFogEnd.OnChange := EditRChange;
  ComboBoxFogMode.OnChange := nil;
  ComboBoxFogMode.ItemIndex := Ord(SelectedColorTableItem.FogMode);
  ComboBoxFogMode.OnChange := EditRChange;
  EditHFogStart.OnChange := nil;
  UpDownHFogStart.Position := SelectedColorTableItem.HFogStart;
  EditHFogStart.OnChange := EditRChange;
  ComboBoxHFogMode.OnChange := nil;
  ComboBoxHFogMode.ItemIndex := Ord(SelectedColorTableItem.HFogMode);
  ComboBoxHFogMode.OnChange := EditRChange;
  EditFogDepthFactor.OnChange := nil;
  EditFogDepthFactor.Text := FloatToStr(SelectedColorTableItem.FogDepthFactor);
  EditFogDepthFactor.OnChange := EditRChange;
  EditFogExpDepthFactor.OnChange := nil;
  EditFogExpDepthFactor.Text := FloatToStr(SelectedColorTableItem.FogExpDepthFactor);
  EditFogExpDepthFactor.OnChange := EditRChange;
  ComboBoxTables.Items.Clear;
  ComboBoxTables.Items.Add('');
  for I := 0 to ColorTableInterface.StaticTables.Count - 1 do
    ComboBoxTables.Items.Add(ColorTableInterface.StaticTables.Get(I).Name);
  ComboBoxTables.ItemIndex := ColorTableInterface.CurrTableInd + 1;
end;

procedure TColorTableInterfaceForm.ButtonApplyClick(Sender: TObject);
var
  I, J, K: Integer;
  Value: TColorVector4b;
begin
  if Assigned(ColorTableInterface) then
  begin
    Value := VectorFill(UpDownR.Position, UpDownG.Position, UpDownB.Position, UpDownA.Position);
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      for K := 0 to ListBoxType.Count - 1 do
        if ListBoxType.Selected[K] then
          case K of
            0: SelectedColorTableItem.SkyDomeTop := Value;
            1: SelectedColorTableItem.SkyDomeHorizon := Value;
            2: SelectedColorTableItem.Fog := Value;
            3: SelectedColorTableItem.Ambient := Value;
            4: SelectedColorTableItem.CloudFogColor := Value;
            5: SelectedColorTableItem.CloudColor := Value;
            6: SelectedColorTableItem.LSAmbient := Value;
            7: SelectedColorTableItem.LSDiffuse := Value;
            8: SelectedColorTableItem.LSSpecular := Value;
            9: SelectedColorTableItem.MoonAmbient := Value;
            10: SelectedColorTableItem.MoonDiffuse := Value;
            11: SelectedColorTableItem.MoonSpecular := Value;
            12: SelectedColorTableItem.ShadowBlendingDiffuse := Value;
            13: SelectedColorTableItem.FogBack := Value;
            14: SelectedColorTableItem.CloudFogBackColor := Value;
          end;
      SelectedColorTableItem.FogStart := UpDownFogStart.Position;
      SelectedColorTableItem.FogEnd := UpDownFogEnd.Position;
      SelectedColorTableItem.FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
      SelectedColorTableItem.HFogStart := UpDownHFogStart.Position;
      SelectedColorTableItem.HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
      SelectedColorTableItem.FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
      SelectedColorTableItem.FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
    end
    else
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
            begin
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeTop := Value;
                    1: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeHorizon := Value;
                    2: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Fog := Value;
                    3: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Ambient := Value;
                    4: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogColor := Value;
                    5: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudColor := Value;
                    6: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSAmbient := Value;
                    7: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSDiffuse := Value;
                    8: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSSpecular := Value;
                    9: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonAmbient := Value;
                    10: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonDiffuse := Value;
                    11: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonSpecular := Value;
                    12: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).ShadowBlendingDiffuse := Value;
                    13: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogBack := Value;
                    14: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogBackColor := Value;
                  end;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogStart := UpDownFogStart.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogEnd := UpDownFogEnd.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).HFogStart := UpDownHFogStart.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
            end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonGlobalTimeClick(Sender: TObject);
begin
  if Assigned(DateTimeManager) then
  begin
    ListBoxMonth.ClearSelection;
    ListBoxMonth.Selected[DateTimeManager.Month - 1] := True;
    ListBoxHour.ClearSelection;
    ListBoxHour.Selected[DateTimeManager.Hour] := True;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(ColorTableInterface) then
    for I := 0 to ListBoxMonth.Count - 1 do
      if ListBoxMonth.Selected[I] then
        ColorTableInterface.GetColorTable(I).SaveToFile(ColorTableInterface.GetColorTable(I).FileName);
end;

procedure TColorTableInterfaceForm.ButtonSaveAllClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(ColorTableInterface) then
    for I := 0 to ListBoxMonth.Count - 1 do
      ColorTableInterface.GetColorTable(I).SaveToFile(ColorTableInterface.GetColorTable(I).FileName);
end;

procedure TColorTableInterfaceForm.ListBoxTypeClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.ListBoxHourClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.ListBoxMonthClick(Sender: TObject);
begin
  UpdateData;
end;

procedure TColorTableInterfaceForm.EditRChange(Sender: TObject);
var
  I, J, K: Integer;
  Value: TColorVector4b;
begin
  if CheckBoxAutoUpdate.Checked and Assigned(ColorTableInterface) then
  begin
    Value := VectorFill(UpDownR.Position, UpDownG.Position, UpDownB.Position, UpDownA.Position);
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      for K := 0 to ListBoxType.Count - 1 do
        if ListBoxType.Selected[K] then
          case K of
            0: SelectedColorTableItem.SkyDomeTop := Value;
            1: SelectedColorTableItem.SkyDomeHorizon := Value;
            2: SelectedColorTableItem.Fog := Value;
            3: SelectedColorTableItem.Ambient := Value;
            4: SelectedColorTableItem.CloudFogColor := Value;
            5: SelectedColorTableItem.CloudColor := Value;
            6: SelectedColorTableItem.LSAmbient := Value;
            7: SelectedColorTableItem.LSDiffuse := Value;
            8: SelectedColorTableItem.LSSpecular := Value;
            9: SelectedColorTableItem.MoonAmbient := Value;
            10: SelectedColorTableItem.MoonDiffuse := Value;
            11: SelectedColorTableItem.MoonSpecular := Value;
            12: SelectedColorTableItem.ShadowBlendingDiffuse := Value;
            13: SelectedColorTableItem.FogBack := Value;
            14: SelectedColorTableItem.CloudFogBackColor := Value;
          end;
      SelectedColorTableItem.FogStart := UpDownFogStart.Position;
      SelectedColorTableItem.FogEnd := UpDownFogEnd.Position;
      SelectedColorTableItem.FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
      SelectedColorTableItem.HFogStart := UpDownHFogStart.Position;
      SelectedColorTableItem.HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
      SelectedColorTableItem.FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
      SelectedColorTableItem.FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
    end
    else
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
            begin
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeTop := Value;
                    1: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeHorizon := Value;
                    2: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Fog := Value;
                    3: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Ambient := Value;
                    4: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogColor := Value;
                    5: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudColor := Value;
                    6: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSAmbient := Value;
                    7: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSDiffuse := Value;
                    8: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSSpecular := Value;
                    9: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonAmbient := Value;
                    10: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonDiffuse := Value;
                    11: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonSpecular := Value;
                    12: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).ShadowBlendingDiffuse := Value;
                    13: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogBack := Value;
                    14: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogBackColor := Value;
                  end;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogStart := UpDownFogStart.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogEnd := UpDownFogEnd.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogMode := TFogMode(ComboBoxFogMode.ItemIndex);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).HFogStart := UpDownHFogStart.Position;
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).HFogMode := TFogMode(ComboBoxHFogMode.ItemIndex);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogDepthFactor := StrToFloatDef(EditFogDepthFactor.Text, 1);
              ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogExpDepthFactor := StrToFloatDef(EditFogExpDepthFactor.Text, 1);
            end;
  end;
end;

procedure TColorTableInterfaceForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

procedure TColorTableInterfaceForm.ButtonViewTableClick(Sender: TObject);
begin
  FormColorTableViewer.ColorTableInterface := ColorTableInterface;
  FormColorTableViewer.FormParent := Self;
  FormColorTableViewer.Show;
end;

procedure TColorTableInterfaceForm.ButtonCopyFromMonthClick(Sender: TObject);
var
  I, J, K, SourceMonth, SourceHour: Integer;
  Source: TXColorTableItem;
begin
  if Assigned(ColorTableInterface) then
    if (ComboBoxTables.ItemIndex > 0) and (ComboBoxTables.ItemIndex < ComboBoxTables.Items.Count) then
    begin
      SourceMonth := ListBoxMonth.ItemIndex;
      SourceHour := ListBoxHour.ItemIndex;
      if (SourceMonth >= 0) and (SourceHour >= 0) then
        Source := ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(SourceHour)
      else
        Source := nil;
      if Assigned(Source) then
        for K := 0 to ListBoxType.Count - 1 do
          if ListBoxType.Selected[K] then
            case K of
              0: SelectedColorTableItem.SkyDomeTop := Source.SkyDomeTop;
              1: SelectedColorTableItem.SkyDomeHorizon := Source.SkyDomeHorizon;
              2: SelectedColorTableItem.Fog := Source.Fog;
              3: SelectedColorTableItem.Ambient := Source.Ambient;
              4: SelectedColorTableItem.CloudFogColor := Source.CloudFogColor;
              5: SelectedColorTableItem.CloudColor := Source.CloudColor;
              6: SelectedColorTableItem.LSAmbient := Source.LSAmbient;
              7: SelectedColorTableItem.LSDiffuse := Source.LSDiffuse;
              8: SelectedColorTableItem.LSSpecular := Source.LSSpecular;
              9: SelectedColorTableItem.MoonAmbient := Source.MoonAmbient;
              10: SelectedColorTableItem.MoonDiffuse := Source.MoonDiffuse;
              11: SelectedColorTableItem.MoonSpecular := Source.MoonSpecular;
              12: SelectedColorTableItem.ShadowBlendingDiffuse := Source.ShadowBlendingDiffuse;
              13: SelectedColorTableItem.FogBack := Source.FogBack;
              14: SelectedColorTableItem.CloudFogBackColor := Source.CloudFogBackColor;
            end;
    end
    else
    begin
      SourceMonth := ComboBoxCopyFromMonth.ItemIndex;
      for I := 0 to ListBoxMonth.Count - 1 do
        if ListBoxMonth.Selected[I] then
          for J := 0 to ListBoxHour.Count - 1 do
            if ListBoxHour.Selected[J] then
              for K := 0 to ListBoxType.Count - 1 do
                if ListBoxType.Selected[K] then
                  case K of
                    0: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeTop :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).SkyDomeTop;
                    1: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).SkyDomeHorizon :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).SkyDomeHorizon;
                    2: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Fog :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).Fog;
                    3: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).Ambient :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).Ambient;
                    4: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogColor :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).CloudFogColor;
                    5: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudColor :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).CloudColor;
                    6: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSAmbient :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).LSAmbient;
                    7: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSDiffuse :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).LSDiffuse;
                    8: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).LSSpecular :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).LSSpecular;
                    9: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonAmbient :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).MoonAmbient;
                    10: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonDiffuse :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).MoonDiffuse;
                    11: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).MoonSpecular :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).MoonSpecular;
                    12: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).ShadowBlendingDiffuse :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).ShadowBlendingDiffuse;
                    13: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).FogBack :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).FogBack;
                    14: ColorTableInterface.GetColorTable(I).GetColorTableItem(J).CloudFogBackColor :=
                        ColorTableInterface.GetColorTable(SourceMonth).GetColorTableItem(J).CloudFogBackColor;
                  end;
    end;
end;

procedure TColorTableInterfaceForm.ButtonAddTableClick(Sender: TObject);
var
  TableName: string;
begin
  if Assigned(ColorTableInterface) then
  begin
    TableName := 'StaticTable' + IntToStr(ColorTableInterface.StaticTables.Count);
    if InputQuery('Input Box', 'Prompt', TableName) then
    begin
      ColorTableInterface.StaticTables.Add;
      ColorTableInterface.StaticTables.Get(ColorTableInterface.StaticTables.Count - 1).Name := TableName;
      UpdateData;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ComboBoxTablesChange(Sender: TObject);
begin
  if Assigned(ColorTableInterface) then
  begin
    ColorTableInterface.CurrTableInd := ComboBoxTables.ItemIndex - 1;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonDeleteTableClick(Sender: TObject);
begin
  if Assigned(ColorTableInterface) and Assigned(SelectedColorTableItem) then
  begin
    ColorTableInterface.StaticTables.Delete(ColorTableInterface.CurrTableInd);
    ColorTableInterface.CurrTableInd := -1;
    UpdateData;
  end;
end;

procedure TColorTableInterfaceForm.ButtonEditTableClick(Sender: TObject);
var
  TableName: string;
begin
  if Assigned(ColorTableInterface) and Assigned(SelectedColorTableItem) then
  begin
    TableName := SelectedColorTableItem.Name;
    if InputQuery('Input Box', 'Prompt', TableName) then
    begin
      SelectedColorTableItem.Name := TableName;
      UpdateData;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveFullClick(Sender: TObject);
begin
  if Assigned(ColorTableInterface) then ColorTableInterface.SaveToFile(ColorTableInterface.FileName);
end;

procedure TColorTableInterfaceForm.ButtonCurrentLightToTableClick(Sender: TObject);
var
  TableName: string;
  I: Integer;
  Item: TXColorTableItem;
begin
  if Assigned(ColorTableInterface) then
  begin
    TableName := '';
    if InputQuery('Input Table Name', 'Name', TableName) then
    begin
      I := ColorTableInterface.StaticTables.GetIndexByName(TableName);
      if (I >= 0) and (I < ColorTableInterface.StaticTables.Count) then
      begin
        Item := ColorTableInterface.StaticTables.Get(I);
        Item.SkyDomeTop := CVToCV4b(ColorTableInterface.GetSkyDomeTop);
        Item.SkyDomeHorizon := CVToCV4b(ColorTableInterface.GetSkyDomeHorizon);
        Item.Fog := CVToCV4b(ColorTableInterface.GetFog);
        Item.Ambient := CVToCV4b(ColorTableInterface.GetAmbient);
        Item.CloudFogColor := CVToCV4b(ColorTableInterface.GetCloudFogColor);
        Item.CloudColor := CVToCV4b(ColorTableInterface.GetCloudColor);
        Item.LSAmbient := CVToCV4b(ColorTableInterface.GetLSAmbient);
        Item.LSDiffuse := CVToCV4b(ColorTableInterface.GetLSDiffuse);
        Item.LSSpecular := CVToCV4b(ColorTableInterface.GetLSSpecular);
        Item.MoonAmbient := CVToCV4b(ColorTableInterface.GetMoonAmbient);
        Item.MoonDiffuse := CVToCV4b(ColorTableInterface.GetMoonDiffuse);
        Item.MoonSpecular := CVToCV4b(ColorTableInterface.GetMoonSpecular);
        Item.ShadowBlendingDiffuse := CVToCV4b(ColorTableInterface.GetShadowBlendingDiffuse);
        Item.FogStart := Round(ColorTableInterface.GetFogStart);
        Item.FogEnd := Round(ColorTableInterface.GetFogEnd);
        Item.FogMode := ColorTableInterface.GetFogMode;
        Item.HFogStart := Round(ColorTableInterface.GetHFogStart);
        Item.HFogMode := ColorTableInterface.GetHFogMode;
        Item.FogDepthFactor := ColorTableInterface.GetFogDepthFactor;
        Item.FogExpDepthFactor := ColorTableInterface.GetFogExpDepthFactor;
        Item.FogBack := CVToCV4b(ColorTableInterface.GetFogBack);
        Item.CloudFogBackColor := CVToCV4b(ColorTableInterface.GetCloudFogBackColor);
        Item.SpaceHeightScale := ColorTableInterface.GetSpaceHeightScale;
        UpdateData;
      end;
    end;
  end;
end;

procedure TColorTableInterfaceForm.ButtonSaveCurrentTableClick(Sender: TObject);
begin
  if Assigned(ColorTableInterface) then ColorTableInterface.SaveToFile(ColorTableInterface.FileName);
end;

procedure TColorTableInterfaceForm.ButtonGetSkyAmbToFogClick(Sender: TObject);
var
  LibMat: TOSWLibMaterial;
  Mat: TOSWMaterial;
begin
  if Assigned(ColorTableInterface) then
  begin
    LibMat := Environment.SkyDome.Material.LibMaterial;
    if Assigned(LibMat) and (LibMat.Tag = 1) then
    begin
      Mat := LibMat.Material;
      SelectedColorTableItem.Fog := CVToCV4b(Mat.FrontProperties.Ambient.Color);
      SelectedColorTableItem.FogBack := CVToCV4b(Mat.BackProperties.Ambient.Color);
    end;
  end;
end;

initialization
finalization
  ReleaseColorTableInterfaceForm;

end.
