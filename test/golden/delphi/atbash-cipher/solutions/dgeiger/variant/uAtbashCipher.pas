unit uAtbashCipher;

interface

uses
  System.SysUtils;

type
  TAtbashCipher = class
    private
      class function Transform(Text: String; FromAlphabet: String; ToAlphabet: String): String;

    public
      class function Decode(CipherText: String): String;
      class function Encode(PlainText: String): String;

  end;

implementation

{ TAtbashCipher }

const
  PlainAlphabet  = 'abcdefghijklmnopqrstuvwxyz0123456789';
  CipherAlphabet = 'zyxwvutsrqponmlkjihgfedcba0123456789';

  Letters = ['a'..'z'];
  Digits  = ['0'..'9'];

class function TAtbashCipher.Transform(Text: String; FromAlphabet: String; ToAlphabet: String): String;
var
  CurrentChar: Char;
  Index: Integer;
  Position: Integer;
begin
  // Scan through the text
  for Index := 1 to Length(Text) do
    begin
      // getting each character.
      CurrentChar := Text[Index];

      // If the character is a letter or a digit,
      if CharInSet(CurrentChar, Letters + Digits) then
        begin
          // Get it's position in the 'from' alphabet
          Position := Pos(CurrentChar, FromAlphabet);

          // and add the character at that position in the 'to' alphabet
          // to the result.
          Result := Result + ToAlphabet[Position];
        end;
    end;
end;

class function TAtbashCipher.Decode(CipherText: String): String;
begin
  // Transform the ciphertext from the cipher alphabet to the plain alphabet
  Result := Transform(CipherText, CipherAlphabet, PlainAlphabet);
end;

class function TAtbashCipher.Encode(PlainText: String): String;
var
  Index: Integer;
  WorkLength: Integer;
  WorkString: String;
begin
  // Convert the text to lowercase and then transform it from the plain
  // alphabet to the cipher alphabet.
  WorkString := Transform(LowerCase(PlainText), PlainAlphabet, CipherAlphabet);

  // Initialize the counter for inserting spaces
  WorkLength := 0;

  // Scan through the transformed text,
  for Index := 1 to Length(WorkString) do
    begin
      // adding one character at a time to the result.
      Result := Result + WorkString[Index];

      // Increment the counter used for adding the spaces
      Inc(WorkLength);

      // If we've reached five characters,
      if WorkLength mod 5 = 0 then
        begin
          // we need to add a space
          Result := Result - ' ';

          // and reset the counter.
          WorkLength := 0;
        end;
    end;

  // Trim off any trailing space, just in case the message length was a
  // multiple of five.
  Result := Trim(Result);
end;

end.
