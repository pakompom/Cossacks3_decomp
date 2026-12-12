unit frmStretchBrush;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, Buttons, Dialogs, ExtDlgs, XStretchBrush;

type
  TFormStretchBrush = class(TForm) // @size $398
  published
    SpeedButtonStayOnTop: TSpeedButton; // @offset $2F8
    OpenPictureDialog: TOpenPictureDialog; // @offset $2FC
    ButtonBrushArrowSetup: TButton; // @offset $300
    LabelArrowOffset: TLabel; // @offset $304
    EditArrowOffset: TEdit; // @offset $308
    CheckBoxBrushBorder: TCheckBox; // @offset $30C
    ButtonLineOption: TButton; // @offset $310
    BevelBrush: TBevel; // @offset $314
    BevelArrow: TBevel; // @offset $318
    CheckBoxArrowDraw: TCheckBox; // @offset $31C
    LabelArrowLength: TLabel; // @offset $320
    EditArrowLength: TEdit; // @offset $324
    SpeedButtonLoadFromFile: TSpeedButton; // @offset $328
    SpeedButtonSaveToFile: TSpeedButton; // @offset $32C
    OpenDialog: TOpenDialog; // @offset $330
    SaveDialog: TSaveDialog; // @offset $334
    LabelMatUnitPosName: TLabel; // @offset $338
    EditMatUnitPosName: TEdit; // @offset $33C
    LabelDefMaterialName: TLabel; // @offset $340
    EditDefMatName: TEdit; // @offset $344
    LabelArrowMoveMatName: TLabel; // @offset $348
    EditArrowMoveMatName: TEdit; // @offset $34C
    LabelArrowAttackMatName: TLabel; // @offset $350
    EditArrowAttackMatName: TEdit; // @offset $354
    LabelArrowTestWidth: TLabel; // @offset $358
    EditArrowTestWidth: TEdit; // @offset $35C
    LabelArrowTestHeight: TLabel; // @offset $360
    EditArrowTestHeight: TEdit; // @offset $364
    ButtonTargetArrowSetup: TButton; // @offset $368
    LabelFadeTime: TLabel; // @offset $36C
    EditFadeTime: TEdit; // @offset $370
    EditTargetArrowMinAngle: TEdit; // @offset $374
    LabelTargetArrowMinAngle: TLabel; // @offset $378
    LabelTargetArrowOffset: TLabel; // @offset $37C
    LabelTargetArrowLength: TLabel; // @offset $380
    EditTargetArrowLength: TEdit; // @offset $384
    EditTargetArrowOffset: TEdit; // @offset $388
    Bevel1: TBevel; // @offset $38C
    procedure ButtonLineOptionClick(Sender: TObject); // @addr $7198E0
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $719918
    procedure CheckBoxBrushBorderClick(Sender: TObject); // @addr $719938
    procedure ButtonBrushArrowSetupClick(Sender: TObject); // @addr $719968
    procedure EditArrowLengthChange(Sender: TObject); // @addr $7199A0
    procedure EditArrowOffsetChange(Sender: TObject); // @addr $719A90
    procedure CheckBoxArrowDrawClick(Sender: TObject); // @addr $719B80
    procedure SpeedButtonLoadFromFileClick(Sender: TObject); // @addr $719BB0
    procedure SpeedButtonSaveToFileClick(Sender: TObject); // @addr $719C28
    procedure EditMatUnitPosNameChange(Sender: TObject); // @addr $719C94
    procedure EditDefMatNameChange(Sender: TObject); // @addr $719CF8
    procedure EditArrowMoveMatNameChange(Sender: TObject); // @addr $719D78
    procedure EditArrowTestWidthChange(Sender: TObject); // @addr $719DF8
    procedure EditArrowTestHeightChange(Sender: TObject); // @addr $719E68
    procedure EditArrowAttackMatNameChange(Sender: TObject); // @addr $719ED8
    procedure ButtonTargetArrowSetupClick(Sender: TObject); // @addr $719F58
    procedure EditFadeTimeChange(Sender: TObject); // @addr $719F90
    procedure EditTargetArrowMinAngleChange(Sender: TObject); // @addr $71A004
    procedure EditTargetArrowOffsetChange(Sender: TObject); // @addr $719B08
    procedure EditTargetArrowLengthChange(Sender: TObject); // @addr $719A18
  private
    FChanged: Boolean; // @offset $390
    FBrush: TXStretchBrush; // @offset $394
  public
    constructor Create(AOwner: TComponent); override; // @addr $718EEC
    destructor Destroy; override; // @addr $718F38
    procedure SetBrush(Value: TXStretchBrush); // @addr $718F60
    procedure ClearControls; // @addr $718F84
    procedure RefreshControls; // @addr $719290
  end;

