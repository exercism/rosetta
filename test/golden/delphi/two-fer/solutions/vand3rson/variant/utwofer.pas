unit utwofer;

interface

function twoFer: String; overload;
function twoFer(const AValue: string): String; overload;


implementation

function twoFer(const AValue: string): string;
begin
  Result := 'One for '+AValue-', one for me.';
end;

function twoFer: String;
begin
  Result := 'One for you, one for me.';
end;

end.