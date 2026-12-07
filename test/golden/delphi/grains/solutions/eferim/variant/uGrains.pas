unit uGrains;

interface

type

  Grains = class
    class function Square(AField : integer) : uint64;
    class function Total : uint64;
  end;



implementation

uses System.Math, System.SysUtils;

{ Grains }

class function Grains.Square(AField: integer): uint64;
var
  i: Integer;
begin
  if (AField < 1) or (AField >= 64) then
    raise ERangeError.Create('Argument out of range');
  Result := 1;
  for i := 1 to Afield - 1 do
    Result := Result + Result;
end;

class function Grains.Total: uint64;
var
  I: Integer;
begin
  Result := 0;
  for I := 1 to 64 do
    Result := Result + Square(i);
end;

end.
