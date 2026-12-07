unit uNthPrime;

interface

uses
  System.Math, System.SysUtils;

type
  EArgumentOutOfRangeException = class(Exception);

function NthPrime(Number: Integer): Integer;

implementation

function Sieve(Candidate: Integer): Boolean;
var
  Factor: Integer;
begin
  // Since primes are rare, default to non-prime
  Result := False;

  // A prime number must be a positive integer greater than one. If the
  // candidate number doesn't meet this criterion, leave early.
  if Candidate < 2 then
    exit;

  // If Candidate is two, we can short cut here, since two is the first prime,
  // and is also the only even prime.
  if Candidate = 2 then
    begin
      Result := True;

      exit;
    end;

  // Three is the first odd prime, so we start there
  Factor := 3;

  // We only need to check 3..Sqrt(Candidate). As part of this we need to
  // for Candidate to be a real number for Sqrt().
  while Factor <= Trunc(Sqrt(Candidate * 1.0)) do
    begin
      // Is this factor a prime factor?
      if Candidate mod Factor = 0 then
        // This factor is a factor for Candidate, so Candidate isn't prime.
        Exit;

      // Try the next possible factor
      Inc(Factor, 2);
    end;

  // If we got this far, Candidate is prime
  Result := True;
end;

function NthPrime(Number: Integer): Integer;
var
  Count: Integer;
  Current: Integer;
begin
  // The count of primes must be a positive integer.
  if Number < 1 then
    raise EArgumentOutOfRangeException.Create('there is no zeroth prime');

  // We handle the first prime differently than all others. The first prime is
  // two, which is also the only even prime.
  if Number = 1 then
    begin
      Result := 2;

      Exit;
    end;

  // We already know the first prime, so we set the count to one. This is done
  // to simplify the code in the loop.
  Count := 1;

  // Set the current candidate to start at one
  Current := 1;

  // We need to keep looping until we find the correct prime
  while Count < Number do
    begin
      // Since we know all remaining primes are odd, we move to the
      // next odd candidate
      Inc(Current, 2);

      // Is the current candidate prime?
      if Sieve(Current) then
        // Yes - increment the count of primes
        Inc(Count);
    end;

  // We found the correct prime, so return it
  Result := Current;
end;

end.
