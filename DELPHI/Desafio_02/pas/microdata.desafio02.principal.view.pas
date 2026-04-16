unit microdata.desafio02.principal.view;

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
  Vcl.StdCtrls;

type
  TFrmDesafio02 = class(TForm)
    btnExibeDados: TButton;
    Memo1: TMemo;
    procedure btnExibeDadosClick(Sender: TObject);
  private
    procedure AnalisaString(const Texto: string; out PalavrasInvertidas: string; out QtdVogais: Integer);
    procedure Exibir;
  public
    { Public declarations }
  end;

var
  FrmDesafio02: TFrmDesafio02;


implementation

{$R *.dfm}

{ TForm1 }

procedure TFrmDesafio02.AnalisaString(const Texto: string; out PalavrasInvertidas: string; out QtdVogais: Integer);
const
  Vogais = 'aeiouAEIOU';
var
  Palavras: TArray<string>;
  I: Integer;
  Partes: TStringList;
  C: Char;
begin
  QtdVogais := 0;
  PalavrasInvertidas := '';

  if Texto.Trim = '' then
    raise Exception.Create('A string não pode ser vazia.');

  for C in Texto do
    if Pos(C, Vogais) > 0 then
      Inc(QtdVogais);

  Partes := TStringList.Create;
  try
    Partes.Delimiter := ' ';
    Partes.StrictDelimiter := True;
    Partes.DelimitedText := Texto.Trim;

    for I := Partes.Count - 1 downto 0 do
    begin
      if PalavrasInvertidas <> '' then
        PalavrasInvertidas := PalavrasInvertidas + ' ';
      PalavrasInvertidas := PalavrasInvertidas + Partes[I];
    end;
  finally
    Partes.Free;
  end;
end;

procedure TFrmDesafio02.btnExibeDadosClick(Sender: TObject);
begin
  Exibir;
end;

procedure TFrmDesafio02.Exibir;
var
  Texto, PalavrasInvertidas: string;
  QtdVogais: Integer;
begin
  Texto := 'Microdata Sistemas';

  try
    AnalisaString(Texto, PalavrasInvertidas, QtdVogais);

    Memo1.Lines.Clear;
    Memo1.Lines.Add('Texto Original: ' + Texto);
    Memo1.Lines.Add('Texto Invertido: ' + PalavrasInvertidas);
    Memo1.Lines.Add('Quantidade de vogais: ' + IntToStr(QtdVogais));
  except
    on E: Exception do
      ShowMessage('Erro: ' + E.Message);
  end;
end;

end.
