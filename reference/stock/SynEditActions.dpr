program SynEditActions;

{$APPTYPE CONSOLE}
{$ASSERTIONS OFF}

uses Classes, SynEdit, SynEditTextBuffer, SynHighlighterPas;

var
  Editor: TCustomSynEdit;
  Lines: TSynEditStringList;

begin
  if ParamCount < 0 then
  begin
    Editor := TCustomSynEdit.Create(nil);
    Lines := TSynEditStringList.Create;
    Lines.LoadFromFile('');
    Lines.SaveToFile('');
    Lines.Free;
    Editor.Free;
  end;
end.
