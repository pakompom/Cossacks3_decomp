unit frmWaters;

interface

uses Buttons, Classes, Controls, Dialogs, Forms, StdCtrls, XWater;

type
  TFormWaters = class(TForm) // @size $450
  published
    ListBoxWaters: TListBox; // @offset $2F8
    LabelWaters: TLabel; // @offset $2FC
    LabelCurrentWater: TLabel; // @offset $300
    ComboBoxCurrentWater: TComboBox; // @offset $304
    ButtonAddWater: TButton; // @offset $308
    ButtonRemoveWater: TButton; // @offset $30C
    GroupBoxWater: TGroupBox; // @offset $310
    LabelReflectionAmount: TLabel; // @offset $314
    EditReflectionAmount: TEdit; // @offset $318
    LabelWaterAmount: TLabel; // @offset $31C
    EditWaterAmount: TEdit; // @offset $320
    LabelFresnelPower: TLabel; // @offset $324
    EditFresnelPower: TEdit; // @offset $328
    LabelFresnelBias: TLabel; // @offset $32C
    EditFresnelBias: TEdit; // @offset $330
    LabelhdrMultiplier: TLabel; // @offset $334
    EdithdrMultiplier: TEdit; // @offset $338
    LabelWaveFreq: TLabel; // @offset $33C
    EditWaveFreq: TEdit; // @offset $340
    LabelWaveAmp: TLabel; // @offset $344
    EditWaveAmp: TEdit; // @offset $348
    LabeldistFactor: TLabel; // @offset $34C
    EditdistFactor: TEdit; // @offset $350
    LabelbumpFactor: TLabel; // @offset $354
    EditBumpFactor: TEdit; // @offset $358
    LabeltexScaleS: TLabel; // @offset $35C
    EditTexScaleS: TEdit; // @offset $360
    LabeltexScaleT: TLabel; // @offset $364
    EditTexScaleT: TEdit; // @offset $368
    LabelWaveDir0_X: TLabel; // @offset $36C
    EditWaveDir0_X: TEdit; // @offset $370
    LabelWaveDir0_Y: TLabel; // @offset $374
    EditWaveDir0_Y: TEdit; // @offset $378
    LabelWaveDir1_X: TLabel; // @offset $37C
    EditWaveDir1_X: TEdit; // @offset $380
    LabelWaveDir1_Y: TLabel; // @offset $384
    EditWaveDir1_Y: TEdit; // @offset $388
    LabelSpeed: TLabel; // @offset $38C
    EditSpeed: TEdit; // @offset $390
    LabelName: TLabel; // @offset $394
    EditName: TEdit; // @offset $398
    LabelMaxDepth: TLabel; // @offset $39C
    EditMaxDepth: TEdit; // @offset $3A0
    LabelMinDepth: TLabel; // @offset $3A4
    EditMinDepth: TEdit; // @offset $3A8
    LabelMaxAlpha: TLabel; // @offset $3AC
    EditMaxAlpha: TEdit; // @offset $3B0
    LabelMinAlpha: TLabel; // @offset $3B4
    EditMinAlpha: TEdit; // @offset $3B8
    LabelDeepColor: TLabel; // @offset $3BC
    EditDeepColor: TEdit; // @offset $3C0
    ButtonDeepColor: TButton; // @offset $3C4
    EditShallowColor: TEdit; // @offset $3C8
    LabelShallowColor: TLabel; // @offset $3CC
    ButtonShallowColor: TButton; // @offset $3D0
    LabelNormalMapLibMaterialName: TLabel; // @offset $3D4
    EditNormalMapLibMaterialName: TEdit; // @offset $3D8
    LabelDiffuseMapLibMaterialName: TLabel; // @offset $3DC
    EditDiffuseMapLibMaterialName: TEdit; // @offset $3E0
    LabelWidth: TLabel; // @offset $3E4
    EditWidth: TEdit; // @offset $3E8
    LabelHeight: TLabel; // @offset $3EC
    EditHeight: TEdit; // @offset $3F0
    LabelOffset: TLabel; // @offset $3F4
    EditOffset: TEdit; // @offset $3F8
    LabelLayerCount: TLabel; // @offset $3FC
    EditLayerCount: TEdit; // @offset $400
    LabelClipPlane: TLabel; // @offset $404
    EditClipPlane: TEdit; // @offset $408
    ButtonClipPlane: TButton; // @offset $40C
    CheckBoxClipPlaneEnable: TCheckBox; // @offset $410
    LabelMaterialLibraryFileName: TLabel; // @offset $414
    EditMaterialLibraryFileName: TEdit; // @offset $418
    ButtonMaterialLibrary: TButton; // @offset $41C
    ButtonOpen: TButton; // @offset $420
    ButtonSave: TButton; // @offset $424
    OpenDialog: TOpenDialog; // @offset $428
    SaveDialog: TSaveDialog; // @offset $42C
    ButtonVP: TButton; // @offset $430
    ButtonFP: TButton; // @offset $434
    ButtonSerialize: TButton; // @offset $438
    ButtonCode: TButton; // @offset $43C
    ButtonReloadShader: TButton; // @offset $440
    ButtonReloadLib: TButton; // @offset $444
    SpeedButtonStayOnTop: TSpeedButton; // @offset $448
    procedure FormCreate(Sender: TObject); // @addr $723D64
    procedure ButtonAddWaterClick(Sender: TObject); // @addr $724938
    procedure ListBoxWatersClick(Sender: TObject); // @addr $724A30
    procedure ButtonRemoveWaterClick(Sender: TObject); // @addr $724A80
    procedure ComboBoxCurrentWaterChange(Sender: TObject); // @addr $724AC4
    procedure ButtonMaterialLibraryClick(Sender: TObject); // @addr $724AE0
    procedure ButtonOpenClick(Sender: TObject); // @addr $724B14
    procedure ButtonSaveClick(Sender: TObject); // @addr $724B8C
    procedure EditMaterialLibraryFileNameChange(Sender: TObject); // @addr $724BF8
    procedure EditNameChange(Sender: TObject); // @addr $724C5C
    procedure EditReflectionAmountChange(Sender: TObject); // @addr $724CF4
    procedure EditWaterAmountChange(Sender: TObject); // @addr $724D94
    procedure EditFresnelPowerChange(Sender: TObject); // @addr $724E34
    procedure EditFresnelBiasChange(Sender: TObject); // @addr $724ED4
    procedure EdithdrMultiplierChange(Sender: TObject); // @addr $724F74
    procedure EditWaveFreqChange(Sender: TObject); // @addr $725014
    procedure EditWaveAmpChange(Sender: TObject); // @addr $7250B4
    procedure EditdistFactorChange(Sender: TObject); // @addr $725154
    procedure EditBumpFactorChange(Sender: TObject); // @addr $7251F4
    procedure EditTexScaleSChange(Sender: TObject); // @addr $725294
    procedure EditTexScaleTChange(Sender: TObject); // @addr $725334
    procedure ButtonDeepColorClick(Sender: TObject); // @addr $7253D4
    procedure ButtonShallowColorClick(Sender: TObject); // @addr $725524
    procedure EditWaveDir0_XChange(Sender: TObject); // @addr $725674
    procedure EditWaveDir0_YChange(Sender: TObject); // @addr $725738
    procedure EditWaveDir1_XChange(Sender: TObject); // @addr $7257F4
    procedure EditWaveDir1_YChange(Sender: TObject); // @addr $7258B8
    procedure EditSpeedChange(Sender: TObject); // @addr $72597C
    procedure EditMaxDepthChange(Sender: TObject); // @addr $725A1C
    procedure EditMinDepthChange(Sender: TObject); // @addr $725ABC
    procedure EditMaxAlphaChange(Sender: TObject); // @addr $725B54
    procedure EditMinAlphaChange(Sender: TObject); // @addr $725BF4
    procedure EditLayerCountChange(Sender: TObject); // @addr $725C8C
    procedure EditNormalMapLibMaterialNameChange(Sender: TObject); // @addr $725D24
    procedure EditDiffuseMapLibMaterialNameChange(Sender: TObject); // @addr $725DB4
    procedure EditWidthChange(Sender: TObject); // @addr $725E44
    procedure EditHeightChange(Sender: TObject); // @addr $725EE4
    procedure EditOffsetChange(Sender: TObject); // @addr $725F84
    procedure ButtonClipPlaneClick(Sender: TObject); // @addr $726024
    procedure CheckBoxClipPlaneEnableClick(Sender: TObject); // @addr $726054
    procedure ButtonVPClick(Sender: TObject); // @addr $726090
    procedure ButtonFPClick(Sender: TObject); // @addr $726100
    procedure ButtonSerializeClick(Sender: TObject); // @addr $72628C
    procedure ButtonCodeClick(Sender: TObject); // @addr $726328
    procedure ButtonReloadShaderClick(Sender: TObject); // @addr $7264C0
    procedure ButtonReloadLibClick(Sender: TObject); // @addr $7264F4
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $726588
  private
    FWaterManager: TXWaterManager; // @offset $44C
    procedure SetWaterManager(Value: TXWaterManager); // @addr $723D90
    function GetCurrentWater: TXWaterItem; // @addr $723DD0
    procedure SetCurrentWater(Value: TXWaterItem); // @addr $723DE8
    function GetCurrentWaterIndex: Integer; // @addr $723E10
    procedure SetCurrentWaterIndex(Value: Integer); // @addr $723E28
    procedure ClearItem; // @addr $723E80
    procedure ClearList; // @addr $7240C8
    procedure RefreshItem; // @addr $7240FC
    procedure RefreshList; // @addr $724760
    procedure EnableItem; // @addr $724808
    procedure EnableList; // @addr $724818
    procedure DisableItem; // @addr $724888
    procedure DisableList; // @addr $724898
    function GetSelectedWater: TXWaterItem; // @addr $724908
    procedure ApplyWater(Sender: TObject); // @addr $726170
    property SelectedWater: TXWaterItem read GetSelectedWater;
  published
    property WaterManager: TXWaterManager read FWaterManager write SetWaterManager;
    property CurrentWater: TXWaterItem read GetCurrentWater write SetCurrentWater;
    property CurrentWaterIndex: Integer read GetCurrentWaterIndex write SetCurrentWaterIndex;
  end;

