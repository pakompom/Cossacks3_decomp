unit ComCtrls;

// Declaration-only Delphi 7 library view. The compiler supplies ComCtrls.dcu.
interface

uses Controls, ToolWin;

type
  TTabSheet = class;
  TCustomTabControl = class(TWinControl) // @size $268
  end;

  TPageControl = class(TCustomTabControl) // @size $27C
  private
    function GetPage(Index: Integer): TTabSheet; // @addr $452C4C
    function GetPageCount: Integer; // @addr $452C64
  public
    property Pages[Index: Integer]: TTabSheet read GetPage;
    property PageCount: Integer read GetPageCount;
  end;

  TTabSheet = class(TWinControl) // @size $228
  end;

  TProgressBar = class(TWinControl) // @size $220
  end;

  TTrackBar = class(TWinControl) // @size $240
  end;

  TToolBar = class(TToolWindow) // @size $2F4
  end;

  TToolButton = class(TGraphicControl) // @size $188
  end;

implementation
end.
