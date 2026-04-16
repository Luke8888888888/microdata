unit microdata.desafio01.principal.view;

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
  TFrmDesafio01 = class(TForm)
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
  FrmDesafio01: TFrmDesafio01;


implementation

{$R *.dfm}

{ TForm1 }

procedure TFrmDesafio01.AnalisarArray(const Arr: array of Integer; out SegundoMaior: Integer; out SomaPares: Int64);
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

procedure TFrmDesafio01.btnExibeDadosClick(Sender: TObject);
begin
  Exibir;
end;

procedure TFrmDesafio01.Exibir;
var
  Numeros: TArray<Integer>;
  SegundoMaior: Integer;
  SomaPares: Int64;
begin
  Numeros := TArray<Integer>.Create(10, 6, 7, 12, 3, 9, 8, 20);

  try
    AnalisarArray(Numeros, SegundoMaior, SomaPares);

    Memo1.Lines.Clear;
    Memo1.Lines.Add('Dados do Array: 10, 6, 7, 12, 3, 9, 8, 20');
    Memo1.Lines.Add('Segundo maior número: ' + IntToStr(SegundoMaior));
    Memo1.Lines.Add('Soma dos números pares: ' + IntToStr(SomaPares));
  except
    on E: Exception do
      ShowMessage('Erro: ' + E.Message);
  end;
end;

end.
