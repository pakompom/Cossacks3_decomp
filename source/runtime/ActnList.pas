unit ActnList;

// Declaration-only Delphi 7 library view. The compiler supplies ActnList.dcu.
interface

uses Classes;

type
  TCustomActionList = class(TComponent) // @size $68
  end;

  TActionList = class(TCustomActionList) // @size $68
  end;

  TContainedAction = class(TBasicAction) // @size $60
  end;

  TCustomAction = class(TContainedAction) // @size $A0
  end;

  TAction = class(TCustomAction) // @size $A0
  end;

implementation
end.
