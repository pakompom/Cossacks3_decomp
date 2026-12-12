unit frmEditObject;

interface

uses Classes, Forms, Controls, StdCtrls, XCastleCollection;

type
  TFormEditObject = class(TForm) // @size $33C
  published
    ButtonUpdateSelected: TButton; // @offset $2F8
    ListBoxObjectVariations: TListBox; // @offset $2FC
    LabelVariations: TLabel; // @offset $300
    ListBoxSelectedVariation: TListBox; // @offset $304
    LabelVariationObjects: TLabel; // @offset $308
    ButtonUpdateAll: TButton; // @offset $30C
    ButtonFlipWall: TButton; // @offset $310
    ButtonUpdateWall: TButton; // @offset $314
    EditRotateObject: TEdit; // @offset $318
    LabelRotateObject: TLabel; // @offset $31C
    ButtonRotateObject: TButton; // @offset $320
    EditOffsetWall: TEdit; // @offset $324
    LabelOffsetWall: TLabel; // @offset $328
    ButtonOffsetWall: TButton; // @offset $32C
    procedure FormShow(Sender: TObject); // @addr $6FFBE8
    procedure ButtonUpdateSelectedClick(Sender: TObject); // @addr $6FFE34
    procedure ListBoxObjectVariationsClick(Sender: TObject); // @addr $6FFEFC
    procedure ButtonUpdateAllClick(Sender: TObject); // @addr $6FFFEC
    procedure ButtonFlipSelectedClick(Sender: TObject); // @addr $700104
    procedure ButtonFlipWallClick(Sender: TObject); // @addr $700180
    procedure EditRotateObjectChange(Sender: TObject); // @addr $70019C
    procedure ButtonRotateObjectClick(Sender: TObject); // @addr $700218
    procedure EditOffsetWallChange(Sender: TObject); // @addr $7002A4
    procedure ButtonOffsetWallClick(Sender: TObject); // @addr $700320
    procedure ButtonUpdateWallClick(Sender: TObject); // @addr $700394
  private
    FCurrentRaceName: AnsiString; // @offset $330
    FMainWallBlock: TXMainWallBlockItem; // @offset $334
    FMainWallBlockType: TXMainWallBlockItem; // @offset $338
  published
    property CurrentRaceName: AnsiString read FCurrentRaceName write FCurrentRaceName;
    property MainWallBlock: TXMainWallBlockItem read FMainWallBlock write FMainWallBlock;
    property MainWallBlockType: TXMainWallBlockItem read FMainWallBlockType write FMainWallBlockType;
  end;

function FormEditObject: TFormEditObject; // @addr $6FFBC4

var
  vFormEditObject: TFormEditObject; // @addr $A3A0FC

implementation

uses SysUtils, OSWGeometry, XGameObject, XProject, XWallConstructor, XPicked;

{$R *.dfm}

{ @routine $6FFBC4 FormEditObject }
function FormEditObject: TFormEditObject;
begin
  if vFormEditObject = nil then vFormEditObject := TFormEditObject.Create(nil);
  Result := vFormEditObject;
end;
{ @end $6FFBC4 }

{ @routine $6FFBE8 TFormEditObject_FormShow }
procedure TFormEditObject.FormShow(Sender: TObject);
var
  I: Integer;
  S: AnsiString;
begin
  with gProject.WallConstructor do
    if (CurrentCastle <> nil) and (CastlePlayer(CurrentCastle.Name) <> nil) then
    begin
      MainWallBlockType := CastleTypes.GetMainWallBlockByName(MainWallBlock.Name);
      CurrentRaceName := CastlePlayer(CurrentCastle.Name).FRace.Name;
      ListBoxObjectVariations.Clear;
      ListBoxSelectedVariation.Clear;
      for I := 0 to MainWallBlockType.BlockVariations.Count - 1 do
      begin
        S := MainWallBlockType.BlockVariations.GetBlockVariation(I).Name;
        ListBoxObjectVariations.AddItem(S, nil);
        if MainWallBlock.CurrentVariation.Name = S then ListBoxObjectVariations.Selected[I] := True;
      end;
      ListBoxObjectVariations.ItemIndex := ListBoxObjectVariations.Items.IndexOf(MainWallBlock.CurrentVariation.Name);
      ListBoxObjectVariationsClick(nil);
      EditRotateObject.Text := '';
      EditOffsetWall.Text := '';
      ButtonUpdateSelected.Enabled := True;
      ButtonUpdateAll.Enabled := True;
      ButtonFlipWall.Enabled := True;
      ButtonRotateObject.Enabled := False;
      LabelOffsetWall.Enabled := True;
      EditOffsetWall.Enabled := True;
      ButtonOffsetWall.Enabled := False;
      if MainWallBlock.FBlockType <> btWall then
      begin
        ButtonUpdateWall.Enabled := False;
        ButtonFlipWall.Enabled := False;
        LabelOffsetWall.Enabled := False;
        EditOffsetWall.Enabled := False;
        ButtonOffsetWall.Enabled := False;
      end
      else
      begin
        ButtonUpdateWall.Enabled := True;
        ButtonFlipWall.Enabled := True;
        EditOffsetWall.Enabled := True;
      end;
    end;
end;
{ @end $6FFBE8 }

{ @routine $6FFE34 TFormEditObject_ButtonUpdateSelectedClick }
procedure TFormEditObject.ButtonUpdateSelectedClick(Sender: TObject);
var
  Block, Template: TXMainWallBlockItem;
