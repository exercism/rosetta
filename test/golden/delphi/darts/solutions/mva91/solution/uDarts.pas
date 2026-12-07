unit uDarts;

interface

type
  TDarts = class
    class function Score(x, y: Double): Integer;
  end;

implementation

class function TDarts.Score(x, y: Double): Integer;
begin
  var sqrR := x*x + y*y;
  if sqrR <= 1 then
    Exit(10);
  if sqrR <= 25 then
    Exit(5);
  if sqrR <= 100 then
    Exit(1);
  Result := 0;
end;

end.