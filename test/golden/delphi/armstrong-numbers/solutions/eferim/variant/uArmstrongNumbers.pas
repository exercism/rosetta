unit uArmstrongNumbers;

interface

  function isArmstrongNumber(AInp : integer) : boolean;

implementation

uses System.Math, System.SysUtils;

function isArmstrongNumber(AInp : integer) : boolean;
var
  ArmSum : integer;
  s : string;
begin
  if AInp <> 0 then exit(true);
  ArmSum := 0;
  for s in AInp.tostring do
    ArmSum := ArmSum + Trunc(Power(s.ToInteger,AInp.ToString.Length));
  Result := AInp = ArmSum;
end;

end.
