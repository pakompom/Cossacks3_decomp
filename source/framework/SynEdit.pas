unit SynEdit;

interface

uses Classes, Controls, Graphics, Types, SynEditHighlighter, SynEditMiscClasses, SynEditTextBuffer, SynEditTypes;

type
  TSynEditorOption = (eoAltSetsColumnMode, eoAutoIndent, eoAutoSizeMaxScrollWidth,
    eoDisableScrollArrows, eoDragDropEditing, eoDropFiles, eoEnhanceHomeKey,
    eoEnhanceEndKey, eoGroupUndo, eoHalfPageScroll, eoHideShowScrollbars,
    eoKeepCaretX, eoNoCaret, eoNoSelection, eoRightMouseMovesCursor,
    eoScrollByOneLess, eoScrollHintFollows, eoScrollPastEof, eoScrollPastEol,
    eoShowScrollHint, eoShowSpecialChars, eoSmartTabDelete, eoSmartTabs,
    eoSpecialLineDefaultFg, eoTabIndent, eoTabsToSpaces, eoTrimTrailingSpaces); // @size $01
  TSynEditorOptions = set of TSynEditorOption; // @size $04
  TSynStatusChange = (scAll, scCaretX, scCaretY, scLeftChar, scTopLine,
    scInsertMode, scModified, scSelection, scReadOnly); // @size $01
  TSynStatusChanges = set of TSynStatusChange; // @size $02
  TStatusChangeEvent = procedure(Sender: TObject; Changes: TSynStatusChanges) of object;
  TSynEditMark = class(TObject) // @size $1C
  end;
  TGutterClickEvent = procedure(Sender: TObject; Button: TMouseButton;
    X, Y, Line: Integer; Mark: TSynEditMark) of object;
  TSpecialLineColorsEvent = procedure(Sender: TObject; Line: Integer;
    var Special: Boolean; var Foreground, Background: TColor) of object;

  TSynReplaceAction = (raCancel, raSkip, raReplace, raReplaceAll); // @size $01
  TReplaceTextEvent = procedure(Sender: TObject; const Search, Replacement: AnsiString;
    Line, Column: Integer; var Action: TSynReplaceAction) of object;

  TCustomSynEdit = class(TCustomControl) // @size $438
  public
    FAlwaysShowCaret: Boolean; // @offset $210
    FBlockBegin: TBufferCoord; // @offset $214
    FBlockEnd: TBufferCoord; // @offset $21C
    FCaretX: Integer; // @offset $224
    FLastCaretX: Integer; // @offset $228
    FCaretY: Integer; // @offset $22C
    FCharsInWindow: Integer; // @offset $230
    FCharWidth: Integer; // @offset $234
    FFontDummy: TFont; // @offset $238
    FImeCount: Integer; // @offset $23C
    FMBCSStepAside: Boolean; // @offset $240
    FInserting: Boolean; // @offset $241
    FLines: TStrings; // @offset $244
    FOrigLines: TStrings; // @offset $248
    FLinesInWindow: Integer; // @offset $254
    FLeftChar: Integer; // @offset $258
    FTextHeight: Integer; // @offset $278
    FTopLine: Integer; // @offset $280
    FUndoList: TSynEditUndoList; // @offset $290
    Gutter: TSynGutter; // @offset $300
    OnChange: TNotifyEvent; // @offset $348
    OnGutterClick: TGutterClickEvent; // @offset $368
    OnReplaceText: TReplaceTextEvent; // @offset $398
    OnSpecialLineColors: TSpecialLineColorsEvent; // @offset $3A0
    OnStatusChange: TStatusChangeEvent; // @offset $3D0
    constructor Create(AOwner: TComponent); override; // @addr $8ABA04 @slot $2C
    procedure SetHighlighter(Value: TSynCustomHighlighter); // @addr $8B531C
    procedure SetWantTabs(Value: Boolean); // @addr $8BCF20
    procedure SetWantReturns(Value: Boolean); // @addr $8BCF18
    function GetFont: TFont; // @addr $8AC1C8
    function GetOptions: TSynEditorOptions; // @addr $8B9210
    procedure SetOptions(Value: TSynEditorOptions); // @addr $8B921C
    procedure SetTabWidth(Value: Integer); // @addr $8B8984
    property Highlighter: TSynCustomHighlighter write SetHighlighter;
    property WantTabs: Boolean write SetWantTabs;
    property WantReturns: Boolean write SetWantReturns;
    property Font: TFont read GetFont;
    property Options: TSynEditorOptions read GetOptions write SetOptions;
    property TabWidth: Integer write SetTabWidth;
    procedure SetSearchEngine(Value: TSynEditSearchCustom); // @addr $8BC450
    procedure SetLines(Value: TStrings); // @addr $8B0E00
    property UndoList: TSynEditUndoList read FUndoList;
    property LineHeight: Integer read FTextHeight;
    property LinesInWindow: Integer read FLinesInWindow;
    function GetDisplayXY: TDisplayCoord; // @addr $8B072C
    function RowColumnToPixels(const Position: TDisplayCoord): TPoint; // @addr $8AB54C
    procedure InvalidateLine(Line: Integer); // @addr $8BB6F4
    property DisplayXY: TDisplayCoord read GetDisplayXY;
    procedure SetCaretX(Value: Integer); // @addr $8B0654
    procedure SetCaretY(Value: Integer); // @addr $8B0674
    property CaretX: Integer read FCaretX write SetCaretX;
    property CaretY: Integer read FCaretY write SetCaretY;
    function SearchReplace(const Search, Replacement: AnsiString;
      Options: TSynSearchOptions): Integer; // @addr $8B8A6C
    function GetCaretXY: TBufferCoord; // @addr $8B06D4
    procedure SetCaretXY(const Value: TBufferCoord); virtual; // @addr $8B0784 @slot $EC
    property CaretXY: TBufferCoord read GetCaretXY write SetCaretXY;
    procedure SetLeftChar(Value: Integer); // @addr $8B0CA0
    procedure SetTopLine(Value: Integer); // @addr $8B1E1C
    property LeftChar: Integer read FLeftChar write SetLeftChar;
    property TopLine: Integer read FTopLine write SetTopLine;
    function GetPositionOfMouse(out Position: TBufferCoord): Boolean; // @addr $8BC510
    function SynGetText: AnsiString; // @addr $8AC898
    function GetSelStart: Integer; // @addr $8B8460
    procedure SetSelStart(Value: Integer); // @addr $8B85B8
    procedure SetSelLength(Value: Integer); // @addr $8BC6E4
    procedure SetSelTextExternal(const Value: AnsiString); // @addr $8B8640
    property Text: AnsiString read SynGetText;
    property SelStart: Integer read GetSelStart write SetSelStart;
    property SelLength: Integer write SetSelLength;
    property SelText: AnsiString write SetSelTextExternal;
    property Lines: TStrings read FLines write SetLines;
    property SearchEngine: TSynEditSearchCustom write SetSearchEngine;
    procedure Undo; // @addr $8B4058
    procedure Redo; // @addr $8B37D0
    procedure CutToClipboard; // @addr $8AB958
    procedure CopyToClipboard; // @addr $8AB888
    procedure PasteFromClipboard; // @addr $8AFBF0
    procedure ClearSelection; // @addr $8B7F58
    procedure SelectAll; // @addr $8B0158
    function GetCanUndo: Boolean; // @addr $8B3650
    function GetCanRedo: Boolean; // @addr $8B3678
    function GetCanPaste: Boolean; // @addr $8B36A0
    property CanUndo: Boolean read GetCanUndo;
    property CanRedo: Boolean read GetCanRedo;
    property CanPaste: Boolean read GetCanPaste;
    function GetSelAvail: Boolean; // @addr $8AC210
    property SelAvail: Boolean read GetSelAvail;
  end;
  TSynEdit = class(TCustomSynEdit) // @size $438
  end;

implementation
end.
