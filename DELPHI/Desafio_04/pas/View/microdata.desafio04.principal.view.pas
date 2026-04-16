unit microdata.desafio04.principal.view;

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
  Vcl.Dialogs, Vcl.StdCtrls;

type
  TFrmDesafio04 = class(TForm)
    btnExibeDados: TButton;
    Memo1: TMemo;
    procedure btnExibeDadosClick(Sender: TObject);
  private
    procedure AnalisarArray(const Arr: array of Integer; out SegundoMaior: Integer; out SomaPares: Int64);
    procedure Exibir;
  public
    { Public declarations }
  end;

var
  FrmDesafio04: TFrmDesafio04;


implementation

uses
  microdata.desafio04.pessoa.model;

{$R *.dfm}

{ TForm1 }

procedure TFrmDesafio04.AnalisarArray(const Arr: array of Integer; out SegundoMaior: Integer; out SomaPares: Int64);
var
  Maior, I: Integer;
begin
  if Length(Arr) < 2 then
    raise Exception.Create('O array precisa ter pelo menos 2 elementos.');

  Maior       := Low(Integer);
  SegundoMaior := Low(Integer);
  SomaPares   := 0;

  for I := Low(Arr) to High(Arr) do
  begin
    if Arr[I] > Maior then
    begin
      SegundoMaior := Maior;
      Maior        := Arr[I];
    end
    else if (Arr[I] > SegundoMaior) and (Arr[I] <> Maior) then
      SegundoMaior := Arr[I];

    if Arr[I] mod 2 = 0 then
      Inc(SomaPares, Arr[I]);
  end;
end;

procedure TFrmDesafio04.btnExibeDadosClick(Sender: TObject);
begin
  Exibir;
end;

procedure TFrmDesafio04.Exibir;
var
  Pessoa: TPessoa;
begin
  Pessoa := TPessoa.Create();
  try
    Memo1.Lines.Clear;

    Pessoa.Nome  := 'João Silva';
    Pessoa.Idade := 30;
    Memo1.Lines.Add(Pessoa.ExibirInfo);

    Pessoa.Nome  := 'Maria Oliveira';
    Pessoa.Idade := 25;
    Memo1.Lines.Add(Pessoa.ExibirInfo);
  finally
    Pessoa.Free;
  end;
end;

end.
