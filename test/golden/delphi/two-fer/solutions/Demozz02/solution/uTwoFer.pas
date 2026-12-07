unit utwofer;

interface

function twoFer(name: string = 'you'): string;

implementation

function twoFer(name: string): string;
begin
  Result := 'One for ' + name + ', one for me.';
end;

end.

