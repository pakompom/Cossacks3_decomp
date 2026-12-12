object Modfrm: TModfrm
  Left = 515
  Top = 108
  BorderStyle = bsToolWindow
  Caption = 'Mod Manager'
  ClientHeight = 518
  ClientWidth = 512
  Color = clBtnFace
  Constraints.MaxWidth = 528
  Constraints.MinWidth = 520
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  PixelsPerInch = 96
  TextHeight = 13
  object Banner: TImage
    Left = 0
    Top = 0
    Width = 512
    Height = 128
    Align = alTop
    AutoSize = True
    ParentShowHint = False
    ShowHint = True
    OnDblClick = BannerDblClick
    OnMouseDown = BannerMouseDown
    OnMouseMove = BannerMouseMove
  end
  object Bevel: TBevel
    Left = 0
    Top = 128
    Width = 512
    Height = 3
    Align = alTop
    Shape = bsTopLine
    Style = bsRaised
  end
  object ListMods: TCheckListBox
    Left = 8
    Top = 144
    Width = 497
    Height = 305
    OnClickCheck = ListModsClickCheck
    BevelKind = bkTile
    BorderStyle = bsNone
    Color = clBtnFace
    ItemHeight = 13
    TabOrder = 0
    OnClick = ListModsClick
  end
  object ButtonUp: TButton
    Left = 8
    Top = 456
    Width = 80
    Height = 25
    Caption = 'Up'
    TabOrder = 1
    OnClick = ButtonUpClick
  end
  object ButtonDn: TButton
    Left = 96
    Top = 456
    Width = 80
    Height = 25
    Caption = 'Down'
    TabOrder = 2
    OnClick = ButtonDnClick
  end
  object ButtonCreate: TButton
    Left = 336
    Top = 456
    Width = 80
    Height = 25
    Caption = 'Create...'
    TabOrder = 3
    OnClick = ButtonCreateClick
  end
  object ButtonCreateWorkshop: TButton
    Left = 8
    Top = 488
    Width = 130
    Height = 25
    Caption = 'Create Workshop...'
    TabOrder = 4
    OnClick = ButtonCreateWorkshopClick
  end
  object ButtonUploadWorkshop: TButton
    Left = 142
    Top = 488
    Width = 130
    Height = 25
    Caption = 'Upload Workshop...'
    TabOrder = 5
    OnClick = ButtonUploadWorkshopClick
  end
  object ButtonInfo: TButton
    Left = 184
    Top = 456
    Width = 80
    Height = 25
    Caption = 'Info...'
    TabOrder = 6
    OnClick = ButtonInfoClick
  end
  object ButtonStart: TButton
    Left = 424
    Top = 488
    Width = 80
    Height = 25
    Caption = 'Start game...'
    TabOrder = 7
    OnClick = ButtonStartClick
  end
  object ButtonDelete: TButton
    Left = 424
    Top = 456
    Width = 80
    Height = 25
    Caption = 'Delete'
    TabOrder = 8
    OnClick = ButtonDeleteClick
  end
  object ButtonEnterWorkshop: TButton
    Left = 286
    Top = 488
    Width = 130
    Height = 25
    Caption = 'Workshop...'
    TabOrder = 9
    OnClick = ButtonEnterWorkshopClick
  end
end
