object DataModule1: TDataModule1
  OnCreate = DataModuleCreate
  Height = 480
  Width = 640
  object FDConnection1: TFDConnection
    Params.Strings = (
      'Server=localhost'
      'Port='
      'DriverID=PG')
    LoginPrompt = False
    Left = 48
    Top = 88
  end
  object FDQuery1: TFDQuery
    Connection = FDConnection1
    SQL.Strings = (
      'SELECT * FROM cliente;')
    Left = 56
    Top = 192
  end
  object DataSource1: TDataSource
    DataSet = FDQuery1
    Left = 256
    Top = 160
  end
end
