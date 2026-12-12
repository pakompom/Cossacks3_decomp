unit frmLightPattern;

interface

uses Classes, Controls, Forms, StdCtrls, XProject;

type
  TLightPatternForm = class(TForm) // @size $31C
  published
    ComboBoxLightPattern: TComboBox; // @offset $2F8
    LabelLightPattern: TLabel; // @offset $2FC
    ButtonLoad: TButton; // @offset $300
    ButtonAdd: TButton; // @offset $304
    ButtonSetCurrToPattern: TButton; // @offset $308
    ButtonSave: TButton; // @offset $30C
    CheckBoxBlend: TCheckBox; // @offset $310
    EditBlendInterval: TEdit; // @offset $314
    procedure FormShow(Sender: TObject); // @addr $73819C
    procedure ButtonLoadClick(Sender: TObject); // @addr $738278
    procedure ComboBoxLightPatternChange(Sender: TObject); // @addr $7382E4
    procedure ButtonSetCurrToPatternClick(Sender: TObject); // @addr $7383FC
    procedure ButtonAddClick(Sender: TObject); // @addr $7384E0
    procedure ButtonSaveClick(Sender: TObject); // @addr $7385CC
  private
    FProject: TObject; // @offset $318
    procedure RefreshList; // @addr $738208
  published
    property Project: TObject read FProject write FProject;
  end;

function LightPatternForm: TLightPatternForm; // @addr $738178

var
  VLightPatternForm: TLightPatternForm; // @addr $A3A71C

implementation

uses Dialogs, SysUtils, XLightPatterns;

{$R *.dfm}

function LightPatternForm: TLightPatternForm;
begin
  if VLightPatternForm = nil then VLightPatternForm := TLightPatternForm.Create(nil);
  Result := VLightPatternForm;
end;

procedure TLightPatternForm.FormShow(Sender: TObject);
begin
  RefreshList;
  if Assigned(Project) then
    EditBlendInterval.Text := IntToStr(TXProject(Project).Resources.LightPatternsLibrary.BlendToPatternInterval);
end;

procedure TLightPatternForm.RefreshList;
var
  I: Integer;
begin
  if Assigned(Project) then
  begin
    ComboBoxLightPattern.Clear;
    for I := 0 to TXProject(Project).Resources.LightPatternsLibrary.Count - 1 do
      ComboBoxLightPattern.AddItem(TXProject(Project).Resources.LightPatternsLibrary.GetLightPattern(I).ID, nil);
  end;
end;

procedure TLightPatternForm.ButtonLoadClick(Sender: TObject);
begin
  if Assigned(Project) then
  begin
    with TXProject(Project).Resources do LightPatternsLibrary.LoadFromFile(DirPath + LightPatternsLibraryFileName);
    RefreshList;
  end;
end;

procedure TLightPatternForm.ComboBoxLightPatternChange(Sender: TObject);
begin
  if Assigned(Project) and (ComboBoxLightPattern.ItemIndex > -1) then
    if CheckBoxBlend.Checked then
    begin
      TXProject(Project).Resources.LightPatternsLibrary.BlendToPatternInterval := StrToIntDef(EditBlendInterval.Text, 10000);
      TXProject(Project).Resources.LightPatternsLibrary.StartBlendToPattern(ComboBoxLightPattern.Items[ComboBoxLightPattern.ItemIndex]);
    end
    else
      with ComboBoxLightPattern do TXProject(Project).Resources.LightPatternsLibrary.SetLightPattern(Items[ItemIndex]);
end;

procedure TLightPatternForm.ButtonSetCurrToPatternClick(Sender: TObject);
var
  ID: string;
  Pattern: TXLightPattern;
begin
  if Assigned(Project) then
  begin
    ID := 'LightPattern' + IntToStr(TXProject(Project).Resources.LightPatternsLibrary.Count);
    if InputQuery('Input Box', 'New ID', ID) then
    begin
      Pattern := TXProject(Project).Resources.LightPatternsLibrary.GetLightPatternByID(ID);
      if Assigned(Pattern) then Pattern.CurrentLightToPattern;
    end;
  end;
end;

procedure TLightPatternForm.ButtonAddClick(Sender: TObject);
var
  ID: string;
begin
  if Assigned(Project) then
  begin
    ID := 'LightPattern' + IntToStr(TXProject(Project).Resources.LightPatternsLibrary.Count);
    if InputQuery('Input Box', 'New ID', ID) then
    begin
      TXProject(Project).Resources.LightPatternsLibrary.AddLightPattern.ID := ID;
      RefreshList;
    end;
  end;
end;

procedure TLightPatternForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Project) then
    with TXProject(Project).Resources do LightPatternsLibrary.SaveToFile(DirPath + LightPatternsLibraryFileName);
end;

end.
