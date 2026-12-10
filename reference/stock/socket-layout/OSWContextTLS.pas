unit OSWContextTLS;

interface

implementation

// OSWContext.CurrentRenderingContext at TLS +$10 precedes
// ScktComp's thread variable at +$14 in cossacks.exe.
threadvar
  CurrentRenderingContext: Pointer;

initialization
  CurrentRenderingContext := nil;
end.
