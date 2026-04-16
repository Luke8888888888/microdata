object FrmDesafio03: TFrmDesafio03
  Left = 0
  Top = 0
  Caption = 'MicroData - Desafio 03'
  ClientHeight = 181
  ClientWidth = 349
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  PixelsPerInch = 96
  TextHeight = 13
  object lblContagem: TLabel
    Left = 144
    Top = 64
    Width = 20
    Height = 81
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -67
    Font.Name = 'Tahoma'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object btnIniciar: TButton
    Left = 72
    Top = 24
    Width = 209
    Height = 25
    Caption = 'Iniciar Contagem Regressiva'
    TabOrder = 0
    OnClick = btnIniciarClick
  end
  object Timer1: TTimer
    Enabled = False
    OnTimer = Timer1Timer
    Left = 288
    Top = 120
  end
end
