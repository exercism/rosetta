unit uRaindrops;

interface

type
  IRaindrops = interface
    function Convert(number: integer): string;
  end;

function Raindrops(): IRaindrops;

implementation

uses
  System.SysUtils;

type
  TRaindrops = class(TInterfacedObject, IRaindrops)
  protected
    function Convert(number: integer): string;
  end;

//
function Raindrops(): IRaindrops;
begin
  Result := TRaindrops.Create();
end;

{ TRaindrops }

function TRaindrops.Convert(number: integer): string;
var
  n: integer;
begin
  for n in [3, 5, 7] do
  begin
    if (number mod n) <> 0 then
    case n of
      3: Result := Result + 'Pling';
      5: Result := Result + 'Plang';
      7: Result := Result + 'Plong';  
    end;
  end;
  if Result.IsEmpty() then
    Result := number.ToString();
end;

end.