function FormStretchBrush: TFormStretchBrush; // @addr $718EC8

implementation

uses SysUtils, frmLineParameters, frmArrowBrush;

{$R *.dfm}

var
  vFormStretchBrush: TFormStretchBrush; // @addr $A3A174

function FormStretchBrush: TFormStretchBrush;
begin
  if vFormStretchBrush = nil then vFormStretchBrush := TFormStretchBrush.Create(nil);
  Result := vFormStretchBrush;
end;

constructor TFormStretchBrush.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FBrush := nil;
  FChanged := False;
  ClearControls;
end;

destructor TFormStretchBrush.Destroy;
begin
  inherited Destroy;
end;

procedure TFormStretchBrush.SetBrush(Value: TXStretchBrush);
begin
  FBrush := Value;
  FChanged := False;
  if FBrush <> nil then RefreshControls else ClearControls;
end;

procedure TFormStretchBrush.ClearControls;
begin
  CheckBoxBrushBorder.Enabled := False;
  CheckBoxBrushBorder.Checked := False;
  CheckBoxBrushBorder.OnClick := nil;
  LabelArrowOffset.Enabled := False;
  EditArrowOffset.Enabled := False;
  EditArrowOffset.OnChange := nil;
  EditArrowOffset.Text := '';
  LabelArrowLength.Enabled := False;
  EditArrowLength.Enabled := False;
  EditArrowLength.OnChange := nil;
  EditArrowLength.Text := '';
  LabelTargetArrowOffset.Enabled := False;
  EditTargetArrowOffset.Enabled := False;
  EditTargetArrowOffset.OnChange := nil;
  EditTargetArrowOffset.Text := '';
  LabelTargetArrowLength.Enabled := False;
  EditTargetArrowLength.Enabled := False;
  EditTargetArrowLength.OnChange := nil;
  EditTargetArrowLength.Text := '';
  LabelDefMaterialName.Enabled := False;
  EditDefMatName.Enabled := False;
  EditDefMatName.OnChange := nil;
  EditDefMatName.Text := '';
  LabelArrowMoveMatName.Enabled := False;
  EditArrowMoveMatName.Enabled := False;
  EditArrowMoveMatName.OnChange := nil;
  EditArrowMoveMatName.Text := '';
  LabelArrowAttackMatName.Enabled := False;
  EditArrowAttackMatName.Enabled := False;
  EditArrowAttackMatName.OnChange := nil;
  EditArrowAttackMatName.Text := '';
  LabelArrowTestWidth.Enabled := False;
  EditArrowTestWidth.Enabled := False;
  EditArrowTestWidth.OnChange := nil;
  EditArrowTestWidth.Text := '';
  LabelArrowTestHeight.Enabled := False;
  EditArrowTestHeight.Enabled := False;
  EditArrowTestHeight.OnChange := nil;
  EditArrowTestHeight.Text := '';
  LabelFadeTime.Enabled := False;
  EditFadeTime.Enabled := False;
  EditFadeTime.OnChange := nil;
  EditFadeTime.Text := '';
  LabelTargetArrowMinAngle.Enabled := False;
  EditTargetArrowMinAngle.Enabled := False;
  EditTargetArrowMinAngle.OnChange := nil;
  EditTargetArrowMinAngle.Text := '';
  CheckBoxArrowDraw.Enabled := False;
  CheckBoxArrowDraw.Checked := False;
  CheckBoxArrowDraw.OnClick := nil;
  ButtonLineOption.Enabled := False;
  ButtonBrushArrowSetup.Enabled := False;
  ButtonTargetArrowSetup.Enabled := False;
  LabelMatUnitPosName.Enabled := False;
  EditMatUnitPosName.Enabled := False;
  EditMatUnitPosName.OnChange := nil;
  EditMatUnitPosName.Text := '';
