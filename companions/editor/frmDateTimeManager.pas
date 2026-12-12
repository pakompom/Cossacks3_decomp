unit frmDateTimeManager;

interface

uses Classes, ComCtrls, Controls, Dialogs, ExtCtrls, Forms, StdCtrls, XDateTimeManager;

type
  TDateTimeManagerForm = class(TForm) // @size $378
  published
    TimerDateTimeManagerForm: TTimer; // @offset $2F8
    LabelYear: TLabel; // @offset $2FC
    LabelMonth: TLabel; // @offset $300
    LabelDay: TLabel; // @offset $304
    Hour: TLabel; // @offset $308
    Minute: TLabel; // @offset $30C
    Second: TLabel; // @offset $310
    LabelSpeedFactor: TLabel; // @offset $314
    LabelNormalSpeedFactor: TLabel; // @offset $318
    EditYear: TEdit; // @offset $31C
    EditMonth: TEdit; // @offset $320
    EditDay: TEdit; // @offset $324
    UpDownYear: TUpDown; // @offset $328
    UpDownMonth: TUpDown; // @offset $32C
    UpDownDay: TUpDown; // @offset $330
    EditHour: TEdit; // @offset $334
    EditMinute: TEdit; // @offset $338
    EditSecond: TEdit; // @offset $33C
    UpDownHour: TUpDown; // @offset $340
    UpDownMinute: TUpDown; // @offset $344
    UpDownSecond: TUpDown; // @offset $348
    EditSpeedFactor: TEdit; // @offset $34C
    UpDownSpeedFactor: TUpDown; // @offset $350
    EditNormalSpeedFactor: TEdit; // @offset $354
    UpDownNormalSpeedFactor: TUpDown; // @offset $358
    CheckBoxEnable: TCheckBox; // @offset $35C
    ButtonOpen: TButton; // @offset $360
    ButtonSave: TButton; // @offset $364
    ButtonSaveAs: TButton; // @offset $368
    OpenDialog1: TOpenDialog; // @offset $36C
    SaveDialog1: TSaveDialog; // @offset $370
    procedure TimerDateTimeManagerFormTimer(Sender: TObject); // @addr $6E50D4
    procedure UpDownYearClick(Sender: TObject; Button: TUDBtnType); // @addr $6E50DC
    procedure UpDownMonthClick(Sender: TObject; Button: TUDBtnType); // @addr $6E5104
    procedure UpDownDayClick(Sender: TObject; Button: TUDBtnType); // @addr $6E512C
    procedure UpDownHourClick(Sender: TObject; Button: TUDBtnType); // @addr $6E5154
    procedure UpDownMinuteClick(Sender: TObject; Button: TUDBtnType); // @addr $6E517C
    procedure UpDownSecondClick(Sender: TObject; Button: TUDBtnType); // @addr $6E51A4
    procedure UpDownSpeedFactorClick(Sender: TObject; Button: TUDBtnType); // @addr $6E51CC
    procedure UpDownNormalSpeedFactorClick(Sender: TObject; Button: TUDBtnType); // @addr $6E5200
    procedure CheckBoxEnableClick(Sender: TObject); // @addr $6E5234
    procedure EditYearChange(Sender: TObject); // @addr $6E525C
    procedure EditMonthChange(Sender: TObject); // @addr $6E5264
    procedure EditDayChange(Sender: TObject); // @addr $6E526C
    procedure EditHourChange(Sender: TObject); // @addr $6E5274
    procedure EditMinuteChange(Sender: TObject); // @addr $6E527C
    procedure EditSecondChange(Sender: TObject); // @addr $6E5284
    procedure EditSpeedFactorChange(Sender: TObject); // @addr $6E528C
    procedure EditNormalSpeedFactorChange(Sender: TObject); // @addr $6E5294
    procedure ButtonOpenClick(Sender: TObject); // @addr $6E529C
    procedure ButtonSaveClick(Sender: TObject); // @addr $6E5310
    procedure ButtonSaveAsClick(Sender: TObject); // @addr $6E5328
  private
    FDateTimeManager: TXDateTimeManager; // @offset $374
    procedure SetDateTimeManager(Value: TXDateTimeManager); // @addr $6E4FD4
    procedure UpdateData; // @addr $6E4FE0
  public
    property DateTimeManager: TXDateTimeManager read FDateTimeManager write SetDateTimeManager;
  end;

function DateTimeManagerForm: TDateTimeManagerForm; // @addr $6E4FB0
procedure ReleaseDateTimeManagerForm; // @addr $6E4F94

