unit Controls;

// Declaration-only Delphi 7 library view. The compiler supplies Controls.dcu.
interface

uses Classes, Types, ImgList;

type
  TControlStyle = set of (csAcceptsControls, csCaptureMouse, csDesignInteractive, csClickEvents,
    csFramed, csSetCaption, csOpaque, csDoubleClicks, csFixedWidth, csFixedHeight,
    csNoDesignVisible, csReplicatable, csNoStdEvents, csDisplayDragImage, csReflector,
    csActionClient, csMenuEvents, csNeedsBorderPaint, csParentBackground); // @size $04
  TAnchorKind = (akLeft, akTop, akRight, akBottom); // @size $01
  TAnchors = set of TAnchorKind; // @size $01
  TBevelCut = (bvNone, bvLowered, bvRaised, bvSpace); // @size $01
  TBevelKind = (bkNone, bkTile, bkSoft, bkFlat); // @size $01
  TModalResult = -2147483648..2147483647; // @size $04
  TCursor = -32768..32767; // @size $02
  TAlign = (alNone, alTop, alBottom, alLeft, alRight, alClient, alCustom); // @size $01
  TMouseButton = (mbLeft, mbRight, mbMiddle); // @size $01
  TMouseEvent = procedure(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer) of object;
  TMouseMoveEvent = procedure(Sender: TObject; Shift: TShiftState; X, Y: Integer) of object;
  TMouseWheelEvent = procedure(Sender: TObject; Shift: TShiftState; WheelDelta: Integer;
    MousePos: TPoint; var Handled: Boolean) of object;
  TMouseWheelUpDownEvent = procedure(Sender: TObject; Shift: TShiftState;
    MousePos: TPoint; var Handled: Boolean) of object;
  TKeyEvent = procedure(Sender: TObject; var Key: Word; Shift: TShiftState) of object;
  TKeyPressEvent = procedure(Sender: TObject; var Key: Char) of object;

  TCreateParams = record // @partial
    Caption: PChar; // @offset $00
    Style: Cardinal; // @offset $04
    ExStyle: Cardinal; // @offset $08
  end;

  TControl = class(TComponent) // @size $15C
  protected
    procedure Loaded; override; // @addr $48DBF8 @slot $0C
  public
    procedure SetCursor(Value: TCursor); // @addr $48BD40
    property Cursor: TCursor write SetCursor;
  end;

  TGraphicControl = class(TControl) // @size $164
  end;

  TWinControl = class(TControl) // @size $204
  private
    FOnKeyDown: TKeyEvent; // @offset $1D8
  protected
    procedure CreateParams(var Params: TCreateParams); virtual; // @addr $48F1B0 @slot $98
    procedure CreateWnd; virtual; // @addr $48F2DC @slot $A0
    procedure DestroyWnd; virtual; // @addr $48F6C0 @slot $B0
  public
    procedure SetFocus; virtual; // @addr $4922A4 @slot $C4
  end;

  TCustomControl = class(TWinControl) // @size $20C
  protected
    procedure Paint; virtual; // @addr $494144 @slot $C8
  end;

  TCustomListControl = class(TWinControl) // @size $208
  end;

  TCustomMultiSelectListControl = class(TCustomListControl) // @size $20C
  end;

  TDragImageList = class(TCustomImageList) // @size $7C
  end;

  TImageList = class(TDragImageList) // @size $80
  end;

  TMouse = class(TObject) // @size $28
  public
    function GetCursorPos: TPoint; // @addr $496C34
    property CursorPos: TPoint read GetCursorPos;
  end;

var
  Mouse: TMouse; // @addr $900070 @indirect $8FCC3C

implementation
end.
