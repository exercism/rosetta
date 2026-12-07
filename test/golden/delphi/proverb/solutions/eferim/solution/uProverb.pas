unit uProverb;

interface

type
  TProverber = class
  private
    FRecitacion : TArray<string>;
  public
    constructor Create(AInp : TArray<string>);
    property recite : TArray<string> read FRecitacion;
  end;

function Proverb(AInp : TArray<string>) : TProverber;

implementation

uses System.SysUtils;

function Proverb(AInp : TArray<string>) : TProverber;
begin
  Result := TProverber.Create(AInp);
end;

{ TProverber }

constructor TProverber.Create(AInp: TArray<string>);
var
  I: Integer;
begin
  inherited Create;
  if length(AInp) < 1 then
    exit;
  SetLength(FRecitacion, length(AInp));
  for I := Low(AInp) to High(AInp) - 1 do
    FRecitacion[i] := format('For want of a %s the %s was lost.', [Ainp[i], Ainp[i + 1]]);
  FRecitacion[High(AInp)] := format('And all for the want of a %s.', [Ainp[0]]);
end;

end.
