unit microdata.desafio03.principal.view;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.ExtCtrls;

type
  TFrmDesafio03 = class(TForm)
    Timer1: TTimer;
    lblContagem: TLabel;
    btnIniciar: TButton;
    procedure btnIniciarClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
  private
    FSegundos: Integer;
  public
    { Public declarations }
  end;

var
  FrmDesafio03: TFrmDesafio03;


implementation

{$R *.dfm}

{ TForm1 }

procedure TFrmDesafio03.btnIniciarClick(Sender: TObject);
begin
  FSegundos := 10;
  lblContagem.Caption := '10';
  btnIniciar.Enabled := False;
  Timer1.Interval := 1000;
  Timer1.Enabled := True;
end;


procedure TFrmDesafio03.Timer1Timer(Sender: TObject);
begin
  Dec(FSegundos);
  lblContagem.Caption := IntToStr(FSegundos);

  if FSegundos <= 0 then
  begin
    Timer1.Enabled := False;
    btnIniciar.Enabled  := True;
    lblContagem.Caption := '0';
    ShowMessage('Tempo esgotado!');
  end;
end;

end.
