unit uLuhn;

interface

type
  TLuhn = class
    class function Valid(Str: string): Boolean;
  end;

implementation

uses
  Character, SysUtils;

{ TLuhn }

function StripWhiteSpace(Str: string): string;
begin
  for var Chr in Str do
    if not Chr.IsWhiteSpace then
      Result := Result + Chr;
end;
function HasNonDigits(Str: string): Boolean;
begin
  Result := False;
  for var Chr in Str do
    if not Chr.IsDigit then
      Exit(True);
end;

class function TLuhn.Valid(Str: string): Boolean;
begin
  // Clean string
  var ClnStr := StripWhiteSpace(Str);

  // Validate clean string
  if (ClnStr.Length < 2)
  or HasNonDigits(ClnStr) then
    Exit(False);

  // Double every second digit from the right.
  var NewStr := ClnStr;
  for var i := 1 to ClnStr.Length do begin
    if ((ClnStr.Length - i) mod 2) = 1 then begin
      var Digit := 0;
      TryStrToInt(ClnStr[i], Digit);

      // Double the digit
      var NewDigit := (Digit * 2);

      // Subtract 9 from any doubles greater than nine.
      if NewDigit > 9 then
        NewDigit := NewDigit - 9;

      NewStr[i] := NewDigit.ToString[1];
    end;
  end;

  // Sum all digits
  var DigitSum := 0;
  for var Chr in NewStr do begin
    DigitSum := DigitSum + string(Chr).ToInteger;
  end;

  // The number is valid if the sum is divisible by 10.
  Result := (DigitSum mod 10 = 0);

end;

end.