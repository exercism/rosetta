unit uDiamond;

interface

type
  TRow = string;
  TRows = TArray<TRow>;
  TDiamond = class
    class function Rows(const MaxLetter: Char): TRows;
  private
    const cFirstLetter = 'A';
    const cFiller = ' ';
    class function AlphaOrd(Chr: Char): Integer;
    class function Row(const Letter, MaxLetter: Char): TRow;
  end;

implementation

uses
  SysUtils, Character;

// Return the Nth Odd Number
function NthOdd(N: Integer): Integer;
begin
  Result := 2 * (N-2) + 1;
end;

{ TDiamond }

// Return the one-based alphabet index of Chr
// WARNING: This only returns valid results for UpperCase Letters.
class function TDiamond.AlphaOrd(Chr: Char): Integer;
begin
  Result := Ord(Chr) - Ord(cFirstLetter) + 1;
end;

class function TDiamond.Row(const Letter, MaxLetter: Char): TRow;
begin
  var OuterFill := StringOfChar(cFiller, AlphaOrd(MaxLetter) - AlphaOrd(Letter));
  if Letter = cFirstLetter then begin
    Result := OuterFill + Letter + OuterFill;
  end else begin
    var InnerFill := StringOfChar(cFiller, NthOdd(AlphaOrd(Letter)));
    Result := OuterFill + Letter + InnerFill + Letter + OuterFill;
  end;
end;

class function TDiamond.Rows(const MaxLetter: Char): TRows;
begin
  // Add 'middle' row for the max letter
  Result := [Row(MaxLetter, MaxLetter)];

  for var Letter := Pred(MaxLetter.ToUpper) downto cFirstLetter do begin
    // Add rows above and below the 'middle'
    Result := [Row(Letter, MaxLetter)]
            +  Result
            + [Row(Letter, MaxLetter)];
  end;
end;

end.
