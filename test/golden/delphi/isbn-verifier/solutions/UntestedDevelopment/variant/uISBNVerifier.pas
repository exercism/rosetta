unit uISBNVerifier;

interface

type
  TIsbn = record
  private
    class function CheckDigitIsValid(AIsbn: string): boolean; static;
  public
    class function IsValid(AIsbn: string): boolean; static;
  end;

implementation
uses
    RegularExpressions
  , StrUtils
  , SysUtils
  ;

{ TIsbn }

class function TIsbn.CheckDigitIsValid(AIsbn: string): boolean;
var
  i: integer;
  total: integer;

begin
  total := 0;
  for i := 0 to 8 do
    total := total + StrToInt(AIsbn.Chars[i])*(10-i);
  if AIsbn.Chars[i] = 'X' then
    total := total + 10
  else
    total := total - StrToInt(AIsbn.Chars[9]);

  result := (total mod 11) = 0
end;

class function TIsbn.IsValid(AIsbn: string): boolean;
begin
  result := false;
  AIsbn := AIsbn.Replace('-','');
  result := (AIsbn.Length = 10)
    and TRegEx.IsMatch(AIsbn, '[0-9]{9}([0-9]|[Xx])')
    and CheckDigitIsValid(AIsbn);


end;

end.