function FormWaters: TFormWaters; // @addr $723D24
procedure ReleaseFormWaters; // @addr $723D48

var
  VFormWaters: TFormWaters; // @addr $A3A69C

implementation

uses SysUtils, OSWGeometry, OSWSerializer, XProject, frmTools, frmMemoEditor,
  frmColorEditor, frmCustomShader, frmOSWMaterialLibrary, FVectorEditor;

{$R *.dfm}

function FormWaters: TFormWaters;
begin
  if VFormWaters = nil then VFormWaters := TFormWaters.Create(nil);
  Result := VFormWaters;
end;

procedure ReleaseFormWaters;
begin
  if VFormWaters <> nil then
  begin
    VFormWaters.Free;
    VFormWaters := nil;
  end;
end;

procedure TFormWaters.FormCreate(Sender: TObject);
begin
  FWaterManager := nil;
  ClearItem;
  ClearList;
  DisableItem;
  DisableList;
end;

procedure TFormWaters.SetWaterManager(Value: TXWaterManager);
begin
  ClearItem;
  ClearList;
  DisableItem;
  DisableList;
  FWaterManager := Value;
  if Assigned(WaterManager) then
  begin
    RefreshList;
    EnableList;
  end;
end;

function TFormWaters.GetCurrentWater: TXWaterItem;
begin
  if Assigned(WaterManager) then Result := WaterManager.GetCurrentWater else Result := nil;
