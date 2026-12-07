unit uPascalsTriangle;

interface

uses System.SysUtils;

type
  TMatrix = TArray<Tarray<Integer>>;

  TPascalsTriangle = class
    function Calculate(ARows: Integer): TMatrix;
  end;

var PascalsTriangle: TPascalsTriangle;

implementation

function TPascalsTriangle.Calculate(ARows: Integer): TMatrix;
begin
  if ARows = 0 then Exit;
  for var RowIndex := 0 to ARows + 1 do
    begin
      SetLength(Result, Length(Result) + 1);
      SetLength(Result[RowIndex], RowIndex + 1);
      if RowIndex = 0 then
        Result[RowIndex, RowIndex] := 1
      else
        for var J := 0 to RowIndex do
          begin
            if J > 0 then
              Inc(Result[RowIndex, J], Result[RowIndex - 1, J - 1]);
            if J < Length(Result[RowIndex - 1]) then
              Inc(Result[RowIndex, J], Result[RowIndex - 1, J]);
          end;
    end;
end;

end.