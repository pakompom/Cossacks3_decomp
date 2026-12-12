unit frmStars;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XStars;

type
  TStarsForm = class(TForm) // @size $34C
  published
    CheckBoxVisible: TCheckBox; // @offset $2F8
    CheckBoxActive: TCheckBox; // @offset $2FC
    ButtonOpen: TButton; // @offset $300
    ButtonSave: TButton; // @offset $304
    ButtonSaveAs: TButton; // @offset $308
    OpenDialog1: TOpenDialog; // @offset $30C
    SaveDialog1: TSaveDialog; // @offset $310
    CheckBoxTwinkle: TCheckBox; // @offset $314
    EditRadius: TEdit; // @offset $318
    LabelRadius: TLabel; // @offset $31C
    UpDownRadius: TUpDown; // @offset $320
    EditMaxStarsCount: TEdit; // @offset $324
    LabelMaxStars: TLabel; // @offset $328
    UpDownMaxStarsCount: TUpDown; // @offset $32C
    EditStartHour: TEdit; // @offset $330
    LabelStartHour: TLabel; // @offset $334
    UpDownStartHour: TUpDown; // @offset $338
    EditEndHour: TEdit; // @offset $33C
    LabelEndHour: TLabel; // @offset $340
    UpDownEndHour: TUpDown; // @offset $344
    procedure ButtonOpenClick(Sender: TObject); // @addr $6E2444
    procedure ButtonSaveClick(Sender: TObject); // @addr $6E24B8
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6E24D0
    procedure CheckBoxVisibleClick(Sender: TObject); // @addr $6E253C
    procedure CheckBoxActiveClick(Sender: TObject); // @addr $6E2564
    procedure CheckBoxTwinkleClick(Sender: TObject); // @addr $6E258C
    procedure EditRadiusChange(Sender: TObject); // @addr $6E25B4
    procedure EditMaxStarsCountChange(Sender: TObject); // @addr $6E25E8
    procedure EditStartHourChange(Sender: TObject); // @addr $6E2610
    procedure EditEndHourChange(Sender: TObject); // @addr $6E2638
  private
    FStars: TXStars; // @offset $348
    procedure SetStars(Value: TXStars); // @addr $6E238C
    procedure UpdateData; // @addr $6E2398
  public
    property Stars: TXStars read FStars write SetStars;
  end;

function StarsForm: TStarsForm; // @addr $6E2368
procedure ReleaseStarsForm; // @addr $6E234C

var
  VStarsForm: TStarsForm; // @addr $A3A050

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseStarsForm;
begin
  if VStarsForm <> nil then
  begin
    VStarsForm.Free;
    VStarsForm := nil;
  end;
end;

function StarsForm: TStarsForm;
begin
  if VStarsForm = nil then VStarsForm := TStarsForm.Create(nil);
  Result := VStarsForm;
end;

procedure TStarsForm.SetStars(Value: TXStars);
begin
  FStars := Value;
  UpdateData;
end;

procedure TStarsForm.UpdateData;
begin
  if Assigned(Stars) then
  begin
    CheckBoxVisible.Checked := Stars.Visible;
    CheckBoxActive.Checked := Stars.Active;
    CheckBoxTwinkle.Checked := Stars.Twinkle;
    UpDownRadius.Position := Round(Stars.Radius);
    UpDownMaxStarsCount.Position := Stars.MaxStarsCount;
    UpDownStartHour.Position := Stars.StartHour;
    UpDownEndHour.Position := Stars.EndHour;
  end;
end;

procedure TStarsForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(Stars) and OpenDialog1.Execute then
  begin
    Stars.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TStarsForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(Stars) then Stars.SaveToFile(Stars.FileName);
end;

procedure TStarsForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(Stars) and SaveDialog1.Execute then Stars.SaveToFile(SaveDialog1.FileName);
end;

procedure TStarsForm.CheckBoxVisibleClick(Sender: TObject);
begin
  if Assigned(Stars) then Stars.Visible := CheckBoxVisible.Checked;
end;

procedure TStarsForm.CheckBoxActiveClick(Sender: TObject);
begin
  if Assigned(Stars) then Stars.Active := CheckBoxActive.Checked;
end;

procedure TStarsForm.CheckBoxTwinkleClick(Sender: TObject);
begin
  if Assigned(Stars) then Stars.Twinkle := CheckBoxTwinkle.Checked;
end;

procedure TStarsForm.EditRadiusChange(Sender: TObject);
begin
  if Assigned(Stars) then Stars.Radius := UpDownRadius.Position;
end;

procedure TStarsForm.EditMaxStarsCountChange(Sender: TObject);
begin
  if Assigned(Stars) then Stars.MaxStarsCount := UpDownMaxStarsCount.Position;
end;

procedure TStarsForm.EditStartHourChange(Sender: TObject);
begin
  if Assigned(Stars) then Stars.StartHour := UpDownStartHour.Position;
end;

procedure TStarsForm.EditEndHourChange(Sender: TObject);
begin
  if Assigned(Stars) then Stars.EndHour := UpDownEndHour.Position;
end;

initialization
finalization
  ReleaseStarsForm;

end.