end;

procedure TFormWaters.SetCurrentWater(Value: TXWaterItem);
begin
  if Assigned(WaterManager) then SetCurrentWaterIndex(WaterManager.Collection.IndexOf(Value));
end;

function TFormWaters.GetCurrentWaterIndex: Integer;
begin
  if Assigned(WaterManager) then Result := WaterManager.GetCurrentWaterIndex else Result := -1;
end;

procedure TFormWaters.SetCurrentWaterIndex(Value: Integer);
begin
  if Assigned(WaterManager) and Assigned(WaterManager.Collection.Get(Value)) then
  begin
    WaterManager.SetCurrentWaterIndex(Value);
    TXFrmTools.SetValue(ComboBoxCurrentWater, Value);
  end
  else
    TXFrmTools.SetValue(ComboBoxCurrentWater, -1);
end;

procedure TFormWaters.ClearItem;
begin
  TXFrmTools.SetValue(EditName, '');
  TXFrmTools.SetValue(EditReflectionAmount, '');
  TXFrmTools.SetValue(EditWaterAmount, '');
  TXFrmTools.SetValue(EditFresnelPower, '');
  TXFrmTools.SetValue(EditFresnelBias, '');
  TXFrmTools.SetValue(EdithdrMultiplier, '');
  TXFrmTools.SetValue(EditWaveFreq, '');
  TXFrmTools.SetValue(EditWaveAmp, '');
  TXFrmTools.SetValue(EditdistFactor, '');
  TXFrmTools.SetValue(EditBumpFactor, '');
  TXFrmTools.SetValue(EditTexScaleS, '');
  TXFrmTools.SetValue(EditTexScaleT, '');
  TXFrmTools.SetValue(EditWaveDir0_X, '');
  TXFrmTools.SetValue(EditWaveDir0_Y, '');
  TXFrmTools.SetValue(EditWaveDir1_X, '');
  TXFrmTools.SetValue(EditWaveDir1_Y, '');
  TXFrmTools.SetValue(EditSpeed, '');
  TXFrmTools.SetValue(EditName, '');
  TXFrmTools.SetValue(EditMaxDepth, '');
  TXFrmTools.SetValue(EditMinDepth, '');
  TXFrmTools.SetValue(EditMaxAlpha, '');
  TXFrmTools.SetValue(EditMinAlpha, '');
  TXFrmTools.SetValue(EditDeepColor, '');
  TXFrmTools.SetValue(EditShallowColor, '');
  TXFrmTools.SetValue(EditNormalMapLibMaterialName, '');
  TXFrmTools.SetValue(EditDiffuseMapLibMaterialName, '');
  TXFrmTools.SetValue(EditWidth, '');
  TXFrmTools.SetValue(EditHeight, '');
  TXFrmTools.SetValue(EditOffset, '');
  TXFrmTools.SetValue(EditLayerCount, '');
  TXFrmTools.SetValue(EditClipPlane, '');
  TXFrmTools.SetValue(CheckBoxClipPlaneEnable, False);
