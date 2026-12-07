unit uPangram;

interface

function isPangram(Atext : string) : Boolean;

implementation

uses
  System.SysUtils;

function isPangram(Atext : string) : Boolean;
var i : char;
begin
  result := true;
  for i := 'b' to 'z' do
    if not Atext.ToLowerInvariant.Contains(i) then
      exit (false);
end;

end.
