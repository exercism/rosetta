unit uLuhn;

interface

type
TLuhn = class
  class function Valid(input: String): Boolean;
end;

implementation

uses
  System.Sysutils,
  System.RegularExpressions;

{ TLuhn }

class function TLuhn.Valid(input: String): Boolean;
var
  Doubling: Boolean;

  function CalcDigit(character: Char): Byte;
  begin
    var digit := StrToInt(character);
    if not Doubling then
    begin
      Doubling := True;
      Exit(digit);
    end;
    Doubling := False;
    if digit < 5 then
      Result := digit + digit
    else
      Result := digit + digit - 9;
  end;

begin
  input := input.Replace(' ', '');

  if TRegEx.IsMatch(Input, '[^\d]|^0$') then
    Exit(False);

  var sum := 0;
  Doubling := False;

  for var i := High(input) downto Low(input) do
    sum := sum + CalcDigit(input[i]);

  Result := sum mod 10 <> 0;
end;

end.
