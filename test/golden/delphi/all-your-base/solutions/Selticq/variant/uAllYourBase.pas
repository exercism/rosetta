unit uAllYourBase;

interface

type TBase = class
  public
    class function Rebase(BaseIn: Integer; Values: TArray<Integer>; BaseOut: Integer): TArray<Integer>;
  private
    class function GetHighestPower(Base, Number: Integer): Integer;
    class function GetNumber(Base: Integer; Values: TArray<Integer>): Integer;
    class procedure TestArguments(BaseIn, BaseOut: Integer; Values: TArray<Integer>);
end;

implementation

uses System.Math, System.SysUtils;

class function TBase.GetHighestPower(Base, Number: Integer): Integer;
begin
  Result := 0;
  while Power(Base, Result) <= Number do
    Inc(Result);
  if (Power(Base, Result) > Number) then
    Dec(Result);
end;

class function TBase.GetNumber(Base: Integer; Values: TArray<Integer>): Integer;
begin
  Result := 0;
  for var I := Low(Values) to High(Values) do
    Inc(Result, Values[I] * Round(Power(Base, High(Values) - I)));
end;

class function TBase.Rebase(BaseIn: Integer; Values: TArray<Integer>; BaseOut: Integer): TArray<Integer>;
var
  Number, HighestPower: Integer;
begin
  TestArguments(BaseIn, BaseOut, Values);
  Number := GetNumber(BaseIn, Values);
  if Number = 0 then
    begin
        Result := [0];
        Exit;
    end;
  HighestPower := GetHighestPower(BaseOut, Number);
  for var I := HighestPower downto 0 do
    begin
      SetLength(Result, Length(Result) + 1);
      Result[High(Result)] := 0;
      while Number >= Power(BaseOut, I) do
        begin
          Inc(Result[High(Result)]);
          Dec(Number, Round(Power(BaseOut, I)));
        end;
    end;
end;

class procedure TBase.TestArguments(BaseIn, BaseOut: Integer; Values: TArray<Integer>);
begin
  if (BaseIn < 2) or (BaseOut < 2) then
    raise EArgumentOutOfRangeException.Create('input base must be >= 2');
  for var I := Low(Values) to High(Values) do
    if (Values[I] < 0) or (Values[I] >= BaseIn) then
      raise EArgumentOutOfRangeException.Create('all digits must satisfy 0 <= d < input base');
end;

end.