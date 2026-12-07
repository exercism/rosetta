unit uRomanNumerals;

interface

uses System.Sysutils;

type
  arabicNumeral = record helper for integer
    function ToRoman : string;
  end;

implementation

{ arabicNumeral }

function arabicNumeral.ToRoman: string;

  function Calc(AInp: integer) : string;
  begin
    case AInp of
      1000..3999 : Result := 'M' + Calc(AInp - 1000);
      900 .. 999 : Result := 'CM' + Calc(AInp - 900);
      500 .. 899 : Result := 'D' + Calc(AInp - 500);
      400 .. 499 : Result := 'CD' + Calc(AInp - 400);
      100 .. 399 : Result := 'C' + Calc(AInp - 100);
       90 ..  99 : Result := 'XC' + Calc(AInp - 90);
       50 ..  89 : Result := 'L' + Calc(AInp - 50);
       40 ..  49 : Result := 'XL' + Calc(AInp - 40);
       10 ..  39 : Result := 'X' + Calc(AInp - 10);
               9 : Result := 'IX' + Calc(AInp - 9);
        5 ..   8 : Result := 'V' + Calc(AInp - 5);
               4 : Result := 'IV' + Calc(AInp - 4);
        1 ..   3 : Result := 'I' + Calc(AInp - 1);
    end;
  end;

begin
  if (self > 3999) and (Self < 1)  then
    exit ('');
  Result := Calc(Self);
end;



end.
