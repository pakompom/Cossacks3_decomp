unit frmSelectionBrushEdit;

interface

uses Classes, Forms, Controls, StdCtrls, Buttons, Dialogs, ExtCtrls, XSelectionBrush, frmLineParameters;

type
  TSelectionBrushForm = class(TLineParametersForm) // @size $344
  published
    BevelLineSetup: TBevel; // @offset $320
    EditLineStep: TEdit; // @offset $324
    LabelLineStep: TLabel; // @offset $328
    SpeedButtonSaveToFile: TSpeedButton; // @offset $32C
    SpeedButtonLoadFromFile: TSpeedButton; // @offset $330
    Bevel1: TBevel; // @offset $334
    OpenDialog: TOpenDialog; // @offset $338
    SaveDialog: TSaveDialog; // @offset $33C
    procedure SpeedButtonSaveToFileClick(Sender: TObject); // @addr $6FAD40
    procedure SpeedButtonLoadFromFileClick(Sender: TObject); // @addr $6FADAC
    procedure EditLineStepChange(Sender: TObject); // @addr $6FAE24
  private
    FBrush: TXSelectionBrush; // @offset $340
  public
    procedure SetBrush(Value: TXSelectionBrush); // @addr $6FACEC
  end;

function SelectionBrushForm: TSelectionBrushForm; // @addr $6FACC8

implementation

uses frmTools;

{$R *.dfm}

var
  vSelectionBrushForm: TSelectionBrushForm; // @addr $A3A0E0

function SelectionBrushForm: TSelectionBrushForm;
begin
  if vSelectionBrushForm = nil then vSelectionBrushForm := TSelectionBrushForm.Create(nil);
  Result := vSelectionBrushForm;
end;

procedure TSelectionBrushForm.SetBrush(Value: TXSelectionBrush);
begin
  FBrush := Value;
  SetLine(FBrush.Outline);
  TXFrmTools.SetValue(EditLineStep, FBrush.LineStep, '%0.4f');
end;

procedure TSelectionBrushForm.SpeedButtonSaveToFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and SaveDialog.Execute then FBrush.SaveToFile(SaveDialog.FileName);
end;

procedure TSelectionBrushForm.SpeedButtonLoadFromFileClick(Sender: TObject);
begin
  if (FBrush <> nil) and OpenDialog.Execute then
  begin
    FBrush.LoadFromFile(OpenDialog.FileName);
    SetBrush(FBrush);
  end;
end;

procedure TSelectionBrushForm.EditLineStepChange(Sender: TObject);
begin
  if FBrush <> nil then FBrush.LineStep := TXFrmTools.GetValue(EditLineStep, 1.0);
end;

end.
