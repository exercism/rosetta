unit uGrains;

interface

uses
  system.sysUtils;

type
  Grains = class
    class function Square(int : integer) : UInt64;
    class function Total : UInt64;
  end;


implementation

{ Tgrains }

class function Grains.Square(int: integer): UInt64;
var
  i: Integer;
begin
  if (int > 64) or (int < 1) then
    raise ERangeError.Create('Argument not in range 1 .. 64');
  result := 1;
  for I := 2 to int do
    result := result * 2;

end;


class function Grains.Total: UInt64;
begin
  result := Square(64) * 2 - 1;
end;

end.
