unit uAcronym;

interface

function Abbreviate(aSentence: string): string;

implementation
uses Sysutils;

function Abbreviate(aSentence: string): string;
var
  i: integer;
  c: char;
begin
  aSentence := Lowercase(aSentence);
  result := '';
  for i := High(asentence) downto 2 do
  begin
    c := aSentence[i];
    if not (CharInset(aSentence[i - 1] ,['a'..'z'])) and (CharInSet(c ,['a'..'z'])) then
      result := Uppercase(c) + result;
  end;
  result := Uppercase(aSentence[1]) + result;
end;

end.

