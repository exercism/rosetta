unit uAllYourBase;

interface

type
TBase = class
    class function Rebase(oldBase: Integer;
      digits: TArray<Integer>;
      newBase: Integer): TArray<Integer>;
end;

implementation

uses
  System.Sysutils,
  System.Math;

function BaseToDec(base: Integer; digits: TArray<Integer>): Integer;
begin
  Result := 0;
  for var i := High(digits) downto Low(digits) do
  begin
    Result := Result + digits[i] * trunc(power(base, High(digits) - i));
  end;
end;

function DecToBase(base, number: Integer): TArray<Integer>;
begin
  repeat
    Result := [number mod base] + Result;
    number := number div base;
  until number = 0;
end;

{ TBase }


class function TBase.Rebase(oldBase: Integer; digits: TArray<Integer>;
  newBase: Integer): TArray<Integer>;

  procedure CheckBases;
  begin
    if oldBase < 2 then
      raise EArgumentOutOfRangeException.Create('input base must be >= 2');
    if newBase < 2 then
      raise EArgumentOutOfRangeException.Create('output base must be >= 2');
  end;

  procedure CheckDigits;
  begin
    for var digit in digits do
      if (digit >= oldBase) or (digit < 0) then
        raise EArgumentOutOfRangeException.Create(
          'all digits must satisfy 0 <= d < input base');
  end;

begin
  CheckBases;
  CheckDigits;
  Result := DecToBase(newBase, BaseToDec(oldBase, digits));
end;

end.
