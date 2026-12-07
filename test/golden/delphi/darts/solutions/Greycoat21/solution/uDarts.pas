unit uDarts;

interface

type
  TDarts = class
  private
    class function DistanceFromCenter(X, Y: Real): Real; // Center = (0, 0)
    class function PointsForDistance(D: Real): Integer;
  public
    class function Score(X, Y: Real): Integer;
  end;

implementation

{ TDarts }

class function TDarts.DistanceFromCenter(X, Y: Real): Real;
begin       // Pythagorean Theorem
  Result := Sqrt(X * X + Y * Y);
end;

class function TDarts.PointsForDistance(D: Real): Integer;
begin
  if D <= 1 then
    Result := 10
  else if D <= 5 then
    Result := 5
  else if D <= 10 then
    Result := 1
  else
    Result := 0;
end;

class function TDarts.Score(X, Y: Real): Integer;
var
  Distance: Real;
begin
  Distance := DistanceFromCenter(X, Y);
  Result   := PointsForDistance(Distance);
end;

end.