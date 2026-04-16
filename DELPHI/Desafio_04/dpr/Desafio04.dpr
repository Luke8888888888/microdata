program Desafio04;

uses
  Vcl.Forms,
  microdata.desafio04.principal.view in '..\pas\View\microdata.desafio04.principal.view.pas' {FrmDesafio04},
  microdata.desafio04.pessoa.model in '..\pas\Model\microdata.desafio04.pessoa.model.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFrmDesafio04, FrmDesafio04);
  Application.Run;
end.
