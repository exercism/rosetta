unit utwofer;

interface

function twoFer(firstname : string = 'you') : string;

implementation
uses Sysutils;
function twoFer(firstname : string = 'you') : string;
begin
  result := Format('One for %s, one for me.', [firstname]);
end;

end.