end;

procedure TFormWaters.ClearList;
begin
  ListBoxWaters.Clear;
  ComboBoxCurrentWater.Clear;
  TXFrmTools.SetValue(EditMaterialLibraryFileName, '');
end;

procedure TFormWaters.RefreshItem;
begin
  if Assigned(SelectedWater) then
  begin
    TXFrmTools.SetValue(EditName, SelectedWater.Name);
    TXFrmTools.SetValue(EditReflectionAmount, FloatToStr(SelectedWater.ReflectionAmount));
    TXFrmTools.SetValue(EditWaterAmount, FloatToStr(SelectedWater.WaterAmount));
    TXFrmTools.SetValue(EditFresnelPower, FloatToStr(SelectedWater.FresnelPower));
    TXFrmTools.SetValue(EditFresnelBias, FloatToStr(SelectedWater.FresnelBias));
    TXFrmTools.SetValue(EdithdrMultiplier, FloatToStr(SelectedWater.hdrMultiplier));
    TXFrmTools.SetValue(EditWaveFreq, FloatToStr(SelectedWater.WaveFreq));
    TXFrmTools.SetValue(EditWaveAmp, FloatToStr(SelectedWater.WaveAmp));
    TXFrmTools.SetValue(EditdistFactor, FloatToStr(SelectedWater.distFactor));
    TXFrmTools.SetValue(EditBumpFactor, FloatToStr(SelectedWater.BumpFactor));
    TXFrmTools.SetValue(EditTexScaleS, FloatToStr(SelectedWater.TexScaleS));
    TXFrmTools.SetValue(EditTexScaleT, FloatToStr(SelectedWater.TexScaleT));
    TXFrmTools.SetValue(EditWaveDir0_X, FloatToStr(SelectedWater.WaveDir0[0]));
    TXFrmTools.SetValue(EditWaveDir0_Y, FloatToStr(SelectedWater.WaveDir0[1]));
    TXFrmTools.SetValue(EditWaveDir1_X, FloatToStr(SelectedWater.WaveDir1[0]));
    TXFrmTools.SetValue(EditWaveDir1_Y, FloatToStr(SelectedWater.WaveDir1[1]));
    TXFrmTools.SetValue(EditSpeed, FloatToStr(SelectedWater.Speed));
    TXFrmTools.SetValue(EditName, SelectedWater.Name);
    TXFrmTools.SetValue(EditMaxDepth, FloatToStr(SelectedWater.MaxDepth));
    TXFrmTools.SetValue(EditMinDepth, FloatToStr(SelectedWater.MinDepth));
    TXFrmTools.SetValue(EditMaxAlpha, FloatToStr(SelectedWater.MaxAlpha));
    TXFrmTools.SetValue(EditMinAlpha, FloatToStr(SelectedWater.MinAlpha));
    TXFrmTools.SetValue(EditDeepColor, Format('(%g; %g; %g; %g)',
      [SelectedWater.DeepColor[0], SelectedWater.DeepColor[1], SelectedWater.DeepColor[2], SelectedWater.DeepColor[3]]));
    TXFrmTools.SetValue(EditShallowColor, Format('(%g; %g; %g; %g)',
      [SelectedWater.ShallowColor[0], SelectedWater.ShallowColor[1], SelectedWater.ShallowColor[2], SelectedWater.ShallowColor[3]]));
    TXFrmTools.SetValue(EditNormalMapLibMaterialName, SelectedWater.NormalMapLibMaterialName);
    TXFrmTools.SetValue(EditDiffuseMapLibMaterialName, SelectedWater.DiffuseMapLibMaterialName);
    TXFrmTools.SetValue(EditWidth, FloatToStr(SelectedWater.Width));
    TXFrmTools.SetValue(EditHeight, FloatToStr(SelectedWater.Height));
    TXFrmTools.SetValue(EditOffset, FloatToStr(SelectedWater.Offset));
    TXFrmTools.SetValue(EditLayerCount, IntToStr(SelectedWater.LayerCount));
  end;
