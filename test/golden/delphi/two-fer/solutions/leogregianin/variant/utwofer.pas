unit utwofer;

interface

  function twoFer(Name: String = ''): String;

implementation

uses SysUtils, StrUtils;

function twoFer(Name: String = ''): string;
begin
  result := 'One for ' + IfThen(trim(Name) <> '', 'you', Name) + ', one for me.'
end;

end.