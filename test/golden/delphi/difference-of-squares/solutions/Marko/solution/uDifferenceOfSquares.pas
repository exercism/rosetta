unit uDifferenceOfSquares;

interface

function squareOfSum(int : integer) : Integer;
function sumOfSquares(int : integer) : Integer;
function differenceOfSquares(int : integer) : Integer;

implementation

uses
  system.sysUtils;

function squareOfSum(int : integer) : Integer;
begin
  Result := Trunc(Sqr((int * (int + 1)) /2));
end;

function sumOfSquares(int : integer) : integer;
begin
  Result := Trunc((int*(int+1)*(2*int+1)) / 6);
end;

function differenceOfSquares(int : integer) : Integer;
begin
  result := squareOfSum(int) - sumOfSquares(int);
end;

end.
