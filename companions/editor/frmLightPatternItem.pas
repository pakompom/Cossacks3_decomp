unit frmLightPatternItem;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  TLightPatternItemForm = class(TForm) // @size $318
  published
    LabelLightPatternID: TLabel; // @offset $2F8
    EditLightPatternFrequency: TEdit; // @offset $2FC
    LabelLightPatternFrequency: TLabel; // @offset $300
    ButtonApply: TButton; // @offset $304
    ComboBoxLightPatternID: TComboBox; // @offset $308
    procedure EditLightPatternFrequencyChange(Sender: TObject); // @addr $73EA4C
    procedure ButtonApplyClick(Sender: TObject); // @addr $73EA60
    procedure FormDeactivate(Sender: TObject); // @addr $73EB2C
  private
    FProject: TObject; // @offset $30C
    FLightPattern: TXLightPatternItem; // @offset $310
    FTreeNode: TTreeNode; // @offset $314
    procedure SetLightPattern(Value: TXLightPatternItem); // @addr $73E910
    procedure SetProject(Value: TObject); // @addr $73E91C
    procedure UpdateData; // @addr $73E988
  published
    property Project: TObject read FProject write SetProject;
    property LightPattern: TXLightPatternItem read FLightPattern write SetLightPattern;
    property TreeNode: TTreeNode read FTreeNode write FTreeNode;
  end;

function LightPatternItemForm: TLightPatternItemForm; // @addr $73E8EC

var
  vLightPatternItemForm: TLightPatternItemForm; // @addr $A3A764

implementation

uses Graphics, SysUtils, XProject;

{$R *.dfm}

function LightPatternItemForm: TLightPatternItemForm;
begin
  if vLightPatternItemForm = nil then vLightPatternItemForm := TLightPatternItemForm.Create(nil);
  Result := vLightPatternItemForm;
end;

procedure TLightPatternItemForm.SetLightPattern(Value: TXLightPatternItem);
begin
  FLightPattern := Value;
  UpdateData;
end;

procedure TLightPatternItemForm.SetProject(Value: TObject);
var
  I: Integer;
begin
  FProject := Value;
  ComboBoxLightPatternID.Clear;
  for I := 0 to TXProject(Project).Resources.LightPatternsLibrary.Count - 1 do
    ComboBoxLightPatternID.AddItem(TXProject(Project).Resources.LightPatternsLibrary.GetLightPattern(I).ID, nil);
end;

procedure TLightPatternItemForm.UpdateData;
begin
  ComboBoxLightPatternID.ItemIndex := TXProject(Project).Resources.LightPatternsLibrary.GetIndexByID(LightPattern.ID);
  EditLightPatternFrequency.Text := Format('%0.9f', [LightPattern.Frequency]);
  EditLightPatternFrequency.Color := clWindow;
end;

procedure TLightPatternItemForm.EditLightPatternFrequencyChange(Sender: TObject);
begin
  EditLightPatternFrequency.Color := clSilver;
end;

procedure TLightPatternItemForm.ButtonApplyClick(Sender: TObject);
begin
  if ComboBoxLightPatternID.ItemIndex > -1 then
    with ComboBoxLightPatternID do LightPattern.ID := Items[ItemIndex];
  LightPattern.Frequency := StrToFloat(EditLightPatternFrequency.Text);
  EditLightPatternFrequency.Color := clWindow;
  TreeNode.Text := LightPattern.ID;
end;

procedure TLightPatternItemForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

end.
