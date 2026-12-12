unit FVectorEditor;

interface

uses Classes, Forms, Controls, StdCtrls, ExtCtrls, Buttons;

type
  TVectorEditorForm = class(TForm) // @size $354
  published
    EDx: TEdit; // @offset $2F8
    Label1: TLabel; // @offset $2FC
    Label2: TLabel; // @offset $300
    Label3: TLabel; // @offset $304
    EDy: TEdit; // @offset $308
    EDz: TEdit; // @offset $30C
    BBok: TBitBtn; // @offset $310
    BBcancel: TBitBtn; // @offset $314
    SpeedButton1: TSpeedButton; // @offset $318
    SBmX: TSpeedButton; // @offset $31C
    SpeedButton3: TSpeedButton; // @offset $320
    SBmY: TSpeedButton; // @offset $324
    SpeedButton5: TSpeedButton; // @offset $328
    SBmZ: TSpeedButton; // @offset $32C
    SpeedButton7: TSpeedButton; // @offset $330
    SBUnit: TSpeedButton; // @offset $334
    SpeedButton: TSpeedButton; // @offset $338
    Bevel1: TBevel; // @offset $33C
    SBInvert: TSpeedButton; // @offset $340
    procedure TBxClick(Sender: TObject); // @addr $6174CC
    procedure TByClick(Sender: TObject); // @addr $617520
    procedure TBzClick(Sender: TObject); // @addr $617574
    procedure TBnullClick(Sender: TObject); // @addr $6175C8
    procedure EDxChange(Sender: TObject); // @addr $617610
    procedure EDyChange(Sender: TObject); // @addr $617624
    procedure EDzChange(Sender: TObject); // @addr $617638
    procedure SBmXClick(Sender: TObject); // @addr $61764C
    procedure SBmYClick(Sender: TObject); // @addr $6176A0
    procedure SBmZClick(Sender: TObject); // @addr $6176F4
    procedure SBUnitClick(Sender: TObject); // @addr $617748
    procedure SpeedButtonClick(Sender: TObject); // @addr $617790
    procedure SBInvertClick(Sender: TObject); // @addr $6178F4
    procedure EDxKeyPress(Sender: TObject; var Key: Char); // @addr $617A2C
  private
    FX, FY, FZ: Single;
    FChanged: Boolean; // @offset $350
    procedure TestInput(Edit: TEdit; var Value: Single); // @addr $617424
  public
    function Execute(var X, Y, Z: Single): Boolean; // @addr $617314
    property Changed: Boolean read FChanged;
  end;

function VectorEditorForm: TVectorEditorForm; // @addr $6172D4
procedure ReleaseVectorEditorForm; // @addr $6172F8

implementation

uses SysUtils, OSWGeometry;

{$R *.dfm}

var
  Editor: TVectorEditorForm; // @addr $A3940C

{ @routine $6172D4 VectorEditorForm }
function VectorEditorForm: TVectorEditorForm;
begin
  if Editor = nil then Editor := TVectorEditorForm.Create(nil);
  Result := Editor;
end;
{ @end $6172D4 }

{ @routine $6172F8 ReleaseVectorEditorForm }
procedure ReleaseVectorEditorForm;
begin
  if Editor <> nil then
  begin
    Editor.Free;
    Editor := nil;
  end;
end;
{ @end $6172F8 }

{ @routine $617314 TVectorEditorForm_Execute }
function TVectorEditorForm.Execute(var X, Y, Z: Single): Boolean;
begin
  FChanged := False;
  FX := X;
  FY := Y;
  FZ := Z;
  EDx.Text := FloatToStr(FX);
  EDy.Text := FloatToStr(FY);
  EDz.Text := FloatToStr(FZ);
  Result := ShowModal = mrOk;
  if Result then
  begin
    X := FX;
    Y := FY;
    Z := FZ;
  end;
end;
{ @end $617314 }

{ @routine $617424 TVectorEditorForm_TestInput }
procedure TVectorEditorForm.TestInput(Edit: TEdit; var Value: Single);
begin
  if Visible then
    try
      Value := StrToFloat(Edit.Text);
      BBok.Enabled := True;
    except
      BBok.Enabled := False;
    end;
end;
{ @end $617424 }

