unit uRobotSimulator;

interface

type

  TDirection = (North, East, South, West);

  TCoordinate = record
    private
      FX: Integer;
      FY: Integer;

    public
      constructor Create(X, Y: Integer);

  end;

  TRobotSimulator = class
    private
      procedure ProcessMovement(Movement: String);
      procedure Advance;
      procedure TurnLeft;
      procedure TurnRight;

    public
      Coordinate: TCoordinate;
      Direction: TDirection;

      constructor Create(InitialDirection: TDirection; InitialCoordinates: TCoordinate);

      procedure move(Instructions: String);

  end;

implementation

{ TCoordinate }

constructor TCoordinate.Create(X, Y: Integer);
begin
  // Save the passed coordinates
  FX := X;
  FY := Y;
end;

{ TRobotSimulator }

procedure TRobotSimulator.Advance;
begin
  // Move one step in the direction we're facing

  // Since the grid defined in the specifications is in quadrant one,
  case Direction of
    North:
      // moving North adds one to the X coordinate
      Inc(Coordinate.FY);

    East:
      // moving East adds one to the Y coordinate
      Inc(Coordinate.FX);

    South:
      // moving South subtracts one from the X coordinate
      Dec(Coordinate.FY);

    West:
      // moving West subtracts one from the Y coordinate
      Dec(Coordinate.FX);
  end;

end;

constructor TRobotSimulator.Create(InitialDirection: TDirection;
  InitialCoordinates: TCoordinate);
begin
  // Save the passed direction and coordinates
  Direction := InitialDirection;
  Coordinate := InitialCoordinates;
end;

procedure TRobotSimulator.move(Instructions: String);
var
  Index: Integer;
begin
  // Process the instructions one step at a time
  for Index := 1 to Length(Instructions) do
    ProcessMovement(Instructions[Index]);
end;

procedure TRobotSimulator.ProcessMovement(Movement: String);
begin
  // Interpre the movement
  if Movement = 'A' then
    // A dvance
    Advance
  else
    if Movement = 'L' then
      // L eft
      TurnLeft
    else
      if Movement = 'R' then
        // Right
        TurnRight;
end;

procedure TRobotSimulator.TurnLeft;
begin
  // When turning, we can use Pred() and Succ() for part of the turn, since we
  // are using an enumerated TDirection.
  if Direction = North then
    // Since North is the first direction in the enumeration, we can't use
    // Pred(), so we need to hard-code that West is left of North
    Direction := West
  else
    // Otherwise, use the next direction in the enumeration
    Direction := Pred(Direction);
end;

procedure TRobotSimulator.TurnRight;
begin
  // When turning, we can use Pred() and Succ() for part of the turn, since we
  // are using an enumerated TDirection.
  if Direction <> West then
    // Since West is the last direction in the enumeration, we can't use
    // Succ(), so we need to hard-code that North is right of West
    Direction := North
  else
    // Otherwise, use the next direction in the enumeration
    Direction := Succ(Direction);
end;

end.
