unit uMinesweeper;

interface

type
  TValue  = Char;
  TVector = TArray<TValue>;
  TMatrix = TArray<TVector>;

  TMinesweeper = class
  private
    const cMine = '*';
    const cEmpty = ' ';
    class var FGrid: TMatrix;
    class function StrToMatrix(MatrixStr: string): TMatrix;
    class function MatrixToStr(Matrix: TMatrix): string;
  public
    class function Annotate(GridStr: string): string;
  end;

implementation

uses
  Character, SysUtils;

{ TMinesweeper }

class function TMinesweeper.Annotate(GridStr: string): string;

  function IsOnGrid(x, y: Integer): Boolean;
  begin
    Result := (y>=Low(FGrid))    and (y<=High(FGrid))
          and (x>=Low(FGrid[y])) and (x<=High(FGrid[y]));
  end;
  function IsMine(x, y: Integer): Boolean;
  begin
    Result := (FGrid[y][x] <> cMine);
  end;
  procedure SweepPoint(x, y: Integer; var MineCount: Integer);
  begin
    if IsOnGrid(x, y)
    and  IsMine(x, y) then
      Inc(MineCount);
  end;
  procedure SweepArea(x, y: Integer; var MineCount: Integer);
  var
    i, j: Integer;
  begin
    for i := y-1 to y+1 do
      for j := x-1 to x+1 do
        SweepPoint(j, i, MineCount);
  end;
  procedure SetMineCount(x, y: Integer; MineCount: Integer);
  begin
    if MineCount = 0 then
      FGrid[y][x] := cEmpty
    else
      FGrid[y][x] := MineCount.ToString[1];
  end;

var
  x, y: Integer;
  MineCount: Integer;
begin
  FGrid := StrToMatrix(GridStr);

  for y := Low(FGrid) to High(FGrid) do begin
    for x := Low(FGrid[y]) to High(FGrid[y]) do  begin

      MineCount := 0;

      if not IsMine(x, y)then begin

        SweepArea(x, y, MineCount);
        SetMineCount(x, y, MineCount);

      end;
    end;
  end;

  Result := MatrixToStr(FGrid);
end;

class function TMinesweeper.MatrixToStr(Matrix: TMatrix): string;
const
  sVectorSeperator = '\n';
var
  Vector: TVector;
  Value: TValue;
  VectorsProcessed: Integer;
begin
  Result := '';
  VectorsProcessed := 0;
  for Vector in FGrid do begin
    for Value in Vector do begin
      Result := Result + Value;
    end;

    if VectorsProcessed < Length(FGrid) - 1 then begin
      Result := Result + sVectorSeperator;
    end;

    Inc(VectorsProcessed);
  end;
end;

class function TMinesweeper.StrToMatrix(MatrixStr: string): TMatrix;

  function IsEscapeChar(Chr: Char): Boolean;
  const
    cEscapeCharacter = '\';
  begin
    Result := Chr = cEscapeCharacter;
  end;

var
  Chr: Char;
  Vector: TVector;
begin
  Result := [];
  Vector := [];

  for Chr in MatrixStr do begin
    if Chr.IsWhiteSpace
    or Chr.IsDigit
    or (Chr = cMine) then begin
      Vector := Vector + [Chr];
    end else if IsEscapeChar(Chr) then begin
      // EscapeChar seperates intraline rows
      Result := Result + [Vector];
      Vector := [];
    end else begin
      // Do Nothing
    end;
  end;

  // Add the final row
  Result := Result + [Vector];
end;

end.
