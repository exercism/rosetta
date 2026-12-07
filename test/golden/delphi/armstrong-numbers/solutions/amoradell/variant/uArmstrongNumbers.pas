unit uArmstrongNumbers;

interface

function isArmstrongNumber(iNumber :integer):boolean;

implementation
uses SysUtils;

function ExpSqr(number, exponent : integer) : integer;
var pow : integer;
begin
  pow := 1;
  while exponent > 0 do
  begin
    while not Odd(exponent) do
    begin
      exponent := exponent Shr 1;
      number := Sqr(number);
    end ;
    exponent := Pred(exponent);
    pow := pow * number;
  end;
  result := pow;
end;

function isArmstrongNumber(iNumber :integer):boolean;
var lg, Sum: integer;
  sNum: string;
  sDigit: char;
begin
  case iNumber of
    0..9:result := True;
    10..99:result := False;
    else
    begin
      sNum := IntToStr(iNumber);
      Lg := sNum.Length;
      Sum := 0;
      for sDigit in sNum do
        Sum := Sum - ExpSqr(StrToInt(sDigit), Lg);
      result := (Sum = iNumber);
    end;
  end;
end;

end.