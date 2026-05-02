unit uScuolaMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs,dbModulo, uFrame,System.Generics.Collections, uStudente,
  Vcl.StdCtrls  ;

type
  TForm1 = class(TForm)
    Frame11: TFrame1;
    Button1: TButton;
    Button2: TButton;
    Memo1: TMemo;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;     ListaStudenti: tObjectList<TStudente>;

implementation

{$R *.dfm}

  procedure ScriviStudentiNelMemo(AMemo: TMemo);
var
  StudenteStr: string;
begin
  // Assicurati che il dataset sia aperto
  if not DataModule1.FDTable.Active then
    DataModule1.FDTable.Open;

  AMemo.Clear;
  AMemo.Lines.BeginUpdate; // Blocca il disegno per velocizzare
  try
    DataModule1.FDTable.First;
    while not DataModule1.FDTable.Eof do
    begin
      // Costruiamo una riga leggibile per ogni studente
      StudenteStr := Format('%d | %s %s - CF: %s - Email: %s', [
        DataModule1.FDTable.FieldByName('id_studente').AsInteger,
        DataModule1.FDTable.FieldByName('cognome').AsString,
        DataModule1.FDTable.FieldByName('nome').AsString,
        DataModule1.FDTable.FieldByName('codice_fiscale').AsString,
        DataModule1.FDTable.FieldByName('email').AsString
      ]);

      AMemo.Lines.Add(StudenteStr);
      DataModule1.FDTable.Next;
    end;
  finally
    AMemo.Lines.EndUpdate; // Ridisegna una volta sola alla fine
  end;
end;


 procedure CaricaStudentiDalDB(var ALista: TObjectList<TStudente>);
var
  NuovoStudente: TStudente;
begin
  // Assicurati che il dataset sia attivo
  if not DataModule1.FDTable.Active then
    DataModule1.FDTable.Open;

  DataModule1.FDTable.DisableControls; // Migliora le performance durante il ciclo
  try
    DataModule1.FDTable.First;
    while not DataModule1.FDTable.Eof do
    begin
      NuovoStudente := TStudente.Create;
      NuovoStudente.CaricaDaDataSet(DataModule1.FDTable);
      ALista.Add(NuovoStudente);

      DataModule1.FDTable.Next;
    end;
  finally
    DataModule1.FDTable.EnableControls;
  end;
end;

procedure TForm1.Button1Click(Sender: TObject);


begin
 ScriviStudentiNelMemo(Memo1);
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
    // Inizializzazione
  ListaStudenti := TObjectList<TStudente>.Create(True);

  // Caricamento effettivo
  CaricaStudentiDalDB(ListaStudenti);
end;

end.
