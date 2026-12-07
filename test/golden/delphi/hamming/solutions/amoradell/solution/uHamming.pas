unit uHamming;

interface
type
  THamming = class
    class function Distance(s1, s2 : string):integer;
  end;

implementation
uses System.SysUtils;
class function THamming.Distance(S1, S2 : string):integer;
var
  i:integer;
begin
  result := 0;
  // strands have different lengths
  if (S1.length <> S2.length) then
    raise EArgumentException.Create('error: left and right strands must be of equal length');

  for i := Low(S1) to High(S1) do
    if (S1[i] <> S2[i]) then
      inc(result);
end;

end.