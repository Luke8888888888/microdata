program Desafio02;

uses
  Vcl.Forms,
  microdata.desafio02.principal.view in '..\pas\microdata.desafio02.principal.view.pas' {FrmDesafio02};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmDesafio02, FrmDesafio02);
  Application.Run;
end.
