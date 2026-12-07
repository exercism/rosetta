unit uTriangle;

interface

type

  TTriangleTypes = (Equilateral, Isosceles, Scalene);

  Triangle = class
  private
    class function IsTriangle(a,b,c : single; out AIsDegenerated : boolean) : boolean;
    class function IsDegenerated(a,b,c : single) : boolean;
  public
    class function Sides(AType : TTriangleTypes; a,b,c : single) : boolean;
  end;

implementation

uses System.Generics.Collections;

{ Triangle }

class function Triangle.IsDegenerated(a, b, c: single): boolean;
begin
  IsTriangle(a, b, c, Result);
end;

class function Triangle.IsTriangle(a, b, c: single; out AIsDegenerated : boolean): boolean;
var LVerts : TArray<single>;
    LS : TList<single>;
begin
  LS := TList<Single>.Create;
  LS.AddRange([a, b, c]);
  LS.Sort;
  LVerts := ls.ToArray;
  Result := (a + b + c <> 0) and (LVerts[2] <= LVerts[1] + LVerts[0]);
  AIsDegenerated := LVerts[2] = LVerts[1] + LVerts[0];
  LS.Free;
end;

class function Triangle.Sides(AType: TTriangleTypes; a, b, c: single): boolean;
var
  IsDegenerated: Boolean;
begin
  Result := false;
  if IsTriangle(a, b, c, IsDegenerated) then

    case AType of
      Equilateral: Result := (a = b) and (a = c);
      Isosceles: Result := (a = b) or (a = c) or (b = c);
      Scalene: Result := (a <> b);
    end;


end;

end.
