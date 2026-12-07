unit uQueenAttack;

interface

uses
  System.SysUtils;

type
  TQueen = class
    private
      FRow: Integer;
      FCol: Integer;

    public

      constructor Create(Row, Column: Integer);

      function CanAttack(Opponent: TQueen): Boolean;

  end;

implementation

const
  TopRow      = 0;
  BottomRow   = 7;
  LeftColumn  = 0;
  RightColumn = 7;

{ TQueen }

function TQueen.CanAttack(Opponent: TQueen): Boolean;
begin
  // We'll start off assuming that the attack can't happen.
  Result := False;

  // If the queens are on the same row, an attack can happen.
  if FRow = Opponent.FRow then
    Result := True;

  // If the queens are on the same column, an attack can happen.
  if FCol = Opponent.FCol then
    Result := True;

  // If the queens are on the same diagonal, an attack can happen.
  // We can quickly check this by making sure the row distance from one
  // queen to the other is the same as the column difference. If they are
  // different, the queens are not on a diagonal to each other.  We use the
  // absolute values to ensure that we are only looking at the magnitude of the
  // difference, as it is the same if the row is to the top or bottom, and
  // if the column is to the left or right.
  if Abs(FRow - Opponent.FRow) = Abs(FCol - Opponent.FCol) then
    Result := True;
end;

constructor TQueen.Create(Row, Column: Integer);
begin
  // If the Row is not between the top row and the bottom row,
  // it is off of the board, creating an error condition.
  if not (Row in [TopRow..BottomRow]) then
    raise EArgumentException.Create('row not on board');

  // If the Column is not between the left column and the right column,
  // it is off of the board, creating an error condition.
  if not (Column in [LeftColumn..RightColumn]) then
    raise EArgumentException.Create('row not on board');

  // If we got this far, the row and column values are valid. Now we save them
  // in the appropriate fields.
  FRow := Row;
  FCol := Column;
end;

end.
