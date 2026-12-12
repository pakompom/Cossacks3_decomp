unit frmCustomShaderLib;

interface

uses Classes, Controls, Dialogs, Forms, Menus, StdCtrls, XLightShader;

type
  TCustomShaderLibForm = class(TForm) // @size $31C
  published
    ListBoxCustomShaders: TListBox; // @offset $2F8
    MainMenu1: TMainMenu; // @offset $2FC
    Save1: TMenuItem; // @offset $300
    ButtonAdd: TButton; // @offset $304
    ButtonDelete: TButton; // @offset $308
    ButtonEdit: TButton; // @offset $30C
    SaveDialog1: TSaveDialog; // @offset $310
    procedure Save1Click(Sender: TObject); // @addr $736B44
    procedure ButtonAddClick(Sender: TObject); // @addr $736B60
    procedure ButtonDeleteClick(Sender: TObject); // @addr $736C9C
    procedure ButtonEditClick(Sender: TObject); // @addr $736CCC
  private
    FShaderLibrary: TXCustomShaderLibrary; // @offset $314
    FLightShader: TXLightShader; // @offset $318
    procedure SetShaderLibrary(Value: TXCustomShaderLibrary); // @addr $736AA8
    procedure RefreshList; // @addr $736AB8
  public
    property ShaderLibrary: TXCustomShaderLibrary read FShaderLibrary write SetShaderLibrary;
    property LightShader: TXLightShader read FLightShader write FLightShader;
  end;

function CustomShaderLibForm: TCustomShaderLibForm; // @addr $736A84
procedure ReleaseCustomShaderLibForm; // @addr $736A68

var
  VCustomShaderLibForm: TCustomShaderLibForm; // @addr $A3A70C

implementation

uses SysUtils, XMisc, frmCustomShader;

{$R *.dfm}

procedure ReleaseCustomShaderLibForm;
begin
  if VCustomShaderLibForm <> nil then
  begin
    VCustomShaderLibForm.Free;
    VCustomShaderLibForm := nil;
  end;
end;

function CustomShaderLibForm: TCustomShaderLibForm;
begin
  if VCustomShaderLibForm = nil then VCustomShaderLibForm := TCustomShaderLibForm.Create(nil);
  Result := VCustomShaderLibForm;
end;

procedure TCustomShaderLibForm.SetShaderLibrary(Value: TXCustomShaderLibrary);
begin
  FShaderLibrary := Value;
  if Assigned(Value) then RefreshList;
end;

procedure TCustomShaderLibForm.RefreshList;
var
  I: Integer;
begin
  if Assigned(ShaderLibrary) then
  begin
    ListBoxCustomShaders.Items.Clear;
    for I := 0 to ShaderLibrary.Count - 1 do ListBoxCustomShaders.Items.Add(IntToStr(I));
  end;
end;

procedure TCustomShaderLibForm.Save1Click(Sender: TObject);
begin
  if Assigned(LightShader) then LightShader.SaveToFile(LightShader.FileName);
end;

procedure TCustomShaderLibForm.ButtonAddClick(Sender: TObject);
var
  Vertex, Fragment: string;
  Shader: TXCustomShader;
begin
  if Assigned(ShaderLibrary) then
  begin
    SaveDialog1.Title := 'Vertex Program File';
    if SaveDialog1.Execute then
    begin
      Vertex := ApplicationRelFilePath(SaveDialog1.FileName);
      SaveDialog1.Title := 'Fragment Program File';
      if SaveDialog1.Execute then
      begin
        Fragment := ApplicationRelFilePath(SaveDialog1.FileName);
        Shader := ShaderLibrary.Add;
        Shader.VertexProgramFileName := Vertex;
        Shader.FragmentProgramFileName := Fragment;
        RefreshList;
      end;
    end;
  end;
end;

procedure TCustomShaderLibForm.ButtonDeleteClick(Sender: TObject);
begin
  if Assigned(ShaderLibrary) then
  begin
    ShaderLibrary.Delete(ListBoxCustomShaders.ItemIndex);
    RefreshList;
  end;
end;

procedure TCustomShaderLibForm.ButtonEditClick(Sender: TObject);
var
  Shader: TXCustomShader;
begin
  if Assigned(ShaderLibrary) then
  begin
    Shader := ShaderLibrary.GetCustomShader(ListBoxCustomShaders.ItemIndex);
    CustomShaderForm.CustomShader := Shader;
    CustomShaderForm.LightShader := LightShader;
    CustomShaderForm.Caption := 'CustomShader: SID = ' + IntToStr(ListBoxCustomShaders.ItemIndex);
    CustomShaderForm.ShowModal;
  end;
end;

initialization
finalization
  ReleaseCustomShaderLibForm;

end.
