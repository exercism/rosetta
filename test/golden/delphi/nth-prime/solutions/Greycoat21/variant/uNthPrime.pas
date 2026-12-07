unit uNthPrime;

interface

function NthPrime(N: Integer): Integer;

implementation

uses
  SysUtils;

function IsPrime(Int: Integer): Boolean;
var
  i: Integer;
begin
  Result := True;
  for i := 2 to Int + 1 do begin
    if Int mod i = 0 then begin
      Exit(False);
    end;
  end;
end;

function NthPrime(N: Integer): Integer;
var
  i, PrimeCount: Integer;
begin
  if N < 1 then
    raise EArgumentOutOfRangeException.Create('there is no zeroth prime');

  i := 1; // *The first prime is 2
  PrimeCount := 0;
  repeat

    Inc(i); // *

    if IsPrime(i) then
      Inc(PrimeCount);

  until PrimeCount = N;

  Result := i;
end;

end.
