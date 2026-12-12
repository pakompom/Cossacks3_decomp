unit frmLineParameters;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, OSWObjects, FRColorEditor;

type
  TLineParametersForm = class(TForm) // @size $31C
  published
    CheckBoxAntiAliased: TCheckBox; // @offset $2F8
    EditLinePattern: TEdit; // @offset $2FC
    LabelLinePattern: TLabel; // @offset $300
    EditLineWidth: TEdit; // @offset $304
    LabelLineWidth: TLabel; // @offset $308
    CheckBoxVisible: TCheckBox; // @offset $30C
    RColorEditorLineColor: TRColorEditor; // @offset $310
    SpeedButtonStayOnTop: TSpeedButton; // @offset $314
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6FA85C
    procedure CheckBoxAntiAliasedClick(Sender: TObject); // @addr $6FA884
    procedure EditLinePatternChange(Sender: TObject); // @addr $6FA8AC
    procedure EditLineWidthChange(Sender: TObject); // @addr $6FA914
    procedure RColorEditorLineColorOnChange(Sender: TObject); // @addr $6FA988
    procedure SpeedButtonStayOnTopClick(Sender: TObject); // @addr $6FA9B4
  private
    FLine: TOSWLineBase; // @offset $318
  public
    procedure SetLine(Value: TOSWLineBase); // @addr $6FA748
    procedure RefreshLine; // @addr $6FA758
  end;

procedure ReleaseLineParametersForm; // @addr $6FA708
function LineParametersForm: TLineParametersForm; // @addr $6FA724

implementation

uses SysUtils;

{$R *.dfm}

var
  vLineParametersForm: TLineParametersForm; // @addr $A3A0D8

procedure ReleaseLineParametersForm;
begin
  if vLineParametersForm <> nil then
  begin
    vLineParametersForm.Free;
    vLineParametersForm := nil;
  end;
end;

function LineParametersForm: TLineParametersForm;
begin
  if vLineParametersForm = nil then vLineParametersForm := TLineParametersForm.Create(nil);
  Result := vLineParametersForm;
end;

procedure TLineParametersForm.SetLine(Value: TOSWLineBase);
begin
  if Value <> nil then
  begin
    FLine := Value;
    RefreshLine;
  end;
end;

procedure TLineParametersForm.RefreshLine;
begin
  if FLine <> nil then
  begin
    CheckBoxVisible.Checked := FLine.Visible;
    CheckBoxAntiAliased.Checked := FLine.AntiAliased;
    RColorEditorLineColor.OnChange := nil;
    RColorEditorLineColor.SetColor(FLine.LineColor.Color);
    RColorEditorLineColor.OnChange := RColorEditorLineColorOnChange;
    EditLinePattern.Text := IntToStr(FLine.LinePattern);
    EditLineWidth.Text := FloatToStr(FLine.LineWidth);
  end;
end;

procedure TLineParametersForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if FLine <> nil then FLine.Visible := CheckBoxVisible.Checked;
end;

procedure TLineParametersForm.CheckBoxAntiAliasedClick(Sender: TObject);
begin
  if FLine <> nil then FLine.AntiAliased := CheckBoxAntiAliased.Checked;
end;

procedure TLineParametersForm.EditLinePatternChange(Sender: TObject);
begin
  if FLine <> nil then FLine.LinePattern := StrToIntDef(EditLinePattern.Text, $FFFF);
end;

procedure TLineParametersForm.EditLineWidthChange(Sender: TObject);
begin
  if FLine <> nil then FLine.LineWidth := StrToFloatDef(EditLineWidth.Text, 1);
end;

procedure TLineParametersForm.RColorEditorLineColorOnChange(Sender: TObject);
begin
  FLine.LineColor.SetColorVector(RColorEditorLineColor.GetColor);
end;

procedure TLineParametersForm.SpeedButtonStayOnTopClick(Sender: TObject);
begin
  if SpeedButtonStayOnTop.Down then FormStyle := fsStayOnTop else FormStyle := fsNormal;
end;

initialization
finalization
  ReleaseLineParametersForm;
end.
