unit SynEditTextBuffer;

interface

uses Classes;

type
  TSynEditUndoList = class(TPersistent) // @size $30
  private
    procedure SetMaxUndoActions(Value: Integer); // @addr $8A6C78
  public
    property MaxUndoActions: Integer write SetMaxUndoActions;
  end;

implementation
end.
