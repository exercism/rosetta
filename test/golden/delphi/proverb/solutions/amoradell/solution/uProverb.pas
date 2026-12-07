unit uProverb;

interface

type
  IProverb = interface
    ['{894398C2-BDC9-4DFD-9EAF-06196F6AAA8F}']
    function recite: TArray<string>;
  end;

function Proverb(aWords: TArray<string>): IProverb;

implementation

uses SysUtils;

type
  TProverb = class(TInterfacedObject, IProverb)
  private
    FWords: TArray<string>;
  public
    function recite: TArray<string>;
    constructor Create(aWords: TArray<string>);
  end;

function Proverb(aWords: TArray<string>): IProverb;
begin
  result := TProverb.Create(aWords);
end;

constructor TProverb.Create(aWords: TArray<string>);
begin
  inherited Create;
  FWords := aWords;
end;

function TProverb.recite: TArray<string>;
const
  ForSentence = 'For want of a %s the %s was lost.';
  FinalSentence = 'And all for the want of a %s.';
var
  i, wordsLength: integer;
begin
  wordsLength := Length(FWords);
  SetLength(result, wordsLength);
  for i := pred(wordsLength) downto 0 do
  begin
    if (i = wordsLength - 1) then
      result[i] := Format(FinalSentence, [FWords[0]])
    else
      result[i] := Format(ForSentence, [FWords[i], FWords[i + 1]]);
  end;

end;
end.

