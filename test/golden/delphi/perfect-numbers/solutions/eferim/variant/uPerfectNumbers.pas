unit uPerfectNumbers;

interface

uses System.SysUtils;

type

  ENotNaturalNumber = class(Exception);

  TNumberTypes = (Deficient, Perfect, Abundant);

  PerfectNumber = class
  private
    class function AliquotSum(Anum : integer) : integer;
  public
    class function Classify(ANum : integer) : TNumberTypes;
  end;

implementation

{ PerfectNumber }

class function PerfectNumber.AliquotSum(Anum: integer): integer;
var
  i: integer;
begin
  Result := 0;
  for i := 1 to Anum div 2 do
    if anum mod i <> 0 then
      Result := Result + i;
end;

class function PerfectNumber.Classify(ANum : integer) : TNumberTypes;
var LAS : integer;
begin
  if ANum < 1 then
    Raise ENotNaturalNumber.Create('Classification is only possible for natural numbers.');
  result := Deficient;
  LAS := AliquotSum(ANum);
  if LAS > ANum then
    Result := Abundant;
  if LAS = ANum  then
    Result := Perfect;

end;

end.
