unit frmCustomShader;

interface

uses CheckLst, Classes, ComCtrls, Controls, ExtCtrls, Forms, Menus, StdCtrls,
  SynEdit, SynEditSearch, SynHighlighterCpp, XLightShader;

type
  TCustomShaderForm = class(TForm) // @size $350
  published
    PageControlShader: TPageControl; // @offset $2F8
    TabSheetVertex: TTabSheet; // @offset $2FC
    TabSheetFragment: TTabSheet; // @offset $300
    MainMenu: TMainMenu; // @offset $304
    Apply: TMenuItem; // @offset $308
    Save: TMenuItem; // @offset $30C
    PanelSettings: TPanel; // @offset $310
    CheckListBoxTexLevels: TCheckListBox; // @offset $314
    LabelUsedTexLevels: TLabel; // @offset $318
    LabelShaderRegisters: TLabel; // @offset $31C
    CheckListBoxShaderRegisters: TCheckListBox; // @offset $320
    CheckBoxTangentSpace: TCheckBox; // @offset $324
    CheckBoxBoneMatrices: TCheckBox; // @offset $328
    EditBoneMatricesCount: TEdit; // @offset $32C
    LabelBoneMatricesCount: TLabel; // @offset $330
    procedure FormCreate(Sender: TObject); // @addr $7222C0
    procedure ApplyClick(Sender: TObject); // @addr $722948
    procedure SaveClick(Sender: TObject); // @addr $7229D8
    procedure CheckListBoxTexLevelsClick(Sender: TObject); // @addr $7229F4
    procedure CheckListBoxShaderRegistersClick(Sender: TObject); // @addr $722A4C
    procedure SynEditorChange(Sender: TObject); // @addr $722C5C
    procedure CheckBoxTangentSpaceClick(Sender: TObject); // @addr $722CDC
    procedure CheckBoxBoneMatricesClick(Sender: TObject); // @addr $722D04
    procedure EditBoneMatricesCountChange(Sender: TObject); // @addr $722D2C
  private
    FFragment: TSynEdit; // @offset $334
    FVertex: TSynEdit; // @offset $338
    FHighlighter: TSynCppSyn; // @offset $33C
    FSearchEngine: TSynEditSearch; // @offset $340
    FOwnedShader: TXCustomShader; // @offset $344
    FCustomShader: TXCustomShader; // @offset $348
    FLightShader: TXLightShader; // @offset $34C
    procedure SetCustomShader(Value: TXCustomShader); // @addr $7225C8
    procedure UpdateData; // @addr $7225D8
  public
    constructor Create(AOwner: TComponent); override; // @addr $722D90
    destructor Destroy; override; // @addr $722DE0
    procedure SetCode(const Vertex, Fragment: string); // @addr $722E2C
    property CustomShader: TXCustomShader read FCustomShader write SetCustomShader;
    property LightShader: TXLightShader read FLightShader write FLightShader;
  end;

function CustomShaderForm: TCustomShaderForm; // @addr $72229C
procedure ReleaseCustomShaderForm; // @addr $722280

var
  VCustomShaderForm: TCustomShaderForm; // @addr $A3A694

implementation

uses Windows, Graphics, SysUtils, OSWContext, WinMain;

{$R *.dfm}

procedure ReleaseCustomShaderForm;
begin
  if VCustomShaderForm <> nil then
  begin
    VCustomShaderForm.Free;
    VCustomShaderForm := nil;
  end;
end;

function CustomShaderForm: TCustomShaderForm;
begin
  if VCustomShaderForm = nil then VCustomShaderForm := TCustomShaderForm.Create(nil);
  Result := VCustomShaderForm;
end;

