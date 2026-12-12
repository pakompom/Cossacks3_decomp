unit frmArrowBrush;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, Buttons, Dialogs, ExtDlgs, XArrowBrush;

type
  TFormArrowBrush = class(TForm) // @size $36C
  published
    LabelArrowWidth: TLabel; // @offset $2F8
    EditArrowWidth: TEdit; // @offset $2FC
    LabelArrowHeight: TLabel; // @offset $300
    EditArrowHeight: TEdit; // @offset $304
    LabelArrowThickBase: TLabel; // @offset $308
    EditArrowThickBase: TEdit; // @offset $30C
    ButtonLineOption: TButton; // @offset $310
    SpeedButtonStayOnTop: TSpeedButton; // @offset $314
    EditArrowThickTop: TEdit; // @offset $318
    LabelArrowThickTop: TLabel; // @offset $31C
    EditArrowThickMiddle: TEdit; // @offset $320
    LabelArrowThickMiddle: TLabel; // @offset $324
    LabelArrowOffsetBase: TLabel; // @offset $328
    EditArrowOffsetBase: TEdit; // @offset $32C
    LabelArrowOffsetTop: TLabel; // @offset $330
    EditArrowOffsetTop: TEdit; // @offset $334
    CheckBoxArrowProcedural: TCheckBox; // @offset $338
    OpenPictureDialog: TOpenPictureDialog; // @offset $33C
    LabelArrowMaterialWidth: TLabel; // @offset $340
    EditArrowMaterialWidth: TEdit; // @offset $344
    SpeedButtonLoadFromFile: TSpeedButton; // @offset $348
    SpeedButtonSaveToFile: TSpeedButton; // @offset $34C
    OpenDialog: TOpenDialog; // @offset $350
    SaveDialog: TSaveDialog; // @offset $354
    BevelSetup: TBevel; // @offset $358
    LabelArrowMaterialName: TLabel; // @offset $35C
    EditArrowMaterialName: TEdit; // @offset $360
    procedure ButtonLineOptionClick(Sender: TObject); // @addr $718268
    procedure EditArrowWidthChange(Sender: TObject); // @addr $7180F4
    procedure EditArrowHeightChange(Sender: TObject); // @addr $718170
    procedure EditArrowThickBaseChange(Sender: TObject); // @addr $7181EC
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $7182A0
    procedure EditArrowThickTopChange(Sender: TObject); // @addr $7182C0
    procedure EditArrowThickMiddleChange(Sender: TObject); // @addr $71833C
    procedure EditArrowOffsetBaseChange(Sender: TObject); // @addr $7183B8
    procedure EditArrowOffsetTopChange(Sender: TObject); // @addr $718434
    procedure EditArrowWidthKeyPress(Sender: TObject; var Key: Char); // @addr $7184B0
    procedure CheckBoxArrowProceduralClick(Sender: TObject); // @addr $7184C4
    procedure EditArrowMaterialWidthChange(Sender: TObject); // @addr $7184F4
    procedure SpeedButtonSaveToFileClick(Sender: TObject); // @addr $718570
    procedure SpeedButtonLoadFromFileClick(Sender: TObject); // @addr $7185DC
    procedure EditArrowMaterialNameChange(Sender: TObject); // @addr $718654
  private
    FBrush: TXArrowBrush; // @offset $364
    FChanged: Boolean; // @offset $368
  public
    constructor Create(AOwner: TComponent); override; // @addr $717930
    destructor Destroy; override; // @addr $71797C
    procedure SetBrush(Value: TXArrowBrush); // @addr $7179A4
    procedure ClearControls; // @addr $7179C8
    procedure RefreshControls; // @addr $717C0C
  end;

function FormArrowBrush: TFormArrowBrush; // @addr $71790C

implementation

uses SysUtils, frmLineParameters;

{$R *.dfm}

var
  vFormArrowBrush: TFormArrowBrush; // @addr $A3A16C

