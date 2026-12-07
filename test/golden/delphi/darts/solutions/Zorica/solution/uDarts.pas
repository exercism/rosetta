unit uDarts;

interface

type
  TDarts = class
    class function Score(AX, AY : Double) : Integer;
  end;

implementation

{ TDarts }

class function TDarts.Score(AX, AY: Double): Integer;
var L : Double;
begin
  L := Sqrt(Sqr(AX) + Sqr(AY));
  if L > 10 then
    Result := 0;
  if (L > 5) and (L <= 10) then
    Result := 1;
  if (L > 1) and (L <= 5) then
    Result := 5;
  if L <= 1 then
    Result := 10;
end;

end.

