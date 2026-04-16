program Desafio03;

uses
  Vcl.Forms,
  microdata.desafio03.principal.view in '..\pas\microdata.desafio03.principal.view.pas' {FrmDesafio03};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmDesafio03, FrmDesafio03);
  Application.Run;
end.
