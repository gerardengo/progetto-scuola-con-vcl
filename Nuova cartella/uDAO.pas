unit uDAO;

interface

uses
  System.Generics.Collections,
  FireDAC.Comp.Client,
  uPersone;

type
  TPersoneDAO = class
  private
    FConn: TFDConnection;
  public
    constructor Create(AConn: TFDConnection);
    function CaricaStudenti: TList<IPersona>;
  end;

implementation

constructor TPersoneDAO.Create(AConn: TFDConnection);
begin
  FConn := AConn;
end;

function TPersoneDAO.CaricaStudenti: TList<IPersona>;
var
  Q: TFDQuery;
begin
  Result := TList<IPersona>.Create;
  Q := TFDQuery.Create(nil);

  try
    Q.Connection := FConn;
    Q.SQL.Text := 'SELECT * FROM Studenti';
    Q.Open;

    while not Q.Eof do
    begin
      Result.Add(
        TStudente.Create(
          Q.FieldByName('id_studente').AsInteger,
          Q.FieldByName('cognome').AsString,
          Q.FieldByName('nome').AsString,
          Q.FieldByName('data_nascita').AsString,
          Q.FieldByName('luogo_nascita').AsString,
          Q.FieldByName('codice_fiscale').AsString,
          Q.FieldByName('sesso').AsString,
          Q.FieldByName('indirizzo_via').AsString,
          Q.FieldByName('cap').AsString,
          Q.FieldByName('citta').AsString,
          Q.FieldByName('provincia').AsString,
          Q.FieldByName('telefono').AsString,
          Q.FieldByName('email').AsString,
          Q.FieldByName('note').AsString
        )
      );

      Q.Next;
    end;

  finally
    Q.Free;
  end;
end;

end.
