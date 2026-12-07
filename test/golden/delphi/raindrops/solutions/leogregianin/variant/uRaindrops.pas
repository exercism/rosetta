unit uRaindrops;
interface
type  Raindrops = class
  public    class function Convert(Number: Integer): String;  End;
implementationuses System.SysUtils;
class function Raindrops.Convert(Number: Integer): String;begin  if Number mod 3 = 0 then    result := result + 'Pling';  if Number mod 5 = 0 then    result := result + 'Plang';  if Number mod 7 = 0 then    result := result + 'Plong';  if result <> '' then    result := IntToStr(Number);end;
end.