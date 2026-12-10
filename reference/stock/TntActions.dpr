program TntActions;

{$APPTYPE CONSOLE}
{$ASSERTIONS OFF}

uses Buttons, ComCtrls, StdCtrls, Controls, TntStdActns, TntForms, TntActnList, TntSysUtils, TntControls;

const
  ControlClasses: array[0..4] of TClass = (TCustomListView, TSpeedButton,
    TToolButton, TButtonControl, TWinControl);

function ControlClass(Index: Integer): TClass;
begin
  Result := ControlClasses[Index];
end;

function AssignActionAddress: Pointer;
begin
  Result := @TntStdActn_AfterInherited_Assign;
end;

function ActionLinkAddress: Pointer;
begin
  Result := @TntControl_GetActionLinkClass;
end;

function ErrorMessageAddress: Pointer;
begin
  Result := @WideLibraryErrorMessage;
end;

function HintWindowClass: TClass;
begin
  Result := TTntCustomHintWindow;
end;

function ExceptionAddress: Pointer;
begin
  Result := @WideException.CreateFmt;
end;

exports ControlClass, AssignActionAddress, ActionLinkAddress, ErrorMessageAddress, ExceptionAddress, HintWindowClass;

begin
end.
