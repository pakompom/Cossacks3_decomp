object Modugc: TModugc
  Left = 200
  Top = 200
  BorderIcons = [biSystemMenu]
  BorderStyle = bsDialog
  Caption = 'UGC Details'
  ClientHeight = 538
  ClientWidth = 222
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object LabelPublishedFileId: TLabel
    Left = 8
    Top = 8
    Width = 74
    Height = 13
    Caption = 'PublishedFileId:'
  end
  object LabelContentFolder: TLabel
    Left = 8
    Top = 56
    Width = 69
    Height = 13
    Caption = 'ContentFolder:'
  end
  object LabelPreviewfile: TLabel
    Left = 8
    Top = 80
    Width = 57
    Height = 13
    Caption = 'PreviewFile:'
  end
  object LabelOwnerSteamId: TLabel
    Left = 8
    Top = 32
    Width = 73
    Height = 13
    Caption = 'OwnerSteamId:'
  end
  object LabelVisibility: TLabel
    Left = 8
    Top = 104
    Width = 39
    Height = 13
    Caption = 'Visibility:'
  end
  object LabelTitle: TLabel
    Left = 8
    Top = 128
    Width = 23
    Height = 13
    Caption = 'Title:'
  end
  object LabelDescription: TLabel
    Left = 8
    Top = 152
    Width = 56
    Height = 13
    Caption = 'Description:'
  end
  object LabelUrl: TLabel
    Left = 8
    Top = 264
    Width = 25
    Height = 13
    Caption = 'URL:'
  end
  object LabelTags: TLabel
    Left = 8
    Top = 288
    Width = 27
    Height = 13
    Caption = 'Tags:'
  end
  object LabelChangenote: TLabel
    Left = 8
    Top = 336
    Width = 61
    Height = 13
    Caption = 'Changenote:'
  end
  object LabelDepot: TLabel
    Left = 8
    Top = 424
    Width = 32
    Height = 13
    Caption = 'Depot:'
  end
  object EditPublishedFileId: TEdit
    Left = 88
    Top = 8
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 0
  end
  object EditContentFolder: TEdit
    Left = 88
    Top = 56
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 1
  end
  object EditPreviewfile: TEdit
    Left = 88
    Top = 80
    Width = 121
    Height = 21
    TabOrder = 2
  end
  object EditOwnerSteamId: TEdit
    Left = 88
    Top = 32
    Width = 121
    Height = 21
    ReadOnly = True
    TabOrder = 3
  end
  object ComboBoxVisibility: TComboBox
    Left = 88
    Top = 104
    Width = 121
    Height = 21
    Style = csDropDownList
    ItemHeight = 13
    TabOrder = 4
    Items.Strings = (
      'Public'
      'Friends'
      'Private')
  end
  object EditTitle: TEdit
    Left = 88
    Top = 128
    Width = 121
    Height = 21
    TabOrder = 5
  end
  object MemoDescription: TMemo
    Left = 8
    Top = 168
    Width = 201
    Height = 89
    ScrollBars = ssBoth
    TabOrder = 6
    WordWrap = False
  end
  object EditUrl: TEdit
    Left = 88
    Top = 264
    Width = 121
    Height = 21
    TabOrder = 7
  end
  object EditTags: TEdit
    Left = 88
    Top = 288
    Width = 121
    Height = 21
    TabOrder = 8
  end
  object CheckBoxAcceptedforuse: TCheckBox
    Left = 8
    Top = 312
    Width = 105
    Height = 17
    BiDiMode = bdLeftToRight
    Caption = 'Accepted for use'
    Enabled = False
    ParentBiDiMode = False
    TabOrder = 9
  end
  object CheckBoxBanned: TCheckBox
    Left = 120
    Top = 312
    Width = 89
    Height = 17
    Caption = 'Banned'
    Enabled = False
    TabOrder = 10
  end
  object MemoChangenote: TMemo
    Left = 8
    Top = 352
    Width = 201
    Height = 65
    ScrollBars = ssBoth
    TabOrder = 11
    WordWrap = False
  end
  object ButtonOk: TButton
    Left = 8
    Top = 512
    Width = 75
    Height = 25
    Caption = 'Ok'
    ModalResult = 1
    TabOrder = 12
    OnClick = ButtonOkClick
  end
  object ButtonCancel: TButton
    Left = 136
    Top = 512
    Width = 75
    Height = 25
    Caption = 'Cancel'
    TabOrder = 13
    OnClick = ButtonCancelClick
  end
  object ButtonClose: TButton
    Left = 136
    Top = 512
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 14
    OnClick = ButtonCancelClick
  end
  object MemoDepot: TMemo
    Left = 8
    Top = 440
    Width = 201
    Height = 65
    ReadOnly = True
    ScrollBars = ssBoth
    TabOrder = 15
    WordWrap = False
  end
end
