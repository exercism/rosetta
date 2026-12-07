unit uIsogram;

interface

function isIsogram(aSentence: string): boolean;

implementation

uses System.Classes, System.sysutils, System.Generics.Collections, System.Character;

function isIsogram(aSentence: string): boolean;
var
  slSentence: TList<char>;
  I: integer;
  c: Char;
  cleanSentence: string;
begin
  aSentence := LowerCase(aSentence);
  slSentence := TList<char>.Create();
  try
    cleanSentence := '';
    for I := Low(aSentence) to High(aSentence) do
    begin
      c :=  aSentence[i];
      if (c.IsLetter) then
      begin
        cleanSentence := cleanSentence + c;
        if slSentence.Contains(c) then
          Exit(False);
        slSentence.Add(c);
      end;
    end;
    result := (Length(cleanSentence) = slSentence.Count);
  finally
    slSentence.Free;
  end;
end;

end.

