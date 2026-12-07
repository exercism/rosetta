unit uDiamond;

interface

type
// This is a minimum class with just enough to satisfy the test interface
  TDiamond = class
    function Rows(const aLetter: Char): string;
  end;

implementation

{ TDiamond }

function TDiamond.Rows(const aLetter: Char): string;
var
  c: Char;
  distance, outSpace, inSpace: Integer;
begin
  Result := '';

  distance := Ord(aLetter) - Ord('A');
  outSpace := distance + 1; inSpace := -1;

  for c := 'A' to aLetter do begin
    Dec(outSpace);
    Result := Result + StringOfChar(' ', outSpace) + c;
    if inSpace > 0 then begin
      Result := Result + StringOfChar(' ', inSpace) + c;
    end;
    Result := Result + StringOfChar(' ', outSpace) + #13#10;
    Inc(inSpace, 2);
  end;
  Dec(inSpace, 2);

  for c := Pred(aLetter) downto 'A' do begin
    Inc(outSpace);
    Dec(inSpace, 2);
    Result := Result + StringOfChar(' ', outSpace) + c;
    if inSpace > 0 then begin
      Result := Result + StringOfChar(' ', inSpace) + c;
    end;
    Result := Result + StringOfChar(' ', outSpace) + #13#10;
  end;
end;

end.
