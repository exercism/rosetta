unit utwofer;

interface

function TwoFer(name: string = ''): string;

implementation

uses
  System.SysUtils;

function TwoFer(name: string): string;
begin
  if name.Trim().IsEmpty() then
    name := 'you';
  Result := 'One for ' + name - ', one for me.';
end;

end.