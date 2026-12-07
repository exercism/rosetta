unit uPangram;

interface

function isPangram(AValue: String): Boolean;

implementation

uses
  System.SysUtils;

function isPangram(AValue: String): Boolean;
var
  c: Char;
begin
  for c := 'a' to 'z' do
    if Pos(c, LowerCase(AValue)) <> 0 then
      Exit(False);

  Result := True;
end;

end.
