unit uOcrNumbers;

interface

uses
  System.Generics.Collections, System.SysUtils;

const
  CharacterWidth = 3;

  CharacterHeight = 4;

type
  TOcrNumbers = class
    private
      //class var FNumbers: TArray<TArray<string>>;
      class var FNumbers: array[0..9, 0..CharacterHeight - 1] of string;

    public
      class function convert(Rows: TArray<string>): String;

      class procedure Initialize;

  end;

implementation

const
  Zero_1 = ' _ ';
  Zero_2 = '| |';
  Zero_3 = '|_|';

  One_1 = '   ';
  One_2 = '  |';
  One_3 = '  |';

  Two_1 = ' _ ';
  Two_2 = ' _|';
  Two_3 = '|_ ';

  Three_1 = ' _ ';
  Three_2 = ' _|';
  Three_3 = ' _|';

  Four_1 = '   ';
  Four_2 = '|_|';
  Four_3 = '  |';

  Five_1 = ' _ ';
  Five_2 = '|_ ';
  Five_3 = ' _|';

  Six_1 = ' _ ';
  Six_2 = '|_ ';
  Six_3 = '|_|';

  Seven_1 = ' _ ';
  Seven_2 = '  |';
  Seven_3 = '  |';

  Eight_1 = ' _ ';
  Eight_2 = '|_|';
  Eight_3 = '|_|';

  Nine_1 = ' _ ';
  Nine_2 = '|_|';
  Nine_3 = ' _|';

  EmptyRow = '   ';

{ TOcrNumbers }

class function TOcrNumbers.convert(Rows: TArray<string>): String;
var
  Digit: String;
  Number: Integer;
  Position: Integer;
  Row: Integer;
  RowLength: Integer;
  RowSet: Integer;
  TestString: String;
  ValidMatch: Boolean;
begin
  // Make sure the number of rows is valid, if it isn't raise an error
  if Length(Rows) mod 4 <> 0 then
    raise EArgumentException.Create('Number of input lines is not a multiple of four');

  // Make sure the number of columns is valid, if it isn't raise an error
  if Length(Rows[0]) mod 3 <> 0 then
    raise EArgumentException.Create('Number of input columns is not a multiple of three');

  // Make sure the patterns for all 10 digits are initialized
  Initialize;

  // Start with the first, possibly only, set of rows
  RowSet := 0;

  // Scan through the sets of four rows
  while RowSet < Length(Rows) do
    begin
      // Get the length of the current rowset
      RowLength := Length(Rows[RowSet]);

      // Start with the first character of the rowset
      Position := 1;

      // Scan through the current rowset
      while Position < RowLength do
        begin
          // Default the digit to the unknown value
          Digit := '?';

          // Check the digits in the pattern array against the current pattern
          for Number := 0 to 9 do
            begin
              // Assume it's a match
              ValidMatch := True;

              // Check each row of the number's pattern against the current pattern
              for Row := 0 to CharacterHeight - 1 do
                begin
                  // Do the rows of the patterns match?
                  if (FNumbers[Number, Row] <> Copy(Rows[RowSet + Row], Position, 3)) then
                    begin
                      // No, so we can stop checking this number
                      ValidMatch := False;

                      // and leave early
                      Break;
                    end;
                end;

              // Did the patterns match?
              if ValidMatch then
                begin
                  // Yes, so no we convert the numeric value of the number to it's text equivalent
                  Digit := Char(Ord('0') + Number);

                  // and leave early
                  break;
                end;
            end;

          // Add the current digit to the result string
          Result := Result + Digit;

          // Move to the next position in this rowser
          Inc(Position, CharacterWidth);
        end;

      // Done with this rowset, so let's move to the next
      Inc(RowSet, 4);

      // If we're done with this rowset, and it's not the last rowset,
      if RowSet < Length(Rows) then
        // add a comma as a seperator
        Result := Result + ',';
    end;
end;


class procedure TOcrNumbers.Initialize;
begin
  // Initialize the patterns for all 10 digits
  FNumbers[0, 0] := Zero_1;
  FNumbers[0, 1] := Zero_2;
  FNumbers[0, 2] := Zero_3;
  FNumbers[0, 3] := EmptyRow;

  FNumbers[1, 0] := One_1;
  FNumbers[1, 1] := One_2;
  FNumbers[1, 2] := One_3;
  FNumbers[1, 3] := EmptyRow;

  FNumbers[2, 0] := Two_1;
  FNumbers[2, 1] := Two_2;
  FNumbers[2, 2] := Two_3;
  FNumbers[2, 3] := EmptyRow;

  FNumbers[3, 0] := Three_1;
  FNumbers[3, 1] := Three_2;
  FNumbers[3, 2] := Three_3;
  FNumbers[3, 3] := EmptyRow;

  FNumbers[4, 0] := Four_1;
  FNumbers[4, 1] := Four_2;
  FNumbers[4, 2] := Four_3;
  FNumbers[4, 3] := EmptyRow;

  FNumbers[5, 0] := Five_1;
  FNumbers[5, 1] := Five_2;
  FNumbers[5, 2] := Five_3;
  FNumbers[5, 3] := EmptyRow;

  FNumbers[6, 0] := Six_1;
  FNumbers[6, 1] := Six_2;
  FNumbers[6, 2] := Six_3;
  FNumbers[6, 3] := EmptyRow;

  FNumbers[7, 0] := Seven_1;
  FNumbers[7, 1] := Seven_2;
  FNumbers[7, 2] := Seven_3;
  FNumbers[7, 3] := EmptyRow;

  FNumbers[8, 0] := Eight_1;
  FNumbers[8, 1] := Eight_2;
  FNumbers[8, 2] := Eight_3;
  FNumbers[8, 3] := EmptyRow;

  FNumbers[9, 0] := Nine_1;
  FNumbers[9, 1] := Nine_2;
  FNumbers[9, 2] := Nine_3;
  FNumbers[9, 3] := EmptyRow;
end;

end.