function FormArrowBrush: TFormArrowBrush;
begin
  if vFormArrowBrush = nil then vFormArrowBrush := TFormArrowBrush.Create(nil);
  Result := vFormArrowBrush;
end;

constructor TFormArrowBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBrush := nil;
  FChanged := False;
  ClearControls;
end;

destructor TFormArrowBrush.Destroy;
begin
  inherited Destroy;
end;

procedure TFormArrowBrush.SetBrush(Value: TXArrowBrush);
begin
  FBrush := Value;
  FChanged := False;
  if FBrush <> nil then RefreshControls else ClearControls;
end;

procedure TFormArrowBrush.ClearControls;
begin
  LabelArrowWidth.Enabled := False;
  EditArrowWidth.Enabled := False;
  EditArrowWidth.OnChange := nil;
  EditArrowWidth.Text := '0.0';
  LabelArrowHeight.Enabled := False;
  EditArrowHeight.Enabled := False;
  EditArrowHeight.OnChange := nil;
  EditArrowHeight.Text := '0.0';
  LabelArrowThickBase.Enabled := False;
  EditArrowThickBase.Enabled := False;
  EditArrowThickBase.OnChange := nil;
  EditArrowThickBase.Text := '0.0';
  LabelArrowThickTop.Enabled := False;
  EditArrowThickTop.Enabled := False;
  EditArrowThickTop.OnChange := nil;
  EditArrowThickTop.Text := '0.0';
  LabelArrowThickMiddle.Enabled := False;
  EditArrowThickMiddle.Enabled := False;
  EditArrowThickMiddle.OnChange := nil;
  EditArrowThickMiddle.Text := '0.0';
  LabelArrowOffsetBase.Enabled := False;
  EditArrowOffsetBase.Enabled := False;
  EditArrowOffsetBase.OnChange := nil;
  EditArrowOffsetBase.Text := '0.0';
  LabelArrowOffsetTop.Enabled := False;
  EditArrowOffsetTop.Enabled := False;
  EditArrowOffsetTop.OnChange := nil;
  EditArrowOffsetTop.Text := '0.0';
  LabelArrowMaterialWidth.Enabled := False;
  EditArrowMaterialWidth.Enabled := False;
  EditArrowMaterialWidth.OnChange := nil;
  EditArrowMaterialWidth.Text := '0.0';
  CheckBoxArrowProcedural.Enabled := False;
  CheckBoxArrowProcedural.Checked := False;
  CheckBoxArrowProcedural.OnClick := nil;
  ButtonLineOption.Enabled := False;
  LabelArrowMaterialName.Enabled := False;
  EditArrowMaterialName.Enabled := False;
  EditArrowMaterialName.OnChange := nil;
  EditArrowMaterialName.Text := '';
end;

