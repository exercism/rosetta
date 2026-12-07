unit uPigLatin;

interface

type
  TPigLatin = class
  public
    class function Translate(Phrase: string): string;
  private
    class function Convert(Word: string): string;
  end;

implementation

uses
  SysUtils;

{ TPigLatin }

const
  Letter = ['a'..'z'];
  Vowel = ['a', 'e', 'i', 'o', 'u'];
  Consonant = Letter - Vowel;
  Vowelish = ['x', 'y'];

class function TPigLatin.Convert(Word: string): string;
const
  PigTail = 'ay';
var
  Int: Integer;
  Chr, PrvChr: Char;
begin
  Int := 1;
  Chr := Word[Int];
  if CharInSet(Chr, Vowel)
  or (CharInSet(Chr, Vowelish)
    and CharInSet(Word[2], Consonant))
  then
    Exit(Word + PigTail);

  Result := Word;
  while not CharInSet(Chr, Vowel)
  or (CharInSet(PrvChr, ['q']) and CharInSet(Chr, ['u']))
  do begin

    if (CharInSet(PrvChr, Consonant - ['y']) and CharInSet(Chr, ['y'])) then
      Break;

    Result := Result.Replace(Chr, '', [rfIgnoreCase]);
    Result := Result + Chr;

    PrvChr := Chr;
    Inc(Int);
    Chr := Word[Int];

  end;

  Result := Result + PigTail;

end;

class function TPigLatin.Translate(Phrase: string): string;
var
  Word: string;
  Translation: array of string;
begin
  Translation := [];
  for Word in Phrase.Split([' ']) do
    Translation := Translation + [Convert(Word)];

  Result := string.Join(' ', Translation);
end;

end.