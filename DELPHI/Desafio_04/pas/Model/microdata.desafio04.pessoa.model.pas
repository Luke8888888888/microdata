unit microdata.desafio04.pessoa.model;

interface

type
  TPessoa = class
  private
    FNome  : string;
    FIdade : Integer;

    function  GetNome: string;
    procedure SetNome(const Value: string);
    function  GetIdade: Integer;
    procedure SetIdade(const Value: Integer);
  public
    constructor Create();
    function ExibirInfo: string;
    property Nome  : string  read GetNome  write SetNome;
    property Idade : Integer read GetIdade write SetIdade;
  end;

implementation

uses
  System.SysUtils;

{ TPessoa }

constructor TPessoa.Create();
begin
  inherited Create;
end;

function TPessoa.GetNome: string;
begin
  Result := FNome;
end;

procedure TPessoa.SetNome(const Value: string);
begin
  if Value.Trim = '' then
    raise Exception.Create('O nome não pode ser vazio.');

  FNome := Value.Trim;
end;

function TPessoa.ExibirInfo: string;
begin
  Result := Format('Nome: %s | Idade: %d anos', [FNome, FIdade]);
end;

function TPessoa.GetIdade: Integer;
begin
  Result := FIdade;
end;

procedure TPessoa.SetIdade(const Value: Integer);
begin
  if Value < 0 then
    raise Exception.Create('A idade não pode ser negativa.');

  FIdade := Value;
end;

end.
