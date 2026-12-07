unit uSumsOfMultiples;
// With Rio
interface

type
  TMultiplesOf = class
    class function Sum(Limit: integer; Multiples: array of integer): integer;
  end;

implementation

{ TMultiplesOf }

class function TMultiplesOf.Sum(Limit: integer; Multiples: array of integer): integer;
var
  Multiple, Num: integer;
begin
  result := 0;
  for Num := 1 to Limit - 1 do
  begin
    for Multiple in Multiples do
    begin
      if ((Multiple > 0) and (Num mod Multiple = 0)) then
      begin
        result := result + Num;
        Break;
      end;
    end;
  end;
end;

end.
