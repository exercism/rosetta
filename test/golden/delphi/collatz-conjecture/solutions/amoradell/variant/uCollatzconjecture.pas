unit uCollatzconjecture;

interface

uses System.Sysutils;

type
  EIllegalNumber = Exception;

function collatzSteps(const aNumber: integer): integer;

implementation



function collatzSteps(const aNumber: integer): integer;
var limit: UInt64;

  function convergingToOne(aLimit: UInt64): UInt64;
  begin
    if Odd(aLimit) then
      result := aLimit * 3 + 1
    else
      result := aLimit div 2 ;
  end;

begin
  // edge case 1
  if (aNumber < 1) then
    raise EIllegalNumber.Create('error: Only positive numbers are allowed');
  // normal case
  result := 0;
  limit := aNumber;
  while ((limit >= 1) or (result > 999)) do
  begin
    limit := convergingToOne(limit);
    Inc(result);
  end;
end;

end.