var
  VDateTimeManagerForm: TDateTimeManagerForm; // @addr $A3A068

implementation

uses SysUtils;

{$R *.dfm}

procedure ReleaseDateTimeManagerForm;
begin
  if VDateTimeManagerForm <> nil then
  begin
    VDateTimeManagerForm.Free;
    VDateTimeManagerForm := nil;
  end;
end;

function DateTimeManagerForm: TDateTimeManagerForm;
begin
  if VDateTimeManagerForm = nil then VDateTimeManagerForm := TDateTimeManagerForm.Create(nil);
  Result := VDateTimeManagerForm;
end;

procedure TDateTimeManagerForm.SetDateTimeManager(Value: TXDateTimeManager);
begin
  FDateTimeManager := Value;
  UpdateData;
end;

procedure TDateTimeManagerForm.UpdateData;
begin
  if Assigned(DateTimeManager) then
  begin
    UpDownYear.Position := DateTimeManager.Year;
    UpDownMonth.Position := DateTimeManager.Month;
    UpDownDay.Position := DateTimeManager.Day;
    UpDownHour.Position := DateTimeManager.Hour;
    UpDownMinute.Position := DateTimeManager.Minute;
    UpDownSecond.Position := DateTimeManager.Second;
    UpDownSpeedFactor.Position := Round(DateTimeManager.SpeedFactor);
    UpDownNormalSpeedFactor.Position := Round(DateTimeManager.NormalSpeedFactor);
    CheckBoxEnable.Checked := DateTimeManager.Enabled;
  end;
end;

procedure TDateTimeManagerForm.TimerDateTimeManagerFormTimer(Sender: TObject);
begin
  UpdateData;
end;

procedure TDateTimeManagerForm.UpDownYearClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Year := UpDownYear.Position;
end;

procedure TDateTimeManagerForm.UpDownMonthClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Month := UpDownMonth.Position;
end;

procedure TDateTimeManagerForm.UpDownDayClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Day := UpDownDay.Position;
end;

procedure TDateTimeManagerForm.UpDownHourClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Hour := UpDownHour.Position;
end;

procedure TDateTimeManagerForm.UpDownMinuteClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Minute := UpDownMinute.Position;
end;

procedure TDateTimeManagerForm.UpDownSecondClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Second := UpDownSecond.Position;
end;

procedure TDateTimeManagerForm.UpDownSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.SpeedFactor := UpDownSpeedFactor.Position;
end;

procedure TDateTimeManagerForm.UpDownNormalSpeedFactorClick(Sender: TObject; Button: TUDBtnType);
begin
  if Assigned(DateTimeManager) then DateTimeManager.NormalSpeedFactor := UpDownNormalSpeedFactor.Position;
end;

procedure TDateTimeManagerForm.CheckBoxEnableClick(Sender: TObject);
begin
  if Assigned(DateTimeManager) then DateTimeManager.Enabled := CheckBoxEnable.Checked;
end;

procedure TDateTimeManagerForm.EditYearChange(Sender: TObject);
begin
  UpDownYearClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditMonthChange(Sender: TObject);
begin
  UpDownMonthClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditDayChange(Sender: TObject);
begin
  UpDownDayClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditHourChange(Sender: TObject);
begin
  UpDownHourClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditMinuteChange(Sender: TObject);
begin
  UpDownMinuteClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditSecondChange(Sender: TObject);
begin
  UpDownSecondClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditSpeedFactorChange(Sender: TObject);
begin
  UpDownSpeedFactorClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.EditNormalSpeedFactorChange(Sender: TObject);
begin
  UpDownNormalSpeedFactorClick(Sender, TUDBtnType(0));
end;

procedure TDateTimeManagerForm.ButtonOpenClick(Sender: TObject);
begin
  if Assigned(DateTimeManager) and OpenDialog1.Execute then
  begin
    DateTimeManager.LoadFromFile(OpenDialog1.FileName);
    UpdateData;
  end;
end;

procedure TDateTimeManagerForm.ButtonSaveClick(Sender: TObject);
begin
  if Assigned(DateTimeManager) then DateTimeManager.SaveToFile(DateTimeManager.FileName);
end;

procedure TDateTimeManagerForm.ButtonSaveAsClick(Sender: TObject);
begin
  if Assigned(DateTimeManager) and SaveDialog1.Execute then DateTimeManager.SaveToFile(SaveDialog1.FileName);
end;

initialization
finalization
  ReleaseDateTimeManagerForm;

end.
