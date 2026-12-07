unit uPrimeFactors;

interface

type
  TInt      = Int64;
  TIntArray = TArray<TInt>;

  TPrimeFactors = class(TObject)
    class function Factors(Value: TInt): TIntArray;
  end;

implementation

{ TPrimeFactors }

class function TPrimeFactors.Factors(Value: TInt): TIntArray;
var
  i: TInt;
begin
  Result   := [];
  for i := 2 to Value do
    while (Value mod i = 0) do // Value has factor?
    begin
      Value  := Value div i;   // Remove factor from Value
      Result := Result + [i];  // Add factor to Result

      if Value = 1 then        // Exit when finished factoring
        Exit;
    end;
end;

end.
