object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 628
  ClientWidth = 1715
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  inline Frame11: TFrame1
    Left = 0
    Top = 0
    Width = 1715
    Height = 376
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 1715
    ExplicitHeight = 376
    inherited DBGrid1: TDBGrid
      Left = 0
      Top = 27
      Width = 1702
    end
  end
  object Button1: TButton
    Left = 112
    Top = 584
    Width = 75
    Height = 25
    Caption = 'Button1'
    TabOrder = 1
    OnClick = Button1Click
  end
  object Button2: TButton
    Left = 560
    Top = 584
    Width = 75
    Height = 25
    Caption = 'Button2'
    TabOrder = 2
    OnClick = Button2Click
  end
  object Memo1: TMemo
    Left = 0
    Top = 335
    Width = 1273
    Height = 169
    Lines.Strings = (
      'Memo1')
    TabOrder = 3
  end
end
