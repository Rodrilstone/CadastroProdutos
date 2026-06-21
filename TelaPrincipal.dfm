object frmTelaPrincipal: TfrmTelaPrincipal
  Left = 0
  Top = 0
  Caption = 'Cadastro de Produtos'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 15
  object pnlMenu: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 65
    Align = alTop
    TabOrder = 0
    object btnAdicionar: TButton
      Left = 15
      Top = 13
      Width = 105
      Height = 39
      Caption = 'Adicionar'
      TabOrder = 0
      OnClick = btnAdicionarClick
    end
    object btnEditar: TButton
      Left = 126
      Top = 13
      Width = 105
      Height = 39
      Caption = 'Editar'
      Enabled = False
      TabOrder = 1
      OnClick = btnEditarClick
    end
    object btnRemover: TButton
      Left = 237
      Top = 13
      Width = 105
      Height = 39
      Caption = 'Remover'
      Enabled = False
      TabOrder = 2
      OnClick = btnRemoverClick
    end
  end
  object pnlProdutos: TPanel
    Left = 0
    Top = 65
    Width = 624
    Height = 376
    Align = alClient
    TabOrder = 1
    ExplicitTop = 41
    ExplicitHeight = 400
    object grdProdutos: TDBGrid
      Left = 1
      Top = 1
      Width = 622
      Height = 374
      Align = alClient
      DataSource = dtsProdutos
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -12
      TitleFont.Name = 'Segoe UI'
      TitleFont.Style = []
    end
  end
  object dtsProdutos: TDataSource
    DataSet = cdsProdutos
    OnDataChange = dtsProdutosDataChange
    Left = 339
    Top = 337
  end
  object cdsProdutos: TClientDataSet
    Aggregates = <>
    Params = <>
    Left = 243
    Top = 337
  end
end
