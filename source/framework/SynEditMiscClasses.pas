unit SynEditMiscClasses;

interface

uses Classes;

type
  TSynGutter = class(TPersistent) // @size $54
  public
    procedure SetShowLineNumbers(Value: Boolean); // @addr $8A4570
    procedure SetLineNumberStart(const Value: Integer); // @addr $8A4620
    procedure SetWidth(Value: Integer); // @addr $8A45C4
    property LineNumberStart: Integer write SetLineNumberStart;
    property ShowLineNumbers: Boolean write SetShowLineNumbers;
    property Width: Integer write SetWidth;
  end;

  TSynEditSearchCustom = class(TComponent) // @size $30
  end;

implementation
end.
