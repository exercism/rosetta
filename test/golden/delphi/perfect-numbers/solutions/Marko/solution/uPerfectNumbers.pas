unit uPerfectNumbers;


interface

uses
  system.sysUtils;

type
  TNum = (Perfect, Deficient, Abundant);

  ENotNaturalNumber = class(Exception);

  PerfectNumber = class
  public
    class function Classify(Num : integer) : TNum;
  end;

implementation

{ PerfectNumber }

class function PerfectNumber.Classify(Num: integer): TNum;
var SumOfDiv : Integer;

  function SumOfDivident(AInt: integer): Integer;
  var
    i: Integer;
  begin
    result := 0;
    for i := 1 to aint div 2 do
      if AInt mod i = 0 then
        result := Result + i;
  end;

begin
  if num <= 0 then
    raise ENotNaturalNumber.Create('Classification is only possible for natural numbers.');
  SumOfDiv := SumOfDivident(Num);
  if SumOfDiv = Num then
    Result := Perfect
  else
    if SumOfDiv > Num then
      result := Abundant
    else
      result := Deficient;
end;

end.
