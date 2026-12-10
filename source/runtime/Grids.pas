unit Grids;

// Declaration-only Delphi 7 library view. The compiler supplies Grids.dcu.
interface

uses Controls;

type
  TGridOption = (goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect,
    goDrawFocusSelected, goRowSizing, goColSizing, goRowMoving, goColMoving, goEditing, goTabs,
    goRowSelect, goAlwaysShowEditor, goThumbTracking); // @size $01
  TGridOptions = set of TGridOption; // @size $02
  TCustomGrid = class(TCustomControl) // @size $294
  end;

  TCustomDrawGrid = class(TCustomGrid) // @size $2D8
  end;

  TDrawGrid = class(TCustomDrawGrid) // @size $2D8
  end;

  TStringGrid = class(TDrawGrid) // @size $2EC
  end;

implementation
end.
