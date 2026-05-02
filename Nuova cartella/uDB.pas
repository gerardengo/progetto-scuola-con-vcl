unit uDB;

interface

uses
  FireDAC.Comp.Client;

function CreaConnessione: TFDConnection;

implementation

uses
  System.SysUtils,
  FireDAC.Stan.Def,
  FireDAC.Phys,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.Stan.Async,
  FireDAC.DApt;

function CreaConnessione: TFDConnection;
begin
  Result := TFDConnection.Create(nil);
  Result.DriverName := 'SQLite';

  // 🔴 DB nella stessa cartella dell'exe
  Result.Params.Database :=
    ExtractFilePath(ParamStr(0)) + 'dbscuolaconclaude3.db';

  Result.LoginPrompt := False;
  Result.Connected := True;

     Writeln('DB: ', Result.Params.Database);
end;

end.
