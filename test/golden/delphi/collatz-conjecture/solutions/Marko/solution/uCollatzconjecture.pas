unit uCollatzconjecture;

interface

uses
  system.sysUtils;

type
  EIllegalNumber = class(Exception);

function collatzSteps(aInt : integer): integer;

implementation

function collatzSteps(aInt : integer): integer;
begin
  if aInt <= 0 then
    raise EIllegalNumber.Create('error: Only positive numbers are allowed');
  result := 0;
  while aint > 1 do
  begin
    if aInt mod 2 = 0  then
      aint := aint div 2
    else
      aint := aint * 3 + 1;
    Inc(Result);
  end;
end;

end.