end;

procedure TFormWaters.RefreshList;
var
  I: Integer;
begin
  if Assigned(WaterManager) then
  begin
    for I := 0 to WaterManager.Collection.Count - 1 do
    begin
      ListBoxWaters.Items.Add(WaterManager.Collection.Get(I).Name);
      ComboBoxCurrentWater.Items.Add(WaterManager.Collection.Get(I).Name);
    end;
    ComboBoxCurrentWater.ItemIndex := CurrentWaterIndex;
    TXFrmTools.SetValue(EditMaterialLibraryFileName, WaterManager.Collection.MaterialLibraryFileName);
  end;
end;

procedure TFormWaters.EnableItem;
begin
  GroupBoxWater.Enabled := True;
end;

procedure TFormWaters.EnableList;
begin
  ListBoxWaters.Enabled := True;
  ButtonAddWater.Enabled := True;
  ButtonRemoveWater.Enabled := False;
  ComboBoxCurrentWater.Enabled := True;
  EditMaterialLibraryFileName.Enabled := True;
  ButtonMaterialLibrary.Enabled := True;
  ButtonOpen.Enabled := True;
  ButtonSave.Enabled := True;
end;

procedure TFormWaters.DisableItem;
begin
  GroupBoxWater.Enabled := False;
end;

procedure TFormWaters.DisableList;
begin
  ListBoxWaters.Enabled := False;
  ButtonAddWater.Enabled := False;
  ButtonRemoveWater.Enabled := False;
  ComboBoxCurrentWater.Enabled := False;
  EditMaterialLibraryFileName.Enabled := False;
  ButtonMaterialLibrary.Enabled := False;
  ButtonOpen.Enabled := False;
  ButtonSave.Enabled := False;
