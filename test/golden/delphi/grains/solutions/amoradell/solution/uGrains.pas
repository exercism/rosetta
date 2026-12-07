unit uGrains;

interface

type
  Grains = class
    class function Square(igrains:integer): UInt64;
    class function Total: UInt64;
  end;

implementation

uses
  System.SysUtils;

class function Grains.Square(igrains:integer): UInt64;
var
  i: integer;
  antecedent, current:Uint64;
begin
  antecedent := 1;
  if (not ((igrains > 0) and (igrains <= 64))) then
    raise ERangeError.Create('A number between 1 and 64 is expected')
  else
  begin
    for i := 2 to igrains do
    begin
      current := 2 * antecedent;
      antecedent := current;
    end;
  end;
  result := antecedent;
end;

class function Grains.Total: UInt64;
begin
  result := (Square(64) * 2) - 1;
end ;

end.