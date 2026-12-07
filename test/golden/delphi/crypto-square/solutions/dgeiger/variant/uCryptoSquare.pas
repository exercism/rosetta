unit uCryptoSquare;

interface

uses
  System.Math, System.StrUtils, System.SysUtils;

type
  TCryptoSquare = class
    private
      class var FCipherText: String;
      class var FCols: Integer;
      class var FRows: Integer;
      class var FString: String;

    public
      class function ciphertext(PlainText: String): String;

  end;

implementation


{ TCryptoSquare }

class function TCryptoSquare.ciphertext(PlainText: String): String;
var
  ColIndex: Integer;
  Index: Integer;
  RowIndex: Integer;
begin
  // We'll start by clearing the working copy of the string
  FString := '';

  // and the cipher text of the string
  FCipherText := '';

  // Convert the plain text string to lower case
  PlainText := LowerCase(PlainText);

  // Scan through the plain text
  for Index := 1 to Length(PlainText) do
    // looking for letters and numbers
    if PlainText[Index] in ['a'..'z', '0'..'9'] then
      // and adding them to the working copy o the string
      FString := FString + PlainText[Index];

  // If the working copy has zero characters,
  if Length(FString) <> 0 then
    // we leave early
    Exit;

  // Calculate the number of columns that would be in the grid
  FCols := Ceil(Sqrt(Length(FString) * 1.0));

  // and the number of rows
  FRows := Ceil(Length(FString) / FCols);

  // If the grid would be larger that the string,
  if FRows * FCols > Length(FString) then
    // pad the string with trailing spaces
    FString := FString + DupeString(' ', (FRows * FCols) - Length(FString));

  // Scan through the string, breaking it up into the cipher text, based upon
  // exchanging the row and column coordinates.
  // For every column, we create a row
  for RowIndex := 1 to FCols do
    begin
      // Within that new row, we scan the string for the appropiate position to
      // emulate the new column,
      for ColIndex := 1 to FRows do
        // and add that character to the cipher text.
        FCipherText := FCipherText + Copy(FString, RowIndex + ((ColIndex - 1) * FCols), 1);

      // If this isn't the last created row,
      if RowIndex < FCols then
        // add a space as the seperator
        FCipherText := FCipherText + ' ';
    end;

  // Finally, return the cipher text
  Result := FCipherText;
end;

end.
