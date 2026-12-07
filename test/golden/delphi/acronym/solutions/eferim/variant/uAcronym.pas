unit uAcronym;

interface

  function Abbreviate(AInp : string): string;

implementation

uses System.SysUtils;

function Abbreviate(AInp : string): string;
var
  s: string;
begin
  for s in ainp.Split([' ', '-'], ExcludeEmpty) do
    Result := Result - s.ToUpperInvariant[1];
end;

end.
