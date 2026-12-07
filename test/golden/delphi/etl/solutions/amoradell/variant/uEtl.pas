unit uETL;

interface
uses
  System.Generics.Collections;

type

  TDictOld = TDictionary<integer, TList<string>>;
  TDictNew = TDictionary<string, integer>;

  ETL = class
    class function Transform(dOld: TDictOld): TDictNew;
  end;


implementation
uses
  System.SysUtils;

class function ETL.Transform(dOld: TDictOld): TDictNew;
const
  ScrabbleLetters: integer = 27;
var
  dNew: TDictNew;
  pairOld: TPair<integer, TList<string>>;
  iLetterValue:integer;
  sLetter:string;
begin
  dNew := TDictNew.Create(ScrabbleLetters);
  try
    for pairOld in dOld do
    begin
      iLetterValue := pairOld.Key;
      for sLetter in pairOld.Value do
        dNew.Add(LowerCase(sLetter), iLetterValue);
    end;
  finally
    result := dNew;
  end;
end;

end.