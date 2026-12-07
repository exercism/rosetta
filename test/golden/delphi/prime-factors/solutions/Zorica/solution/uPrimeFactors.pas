unit uPrimeFactors;

interface

uses
  System.Generics.Collections;

type
  TPrimeFactors = class
    class function Factors(ANum : Int64) : Tarray<Int64>;
  end;

implementation

class function TPrimeFactors.Factors(ANum : Int64) : Tarray<Int64>;
var L: Int64;
     LFactors : TList<Int64>;
  I: Int64;
begin
  LFactors := TList<Int64>.Create;
  L := anum;
  i := 2;
  while L >= i do
  begin
    while L mod i = 0 do
    begin
      LFactors.Add(i);
      L := L div i;
    end;
    inc(i);
  end;
  Result := LFactors.ToArray;
end;

end.
