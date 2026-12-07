unit uRotationalCipher;

interface

type
  RotationalCipher = class
  private const
    AlphabetLength  = 26;
    ASCIIStartIndex = 65;
  public
    class function Rotate(Str: string; RotationCount: Integer): string;
  end;

implementation

uses
  Character;

{ RotationalCipher }

class function RotationalCipher.Rotate(
  Str: string; RotationCount: Integer): string;
begin
  for var Chr: Char in Str do begin

    var OldIndex: Integer := Ord(Chr.ToUpper) - ASCIIStartIndex;

    var NewIndex: Integer := (OldIndex + RotationCount) mod AlphabetLength;
    if NewIndex < 0 then
      NewIndex := NewIndex + AlphabetLength;

    if Chr.IsUpper then
      Result := Result + Char(NewIndex + ASCIIStartIndex).ToUpper
    else if Chr.IsLower then
      Result := Result + Char(NewIndex + ASCIIStartIndex).ToLower
    else
      Result := Result + Chr;
  end;
end;

end.