procedure TCustomShaderForm.FormCreate(Sender: TObject);
begin
  FHighlighter := TSynCppSyn.Create(Self);
  FHighlighter.CommentAttri.Foreground := clGreen;
  FHighlighter.NumberAttri.Foreground := clMaroon;
  FHighlighter.NumberAttri.Style := [fsBold];
  FHighlighter.FloatAttri.Foreground := clMaroon;
  FHighlighter.FloatAttri.Style := [fsBold];
  FHighlighter.StringAttri.Foreground := clNavy;
  FHighlighter.StringAttri.Style := [fsBold];
  FSearchEngine := TSynEditSearch.Create(Self);
  FVertex := TSynEdit.Create(TabSheetVertex);
  FVertex.Parent := TabSheetVertex;
  FVertex.ParentWindow := TabSheetVertex.Handle;
  FVertex.Highlighter := FHighlighter;
  FVertex.Gutter.ShowLineNumbers := True;
  FVertex.SearchEngine := FSearchEngine;
  FVertex.WantReturns := True;
  FVertex.UndoList.MaxUndoActions := 65000;
  FVertex.Align := alClient;
  FVertex.BorderStyle := bsNone;
  FVertex.WantTabs := True;
  FVertex.Font.Charset := 1;
  FVertex.Options := (FVertex.Options + [eoTrimTrailingSpaces]) - [eoSmartTabs];
  FVertex.TabWidth := 3;
  FVertex.OnChange := SynEditorChange;
  FFragment := TSynEdit.Create(TabSheetFragment);
  FFragment.Parent := TabSheetFragment;
  FFragment.ParentWindow := TabSheetFragment.Handle;
  FFragment.Highlighter := FHighlighter;
  FFragment.Gutter.ShowLineNumbers := True;
  FFragment.SearchEngine := FSearchEngine;
  FFragment.WantReturns := True;
  FFragment.UndoList.MaxUndoActions := 65000;
  FFragment.Align := alClient;
  FFragment.BorderStyle := bsNone;
  FFragment.WantTabs := True;
  FFragment.Font.Charset := 1;
  FFragment.Options := (FFragment.Options + [eoTrimTrailingSpaces]) - [eoSmartTabs];
  FFragment.TabWidth := 3;
  FFragment.OnChange := SynEditorChange;
end;

procedure TCustomShaderForm.SetCustomShader(Value: TXCustomShader);
begin
  FCustomShader := Value;
  if Assigned(Value) then UpdateData;
end;

procedure TCustomShaderForm.UpdateData;
var
  I: Integer;
begin
  if Assigned(CustomShader) then
  begin
    FVertex.Text := CustomShader.VertexProgram;
    FFragment.Text := CustomShader.FragmentProgram;
    CheckBoxTangentSpace.OnClick := nil;
    CheckBoxTangentSpace.Checked := CustomShader.TangentSpace;
    CheckBoxTangentSpace.OnClick := CheckBoxTangentSpaceClick;
    CheckBoxBoneMatrices.OnClick := nil;
    CheckBoxBoneMatrices.Checked := CustomShader.BoneMatrices;
    CheckBoxBoneMatrices.OnClick := CheckBoxBoneMatricesClick;
    EditBoneMatricesCount.OnChange := nil;
    EditBoneMatricesCount.Text := IntToStr(CustomShader.BoneMatricesCount);
    EditBoneMatricesCount.OnChange := EditBoneMatricesCountChange;
    CheckListBoxTexLevels.OnClick := nil;
    for I := 0 to CheckListBoxTexLevels.Items.Count - 1 do CheckListBoxTexLevels.Checked[I] := False;
    for I := 0 to CustomShader.UsedTexLevels.Count - 1 do
      if CustomShader.UsedTexLevels[I] < CheckListBoxTexLevels.Items.Count then
        CheckListBoxTexLevels.Checked[CustomShader.UsedTexLevels[I]] := True;
    CheckListBoxTexLevels.OnClick := CheckListBoxTexLevelsClick;
    CheckListBoxShaderRegisters.OnClick := nil;
    for I := 0 to CheckListBoxShaderRegisters.Items.Count - 1 do CheckListBoxShaderRegisters.Checked[I] := False;
    if srShadowColor in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[0] := True;
    if srEyePos in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[1] := True;
    if srCameraMVM in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[2] := True;
    if srFogMode in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[3] := True;
    if srShadowed in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[4] := True;
    if srTexShadow in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[5] := True;
    if srVertexColor in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[6] := True;
    if srNewTime in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[7] := True;
    if srTexGen in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[8] := True;
    if srShadowSize in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[9] := True;
    if srPostProc in CustomShader.ShaderRegisters then CheckListBoxShaderRegisters.Checked[10] := True;
    CheckListBoxShaderRegisters.OnClick := CheckListBoxShaderRegistersClick;
  end;
