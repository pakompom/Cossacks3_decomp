unit frmFontGenerator;

interface

uses Classes, Forms, Controls, StdCtrls, Dialogs, ExtCtrls, Spin, Buttons, OSWWindowsFont;

type
  TFormFontGenerator = class(TForm) // @size $36C
  published
    FontDialog: TFontDialog; // @offset $2F8
    LabelMaxChar: TLabel; // @offset $2FC
    SpinEditMaxChar: TSpinEdit; // @offset $300
    LabelCharsList: TLabel; // @offset $304
    EditCharsList: TEdit; // @offset $308
    ButtonAddGenerate: TButton; // @offset $30C
    LabelFixWidth: TLabel; // @offset $310
    SpinEditFixWidth: TSpinEdit; // @offset $314
    LabelFixHeight: TLabel; // @offset $318
    SpinEditFixHeight: TSpinEdit; // @offset $31C
    SpeedButtonGenCharsAlpha: TSpeedButton; // @offset $320
    ButtonReset: TButton; // @offset $324
    EditFromChar: TEdit; // @offset $328
    EditToChar: TEdit; // @offset $32C
    SpeedButtonFont: TSpeedButton; // @offset $330
    Bevel1: TBevel; // @offset $334
    ButtonDone: TButton; // @offset $338
    ButtonCancel: TButton; // @offset $33C
    Panel1: TPanel; // @offset $340
    ImageBitmapFont: TImage; // @offset $344
    SpeedButtonGenCharsDigit: TSpeedButton; // @offset $348
    SpinEditFromChar: TSpinEdit; // @offset $34C
    SpinEditToChar: TSpinEdit; // @offset $350
    LabelOffsetX: TLabel; // @offset $354
    EditCharX: TEdit; // @offset $358
    LabelCharY: TLabel; // @offset $35C
    EditCharY: TEdit; // @offset $360
    procedure SpeedButtonFontClick(Sender: TObject); // @addr $6F8E60
    procedure SpeedButtonGenCharsAlphaClick(Sender: TObject); // @addr $6F8F30
    procedure ButtonResetClick(Sender: TObject); // @addr $6F9060
    procedure ButtonAddGenerateClick(Sender: TObject); // @addr $6F90EC
    procedure ButtonDoneClick(Sender: TObject); // @addr $6F91EC
    procedure ButtonCancelClick(Sender: TObject); // @addr $6F920C
    procedure SpeedButtonGenCharsDigitClick(Sender: TObject); // @addr $6F9214
  private
    FBitmapFont: TOSWWindowsBitmapFont; // @offset $364
    FDone: Boolean; // @offset $368
    function Generate: TOSWWindowsBitmapFont; // @addr $6F8D18
  public
    class function Execute: TOSWWindowsBitmapFont; // @addr $6F8E30
  end;

implementation

uses SysUtils;

{$R *.dfm}

function TFormFontGenerator.Generate: TOSWWindowsBitmapFont;
begin
  FreeAndNil(FBitmapFont);
  FBitmapFont := TOSWWindowsBitmapFont.Create(nil);
  FDone := False;
  ButtonReset.Click;
  EditCharsList.Font := FontDialog.Font;
  EditCharsList.Font.Size := 8;
  EditCharsList.Font.Style := [];
  EditFromChar.Font := FontDialog.Font;
  EditFromChar.Font.Size := 8;
  EditFromChar.Font.Style := [];
  EditToChar.Font := FontDialog.Font;
  EditToChar.Font.Size := 8;
  EditToChar.Font.Style := [];
  ShowModal;
  if not FDone then FreeAndNil(FBitmapFont);
  Result := FBitmapFont;
end;

class function TFormFontGenerator.Execute: TOSWWindowsBitmapFont;
begin
  with TFormFontGenerator.Create(Application) do
  begin
    Result := Generate;
    Free;
  end;
end;

procedure TFormFontGenerator.SpeedButtonFontClick(Sender: TObject);
begin
  if FontDialog.Execute then
  begin
    EditCharsList.Font := FontDialog.Font;
    EditCharsList.Font.Size := 8;
    EditCharsList.Font.Style := [];
    EditFromChar.Font := FontDialog.Font;
    EditFromChar.Font.Size := 8;
    EditFromChar.Font.Style := [];
    EditToChar.Font := FontDialog.Font;
    EditToChar.Font.Size := 8;
    EditToChar.Font.Style := [];
  end;
end;

procedure TFormFontGenerator.SpeedButtonGenCharsAlphaClick(Sender: TObject);
var
  C: Char;
begin
  if (Length(EditFromChar.Text) > 0) and (Length(EditToChar.Text) > 0) then
    for C := EditFromChar.Text[1] to EditToChar.Text[1] do
      if Pos(C, EditCharsList.Text) = 0 then EditCharsList.Text := EditCharsList.Text + C;
end;

procedure TFormFontGenerator.ButtonResetClick(Sender: TObject);
begin
  FBitmapFont.MaxChar := 0;
  FBitmapFont.MaxChar := StrToIntDef(SpinEditMaxChar.Text, 0);
  FBitmapFont.FMaterial.Texture.Image.ReleaseBitmap32;
  FBitmapFont.BeginGen;
end;

procedure TFormFontGenerator.ButtonAddGenerateClick(Sender: TObject);
begin
  FBitmapFont.LoadWindowsFont(FontDialog.Font, EditCharsList.Text,
    StrToIntDef(SpinEditFixWidth.Text, 0), StrToIntDef(SpinEditFixHeight.Text, 0),
    StrToIntDef(EditCharX.Text, 0), StrToIntDef(EditCharY.Text, 0));
  ImageBitmapFont.Picture.Assign(FBitmapFont.Bitmap);
  ShowMessage('Done');
end;

procedure TFormFontGenerator.ButtonDoneClick(Sender: TObject);
begin
  FDone := True;
  FBitmapFont.EndGen;
  Close;
end;

procedure TFormFontGenerator.ButtonCancelClick(Sender: TObject);
begin
  Close;
end;

procedure TFormFontGenerator.SpeedButtonGenCharsDigitClick(Sender: TObject);
var
  First, Last, I: Integer;
  C: Char;
begin
  First := StrToIntDef(SpinEditFromChar.Text, -1);
  Last := StrToIntDef(SpinEditToChar.Text, -1);
  if (First >= 0) and (Last >= First) then
    for I := First to Last do
    begin
      C := Char(I);
      if Pos(C, EditCharsList.Text) = 0 then EditCharsList.Text := EditCharsList.Text + C;
    end;
end;

end.
