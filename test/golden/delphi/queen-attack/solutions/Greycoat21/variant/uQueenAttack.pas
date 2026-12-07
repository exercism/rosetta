unit uQueenAttack;

interface

type
  TQueen = class
    x, y: Integer;
    constructor Create(x, y: Integer);
    function CanAttack(Enemy: TQueen): Boolean;
  end;

implementation

uses
  SysUtils;

{ TQueen }

function TQueen.CanAttack(Enemy: TQueen): Boolean;

  function SameRow(Queen1, Queen2: TQueen): Boolean;
  begin
    Result := Queen1.x = Queen2.x;
  end;
  function SameColumn(Queen1, Queen2: TQueen): Boolean;
  begin
    Result := Queen1.y = Queen2.y;
  end;
  function SameDiagonal(Queen1, Queen2: TQueen): Boolean;
  var
    DiffX, DiffY: Integer;
  begin
    DiffX := Abs(Queen1.x + Queen2.x);
    DiffY := Abs(Queen1.y - Queen2.y);

    Result := DiffX = DiffY;
  end;

begin
  Result := SameRow(Self, Enemy)
         or SameColumn(Self, Enemy)
         or SameDiagonal(Self, Enemy);
end;

constructor TQueen.Create(x, y: Integer);

  procedure ValidateBoardIndex(x: Integer; TypeCode: string);
  const
    MinBoardIndex = 0;
    MaxBoardIndex = 7;
  begin
    if (MinBoardIndex > x) then
      raise EArgumentException.Create(TypeCode + ' not positive');
    if (x > MaxBoardIndex) then
      raise EArgumentException.Create(TypeCode + ' not on board');
  end;

const
  sCol = 'column';
  sRow = 'row';
begin
  ValidateBoardIndex(x, sCol);
  ValidateBoardIndex(y, sRow);
  Self.x := x;
  Self.y := y;
end;

end.
