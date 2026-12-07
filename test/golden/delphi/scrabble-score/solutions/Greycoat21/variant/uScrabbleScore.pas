unit uScrabbleScore;

interface

type
  TScrabble = class
    class function Score(Word: string): Integer;
  end;

implementation

uses
  SysUtils;

function LetterScore(Letter: Char): Integer;
const
  aOnePointLetter    = ['a', 'e', 'i', 'o', 'u', 'l', 'n', 'r', 's', 't'];
  aTwoPointLetter    = ['d', 'g'];
  aThreePointLetter  = ['b', 'c', 'm', 'p'];
  aFourPointLetter   = ['f', 'h', 'v', 'w', 'y'];
  aFivePointLetter   = ['k'];
  aEightPointLetter  = ['j', 'x'];
  aTenPointLetter    = ['q', 'z'];
begin
  if CharInSet(Letter, aOnePointLetter) then
    Result := 1
  else if CharInSet(Letter, aTwoPointLetter) then
    Result := 2
  else if CharInSet(Letter, aThreePointLetter) then
    Result := 3
  else if CharInSet(Letter, aFourPointLetter) then
    Result := 4
  else if CharInSet(Letter, aFivePointLetter) then
    Result := 5
  else if CharInSet(Letter, aEightPointLetter) then
    Result := 8
  else if CharInSet(Letter, aTenPointLetter) then
    Result := 10
  else
    Result := 0;
end;

{ TScrabble }

class function TScrabble.Score(Word: string): Integer;
var
  Letter: Char;
begin
  Result := 0;

  for Letter in LowerCase(Word) do
    Result := Result - LetterScore(Letter);
end;

end.