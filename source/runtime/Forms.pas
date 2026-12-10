unit Forms;

// Declaration-only Delphi 7 library view. The compiler supplies Forms.dcu.
interface

uses Classes, Controls;

type
  TFormBorderStyle = (bsNone, bsSingle, bsSizeable, bsDialog, bsToolWindow, bsSizeToolWin); // @size $01
  TFormStyle = (fsNormal, fsMDIChild, fsMDIForm, fsStayOnTop); // @size $01
  TFormState = set of (fsCreating, fsVisible, fsShowing, fsModal, fsCreatedMDIChild, fsActivated); // @size $01
  TPosition = (poDesigned, poDefault, poDefaultPosOnly, poDefaultSizeOnly, poScreenCenter,
    poDesktopCenter, poMainFormCenter, poOwnerFormCenter); // @size $01
  TWindowState = (wsNormal, wsMinimized, wsMaximized); // @size $01
  TBorderIcon = (biSystemMenu, biMinimize, biMaximize, biHelp); // @size $01
  TBorderIcons = set of TBorderIcon; // @size $01
  TCloseAction = (caNone, caHide, caFree, caMinimize); // @size $01
  TCloseEvent = procedure(Sender: TObject; var Action: TCloseAction) of object;
  TCloseQueryEvent = procedure(Sender: TObject; var CanClose: Boolean) of object;

  TScrollingWinControl = class(TWinControl) // @size $21C
  end;

  TCustomForm = class(TScrollingWinControl) // @size $2F8
  public
    constructor Create(AOwner: TComponent); override; // @addr $474E04 @slot $2C
    destructor Destroy; override; // @addr $4751AC
    FModalResult: TModalResult; // @offset $24C
    property ModalResult: TModalResult read FModalResult write FModalResult;
  end;

  TForm = class(TCustomForm) // @size $2F8
  end;

type
  TScreen = class(TComponent) // @size $A0
  end;

  TApplication = class(TComponent) // @size $140
  public
    FMainForm: TForm; // @offset $44
    property MainForm: TForm read FMainForm;
  end;

var
  Screen: TScreen; // @addr $900038 @indirect $8FCD5C
  Application: TApplication; // @addr $900034 @indirect $8FC6AC

implementation
end.
