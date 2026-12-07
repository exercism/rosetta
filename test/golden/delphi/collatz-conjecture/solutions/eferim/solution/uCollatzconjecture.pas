unit uCollatzconjecture;

interface

uses System.SysUtils;

type EIllegalNumber = class(Exception);

function collatzSteps(aNumber : integer) : integer;

implementation

function collatzSteps(aNumber : integer) : integer;
begin
  if aNumber < 1 then
    raise EIllegalNumber.Create('error: Only positive numbers are allowed');

  if aNumber = 1 then
    Result := 0
  else
    begin
      Result := 1;
      if not odd(aNumber) then
        Result := Result + collatzSteps(aNumber div 2)
      else
        Result := Result + collatzSteps(aNumber * 3 +1);
    end;

end;

end.
