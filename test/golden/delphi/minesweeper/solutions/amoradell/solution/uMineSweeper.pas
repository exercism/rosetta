unit uMineSweeper;

interface

type
  TMineSweeper = class
    class function Annotate(aMineField: string): string;
  end;

implementation
uses
  System.Sysutils;

class function TMineSweeper.Annotate(aMineField: string): string;
var
  iRow, jCol: integer;
  zArray: TArray<string>;

  function MinesTotal(aRow, aCol: integer): char;
  var
    i, j, sum: integer;
  begin
    result := ' ';
    sum := 0;

    for i := aRow - 1 to aRow + 1 do
      for j := aCol - 1 to aCol + 1 do
        if ((i >= 0) and (j >= 0) and (j <= High(zArray[0])) and (i <= High(zArray))) then
          if (zArray[i, j] = '*') then
            inc(sum);

    if (sum > 0) then
      result := (IntToStr(sum))[1];
  end;

begin
  result := '';
  zArray := aMineField.split(['\n']);

  for iRow := Low(zArray) to High(zArray) do
    for jCol := Low(zArray[iRow]) to High(zArray[iRow]) do
      if (zArray[iRow, jCol] = ' ') then
        zArray[iRow, jCol] := MinesTotal(iRow, jCol);

  result := result.join('\n', zArray);
end;

end.