unit uTriangle;

interface

type
  TriangleKind = (Equilateral, Isosceles, Scalene);
  Triangle = class
    class function Sides(aKind:TriangleKind; ab, ac, bc:double):boolean;
  end;

implementation

function AllPositive(ab, ac, bc: double): boolean;
begin
  result := ((ab > 0) and (ac > 0) and (bc > 0));
end;

function Inequality(ab, ac, bc: double): boolean;
begin
  result := ((ab <= ac + bc) and (ac <= ab + bc) and (bc <= ab + ac));
end;

function Degenerate(ab, ac, bc: double): boolean;
begin
  result := (((ab + ac) = bc) or ((ab + bc) = ac) or ((ac + bc) = ab ));
end;

class function Triangle.Sides(aKind:TriangleKind; ab, ac, bc: double): boolean;
begin
  result := false;
  case aKind of
    Equilateral:
    begin
      result := ((ab = bc) and (ab = ac)
                and (Inequality (ab, ac, bc))
                and not (Degenerate(ab, ac, bc))
                and AllPositive(ab, ac, bc));
    end;
    Isosceles:
    begin
      result := (((ab = bc) or (ac = bc) or (ac = ab))
                and not (Degenerate(ab, ac, bc))
                and (Inequality(ab, ac, bc))
                and AllPositive(ab, ac, bc));
    end;
    Scalene:
    begin
      result := ((ab <> bc) and (ab <> ac) and (bc <> ac)
                and (Inequality (ab, ac, bc))
                and not (Degenerate(ab, ac, bc))
                and AllPositive(ab, ac, bc));
    end;
  end;
end;

end.