unit ExtCtrls;

// Declaration-only Delphi 7 library view. The compiler supplies ExtCtrls.dcu.
interface

uses Classes, Controls;

type
  TBevelShape = (bsBox, bsFrame, bsTopLine, bsBottomLine, bsLeftLine, bsRightLine, bsSpacer); // @size $01
  TTimer = class(TComponent) // @size $44
  end;

  TImage = class(TGraphicControl) // @size $180
  end;

  TCustomPanel = class(TCustomControl) // @size $224
  end;

  TPanel = class(TCustomPanel) // @size $228
  end;

  TBevel = class(TGraphicControl) // @size $16C
  end;

  TSplitter = class(TGraphicControl) // @size $1C8
  end;

implementation
end.
