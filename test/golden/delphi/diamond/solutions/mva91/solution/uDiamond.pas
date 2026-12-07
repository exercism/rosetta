unit uDiamond;

interface

type
  TDiamond = class
  public
    class function Rows(Letter: Char): TArray<String>;
  end;

implementation

uses
  System.Sysutils;

class function TDiamond.Rows(Letter: Char): TArray<String>;

  function GetChar(index: integer): Char;
  begin
    Result := Chr(Ord(Letter) - index);
  end;

  procedure FillSpaces(var Line: String);
  begin
    Line := StringOfChar(' ', Length(Result));
  end;

begin
  var MidRowIndex := Ord(Letter) - Ord('A');
  SetLength(Result, MidRowIndex + MidRowIndex + 1);
  for var i := 0 to MidRowIndex do
  begin
    FillSpaces(Result[MidRowIndex - i]);
    Result[MidRowIndex - i, i + 1] := GetChar(i);
    Result[MidRowIndex - i, Length(Result) - i] := GetChar(i);
    Result[MidRowIndex + i] := Result[MidRowIndex - i];
  end;
end;

end.