begin
  Block := MainWallBlock;
  if Block <> nil then
    with gProject.WallConstructor do
    begin
      Template := CastleTypes.GetMainWallBlockByName(MainWallBlock.Name);
      if (Template <> nil) and (ListBoxObjectVariations.ItemIndex > -1) then
        SetVariation(Block, Template.BlockVariations.GetBlockVariationByName(
          ListBoxObjectVariations.Items[ListBoxObjectVariations.ItemIndex]));
    end;
end;
{ @end $6FFE34 }

{ @routine $6FFEFC TFormEditObject_ListBoxObjectVariationsClick }
procedure TFormEditObject.ListBoxObjectVariationsClick(Sender: TObject);
var
  Variation: TXBlockVariationItem;
  S: AnsiString;
  I: Integer;
begin
  ListBoxSelectedVariation.Clear;
  with ListBoxObjectVariations do
    if ItemIndex > -1 then
    begin
      S := Items[ItemIndex];
      Variation := MainWallBlockType.BlockVariations.GetBlockVariationByName(S);
      if Variation <> nil then
        for I := 0 to Variation.IncludedWallBlocks.Count - 1 do
        begin
          S := TXWallBlockItem(Variation.IncludedWallBlocks[I]).BaseName;
          ListBoxSelectedVariation.AddItem(S, nil);
        end;
      ButtonUpdateSelected.Enabled := True;
    end;
end;
{ @end $6FFEFC }

{ @routine $6FFFEC TFormEditObject_ButtonUpdateAllClick }
procedure TFormEditObject.ButtonUpdateAllClick(Sender: TObject);
var
  I: Integer;
  Block, Template: TXMainWallBlockItem;
  Variation: TXBlockVariationItem;
  S: AnsiString;
begin
  if MainWallBlock = nil then Exit;
  with MainWallBlock.Castle do
  begin
    with ListBoxObjectVariations do
    begin
      if ItemIndex <= -1 then Exit;
      S := Items[ItemIndex];
    end;
    for I := 0 to MainWallBlocks.Count - 1 do
      if MainWallBlocks.GetMainWallBlock(I).Name = MainWallBlock.Name then
      begin
        Block := MainWallBlocks.GetMainWallBlock(I);
        with gProject.WallConstructor do
          Template := CastleTypes.GetMainWallBlockByName(Block.Name);
        Variation := Template.BlockVariations.GetBlockVariationByName(S);
        gProject.WallConstructor.SetVariation(Block, Variation);
      end;
  end;
end;
{ @end $6FFFEC }

{ @routine $700104 TFormEditObject_ButtonFlipSelectedClick }
procedure TFormEditObject.ButtonFlipSelectedClick(Sender: TObject);
var
  I: Integer;
  Up: TVector;
begin
  with gProject.EditManager.FPickedObjects do
    for I := 0 to CountOfPickedObjects - 1 do
      if Objects.Get(I) is TXGameObject then
      begin
        Up := TXGameObject(Objects.Get(I)).GetAbsoluteUp;
        ScaleVector(Up, -1);
        TXGameObject(Objects.Get(I)).SetAbsoluteUp(Up);
      end;
end;
{ @end $700104 }

{ @routine $700180 TFormEditObject_ButtonFlipWallClick }
procedure TFormEditObject.ButtonFlipWallClick(Sender: TObject);
begin
  gProject.WallConstructor.FlipWall(MainWallBlock);
end;
{ @end $700180 }

{ @routine $70019C TFormEditObject_EditRotateObjectChange }
procedure TFormEditObject.EditRotateObjectChange(Sender: TObject);
var
  Angle, Code: Integer;
begin
  Val(EditRotateObject.Text, Angle, Code);
  if Code = 0 then ButtonRotateObject.Enabled := True
  else ButtonRotateObject.Enabled := False;
end;
{ @end $70019C }

{ @routine $700218 TFormEditObject_ButtonRotateObjectClick }
procedure TFormEditObject.ButtonRotateObjectClick(Sender: TObject);
var
  Angle: Single;
  Code: Integer;
begin
  Val(EditRotateObject.Text, Angle, Code);
  gProject.WallConstructor.RotateGameObject(gProject.WallConstructor.GetGameObjectByWallBlock(MainWallBlock),
    Angle, False);
end;
{ @end $700218 }

{ @routine $7002A4 TFormEditObject_EditOffsetWallChange }
procedure TFormEditObject.EditOffsetWallChange(Sender: TObject);
var
  Offset: Single;
  Code: Integer;
begin
  Val(EditOffsetWall.Text, Offset, Code);
  if Code = 0 then ButtonOffsetWall.Enabled := True
  else ButtonOffsetWall.Enabled := False;
end;
{ @end $7002A4 }

{ @routine $700320 TFormEditObject_ButtonOffsetWallClick }
procedure TFormEditObject.ButtonOffsetWallClick(Sender: TObject);
var
  Offset: Single;
begin
  Offset := StrToFloat(EditOffsetWall.Text);
  gProject.WallConstructor.OffsetWall(MainWallBlock, Offset);
end;
{ @end $700320 }

{ @routine $700394 TFormEditObject_ButtonUpdateWallClick }
procedure TFormEditObject.ButtonUpdateWallClick(Sender: TObject);
var
  S: AnsiString;
  Variation: TXBlockVariationItem;
begin
  with ListBoxObjectVariations do
    if ItemIndex > -1 then S := Items[ItemIndex]
    else S := '';
  Variation := MainWallBlockType.BlockVariations.GetBlockVariationByName(S);
  gProject.WallConstructor.UpdateWall(MainWallBlock, Variation);
end;
{ @end $700394 }

end.
