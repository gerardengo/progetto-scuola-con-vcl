unit uPersone;

{$H+}

interface

type
  IPersona = interface
   ['{6157DD37-32C4-4557-A772-934DACAE1E8A}']
    function GetDescrizione: string;
  end;

  TPersona = class(TInterfacedObject, IPersona)
  protected
    FNome: string;
    FCognome: string;
    FCodiceFiscale: string;
    FSesso: string;
    FTelefono: string;
    FEmail: string;
  public
    constructor Create(
      ANome, ACognome, ACF, ASesso, ATel, AEmail: string
    );
    function GetDescrizione: string; virtual;
  end;

  TStudente = class(TPersona)
  private
    FID: Integer;
    FDataNascita: string;
    FLuogoNascita: string;
    FIndirizzoVia: string;
    FCAP: string;
    FCitta: string;
    FProvincia: string;
    FNote: string;
  public
    constructor Create(
      AID: Integer;
      ACognome, ANome: string;
      ADataNascita, ALuogo: string;
      ACF, ASesso: string;
      AIndirizzo, ACAP, ACitta, AProvincia: string;
      ATel, AEmail, ANote: string
    );

    function GetDescrizione: string; override;
  end;

implementation

uses
  System.SysUtils;

{ TPersona }

constructor TPersona.Create(
  ANome, ACognome, ACF, ASesso, ATel, AEmail: string);
begin
  FNome := ANome;
  FCognome := ACognome;
  FCodiceFiscale := ACF;
  FSesso := ASesso;
  FTelefono := ATel;
  FEmail := AEmail;
end;

function TPersona.GetDescrizione: string;
begin
  Result := FNome + ' ' + FCognome;
end;

{ TStudente }

constructor TStudente.Create(
  AID: Integer;
  ACognome, ANome: string;
  ADataNascita, ALuogo: string;
  ACF, ASesso: string;
  AIndirizzo, ACAP, ACitta, AProvincia: string;
  ATel, AEmail, ANote: string);
begin
  inherited Create(ANome, ACognome, ACF, ASesso, ATel, AEmail);

  FID := AID;
  FDataNascita := ADataNascita;
  FLuogoNascita := ALuogo;
  FIndirizzoVia := AIndirizzo;
  FCAP := ACAP;
  FCitta := ACitta;
  FProvincia := AProvincia;
  FNote := ANote;
end;

function TStudente.GetDescrizione: string;
begin
  Result := inherited GetDescrizione +
            ' [Studente ID=' + IntToStr(FID) + ']';
end;

end.
