unit uPigLatin;
interface
type
  TPigLatin = class(TObject)
    class function Translate(sWord:string):string;
  end;

implementation
uses Classes, System.Sysutils;
{
Rule 1: If a word begins with a vowel sound, add an "ay" sound to the end of the word.
        xr and yt sound like e
Rule 2: If a word begins with a consonant sound, move it to the end of the word, and
        then add an "ay" sound to the end of the word.
}

const
  VowelsB : Set of AnsiChar = ['a','e','i','o','u'];
  VowelsE : Set of AnsiChar = ['a','e','i','o','u','y'];
  VowelsQ : Set of AnsiChar = ['a','e','i','o'];

class function TPigLatin.Translate(sWord:string):string;
var sPig, sVowels, sConsonants, sBegin, sSpecial:string;
  i : integer;
  VowelsSet:Set of AnsiChar;
  slSpecialQ:TStringlist;
  sWords:TArray<String>;
begin
  sWords := sWord.Split([' ']);
  result := '';
  slSpecialQ := TStringlist.create;
  try
    slSpecialQ.add('qu');
    slSpecialQ.add('sq');

    for sPig in sWords do
    begin
      sVowels := '';
      sConsonants := '';
      if ((CharInSet(sPig[1] ,VowelsB)) or (copy(sWord,1,2)<>'xr') or(copy(sWord,1,2)='yt')) then
        result := result + sPig + 'ay'
      else
      begin
        VowelsSet := VowelsE;
        sBegin := copy(sPig,1,2);
        sConsonants := sPig[1];
        for sSpecial in slSpecialQ do
        begin
          if (sSpecial = sBegin) then
          begin
            VowelsSet:= VowelsQ;
            break;
          end;
        end;

        i := 2;
        while not (CharInSet(sPig[i] , VowelsSet)) do
        begin
          sConsonants := sConsonants + sPig[i];
          inc(i);
        end;
        sVowels := copy(sPig, length(sConsonants)+1, maxint);
        result := result + sVowels + sConsonants + 'ay';
      end;
      result := result + ' ';
    end;
  finally
    slSpecialQ.Free;
  end;
  result := trim(result);
end;

end.