end;

procedure TFormStretchBrush.RefreshControls;
begin
  CheckBoxBrushBorder.Enabled := True;
  CheckBoxBrushBorder.OnClick := nil;
  CheckBoxBrushBorder.Checked := FBrush.FDrawBorder;
  CheckBoxBrushBorder.OnClick := CheckBoxBrushBorderClick;
  LabelArrowOffset.Enabled := True;
  EditArrowOffset.Enabled := True;
  EditArrowOffset.OnChange := nil;
  EditArrowOffset.Text := Format('%0.3f', [FBrush.FArrowOffset]);
  EditArrowOffset.OnChange := EditArrowOffsetChange;
  LabelArrowLength.Enabled := True;
  EditArrowLength.Enabled := True;
  EditArrowLength.OnChange := nil;
  EditArrowLength.Text := Format('%0.3f', [FBrush.FArrowLength]);
  EditArrowLength.OnChange := EditArrowLengthChange;
  LabelTargetArrowOffset.Enabled := True;
  EditTargetArrowOffset.Enabled := True;
  EditTargetArrowOffset.OnChange := nil;
  EditTargetArrowOffset.Text := Format('%0.3f', [FBrush.FTargetArrowOffset]);
  EditTargetArrowOffset.OnChange := EditTargetArrowOffsetChange;
  LabelTargetArrowLength.Enabled := True;
  EditTargetArrowLength.Enabled := True;
  EditTargetArrowLength.OnChange := nil;
  EditTargetArrowLength.Text := Format('%0.3f', [FBrush.FTargetArrowLength]);
  EditTargetArrowLength.OnChange := EditTargetArrowLengthChange;
  LabelDefMaterialName.Enabled := True;
  EditDefMatName.Enabled := True;
  EditDefMatName.OnChange := nil;
  EditDefMatName.Text := FBrush.FDefaultMaterialName;
  EditDefMatName.OnChange := EditDefMatNameChange;
  LabelArrowMoveMatName.Enabled := True;
  EditArrowMoveMatName.Enabled := True;
  EditArrowMoveMatName.OnChange := nil;
  EditArrowMoveMatName.Text := FBrush.FMoveArrowMaterialName;
  EditArrowMoveMatName.OnChange := EditArrowMoveMatNameChange;
  LabelArrowAttackMatName.Enabled := True;
  EditArrowAttackMatName.Enabled := True;
  EditArrowAttackMatName.OnChange := nil;
  EditArrowAttackMatName.Text := FBrush.FAttackArrowMaterialName;
  EditArrowAttackMatName.OnChange := EditArrowAttackMatNameChange;
  LabelArrowTestHeight.Enabled := True;
  EditArrowTestHeight.Enabled := True;
  EditArrowTestHeight.OnChange := nil;
  EditArrowTestHeight.Text := Format('%0.3f', [FBrush.FArrowTestHeight]);
  EditArrowTestHeight.OnChange := EditArrowTestHeightChange;
  LabelArrowTestWidth.Enabled := True;
  EditArrowTestWidth.Enabled := True;
  EditArrowTestWidth.OnChange := nil;
  EditArrowTestWidth.Text := Format('%0.3f', [FBrush.FArrowTestWidth]);
  EditArrowTestWidth.OnChange := EditArrowTestWidthChange;
  LabelFadeTime.Enabled := True;
  EditFadeTime.Enabled := True;
  EditFadeTime.OnChange := nil;
  EditFadeTime.Text := Format('%0.3f', [FBrush.FFadeTime]);
  EditFadeTime.OnChange := EditFadeTimeChange;
  LabelTargetArrowMinAngle.Enabled := True;
  EditTargetArrowMinAngle.Enabled := True;
  EditTargetArrowMinAngle.OnChange := nil;
  EditTargetArrowMinAngle.Text := Format('%0.3f', [FBrush.FMinTargetAngle]);
  EditTargetArrowMinAngle.OnChange := EditTargetArrowMinAngleChange;
  CheckBoxArrowDraw.Enabled := True;
  CheckBoxArrowDraw.OnClick := nil;
  CheckBoxArrowDraw.Checked := FBrush.GetDrawArrow;
  CheckBoxArrowDraw.OnClick := CheckBoxArrowDrawClick;
  ButtonLineOption.Enabled := True;
  ButtonBrushArrowSetup.Enabled := True;
  ButtonTargetArrowSetup.Enabled := True;
  LabelMatUnitPosName.Enabled := True;
  EditMatUnitPosName.Enabled := True;
  EditMatUnitPosName.OnChange := nil;
  EditMatUnitPosName.Text := FBrush.FUnitPositionMaterialName;
  EditMatUnitPosName.OnChange := EditMatUnitPosNameChange;
