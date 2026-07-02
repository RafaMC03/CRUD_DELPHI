object Form1: TForm1
  Left = 449
  Top = 104
  Caption = 'Form1'
  ClientHeight = 785
  ClientWidth = 1121
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poDesigned
  TextHeight = 15
  object pnFundo: TPanel
    Left = 0
    Top = 0
    Width = 1121
    Height = 785
    Align = alClient
    TabOrder = 0
    object pnForm: TPanel
      Left = 392
      Top = 24
      Width = 353
      Height = 721
      Color = clBeige
      ParentBackground = False
      TabOrder = 0
      object Label1: TLabel
        Left = 64
        Top = 29
        Width = 89
        Height = 15
        Caption = 'Digite seu nome:'
      end
      object Label2: TLabel
        Left = 64
        Top = 91
        Width = 79
        Height = 15
        Caption = 'Digite seu CPF:'
      end
      object Label3: TLabel
        Left = 64
        Top = 405
        Width = 23
        Height = 15
        Caption = 'Rua:'
      end
      object Label4: TLabel
        Left = 64
        Top = 465
        Width = 34
        Height = 15
        Caption = 'Bairro:'
      end
      object Label5: TLabel
        Left = 64
        Top = 155
        Width = 101
        Height = 15
        Caption = 'Digite seu telefone:'
      end
      object Label6: TLabel
        Left = 64
        Top = 283
        Width = 79
        Height = 15
        Caption = 'Digite seu CEP:'
      end
      object Label7: TLabel
        Left = 64
        Top = 215
        Width = 108
        Height = 15
        Caption = 'Data de nascimento:'
      end
      object Label8: TLabel
        Left = 64
        Top = 343
        Width = 146
        Height = 15
        Caption = 'Digite a sigla do seu estado:'
      end
      object btnCadastrar: TButton
        Left = 64
        Top = 528
        Width = 201
        Height = 33
        Caption = 'Cadastrar'
        TabOrder = 0
        OnClick = btnCadastrarClick
      end
      object campoNome: TEdit
        Left = 64
        Top = 50
        Width = 201
        Height = 23
        Hint = 'Digite seu nome'
        MaxLength = 150
        TabOrder = 1
      end
      object campoRua: TEdit
        Left = 64
        Top = 426
        Width = 201
        Height = 23
        MaxLength = 150
        TabOrder = 7
        TextHint = 'Rua campo florido...'
      end
      object campoBairro: TEdit
        Left = 64
        Top = 486
        Width = 201
        Height = 23
        MaxLength = 100
        TabOrder = 8
        TextHint = 'Bairro Aparecida'
      end
      object campoEstado: TEdit
        Left = 64
        Top = 364
        Width = 201
        Height = 23
        MaxLength = 2
        TabOrder = 6
        TextHint = 'MG, PE, PR, SP...'
      end
      object dataNascimento: TDateTimePicker
        Left = 64
        Top = 236
        Width = 201
        Height = 25
        Date = 46085.000000000000000000
        Time = 0.552400775464775500
        TabOrder = 4
      end
      object btnExcluir: TButton
        Left = 64
        Top = 622
        Width = 201
        Height = 33
        Caption = 'Excluir'
        TabOrder = 9
        OnClick = btnExcluirClick
      end
      object btnAtualizar: TButton
        Left = 64
        Top = 575
        Width = 201
        Height = 33
        Caption = 'Atualizar'
        TabOrder = 10
        OnClick = btnAtualizarClick
      end
      object btnBuscar: TButton
        Left = 64
        Top = 670
        Width = 201
        Height = 33
        Caption = 'Buscar'
        TabOrder = 11
        OnClick = btnBuscarClick
      end
      object btnBuscarCEP: TButton
        Left = 280
        Top = 304
        Width = 57
        Height = 23
        Caption = 'Buscar'
        ImageAlignment = iaCenter
        ImageIndex = 1
        TabOrder = 12
        OnClick = btnBuscarCEPClick
      end
      object campoCPF: TMaskEdit
        Left = 64
        Top = 112
        Width = 196
        Height = 23
        EditMask = '000\.000\.000\-00;1;_'
        MaxLength = 14
        TabOrder = 2
        Text = '   .   .   -  '
      end
      object campoTelefone: TMaskEdit
        Left = 64
        Top = 176
        Width = 191
        Height = 23
        EditMask = '(00) 00000\-0000;1;_'
        MaxLength = 15
        TabOrder = 3
        Text = '(  )      -    '
      end
      object campoCEP: TMaskEdit
        Left = 64
        Top = 304
        Width = 192
        Height = 23
        EditMask = '00000\-000;1;_'
        MaxLength = 9
        TabOrder = 5
        Text = '     -   '
      end
    end
  end
  object RESTClient1: TRESTClient
    Params = <>
    SynchronizedEvents = False
    Left = 864
    Top = 400
  end
  object RESTRequest1: TRESTRequest
    Client = RESTClient1
    Params = <>
    Response = RESTResponse1
    SynchronizedEvents = False
    Left = 992
    Top = 640
  end
  object RESTResponse1: TRESTResponse
    Left = 944
    Top = 720
  end
  object MainMenu1: TMainMenu
    Left = 864
    Top = 320
    object Usurios1: TMenuItem
      Caption = 'Usu'#225'rios'
      OnClick = Usurios1Click
    end
  end
  object FDPhysPgDriverLink1: TFDPhysPgDriverLink
    VendorLib = 
      'C:\Users\Rafael Morais\Documents\Projetos\Delphi\Src\Win32\Debug' +
      '\libpq.dll'
    Left = 152
    Top = 720
  end
end
