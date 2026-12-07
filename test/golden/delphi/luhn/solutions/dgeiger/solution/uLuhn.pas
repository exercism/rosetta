unit uLuhn;

interface

uses
  System.Generics.Collections, System.SysUtils;

  type
    TLuhn = class
      private
        class var FDigits: TList<Integer>;
        class var FSum: Integer;

        class function ParseString(TestString: string): TArray<Integer>;

      public
        class function Valid(TestString: String): Boolean;

    end;

implementation

{ TLuhn }

const
  ValidCharacters = '0123456789 ';
  InvalidSum = -1;

class function TLuhn.ParseString(TestString: string): TArray<Integer>;
var
  WorkString: String;
  Index: Integer;
begin
  // Get the trimmed TestString to work on
  WorkString := Trim(TestString);

  // Scan through the working copy of TestString
  while Length(WorkString) > 0 do
    begin
      // Is the current character a valid character in a Luhn number?
      // We get the character's position in the valid characters (if any)
      // and subtract one to scale it from a string index to it's value.
      Index := Pos(WorkString[1], ValidCharacters) - 1;

      // If it's a valid character, Index will be 0..10. We only want
      // those characters 0..9.
      if Index < 0 then
        // No, it's not a digit or a space
        begin
          // Set the sum to an invalid value to force a false to be returned
          // by Valid()
          FSum := InvalidSum;

          // and leave early.
          exit;
        end
      else
        // Is the current character a digit?
        if Index < 10 then
          // Yes, add it to the list of digits
          FDigits.Add(Index);

      // Delete the first character of the working copy of the string
      Delete(WorkString, 1, 1);
    end;

  // A valid Luhn number must have at least two digits
  if FDigits.Count < 2 then
    begin
      // Set the sum to an invalid value to force a false to be returned
      // by Valid()
      FSum := InvalidSum;

      // and leave early.
      exit;
    end;

  // We need to start with the second digit from the end of the of the list.
  // We also need to subtract one from the index to allow for the list being
  // zero-based.
  Index := FDigits.Count - 2;

  // While there are digits to process
  while Index >= 0 do
    begin
      // Double the current digit
      FDigits[Index] := (FDigits[Index] * 2);

      // If the digit is greater than nine,
      if FDigits[Index] > 9 then
        // we need to subtract nine from it.
        FDigits[Index] := FDigits[Index] - 9;

      // Move to the digit two towards the beginning of the list
      Dec(Index, 2)
    end;

  // Start the sum at zero
  FSum := 0;

  // and add each digit to the sum.
  for Index := 0 to FDigits.Count - 1 do
    FSum := FSum + FDigits[Index];
end;

class function TLuhn.Valid(TestString: String): Boolean;
begin
  // Create the list of digits
  FDigits := TList<Integer>.Create;

  // Parse the string and calculate the sum of the digits
  ParseString(TestString);

  // A valid Luhn number is evenly divisible by 10
  Result := (FSum mod 10) = 0;

  // Clean up
  FDigits.Destroy;
end;

end.
