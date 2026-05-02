object DataModule1: TDataModule1
  Height = 1080
  Width = 1440
  PixelsPerInch = 144
  object DataSource: TDataSource
    Left = 472
    Top = 560
  end
  object FDTable: TFDTable
    Active = True
    IndexFieldNames = 'id_studente'
    Connection = FDConnection
    ResourceOptions.AssignedValues = [rvEscapeExpand]
    TableName = 'Studenti'
    Left = 736
    Top = 600
  end
  object FDConnection: TFDConnection
    Params.Strings = (
      'Database=D:\ProgetttoScuolaVcl\dbscuolaconclaude3.db'
      'LockingMode=Normal'
      'DriverID=SQLite')
    Connected = True
    Left = 424
    Top = 440
  end
end
