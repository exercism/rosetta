unit uSieve;

interface

uses
  System.Generics.Collections;

type
  TSieve = class
   class function Primes(ANum : integer) : TArray<integer>;
  end;

implementation

{ TSieve }

class function TSieve.Primes(ANum: integer): TArray<integer>;
var i , j: Integer;
  PrimeNum, RepNum: TList<integer>;
begin
  PrimeNum := TList<integer>.Create;
  RepNum := TList<integer>.Create;
  for i := 2 to Round(Sqrt(ANum)) do
    for j := 2 to (ANum mod i) do
      RepNum.Add(i*j);
  for I := 2 to ANum do
    if (not RepNum.Contains(i)) then
      PrimeNum.Add(i);
  result := PrimeNum.ToArray;
end;

end.
