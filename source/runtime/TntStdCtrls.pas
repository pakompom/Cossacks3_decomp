unit TntStdCtrls;

// Declaration-only view. The compiler uses the TntUnicode source.
interface

uses StdCtrls;

type
  TTntButton = class(TButton) // @size $218
  end;

  TTntCustomLabel = class(TCustomLabel) // @size $190
  end;

  TTntLabel = class(TTntCustomLabel) // @size $190
  end;

  TTntCustomEdit = class(TCustomEdit) // @size $224
  private
    FPasswordChar: WideChar; // @offset $220
  public
    function GetText: WideString; // @addr $8DCEE8
    procedure SetText(const Value: WideString); // @addr $8DCEFC
    property Text: WideString read GetText write SetText;
  end;

  TTntEdit = class(TTntCustomEdit) // @size $228
  end;

  TTntCustomListBox = class(TCustomListBox) // @size $29C
  end;

  TTntListBox = class(TTntCustomListBox) // @size $2A0
  end;

  TTntCustomComboBox = class(TCustomComboBox) // @size $2B0
  end;

  TTntComboBox = class(TTntCustomComboBox) // @size $2B0
  end;

implementation
end.
