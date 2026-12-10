unit TntThreadStorage;

// The TntSystem and TntSysUtils finalizers release these five native TLS slots.
interface
implementation
threadvar
  LastResStringValue: AnsiString;
  LastWideResString: WideString;
  Currency_DecimalSep: WideString;
  Currency_ThousandSep: WideString;
  Currency_CurrencySymbol: WideString;
initialization
  LastResStringValue := '';
  LastWideResString := '';
  Currency_DecimalSep := '';
  Currency_ThousandSep := '';
  Currency_CurrencySymbol := '';
end.
