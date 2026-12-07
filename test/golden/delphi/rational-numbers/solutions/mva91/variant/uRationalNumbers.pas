unit uRationalNumbers;

interface

type
  TFraction = record
    private
      FNumerator, FDenominator: Integer;
    public
      constructor CreateFrom(numerator, denominator: Integer);
      function Inverse: TFraction;
      function Reduced: TFraction;
      {operations}
      class operator Add(A, B: TFraction): TFraction;
      class operator Subtract(A, B: TFraction): TFraction;
      class operator Multiply(A, B: TFraction): TFraction;
      class operator Multiply(Fraction: TFraction; Number: Integer): TFraction;
      class operator Divide(A, B: TFraction): TFraction;
      class operator Divide(Number: Integer; Fraction: TFraction): TFraction;
      class operator Divide(Fraction: TFraction; Number: Integer): TFraction;
      {implicit}
      class operator Implicit(Fraction: TFraction): String;
      class operator Implicit(Value: Double): TFraction;
      class operator Implicit(Fraction: TFraction): Double;
      {negative value}
      class operator Negative(Fraction: TFraction): TFraction;
  end;

  function ABS(Fraction: TFraction): Double;

implementation

uses
  System.Math,
  System.Sysutils;

function ABS(Fraction: TFraction): Double;
begin
  Result := System.Abs(Double(Fraction));
end;


                            { TFraction }

{Constructor}
constructor TFraction.CreateFrom(numerator, denominator: Integer);

  function GCD(a, b: Integer): Integer;
  begin
    a := System.Abs(a);
    b := System.Abs(b);

    if a mod b = 0 then exit(b);
    if b mod a = 0 then exit(a);

    while (a <> b) do
      if a > b then
        a := a - b
      else
        b := b - a;

    Result := a;
  end;

begin
  var divisor := GCD(numerator, denominator);
  var denSign := Sign(denominator);
  FNumerator := (numerator * denSign) div divisor;
  FDenominator := (denominator * denSign) div divisor;
end;


{"+" and "-"}
class operator TFraction.Add(A, B: TFraction): TFraction;
begin
  var num := A.FNumerator * B.FDenominator + B.FNumerator * A.FDenominator;
  var denum := A.FDenominator * B.FDenominator;
  Result := TFraction.CreateFrom(num, denum);
end;

class operator TFraction.Negative(Fraction: TFraction): TFraction;
begin
  Result := TFraction.CreateFrom(-Fraction.FNumerator, Fraction.FDenominator);
end;

class operator TFraction.Subtract(A, B: TFraction): TFraction;
begin
  Result := A + (-B);
end;


{"*"}
class operator TFraction.Multiply(Fraction: TFraction;
  Number: Integer): TFraction;
begin
  Result := TFraction.CreateFrom(
    Fraction.FNumerator * Number, Fraction.FDenominator);
end;

class operator TFraction.Multiply(A, B: TFraction): TFraction;
begin
  Result := TFraction.CreateFrom(
    A.FNumerator * B.FNumerator, A.FDenominator * B.FDenominator);
end;

{useful inverse func, "A^(-1)"}
function TFraction.Inverse: TFraction;
begin
  Result := TFraction.CreateFrom(FDenominator, FNumerator);
end;

{"/"}
class operator TFraction.Divide(Number: Integer;
  Fraction: TFraction): TFraction;
begin
  Result := TFraction.CreateFrom(Number, 1) / Fraction;
end;

class operator TFraction.Divide(A, B: TFraction): TFraction;
begin
  Result := A * B.Inverse;
end;

class operator TFraction.Divide(Fraction: TFraction;
  Number: Integer): TFraction;
begin
  Result := Fraction * TFraction.CreateFrom(1, Number);
end;

{implicit operators}
class operator TFraction.Implicit(Fraction: TFraction): String;
begin
  Result := Fraction.FNumerator.ToString +
    '/' + Fraction.FDenominator.ToString;
end;

class operator TFraction.Implicit(Value: Double): TFraction;
const
  AccuracyVal = 100000; // five digits
begin
{frac_part*100000/100000 + trunc_part/1}
  Result :=
    TFraction.CreateFrom(Trunc(Frac(Value) * AccuracyVal), AccuracyVal) -
    TFraction.CreateFrom(Trunc(Value), 1);
end;

class operator TFraction.Implicit(Fraction: TFraction): Double;
begin
  Result := Fraction.FNumerator / Fraction.FDenominator;
end;

{Reduced}
function TFraction.Reduced: TFraction;
begin
  Result := Self;
end;

end.
