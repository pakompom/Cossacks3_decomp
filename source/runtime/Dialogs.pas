unit Dialogs;

interface

uses Classes;

type
  TOpenOption = (ofReadOnly, ofOverwritePrompt, ofHideReadOnly, ofNoChangeDir, ofShowHelp,
    ofNoValidate, ofAllowMultiSelect, ofExtensionDifferent, ofPathMustExist, ofFileMustExist,
    ofCreatePrompt, ofShareAware, ofNoReadOnlyReturn, ofNoTestFileCreate, ofNoNetworkButton,
    ofNoLongNames, ofOldStyleDialog, ofNoDereferenceLinks, ofEnableIncludeNotify, ofEnableSizing,
    ofDontAddToRecent, ofForceShowHidden); // @size $01
  TOpenOptions = set of TOpenOption; // @size $04
  TFindOption = (frDown, frFindNext, frHideMatchCase, frHideWholeWord, frHideUpDown, frMatchCase,
    frDisableMatchCase, frDisableUpDown, frDisableWholeWord, frReplace, frReplaceAll, frWholeWord,
    frShowHelp); // @size $01
  TFindOptions = set of TFindOption; // @size $02
  TMsgDlgType = (mtWarning, mtError, mtInformation, mtConfirmation, mtCustom); // @size $01
  TMsgDlgBtn = (mbYes, mbNo, mbOK, mbCancel, mbAbort, mbRetry, mbIgnore,
    mbAll, mbNoToAll, mbYesToAll, mbHelp); // @size $01
  TMsgDlgButtons = set of TMsgDlgBtn; // @size $02

procedure ShowMessage(const Msg: AnsiString); // @addr $440B90

type
  TCommonDialog = class(TComponent) // @size $58
  end;

  TOpenDialog = class(TCommonDialog) // @size $B4
  end;

  TSaveDialog = class(TOpenDialog) // @size $B8
  end;

  TFindDialog = class(TCommonDialog) // @size $2AC
  end;

  TReplaceDialog = class(TFindDialog) // @size $2B0
  end;

implementation
end.