end;

procedure TCustomShaderForm.ApplyClick(Sender: TObject);
var
  Context: TOSWContext;
begin
  if Assigned(CustomShader) then
  begin
    Context := nil;
    if CurrentOSWContext = nil then Context := MainForm.Project.Scene.CurrentBuffer.RenderingContext;
    try
      if Assigned(Context) then Context.Activate;
      MainForm.Project.Viewer.Invalidate;
    finally
      if Assigned(Context) then Context.Deactivate;
    end;
  end;
end;

procedure TCustomShaderForm.SaveClick(Sender: TObject);
begin
  if Assigned(LightShader) then LightShader.SaveToFile(LightShader.FileName);
end;

procedure TCustomShaderForm.CheckListBoxTexLevelsClick(Sender: TObject);
var
  I: Integer;
begin
  if Assigned(CustomShader) then
  begin
    CustomShader.UsedTexLevels.Clear;
    for I := 0 to CheckListBoxTexLevels.Count - 1 do
      if CheckListBoxTexLevels.Checked[I] then CustomShader.AddUsedTexLevel(I);
  end;
end;

procedure TCustomShaderForm.CheckListBoxShaderRegistersClick(Sender: TObject);
begin
  if Assigned(CustomShader) then
  begin
    CustomShader.ShaderRegisters := [];
    if CheckListBoxShaderRegisters.Checked[0] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srShadowColor];
    if CheckListBoxShaderRegisters.Checked[1] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srEyePos];
    if CheckListBoxShaderRegisters.Checked[2] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srCameraMVM];
    if CheckListBoxShaderRegisters.Checked[3] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srFogMode];
    if CheckListBoxShaderRegisters.Checked[4] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srShadowed];
    if CheckListBoxShaderRegisters.Checked[5] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srTexShadow];
    if CheckListBoxShaderRegisters.Checked[6] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srVertexColor];
    if CheckListBoxShaderRegisters.Checked[7] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srNewTime];
    if CheckListBoxShaderRegisters.Checked[8] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srTexGen];
    if CheckListBoxShaderRegisters.Checked[9] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srShadowSize];
    if CheckListBoxShaderRegisters.Checked[10] then
      CustomShader.ShaderRegisters := CustomShader.ShaderRegisters + [srPostProc];
  end;
end;

procedure TCustomShaderForm.SynEditorChange(Sender: TObject);
begin
  if Assigned(CustomShader) then
  begin
    CustomShader.VertexProgram := FVertex.Text;
    CustomShader.FragmentProgram := FFragment.Text;
  end;
end;

procedure TCustomShaderForm.CheckBoxTangentSpaceClick(Sender: TObject);
begin
  if Assigned(CustomShader) then CustomShader.TangentSpace := CheckBoxTangentSpace.Checked;
end;

procedure TCustomShaderForm.CheckBoxBoneMatricesClick(Sender: TObject);
begin
  if Assigned(CustomShader) then CustomShader.BoneMatrices := CheckBoxBoneMatrices.Checked;
end;

procedure TCustomShaderForm.EditBoneMatricesCountChange(Sender: TObject);
begin
  if Assigned(CustomShader) then CustomShader.BoneMatricesCount := StrToIntDef(EditBoneMatricesCount.Text, 0);
end;

constructor TCustomShaderForm.Create(AOwner: TComponent);
begin
  FLightShader := nil;
  FCustomShader := nil;
  FOwnedShader := nil;
  inherited Create(AOwner);
end;

destructor TCustomShaderForm.Destroy;
begin
  if Assigned(FOwnedShader) then FreeAndNil(FOwnedShader);
  FCustomShader := nil;
  FLightShader := nil;
  inherited Destroy;
end;

procedure TCustomShaderForm.SetCode(const Vertex, Fragment: string);
begin
  if FOwnedShader = nil then FOwnedShader := TXCustomShader.Create;
  FOwnedShader.VertexProgram := Vertex;
  FOwnedShader.FragmentProgram := Fragment;
  LightShader := nil;
  CustomShader := FOwnedShader;
end;

initialization
finalization
  ReleaseCustomShaderForm;

end.