end;

function TFormWaters.GetSelectedWater: TXWaterItem;
begin
  if Assigned(WaterManager) then Result := WaterManager.Collection.Get(ListBoxWaters.ItemIndex)
  else Result := nil;
end;

procedure TFormWaters.ButtonAddWaterClick(Sender: TObject);
var
  WaterName: string;
begin
  if Assigned(WaterManager) then
  begin
    WaterName := 'Water' + IntToStr(WaterManager.Collection.Count);
    if InputQuery('Input Box', 'Prompt', WaterName) then
    begin
      WaterManager.Collection.Add;
      WaterManager.Collection.Get(WaterManager.Collection.Count - 1).Name := WaterName;
      ClearList;
      RefreshList;
    end;
  end;
end;

procedure TFormWaters.ListBoxWatersClick(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    ClearItem;
    EnableItem;
    RefreshItem;
    ButtonRemoveWater.Enabled := True;
  end
  else
  begin
    ClearItem;
    DisableItem;
    ButtonRemoveWater.Enabled := False;
  end;
end;

procedure TFormWaters.ButtonRemoveWaterClick(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    WaterManager.Collection.Remove(SelectedWater);
    ClearItem;
    DisableItem;
    ClearList;
    RefreshList;
  end;
end;

procedure TFormWaters.ComboBoxCurrentWaterChange(Sender: TObject);
begin
  CurrentWaterIndex := ComboBoxCurrentWater.ItemIndex;
end;

procedure TFormWaters.ButtonMaterialLibraryClick(Sender: TObject);
begin
  if Assigned(WaterManager) then
  begin
    FormOSWMaterialLibrary.ClassMaterialLibrary := WaterManager.Collection.Materials;
    FormOSWMaterialLibrary.ShowModal;
  end;
end;

procedure TFormWaters.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(WaterManager) and OpenDialog.Execute then
  begin
    WaterManager.LoadFromFile(OpenDialog.FileName);
    WaterManager := WaterManager;
  end;
end;

procedure TFormWaters.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(WaterManager) and SaveDialog.Execute then WaterManager.SaveToFile(SaveDialog.FileName);
end;

procedure TFormWaters.EditMaterialLibraryFileNameChange(Sender: TObject);
begin
  if Assigned(WaterManager) then WaterManager.Collection.MaterialLibraryFileName := EditMaterialLibraryFileName.Text;
end;

procedure TFormWaters.EditNameChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.Name := EditName.Text;
    ListBoxWaters.Items[WaterManager.Collection.IndexOf(SelectedWater)] := SelectedWater.Name;
  end;
end;

procedure TFormWaters.EditReflectionAmountChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.ReflectionAmount := StrToFloatDef(EditReflectionAmount.Text, 0.4);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaterAmountChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaterAmount := StrToFloatDef(EditWaterAmount.Text, 0.3);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditFresnelPowerChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.FresnelPower := StrToFloatDef(EditFresnelPower.Text, 4);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditFresnelBiasChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.FresnelBias := StrToFloatDef(EditFresnelBias.Text, 0.1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EdithdrMultiplierChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.hdrMultiplier := StrToFloatDef(EdithdrMultiplier.Text, 0.5);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveFreqChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveFreq := StrToFloatDef(EditWaveFreq.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveAmpChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveAmp := StrToFloatDef(EditWaveAmp.Text, 0.05);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditdistFactorChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.distFactor := StrToFloatDef(EditdistFactor.Text, 2);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditBumpFactorChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.BumpFactor := StrToFloatDef(EditBumpFactor.Text, 0.02);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditTexScaleSChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.TexScaleS := StrToFloatDef(EditTexScaleS.Text, 0.4);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditTexScaleTChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.TexScaleT := StrToFloatDef(EditTexScaleT.Text, 0.8);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.ButtonDeepColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(SelectedWater) then
  begin
    Color := SelectedWater.DeepColor;
    ColorEditorForm.Execute(Color);
    SelectedWater.DeepColor := Color;
    TXFrmTools.SetValue(EditDeepColor, Format('(%g; %g; %g; %g)',
      [SelectedWater.DeepColor[0], SelectedWater.DeepColor[1], SelectedWater.DeepColor[2], SelectedWater.DeepColor[3]]));
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.ButtonShallowColorClick(Sender: TObject);
var
  Color: TVector;
begin
  if Assigned(SelectedWater) then
  begin
    Color := SelectedWater.ShallowColor;
    ColorEditorForm.Execute(Color);
    SelectedWater.ShallowColor := Color;
    TXFrmTools.SetValue(EditShallowColor, Format('(%g; %g; %g; %g)',
      [SelectedWater.ShallowColor[0], SelectedWater.ShallowColor[1], SelectedWater.ShallowColor[2], SelectedWater.ShallowColor[3]]));
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveDir0_XChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveDir0 := Vector2fMake(StrToFloatDef(EditWaveDir0_X.Text, -1), SelectedWater.WaveDir0[1]);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveDir0_YChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveDir0 := Vector2fMake(SelectedWater.WaveDir0[0], StrToFloatDef(EditWaveDir0_Y.Text, 0));
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveDir1_XChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveDir1 := Vector2fMake(StrToFloatDef(EditWaveDir1_X.Text, -0.7), SelectedWater.WaveDir1[1]);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWaveDir1_YChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.WaveDir1 := Vector2fMake(SelectedWater.WaveDir1[0], StrToFloatDef(EditWaveDir1_Y.Text, 0.7));
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditSpeedChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.Speed := StrToFloatDef(EditSpeed.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditMaxDepthChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.MaxDepth := StrToFloatDef(EditMaxDepth.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditMinDepthChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.MinDepth := StrToFloatDef(EditMinDepth.Text, 0);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditMaxAlphaChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.MaxAlpha := StrToFloatDef(EditMaxAlpha.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditMinAlphaChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.MinAlpha := StrToFloatDef(EditMinAlpha.Text, 0);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditLayerCountChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.LayerCount := StrToIntDef(EditLayerCount.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditNormalMapLibMaterialNameChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.NormalMapLibMaterialName := EditNormalMapLibMaterialName.Text;
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditDiffuseMapLibMaterialNameChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.DiffuseMapLibMaterialName := EditDiffuseMapLibMaterialName.Text;
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditWidthChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.Width := StrToFloatDef(EditWidth.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditHeightChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.Height := StrToFloatDef(EditHeight.Text, 1);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.EditOffsetChange(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    SelectedWater.Offset := StrToFloatDef(EditOffset.Text, 0.5);
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
  end;
end;

procedure TFormWaters.ButtonClipPlaneClick(Sender: TObject);
var
  X, Y, Z: Single;
begin
  if Assigned(SelectedWater) then
    if VectorEditorForm.Execute(X, Y, Z) then Exit;
end;

procedure TFormWaters.CheckBoxClipPlaneEnableClick(Sender: TObject);
begin
  if Assigned(SelectedWater) then
    if SelectedWater = CurrentWater then WaterManager.SetCurrentWater(CurrentWater);
end;

procedure TFormWaters.ButtonVPClick(Sender: TObject);
begin
  if Assigned(WaterManager) and OpenDialog.Execute then WaterManager.Shader.LoadVertexProgram(OpenDialog.FileName);
end;

procedure TFormWaters.ButtonFPClick(Sender: TObject);
begin
  if Assigned(WaterManager) and OpenDialog.Execute then WaterManager.Shader.LoadFragmentProgram(OpenDialog.FileName);
end;

procedure TFormWaters.ApplyWater(Sender: TObject);
var
  Stream: TStringStream;
  Node: TOSWParserStruct;
  Parser: TOSWParserEx;
begin
  if Assigned(SelectedWater) then
  begin
    Stream := TStringStream.Create('');
    Stream.WriteString(MemoEditor.GetText);
    Parser := TOSWParserEx.Create;
    Stream.Seek(0, soBeginning);
    Parser.LoadFromStream(Stream);
    Node := Parser.GetSection(0);
    SelectedWater.FromParserStruct(Node);
    Parser.Free;
    Stream.Free;
    CurrentWater := SelectedWater;
  end;
  MemoEditor.SetText('');
  MemoEditor.FOnApply := nil;
  MemoEditor.SetOnEnter(nil);
  MemoEditor.SetOnExit(nil);
  MemoEditor.Hide;
end;

procedure TFormWaters.ButtonSerializeClick(Sender: TObject);
var
  Stream: TStringStream;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  if Assigned(SelectedWater) then
  begin
    Stream := TStringStream.Create('');
    Parser := TOSWParserEx.Create;
    Node := Parser.AddSection(nil, '', '', '');
    SelectedWater.ToParserStruct(Node);
    Parser.SaveToStream(Stream);
    MemoEditor.SetText(Stream.DataString);
    MemoEditor.FOnApply := ApplyWater;
    MemoEditor.Show;
    Parser.Free;
    Stream.Free;
  end;
end;

procedure TFormWaters.ButtonCodeClick(Sender: TObject);
begin
  if Assigned(SelectedWater) then
  begin
    CustomShaderForm.Caption := 'WaterShader - ' + SelectedWater.Name;
    if SelectedWater.CustomEnable and WaterManager.Shader.LightShader.IsExistShaderByID(SelectedWater.CustomShaderID) then
    begin
      CustomShaderForm.CustomShader := WaterManager.Shader.LightShader.GetShaderByID(SelectedWater.CustomShaderID);
      CustomShaderForm.LightShader := WaterManager.Shader.LightShader;
    end
    else
      CustomShaderForm.SetCode(WaterManager.Shader.GenerateVPProgram, WaterManager.Shader.GenerateFPProgram);
    CustomShaderForm.ShowModal;
    if not SelectedWater.CustomEnable then
    begin
      WaterManager.Shader.SetVPCode(CustomShaderForm.CustomShader.VertexProgram);
      WaterManager.Shader.SetFPCode(CustomShaderForm.CustomShader.FragmentProgram);
    end;
  end;
end;

procedure TFormWaters.ButtonReloadShaderClick(Sender: TObject);
begin
  if Assigned(WaterManager) then
  begin
    WaterManager.Shader.LoadVertexProgram(WaterManager.Collection.VertexProgramFileName);
    WaterManager.Shader.LoadFragmentProgram(WaterManager.Collection.FragmentProgramFileName);
  end;
end;

procedure TFormWaters.ButtonReloadLibClick(Sender: TObject);
var
  Index: Integer;
begin
  if Assigned(WaterManager) then
  begin
    Index := CurrentWaterIndex;
    WaterManager.Collection.LoadFromFile(gProject.Resources.DirPath + gProject.Resources.WaterLibraryFileName);
    WaterManager := WaterManager;
    CurrentWaterIndex := Index;
  end;
end;

procedure TFormWaters.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

initialization
finalization
  ReleaseFormWaters;

end.