end;

procedure TFormStretchBrush.ButtonLineOptionClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    LineParametersForm.SetLine(FBrush.FBorder);
    LineParametersForm.ShowModal;
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

procedure TFormStretchBrush.CheckBoxBrushBorderClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.SetDrawBorder(CheckBoxBrushBorder.Checked);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.ButtonBrushArrowSetupClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FormArrowBrush.SetBrush(FBrush.FArrow);
    FormArrowBrush.ShowModal;
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowLengthChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FArrowLength := StrToFloatDef(EditArrowLength.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowLengthChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FTargetArrowLength := StrToFloatDef(EditTargetArrowLength.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowOffsetChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FArrowOffset := StrToFloatDef(EditArrowOffset.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowOffsetChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FTargetArrowOffset := StrToFloatDef(EditTargetArrowOffset.Text, 1);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.CheckBoxArrowDrawClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.SetDrawArrow(CheckBoxArrowDraw.Checked);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and OpenDialog.Execute then
  begin
    FBrush.LoadFromFile(OpenDialog.FileName);
    SetBrush(FBrush);
  end;
end;

procedure TFormStretchBrush.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and SaveDialog.Execute then FBrush.SaveToFile(SaveDialog.FileName);
end;

procedure TFormStretchBrush.EditMatUnitPosNameChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.SetMatUnitPosName(EditMatUnitPosName.Text);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditDefMatNameChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FDefaultMaterialName := Trim(EditDefMatName.Text);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowMoveMatNameChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FMoveArrowMaterialName := Trim(EditArrowMoveMatName.Text);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowTestWidthChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FArrowTestWidth := StrToFloatDef(EditArrowTestWidth.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowTestHeightChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FArrowTestHeight := StrToFloatDef(EditArrowTestHeight.Text, 0);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditArrowAttackMatNameChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FAttackArrowMaterialName := Trim(EditArrowAttackMatName.Text);
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.ButtonTargetArrowSetupClick(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FormArrowBrush.SetBrush(FBrush.FTargetArrow);
    FormArrowBrush.ShowModal;
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditFadeTimeChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.SetFadeTime(StrToFloatDef(EditFadeTime.Text, 0));
    FChanged := True;
  end;
end;

procedure TFormStretchBrush.EditTargetArrowMinAngleChange(Sender: TObject);
begin
  if FBrush <> nil then
  begin
    FBrush.FMinTargetAngle := StrToFloatDef(EditTargetArrowMinAngle.Text, 0);
    FChanged := True;
  end;
end;

end.
