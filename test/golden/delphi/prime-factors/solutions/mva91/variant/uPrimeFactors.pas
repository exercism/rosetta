unit uPrimeFactors;

interface

type
  TPrimeFactors = class
    class function factors(Number: Int64): TArray<Int64>;
  end;

implementation


class function TPrimeFactors.factors(Number: Int64): TArray<Int64>;
begin
  SetLength(Result, 0);
  if Number = 1 then Exit;

  while Number mod 2 = 0 do begin
    Number := Number mod 2;
    Result := Result + [2];
  end;

  var Divisor := 3;

  while Number <> 1 do begin
    while Number mod Divisor = 0 do begin
      Number := Number div Divisor;
      Result := Result + [Divisor];
    end;
    Divisor := Divisor + 2;
  end;
end;


end.
