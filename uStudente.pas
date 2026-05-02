unit uStudente;

interface

uses
  System.SysUtils, System.Classes, System.Generics.Collections, dbModulo,Data.DB ;

type
  TStudente = class
  private
    FIdStudente: Integer;
    FCognome: string;
    FNome: string;
    FDataNascita: string; // Formato YYYY-MM-DD
    FLuogoNascita: string;
    FCodiceFiscale: string;
    FSesso: string;
    FIndirizzoVia: string;
    FCap: string;
    FCitta: string;
    FProvincia: string;
    FTelefono: string;
    FEmail: string;
    FNote: string;
  public
    property IdStudente: Integer read FIdStudente write FIdStudente;
    property Cognome: string read FCognome write FCognome;
    property Nome: string read FNome write FNome;
    property DataNascita: string read FDataNascita write FDataNascita;
    property LuogoNascita: string read FLuogoNascita write FLuogoNascita;
    property CodiceFiscale: string read FCodiceFiscale write FCodiceFiscale;
    property Sesso: string read FSesso write FSesso;
    property IndirizzoVia: string read FIndirizzoVia write FIndirizzoVia;
    property Cap: string read FCap write FCap;
    property Citta: string read FCitta write FCitta;
    property Provincia: string read FProvincia write FProvincia;
    property Telefono: string read FTelefono write FTelefono;
    property Email: string read FEmail write FEmail;
    property Note: string read FNote write FNote;
    // Aggiungi questo metodo pubblico alla classe TStudente
procedure CaricaDaDataSet(ADataSet: TDataSet);
    constructor Create;
  end;

implementation

procedure TStudente.CaricaDaDataSet(ADataSet: TDataSet);
begin
  FIdStudente    := ADataSet.FieldByName('id_studente').AsInteger;
  FCognome       := ADataSet.FieldByName('cognome').AsString;
  FNome          := ADataSet.FieldByName('nome').AsString;
  FDataNascita   := ADataSet.FieldByName('data_nascita').AsString;
  FLuogoNascita  := ADataSet.FieldByName('luogo_nascita').AsString;
  FCodiceFiscale := ADataSet.FieldByName('codice_fiscale').AsString;
  FSesso         := ADataSet.FieldByName('sesso').AsString;
  FIndirizzoVia  := ADataSet.FieldByName('indirizzo_via').AsString;
  FCap           := ADataSet.FieldByName('cap').AsString;
  FCitta         := ADataSet.FieldByName('citta').AsString;
  FProvincia     := ADataSet.FieldByName('provincia').AsString;
  FTelefono      := ADataSet.FieldByName('telefono').AsString;
  FEmail         := ADataSet.FieldByName('email').AsString;
  FNote          := ADataSet.FieldByName('note').AsString;
end;

constructor TStudente.Create;
begin
  inherited Create;
  // Inizializzazioni opzionali
end;

end.
