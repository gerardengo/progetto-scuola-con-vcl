object Frame1: TFrame1
  Left = 0
  Top = 0
  Width = 1818
  Height = 480
  TabOrder = 0
  object DBGrid1: TDBGrid
    Left = 32
    Top = 0
    Width = 1609
    Height = 302
    DataSource = DataSource1
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'id_studente'
        Width = 50
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'cognome'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'nome'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'data_nascita'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'luogo_nascita'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'codice_fiscale'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'sesso'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'indirizzo_via'
        Width = 200
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'cap'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'citta'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'provincia'
        Width = 100
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'telefono'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'email'
        Width = 300
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'note'
        Visible = True
      end>
  end
  object DataSource1: TDataSource
    DataSet = DataModule1.FDTable
    Left = 80
    Top = 376
  end
end