{ @routine $6174CC TVectorEditorForm_TBxClick }
procedure TVectorEditorForm.TBxClick(Sender: TObject);
begin
  EDx.Text := '1';
  EDy.Text := '0';
  EDz.Text := '0';
  FChanged := True;
end;
{ @end $6174CC }

{ @routine $617520 TVectorEditorForm_TByClick }
procedure TVectorEditorForm.TByClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '1';
  EDz.Text := '0';
  FChanged := True;
end;
{ @end $617520 }

{ @routine $617574 TVectorEditorForm_TBzClick }
procedure TVectorEditorForm.TBzClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '1';
  FChanged := True;
end;
{ @end $617574 }

{ @routine $6175C8 TVectorEditorForm_TBnullClick }
procedure TVectorEditorForm.TBnullClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '0';
  FChanged := True;
end;
{ @end $6175C8 }

{ @routine $617610 TVectorEditorForm_EDxChange }
procedure TVectorEditorForm.EDxChange(Sender: TObject);
begin
  TestInput(EDx, FX);
end;
{ @end $617610 }

{ @routine $617624 TVectorEditorForm_EDyChange }
procedure TVectorEditorForm.EDyChange(Sender: TObject);
begin
  TestInput(EDy, FY);
end;
{ @end $617624 }

{ @routine $617638 TVectorEditorForm_EDzChange }
procedure TVectorEditorForm.EDzChange(Sender: TObject);
begin
  TestInput(EDz, FZ);
end;
{ @end $617638 }

{ @routine $61764C TVectorEditorForm_SBmXClick }
procedure TVectorEditorForm.SBmXClick(Sender: TObject);
begin
  EDx.Text := '-1';
  EDy.Text := '0';
  EDz.Text := '0';
  FChanged := True;
end;
{ @end $61764C }

{ @routine $6176A0 TVectorEditorForm_SBmYClick }
procedure TVectorEditorForm.SBmYClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '-1';
  EDz.Text := '0';
  FChanged := True;
end;
{ @end $6176A0 }

{ @routine $6176F4 TVectorEditorForm_SBmZClick }
procedure TVectorEditorForm.SBmZClick(Sender: TObject);
begin
  EDx.Text := '0';
  EDy.Text := '0';
  EDz.Text := '-1';
  FChanged := True;
end;
{ @end $6176F4 }

{ @routine $617748 TVectorEditorForm_SBUnitClick }
procedure TVectorEditorForm.SBUnitClick(Sender: TObject);
begin
  EDx.Text := '1';
  EDy.Text := '1';
  EDz.Text := '1';
  FChanged := True;
end;
{ @end $617748 }

{ @routine $617790 TVectorEditorForm_SpeedButtonClick }
procedure TVectorEditorForm.SpeedButtonClick(Sender: TObject);
var
  V: TAffineVector;
begin
  SetVector(V, StrToFloatDef(EDx.Text, 0), StrToFloatDef(EDy.Text, 0), StrToFloatDef(EDz.Text, 0));
  if VectorLength(V) = 0 then V := NullVector else NormalizeVector(V);
  EDx.Text := FloatToStr(V[0]);
  EDy.Text := FloatToStr(V[1]);
  EDz.Text := FloatToStr(V[2]);
  FChanged := True;
end;
{ @end $617790 }

{ @routine $6178F4 TVectorEditorForm_SBInvertClick }
procedure TVectorEditorForm.SBInvertClick(Sender: TObject);
var
  V: TAffineVector;
begin
  SetVector(V, StrToFloatDef(EDx.Text, 0), StrToFloatDef(EDy.Text, 0), StrToFloatDef(EDz.Text, 0));
  NegateVector(V);
  EDx.Text := FloatToStr(V[0]);
  EDy.Text := FloatToStr(V[1]);
  EDz.Text := FloatToStr(V[2]);
  FChanged := True;
end;
{ @end $6178F4 }

{ @routine $617A2C TVectorEditorForm_EDxKeyPress }
procedure TVectorEditorForm.EDxKeyPress(Sender: TObject; var Key: Char);
begin
  if Key in [',', '.'] then Key := DecimalSeparator;
end;
{ @end $617A2C }

initialization
finalization
  ReleaseVectorEditorForm;
end.
