unit uScrabbleScore;

interface

type
  TScrabble = class
    class function Score(aWord: String): Integer;
  end;

implementation

uses
  System.Character;

{ TScrabble }

class function TScrabble.Score(aWord: String): Integer;

  function CheckSymbol(Symbol: Char): Integer;
  begin
    case Symbol.ToUpper of
      'A', 'E', 'I', 'O', 'U', 'L', 'N', 'R', 'S', 'T':
        Result := 1;
      'D', 'G':
        Result := 2;
      'B', 'C', 'M', 'P':
        Result := 3;
      'F', 'H', 'V', 'W', 'Y':
        Result := 4;
      'K':
        Result := 5;
      'J', 'X':
        Result := 8;
      'Q', 'Z':
        Result := 10;
      else
        Result := 0;
    end;
  end;

begin
  Result := 0;
  for var Letter in aWord do
    Result := Result + CheckSymbol(Letter);
end;

end.