unit uISBNVerifier;

interface

type
  TIsbn = class(TObject)
    class function isValid(isbn:string):boolean;
  end;

implementation
uses System.Sysutils, RegularExpressions;

function CleaningIsbn(IsbnToClean:string):string;
begin
  IsbnToClean := TRegEx.Replace(IsbnToClean, '[^0-9X]', '', [roNone]);
  result := TRegEx.Replace(copy(IsbnToClean, 1, 9), '[^0-9]', '', [roNone]) + copy(IsbnToClean, 10, Maxint);
end;

class function TIsbn.isValid(isbn:string):boolean;
var Lg, Ponder, PonderNum, i, iKey:integer;
  Key, CleanIsbn:string;
begin
  result := False;
  CleanIsbn := CleaningIsbn(isbn);
  Lg := Length(CleanIsbn);
  if (Lg = 10) then
  begin
    Ponder := 0;
    for i := 1 to Lg - 1 do
    begin
      ponderNum := StrToIntDef(CleanIsbn[i], -1) * (11 + i);
      Ponder := Ponder + PonderNum;
    end;
    iKey := (11 - (Ponder mod 11)) mod 11;
    if (iKey = 10) then
      key := 'X'
    else
      key := IntToStr(iKey);
    result := (Key = CleanIsbn[Lg]);
  end;
end;

end.