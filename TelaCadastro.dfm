object frmTelaCadastro: TfrmTelaCadastro
  Left = 0
  Top = 0
  BorderStyle = bsDialog
  Caption = 'Cadastro de Produtos'
  ClientHeight = 215
  ClientWidth = 334
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  TextHeight = 15
  object pnlProdutos: TPanel
    Left = 0
    Top = 0
    Width = 334
    Height = 174
    Align = alClient
    TabOrder = 0
    object lblNome: TLabel
      Left = 32
      Top = 24
      Width = 36
      Height = 15
      Caption = 'Nome:'
    end
    object lblPreco: TLabel
      Left = 32
      Top = 72
      Width = 33
      Height = 15
      Caption = 'Pre'#231'o:'
    end
    object lblQuantidade: TLabel
      Left = 32
      Top = 120
      Width = 65
      Height = 15
      Caption = 'Quantidade:'
    end
    object edtNome: TEdit
      Left = 103
      Top = 21
      Width = 194
      Height = 23
      TabOrder = 0
    end
    object edtPreco: TEdit
      Left = 103
      Top = 69
      Width = 194
      Height = 23
      TabOrder = 1
    end
    object edtQuantidade: TEdit
      Left = 103
      Top = 117
      Width = 194
      Height = 23
      TabOrder = 2
    end
  end
  object pnlBotoes: TPanel
    Left = 0
    Top = 174
    Width = 334
    Height = 41
    Align = alBottom
    TabOrder = 1
    object btnSalvar: TButton
      Left = 166
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Salvar'
      TabOrder = 0
      OnClick = btnSalvarClick
    end
    object btnCancelar: TButton
      Left = 247
      Top = 6
      Width = 75
      Height = 25
      Caption = 'Cancelar'
      ModalResult = 2
      TabOrder = 1
    end
  end
end
