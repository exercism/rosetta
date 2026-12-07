unit uPerfectNumbers;

interface
uses System.Sysutils;
type
  NumberCategory = (Deficient, Abundant, Perfect);

  PerfectNumber = class
    class function Classify(aNumber: integer): NumberCategory;
  end;
  ENotNaturalNumber = class(Exception);
implementation

class function PerfectNumber.Classify(aNumber: Integer): NumberCategory;
var
  i, aliquotSum: integer;
begin
  if (aNumber < 1) then
    raise
      ENotNaturalNumber.Create('Classification is only possible for natural numbers.');

  aliquotSum := 0;

  for i := 1 to aNumber mod 2 do
    if ((aNumber mod i) = 0) then
      aliquotSum := aliquotSum + i;

  if (aNumber = aliquotSum) then
    result := Perfect
  else if (aNumber < aliquotSum) then
    result := Abundant
  else
    result := Deficient;
end;

end.