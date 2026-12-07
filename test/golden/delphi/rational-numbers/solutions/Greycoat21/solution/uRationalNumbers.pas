unit uRationalNumbers;

interface

type
  TFraction = record
  private
    FNumerator: Integer;
    FDenominator: Integer;
  public
    constructor CreateFrom(const Numerator, Denominator: Integer);
    function Reduced: TFraction;

    // Unary operators
    class operator Negative(Frac: TFraction): TFraction;
    // Binary operators
    class operator Add(Frac1, Frac2: TFraction): TFraction;
    class operator Subtract(Frac1, Frac2: TFraction): TFraction;
    class operator Multiply(Frac1, Frac2: TFraction): TFraction;
    class operator Multiply(Frac1: TFraction; Factor: Integer): TFraction;
    class operator Divide(Frac1, Frac2: TFraction): TFraction;
    class operator Divide(Numerator: Integer; Frac2: TFraction): TFraction;
    class operator Divide(Frac1: TFraction; Denominator: Integer): TFraction;
    // Type casts
    class operator Implicit(Frac: TFraction): string; static;
    class operator Implicit(Frac: TFraction): Double; static;
    class operator Implicit(Value: Double): TFraction; static;
  end;

function Abs(Frac: TFraction): TFraction; overload;

implementation

uses
  SysUtils, Math;

function Abs(Frac: TFraction): TFraction; overload;
var
  Numerator, Denominator: Integer;
begin
  Numerator   := System.Abs(Frac.FNumerator);
  Denominator := System.Abs(Frac.FDenominator);

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

{ TFraction }

constructor TFraction.CreateFrom(const Numerator, Denominator: Integer);

  function IsCommonDivisor(const Divisor, Value1, Value2: Integer): Boolean;
  begin
  Result := (Value1 mod Divisor = 0)
        and (Value2 mod Divisor = 0);
  end;

  procedure RemoveCommonDivisors(var Numerator, Denominator: Integer);
  var
    i: Integer;
  begin
    i := 2;
    while i <= Max(Numerator, Denominator) do
      if IsCommonDivisor(i, Numerator, Denominator) then begin
        Numerator   := Numerator div i;
        Denominator := Denominator div i;
      end else
        Inc(i);
  end;

  procedure AdjustNegativeSign(var Numerator, Denominator: Integer);
  begin
    //  (a / -b) => (-a / b)
    // (-a / -b) => (a / b)
    if (Denominator < 0) then begin
      Numerator   := -Numerator;
      Denominator := -Denominator;
    end;
  end;

begin
  FNumerator   := Numerator;
  FDenominator := Denominator;

  RemoveCommonDivisors(FNumerator, FDenominator);
  AdjustNegativeSign(FNumerator, FDenominator);
end;

class operator TFraction.Negative(Frac: TFraction): TFraction;
begin
  Result := TFraction.CreateFrom(
    -Frac.FNumerator,
     Frac.FDenominator);
end;

function TFraction.Reduced: TFraction;
begin
  Result := Self;
end;

class operator TFraction.Add(Frac1, Frac2: TFraction): TFraction;
var
  Numerator, Denominator: Integer;
begin
  Numerator   :=
    (Frac1.FNumerator * Frac2.FDenominator) +
    (Frac2.FNumerator * Frac1.FDenominator);
  Denominator := Frac1.FDenominator * Frac2.FDenominator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Subtract(Frac1, Frac2: TFraction): TFraction;
var
  Numerator, Denominator: Integer;
begin
  Numerator   :=
    (Frac1.FNumerator * Frac2.FDenominator) -
    (Frac2.FNumerator * Frac1.FDenominator);
  Denominator := Frac1.FDenominator * Frac2.FDenominator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Multiply(Frac1: TFraction; Factor: Integer): TFraction;
var
  Numerator, Denominator: Integer;
begin
  Numerator   := Frac1.FNumerator * Factor;
  Denominator := Frac1.FDenominator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Multiply(Frac1, Frac2: TFraction): TFraction;
var
  Numerator, Denominator: Integer;
begin
  Numerator   := Frac1.FNumerator * Frac2.FNumerator;
  Denominator := Frac1.FDenominator * Frac2.FDenominator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Divide(Frac1, Frac2: TFraction): TFraction;
var
  Numerator, Denominator: Integer;
begin
  Numerator   := Frac1.FNumerator * Frac2.FDenominator;
  Denominator := Frac1.FDenominator * Frac2.FNumerator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Divide(Frac1: TFraction; Denominator: Integer): TFraction;
var
  Numerator: Integer;
begin
  Numerator   := Frac1.FNumerator;
  Denominator := Frac1.FDenominator * Denominator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Divide(Numerator: Integer; Frac2: TFraction): TFraction;
var
  Denominator: Integer;
begin
  Numerator   := Numerator * Frac2.FDenominator;
  Denominator := Frac2.FNumerator;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Implicit(Value: Double): TFraction;

  procedure IncreaseMagnitude(var Value: Integer);
  begin
    if Value >= 0 then
      Inc(Value)
    else
      Dec(Value);
  end;

var
  Numerator, Denominator: Integer;
  ApproxValue: Double;
begin
  // Initialize variables
  if Value >= 0 then
    Numerator := 0
  else
    Numerator := -1;

  Denominator := 1;

  ApproxValue := Numerator / Denominator;

  // Get the numerator and denominator for a fraction that will resolve to Value
  while ApproxValue <> Value do begin

    if System.Abs(ApproxValue) < System.Abs(Value) then
      IncreaseMagnitude(Numerator)
    else if System.Abs(ApproxValue) > System.Abs(Value) then
      IncreaseMagnitude(Denominator);

    ApproxValue := Numerator / Denominator;
  end;

  Result := TFraction.CreateFrom(Numerator, Denominator);
end;

class operator TFraction.Implicit(Frac: TFraction): string;
begin
  Result := Format('%d/%d', [Frac.FNumerator, Frac.FDenominator]);
end;

class operator TFraction.Implicit(Frac: TFraction): Double;
begin
  Result := Frac.FNumerator / Frac.FDenominator;
end;

end.
