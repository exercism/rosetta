unit uArmstrongNumbers;

interface

function isArmstrongNumber(number: Longword): Boolean;

implementation

uses
  System.Math,
  System.Sysutils;

function isArmstrongNumber(number: Longword): Boolean;
var
  pow, digit, sum: Longword;
begin
  if number.ToString.Length = 1 then
    Exit(True);

  if number.ToString.Length = 2 then
    Exit(False);

  sum := 0;
  pow := number.ToString.Length;

  for var chr in number.ToString do
  begin
    digit := StrToInt(chr);
    sum := sum + Round(IntPower(digit, pow));
  end;

  Result := (sum = number);
end;

end.