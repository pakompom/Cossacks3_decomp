unit StdCtrls;

// Declaration-only Delphi 7 library view. The compiler supplies StdCtrls.dcu.
interface

uses Controls;

type
  TComboBoxStyle = (csDropDown, csSimple, csDropDownList, csOwnerDrawFixed, csOwnerDrawVariable); // @size $01
  TButtonControl = class(TWinControl) // @size $20C
  end;

  TButton = class(TButtonControl) // @size $218
  end;

  TCustomGroupBox = class(TCustomControl) // @size $210
  end;

  TGroupBox = class(TCustomGroupBox) // @size $210
  end;

  TCustomLabel = class(TGraphicControl) // @size $18C
  end;

  TCustomEdit = class(TWinControl) // @size $220
  end;

  TCustomListBox = class(TCustomMultiSelectListControl) // @size $27C
  end;

  TCustomCombo = class(TCustomListControl) // @size $264
  end;

  TCustomComboBox = class(TCustomCombo) // @size $294
  end;

  TCustomMemo = class(TCustomEdit) // @size $22C
  end;

  TMemo = class(TCustomMemo) // @size $230
  end;

  TListBox = class(TCustomListBox) // @size $280
  end;

  TCustomStaticText = class(TWinControl) // @size $214
  end;

  TStaticText = class(TCustomStaticText) // @size $218
  end;

  TCustomCheckBox = class(TButtonControl) // @size $214
  end;

  TCheckBox = class(TCustomCheckBox) // @size $218
  end;

  TLabel = class(TCustomLabel) // @size $190
  end;

  TEdit = class(TCustomEdit) // @size $220
  end;

implementation
end.