procedure TFormArrowBrush.RefreshControls;
begin
  LabelArrowWidth.Enabled := True;
  EditArrowWidth.Enabled := True;
  EditArrowWidth.OnChange := nil;
  EditArrowWidth.Text := Format('%0.3f', [FBrush.ArrowWidth]);
  EditArrowWidth.OnChange := EditArrowWidthChange;
  LabelArrowHeight.Enabled := True;
  EditArrowHeight.Enabled := True;
  EditArrowHeight.OnChange := nil;
  EditArrowHeight.Text := Format('%0.3f', [FBrush.ArrowHeight]);
  EditArrowHeight.OnChange := EditArrowHeightChange;
  LabelArrowThickBase.Enabled := True;
  EditArrowThickBase.Enabled := True;
  EditArrowThickBase.OnChange := nil;
  EditArrowThickBase.Text := Format('%0.3f', [FBrush.ArrowThickBase]);
  EditArrowThickBase.OnChange := EditArrowThickBaseChange;
  LabelArrowThickTop.Enabled := True;
  EditArrowThickTop.Enabled := True;
  EditArrowThickTop.OnChange := nil;
  EditArrowThickTop.Text := Format('%0.3f', [FBrush.ArrowThickTop]);
  EditArrowThickTop.OnChange := EditArrowThickTopChange;
  LabelArrowThickMiddle.Enabled := True;
  EditArrowThickMiddle.Enabled := True;
  EditArrowThickMiddle.OnChange := nil;
  EditArrowThickMiddle.Text := Format('%0.3f', [FBrush.ArrowThickMiddle]);
  EditArrowThickMiddle.OnChange := EditArrowThickMiddleChange;
  LabelArrowOffsetBase.Enabled := True;
  EditArrowOffsetBase.Enabled := True;
  EditArrowOffsetBase.OnChange := nil;
  EditArrowOffsetBase.Text := Format('%0.3f', [FBrush.ArrowOffsetBase]);
  EditArrowOffsetBase.OnChange := EditArrowOffsetBaseChange;
  LabelArrowOffsetTop.Enabled := True;
  EditArrowOffsetTop.Enabled := True;
  EditArrowOffsetTop.OnChange := nil;
  EditArrowOffsetTop.Text := Format('%0.3f', [FBrush.ArrowOffsetTop]);
  EditArrowOffsetTop.OnChange := EditArrowOffsetTopChange;
  LabelArrowMaterialWidth.Enabled := True;
  EditArrowMaterialWidth.Enabled := True;
  EditArrowMaterialWidth.OnChange := nil;
  EditArrowMaterialWidth.Text := Format('%0.3f', [FBrush.ArrowMaterialWidth]);
  EditArrowMaterialWidth.OnChange := EditArrowMaterialWidthChange;
  CheckBoxArrowProcedural.Enabled := True;
  CheckBoxArrowProcedural.OnClick := nil;
  CheckBoxArrowProcedural.Checked := FBrush.Procedural;
  CheckBoxArrowProcedural.OnClick := CheckBoxArrowProceduralClick;
  ButtonLineOption.Enabled := True;
  LabelArrowMaterialName.Enabled := True;
  EditArrowMaterialName.Enabled := True;
  EditArrowMaterialName.OnChange := nil;
  EditArrowMaterialName.Text := FBrush.MaterialName;
  EditArrowMaterialName.OnChange := EditArrowMaterialNameChange;
end;

procedure TFormArrowBrush.EditArrowWidthChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowWidth := StrToFloatDef(EditArrowWidth.Text, 0.1);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowHeightChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowHeight := StrToFloatDef(EditArrowHeight.Text, 0.3);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowThickBaseChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowThickBase := StrToFloatDef(EditArrowThickBase.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.ButtonLineOptionClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    LineParametersForm.SetLine(FBrush.LineStyle);
    LineParametersForm.ShowModal;
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

procedure TFormArrowBrush.EditArrowThickTopChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowThickTop := StrToFloatDef(EditArrowThickTop.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowThickMiddleChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowThickMiddle := StrToFloatDef(EditArrowThickMiddle.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowOffsetBaseChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowOffsetBase := StrToFloatDef(EditArrowOffsetBase.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowOffsetTopChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowOffsetTop := StrToFloatDef(EditArrowOffsetTop.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowWidthKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;

procedure TFormArrowBrush.CheckBoxArrowProceduralClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.Procedural := CheckBoxArrowProcedural.Checked;
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.EditArrowMaterialWidthChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.ArrowMaterialWidth := StrToFloatDef(EditArrowMaterialWidth.Text, 0.05);
    FChanged := True;
  end;
end;

procedure TFormArrowBrush.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and SaveDialog.Execute then FBrush.SaveToFile(SaveDialog.FileName);
end;

procedure TFormArrowBrush.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and OpenDialog.Execute then
  begin
    FBrush.LoadFromFile(OpenDialog.FileName);
    SetBrush(FBrush);
  end;
end;

procedure TFormArrowBrush.EditArrowMaterialNameChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.MaterialName := EditArrowMaterialName.Text;
    FChanged := True;
  end;
end;

end.
