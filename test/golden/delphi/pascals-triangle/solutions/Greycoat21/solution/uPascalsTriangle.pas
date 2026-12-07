unit uPascalsTriangle;

interface

type
  TRow    = TArray<Integer>;
  TMatrix = TArray<TRow>;

  PascalsTriangle = class(TObject)
  public
    class function Calculate(RowCnt: Integer): TMatrix;
  end;

implementation

{ PascalsTriangle }

class function PascalsTriangle.Calculate(RowCnt: Integer): TMatrix;
var
  i, j: Integer;
  CurrRow, PrevRow: TRow;
begin
  Result  := [];
  PrevRow := [1];

  for i := 0 to RowCnt - 1 do begin

    Result  := Result + [PrevRow];
    CurrRow := [];

    for j := Low(PrevRow) to High(PrevRow) do begin

      if (j = Low(PrevRow)) then
        CurrRow := CurrRow + [1]
      else
        CurrRow := CurrRow + [PrevRow[j - 1] + PrevRow[j]];

      if (j = High(PrevRow)) then
        CurrRow := CurrRow + [1];

    end;

    PrevRow := CurrRow;
  end;
end;

end.
