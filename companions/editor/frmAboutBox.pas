unit frmAboutBox;

interface

uses Classes, Controls, ExtCtrls, Forms, StdCtrls, XProject;

type
  TAboutBox = class(TForm) // @size $310
  published
    ProgramIcon: TImage; // @offset $2F8
    Build: TLabel; // @offset $2FC
    Version: TLabel; // @offset $300
    ProductName: TLabel; // @offset $304
    MemoryUsed: TLabel; // @offset $308
    ProcessMemory: TLabel; // @offset $30C
    procedure ProductNameClick(Sender: TObject); // @addr $6FE388
    procedure FormClick(Sender: TObject); // @addr $6FE3CC
    procedure ProductNameMouseEnter(Sender: TObject); // @addr $6FE3D4
    procedure ProductNameMouseLeave(Sender: TObject); // @addr $6FE3E8
    procedure FormCreate(Sender: TObject); // @addr $6FE3FC
  end;

function AboutBox(Project: TXProject): TAboutBox; // @addr $6FE200
procedure ReleaseAboutBox; // @addr $6FE36C

var
  VAboutBox: TAboutBox; // @addr $A3A0EC

implementation

uses Windows, Graphics, ShellAPI, OSWApplicationFileIO, OSWGraphicsFormats,
  OSWCrossPlatform;

{$R *.dfm}

{ @routine $6FE200 AboutBox }
function AboutBox(Project: TXProject): TAboutBox;
begin
  if VAboutBox = nil then VAboutBox := TAboutBox.Create(nil);
  if Project <> nil then
  begin
    VAboutBox.Version.Caption := 'Map Version : ' + Project.FileGameMapVersion;
    VAboutBox.Build.Caption := 'Build Version : ' + cBuildVersion;
    VAboutBox.MemoryUsed.Caption := 'Memory used : ';
    VAboutBox.ProcessMemory.Caption := 'Process memory : ' +
      Int64ToKStringFormatted(Integer(OSWCrossPlatform.MemoryUsed));
  end;
  Result := VAboutBox;
end;
{ @end $6FE200 }

{ @routine $6FE36C ReleaseAboutBox }
procedure ReleaseAboutBox;
begin
  if VAboutBox <> nil then
  begin
    VAboutBox.Free;
    VAboutBox := nil;
  end;
end;
{ @end $6FE36C }

{ @routine $6FE388 TAboutBox_ProductNameClick }
procedure TAboutBox.ProductNameClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'http://cossacks3.com/', nil, nil, SW_SHOWNORMAL);
end;
{ @end $6FE388 }

{ @routine $6FE3CC TAboutBox_FormClick }
procedure TAboutBox.FormClick(Sender: TObject);
begin
  Close;
end;
{ @end $6FE3CC }

{ @routine $6FE3D4 TAboutBox_ProductNameMouseEnter }
procedure TAboutBox.ProductNameMouseEnter(Sender: TObject);
begin
  ProductName.Font.Color := clBlue;
end;
{ @end $6FE3D4 }

{ @routine $6FE3E8 TAboutBox_ProductNameMouseLeave }
procedure TAboutBox.ProductNameMouseLeave(Sender: TObject);
begin
  ProductName.Font.Color := clBlack;
end;
{ @end $6FE3E8 }

{ @routine $6FE3FC TAboutBox_FormCreate }
procedure TAboutBox.FormCreate(Sender: TObject);
const
  LogoFile = '.\data\images\logo.bmp';
begin
  try
    if FileStreamExists(LogoFile) then
      TOSWGraphicFormats.LoadPictureFromFileStream(LogoFile, ProgramIcon.Picture, nil);
  finally
  end;
end;
{ @end $6FE3FC }

initialization
finalization
  ReleaseAboutBox;

end.
