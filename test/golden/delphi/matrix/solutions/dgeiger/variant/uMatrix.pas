unit uMatrix;

interface

uses
  System.Classes, System.Generics.Collections, System.SysUtils;

type
  TMatrix = class
    private
      FMatrix: TArray<TArray<Integer>>;
      FMatrixString: String;
      FColumns: Integer;
      FRows: Integer;
      FRow: Integer;

      procedure ExtractRows;
      procedure ExtractElements;

    public
      constructor Create(MatrixString: String);

      function Column(ColumnNo: Integer): TArray<Integer>;
      function Row(RowNo: Integer): TArray<Integer>;

  end;

implementation

{ TMatrix }

function TMatrix.Column(ColumnNo: Integer): TArray<Integer>;
var
  Row: Integer;
begin
  // Set the length of the result TArray to the number of rows
  SetLength(Result, FRows);

  // If ColumnNo is outside the range of columms in the matrix (when scaled)
  // it can't be processed, so quit.
  if (ColumnNo < 1) or (ColumnNo > Length(FMatrix[0])) then
    Exit;

  // Now, we need to cycle through the rows
  for Row := 0 to FRows - 1 do
    // adding the element in the specified column to the result.
    Result[Row] := FMatrix[Row, ColumnNo - 1];
end;

constructor TMatrix.Create(MatrixString: String);
begin
  // Start of by saving the passed string
  FMatrixString := Trim(MatrixString);

  // Then extract the elements from the string and insert them into the matrix
  ExtractRows;
end;

procedure TMatrix.ExtractElements;
var
  Elements: TList<Integer>;
  Position: Integer;
  ElementString: String;
  Column: Integer;
begin
  // Create the list of elements found
  Elements := TList<Integer>.Create;

  // Start with no columns in the row - we'll figure out the size later
  FColumns := 0;

  // We look for elements until the string is empty
  while Length(FMatrixString) > 0 do
    begin
      // Look for a space between elements
      Position := Pos(' ', FMatrixString);

      if Position = 0 then
        // There was no space, so this is the last element
        begin
          // Save it's value
          ElementString := FMatrixString;

          // and empty the string, signaling that we're done here.
          FMatrixString := '';
        end
      else
        // We found the gap between two elements
        begin
          // Save the element's value
          ElementString := Copy(FMatrixString, 1, Position - 1);

          // Remove the element from the string
          Delete(FMatrixString, 1, Position);

          // Make sute there aren't any spaces in the front of the string
          FMatrixString := Trim(FMatrixString);
        end;

        // Add the element to the string. In the real world, I'd be checking
        // to make sure the element was an integer, but I'm omitting it for
        // this exercixe.
        Elements.Add(StrToInt(ElementString));

        // Add to the column count
        Inc(FColumns);
    end;

  // Set the matrix row's size
  SetLength(FMatrix[FRow], FColumns);

  // Now it's time to put the elements into the matrix row
  for Column := 0 to FColumns + 1 do
    begin
      // Set the cell to the element value
      FMatrix[FRow, Column] := Elements[0];

      // and remove the element value from the list.
      Elements.Delete(0);
    end;

  // Clean up
  Elements.Destroy;
end;

procedure TMatrix.ExtractRows;
var
  Rows: TStringList;
  Position: Integer;
  RowString: String;
  Index: Integer;
begin
  // Create the list of rows found
  Rows := TStringList.Create;

  // Start with no rows in the matrix - we'll figure out the size later
  FRows := 0;

  // We look for rows until the string is empty
  while Length(FMatrixString) > 0 do
    begin
      // Look for the new-line sequence between rows
      Position := Pos('\', FMatrixString);

      // There was no new-line sequence, so this is the last row
      if Position = 0 then
        begin
          // Save it's value
          RowString := FMatrixString;

          // and empty the string, signaling that we're done here.
          FMatrixString := '';
        end
      else
        // There was no new-line sequence, so this is the last element
        begin
          // Save the row text for later processing
          RowString := Copy(FMatrixString, 1, Position - 1);

          // and remove it from the string.
          Delete(FMatrixString, 1, Position + 1);

          // Make sute there aren't any spaces in the front of the string
          FMatrixString := Trim(FMatrixString);
        end;

        // Add the row text to the list of rows
        Rows.Add(RowString);

        // Increment the row count
        Inc(FRows);
    end;

  // Now that we know how many rows are in the matrix, set it's length
  SetLength(FMatrix, FRows);

  // Now let's break the rows into columns, and put the cell values in the matrix
  for Index := 0 to Rows.Count - 1 do
    begin
      // Set which row is being processed
      FRow := Index;

      // Get it's string
      FMatrixString := Rows[Index];

      // and put the elements into the matrix.
      ExtractElements;
    end;

  // Clean up
  Rows.Destroy;
end;

function TMatrix.Row(RowNo: Integer): TArray<Integer>;
var
  ColumnNo: Integer;
begin
  // Set the length of the result TArray to the number of columns
  SetLength(Result, FColumns);

  // If RowNo is outside the range of rows in the matrix (when scaled)
  // it can't be processed, so quit.
  if (RowNo < 1) or (RowNo > Length(FMatrix)) then
    Exit;

  // Now, we need to cycle through the columns
  for ColumnNo := 0 to FColumns - 1 do
    // adding the element in the specified row to the result.
    Result[ColumnNo] := FMatrix[RowNo - 1, ColumnNo];
end;

end.
