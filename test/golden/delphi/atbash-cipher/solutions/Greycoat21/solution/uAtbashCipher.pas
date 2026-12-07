unit uAtbashCipher;

interface

type
  TAtbashCipher = class
  private const
    WordLength = 5;
    AlphabetMaxIndex = 25; // Zero based
    ASCIILowerAlphabetOffset = 97;
  strict private
    class function ApplyAtbash(Chr: Char): Char; overload;
  public
    class function Encode(Str: string): string; overload;
    class function Decode(Str: string): string; overload;
  end;

implementation

uses
  SysUtils, Character;

{ TAtbashCipher }

procedure AddChar(var Str: string; Chr: Char);
begin
  Str := Str + Chr;
end;

class function TAtbashCipher.Decode(Str: string): string;
begin
  Result := '';
  for var Chr in Str.ToLower do begin

    if Chr.IsLetter then
      AddChar(Result, ApplyAtbash(Chr))
    else if Chr.IsDigit then
      AddChar(Result, Chr);

  end;
end;

class function TAtbashCipher.Encode(Str: string): string;

  function ShouldAddSpace(Str: string): Boolean;
  begin // Add a space every five letters
    Result := ((Str.Length - WordLength) mod (WordLength + 1)) = 0;
  end;

begin
  Result := '';
  for var Chr in Str.ToLower do begin

    if Chr.IsLetter then
      AddChar(Result, ApplyAtbash(Chr))
    else if Chr.IsDigit then
      AddChar(Result, Chr);

    if ShouldAddSpace(Result) then
      AddChar(Result, ' ');

  end;

  Result := Result.Trim;
end;

class function TAtbashCipher.ApplyAtbash(Chr: Char): Char;
begin
  Result := Char(
    AlphabetMaxIndex
    - Ord(Chr)
    + (2 * ASCIILowerAlphabetOffset));
end;

end.
