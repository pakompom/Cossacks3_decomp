unit frmHeightTileZone;

interface

uses Classes, ComCtrls, Controls, Forms, StdCtrls, XMapCover;

type
  THeightTileZoneForm = class(TForm) // @size $31C
  published
    EditMinHeight: TEdit; // @offset $2F8
    LabelMinHeight: TLabel; // @offset $2FC
    LabelMaxHeight: TLabel; // @offset $300
    EditMaxHeight: TEdit; // @offset $304
    ButtonApply: TButton; // @offset $308
    EditName: TEdit; // @offset $30C
    LabelName: TLabel; // @offset $310
    procedure ButtonApplyClick(Sender: TObject); // @addr $73BA04
    procedure FormDeactivate(Sender: TObject); // @addr $73BAC0
    procedure EditChange(Sender: TObject); // @addr $73BAC8
  private
    FHeightTileZoneItem: TXHeightTileZoneItem; // @offset $314
    procedure SetHeightTileZoneItem(Value: TXHeightTileZoneItem); // @addr $73B950
    procedure UpdateData; // @addr $73B95C
    procedure RestoreEditBackground; // @addr $73BAD8
  public
    TreeNode: TTreeNode; // @offset $318
    property HeightTileZoneItem: TXHeightTileZoneItem read FHeightTileZoneItem write SetHeightTileZoneItem;
  end;

function HeightTileZoneForm: THeightTileZoneForm; // @addr $73B92C

var
  vHeightTileZoneForm: THeightTileZoneForm; // @addr $A3A73C

implementation

uses Graphics, SysUtils;

{$R *.dfm}

function HeightTileZoneForm: THeightTileZoneForm;
begin
  if vHeightTileZoneForm = nil then vHeightTileZoneForm := THeightTileZoneForm.Create(nil);
  Result := vHeightTileZoneForm;
end;

procedure THeightTileZoneForm.SetHeightTileZoneItem(Value: TXHeightTileZoneItem);
begin
  FHeightTileZoneItem := Value;
  UpdateData;
end;

procedure THeightTileZoneForm.UpdateData;
begin
  EditName.Text := HeightTileZoneItem.Name;
  EditMinHeight.Text := FloatToStr(HeightTileZoneItem.MinHeight);
  EditMaxHeight.Text := FloatToStr(HeightTileZoneItem.MaxHeight);
  RestoreEditBackground;
end;

procedure THeightTileZoneForm.ButtonApplyClick(Sender: TObject);
begin
  HeightTileZoneItem.Name := EditName.Text;
  HeightTileZoneItem.MinHeight := StrToFloat(EditMinHeight.Text);
  HeightTileZoneItem.MaxHeight := StrToFloat(EditMaxHeight.Text);
  RestoreEditBackground;
  TreeNode.Text := HeightTileZoneItem.Name;
end;

procedure THeightTileZoneForm.FormDeactivate(Sender: TObject);
begin
  Hide;
end;

procedure THeightTileZoneForm.EditChange(Sender: TObject);
begin
  TEdit(Sender).Color := clSilver;
end;

procedure THeightTileZoneForm.RestoreEditBackground;
var
  I: Integer;
begin
  for I := 0 to ComponentCount - 1 do
    if Components[I] is TEdit then TEdit(Components[I]).Color := clWindow;
end;

end.
