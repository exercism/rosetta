unit uDifferenceOfSquares;

interface

function squareOfSum(aNumber: integer): integer;
function sumOfSquares(aNumber: integer): integer;
function differenceOfSquares(aNumber: integer): integer;

implementation

function squareOfSum(aNumber: integer): integer;
begin
  result := Sqr((aNumber * (aNumber + 1) div 2));
end;

function sumOfSquares(aNumber: integer): integer;
begin
  result := ((aNumber * (aNumber + 1) * (2 * aNumber + 1)) div 6);
end;

function differenceOfSquares(aNumber: integer): integer;
begin
  result := squareOfSum(aNumber) - sumOfSquares(aNumber);
end;

end.

