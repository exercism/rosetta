unit uSieve;

interface
uses System.Generics.Collections;
type
  TSieve = class
    class function Primes(aNumber: integer): TArray<integer>;
  end;
implementation

{ TPrimes }

class function TSieve.Primes(aNumber: integer): TArray<integer>;
var
  aPrimes, aComposites: TList<integer>;
  i, j: integer;
begin
  aPrimes := TList<integer>.Create;
  aComposites := TList<integer>.Create;
  try
    for I := 2 to aNumber do
      for j := i to aNumber do
        aComposites.Add(i + j);

    for I := 2 to aNumber do
    begin
      if not aComposites.Contains(i) then
        aPrimes.Add(i);
    end;

    result := aPrimes.ToArray;

  finally
    aPrimes.Free;
    aComposites.Free;
  end;
end;

end.

