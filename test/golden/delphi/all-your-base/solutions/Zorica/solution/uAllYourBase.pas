unit uAllYourBase;

interface

uses
  System.SysUtils,System.Generics.Collections, System.math;

type
  EArgumentOutOfRangeException = class(Exception);

  TBase = class
  public
    class function Rebase(AInpBase : Integer; ADigits : TArray<Integer>; AOutBase : integer) : TArray<Integer>;
  end;

implementation

{ TBase }

class function TBase.Rebase(AInpBase : Integer; ADigits : TArray<Integer>; AOutBase : integer): TArray<Integer>;
var
  i: Integer;
  Dig : Integer;
  a : TList<integer>;
begin
  if AOutBase < 2 then
    raise EArgumentOutOfRangeException.Create('output base must be >= 2');
  if not (AInpBase >= 2) then
    raise EArgumentOutOfRangeException.Create('input base must be >= 2');
  dig := 0;
  for I := low(ADigits) to high(ADigits) do
  begin
    if (ADigits[i] < 0) or (ADigits[i] >= AInpBase)  then
    raise EArgumentOutOfRangeException.Create('all digits must satisfy 0 <= d < input base');
    Dig := Round(dig + ADigits[i] * Power(AInpBase, (High(ADigits)- i)));
  end;
  if (Length(ADigits) = 0) or (dig = 0)  then
  begin
    Result := [0];
    exit
  end;
  a := TList<Integer>.Create;
  while dig > 0 do
  begin
    a.Add(dig mod AOutBase);
    dig := dig div AOutBase;
  end;
  a.Reverse;
  Result := a.ToArray;
end;

end.
