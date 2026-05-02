program prjScuola;

uses
  Vcl.Forms,
  uScuolaMain in 'uScuolaMain.pas' {Form1},
  dbModulo in 'dbModulo.pas' {DataModule1: TDataModule},
  uFrame in 'uFrame.pas' {Frame1: TFrame},
  uStudente in 'uStudente.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.Run;
end.
