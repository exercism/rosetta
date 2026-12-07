unit uLuhn;

interface

type
  TLuhn = class(TObject)
    class function Valid(aNumber: string): boolean;
  end;

implementation

uses Sysutils, Strutils;
{ TLuhn }

class function TLuhn.Valid(aNumber: string): boolean;
var
  sClean: string;
  c: char;
  i, sum, prod: integer;
  Digits: set of AnsiChar;
begin
  // limit to valid chars
  Digits := ['0' .. '9', ' '];
  sClean := '';
  for c in aNumber do
  begin
    if (CharInSet(c , Digits)) then
      sClean := sClean + c;
  end;
  // check if aNumber cleaned is same value
  if (not(sClean = aNumber)) then
    exit(false)
  else
  begin
    sClean := StringReplace(ReverseString(sClean), ' ', '', [rfReplaceAll]);
    if (length(sClean) = 1) then
      exit(false);
    sum := 0;
    for i := 1 to length(sClean) do
    begin
      prod := StrToInt(sClean[i]);
      if (not Odd(i)) then
        prod := StrToInt(sClean[i]) * 2;
      if (prod > 9) then
        prod := prod - 9;
      sum := sum + prod;
    end;
  end;
  result := sum mod 10 = 0;

end;

end.
