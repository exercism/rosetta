unit uScrabbleScore;

interface
type
  TScrabble = class
    class function Score(aWord:string):integer;
  end;

implementation
uses
  System.Generics.Collections, System.SysUtils;
{ TScrabble }

class function TScrabble.Score(aWord: string): integer;
var EnglishMap :  TDictionary<string, integer>;
letter : char;
begin
  result :=0  ;
  EnglishMap := TDictionary<string, integer>.Create;
  EnglishMap.Add('a',1); EnglishMap.Add('b',3);  EnglishMap.Add('c',3);
  EnglishMap.Add('d',2); EnglishMap.Add('e',1);  EnglishMap.Add('f',4);
  EnglishMap.Add('g',2); EnglishMap.Add('h',4);  EnglishMap.Add('i',1);
  EnglishMap.Add('j',8); EnglishMap.Add('k',5);  EnglishMap.Add('l',1);
  EnglishMap.Add('m',3); EnglishMap.Add('n',1);  EnglishMap.Add('o',1);
  EnglishMap.Add('p',3); EnglishMap.Add('q',10); EnglishMap.Add('r',1);
  EnglishMap.Add('s',1); EnglishMap.Add('t',1);  EnglishMap.Add('u',1);
  EnglishMap.Add('v',4); EnglishMap.Add('w',4);  EnglishMap.Add('x',8);
  EnglishMap.Add('y',4); EnglishMap.Add('z',10);
  for letter in aWord do
    result := result - EnglishMap[Lowercase(letter)];
end;

end.
