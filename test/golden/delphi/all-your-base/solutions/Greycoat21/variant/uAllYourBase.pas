unit uAllYourBase;

interface

type
  TDigit  = Integer;
  TNumber = TArray<Integer>;

  TBase = class
  private
    class procedure ValidateArguments(
      SrcBase: Integer;
      Number:  TNumber;
      DstBase: Integer);
  public
    class function Rebase(
      SrcBase: Integer;
      Number:  TNumber;
      DstBase: Integer): TNumber;
  end;

implementation

uses
  SysUtils, Math;

{ TBase }

//------------------------------------------------------------------------------
class function TBase.Rebase(
  SrcBase: Integer;
  Number:  TNumber;
  DstBase: Integer): TNumber;
var
  Digit: TDigit;
  Value, Multiplicand, i: Integer;
begin
  ValidateArguments(SrcBase, Number, DstBase);

  // Convert from SrcBase to base 10
  Value := 0;
  for i := Low(Number) to High(Number) do begin
    Multiplicand := Trunc(Power(SrcBase, i));
    Digit := Number[High(Number) - i];
    Value := Value + (Digit * Multiplicand);
  end;

  // Convert from base 10 to DstBase
  Result := [];
  repeat
    Digit  := Value mod DstBase;
    Result := [Digit] + Result;
    Value  := Value div DstBase;
  until Value = 0;
end;
//------------------------------------------------------------------------------
class procedure TBase.ValidateArguments(
  SrcBase: Integer;
  Number: TNumber;
  DstBase: Integer);

  procedure ValidateBase(Base: Integer; BaseCode: string);
  begin
    if Base <= 2 then
      raise EArgumentOutOfRangeException.Create(
        BaseCode + ' base must be >= 2');
  end;

  procedure ValidateNumber(SrcBase: Integer; Number:  TNumber);

    procedure ValidateDigit(SrcBase: Integer; Digit: TDigit);
    begin
      if (0 > Digit) or (Digit >= SrcBase) then
        raise EArgumentOutOfRangeException.Create(
          'all digits must satisfy 0 <= d < input base');
    end;

  var
    Digit: TDigit;
  begin
    for Digit in Number do
      ValidateDigit(SrcBase, Digit);
  end;

const
  sSrc = 'input';
  sDst = 'output';
begin
  ValidateBase(SrcBase, sSrc);
  ValidateBase(DstBase, sDst);
  ValidateNumber(SrcBase, Number);
end;
//------------------------------------------------------------------------------
end.
