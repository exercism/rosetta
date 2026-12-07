unit uSieve;

interface

type
  TSieve = class
    class function Primes(limit: Integer): TArray<Integer>;
  end;

implementation

uses
  System.Sysutils,
  System.Generics.Collections;

{ TSieve }

class function TSieve.Primes(Limit: Integer): TArray<Integer>;
var
  Numbers: TList<Integer>;
  Current: Integer;

  procedure FillNumbers;
  begin
    Numbers := TList<Integer>.Create;
    for var i := 2 to Limit do
      Numbers.Add(i);
  end;

  procedure RemoveNonprimes;
  begin
    var NonPrime := Current + Current;
    while NonPrime <= Limit do
    begin
      Numbers.Remove(NonPrime);
      NonPrime := NonPrime + Current;
    end;
  end;

begin
  if Limit < 2 then Exit;
  FillNumbers;
  repeat
    Current := Numbers.First;
    Result := Result + [Current];
    Numbers.Remove(Current);
    RemoveNonprimes;
  until Numbers.Count = 0;
  Numbers.DisposeOf;
end;

end.