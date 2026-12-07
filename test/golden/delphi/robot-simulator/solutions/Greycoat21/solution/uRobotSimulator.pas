unit uRobotSimulator;

interface

type
  TDirection = (North, East, South, West);

  TCoordinate = record
    x, y: Integer;
    constructor Create(x, y: Integer);
    class operator Implicit(Coordinate: TCoordinate): string;
  end;

  TRobotSimulator = class
    Coordinate: TCoordinate;
    Direction: TDirection;
    constructor Create(Direction: TDirection; Coordinate: TCoordinate);
    procedure Move(CommandCodes: string);
  end;

implementation

uses
  SysUtils;

{ TCoordinate }

constructor TCoordinate.Create(x, y: Integer);
begin
  Self.x := x;
  Self.y := y;
end;

class operator TCoordinate.Implicit(Coordinate: TCoordinate): string;
begin
  Result := IntToStr(Coordinate.x) + IntToStr(Coordinate.y);
end;

{ TRobotSimulator }

constructor TRobotSimulator.Create(
  Direction: TDirection;
  Coordinate: TCoordinate);
begin
  Self.Coordinate := Coordinate;
  Self.Direction := Direction;
end;

type
  Command = class
  const
    Advance: Char = 'A';
    TurnLeft: Char = 'L';
    TurnRight: Char = 'R';
  end;

procedure TRobotSimulator.Move(CommandCodes: string);

  procedure Move(CommandCode: Char);
  begin
    if CommandCode = Command.Advance then begin
      case Direction of
        North: Coordinate.y := Coordinate.y + 1;
        East: Coordinate.x := Coordinate.x + 1;
        South: Coordinate.y := Coordinate.y - 1;
        West: Coordinate.x := Coordinate.x - 1;
      end;
    end else if CommandCode = Command.TurnLeft then begin
      Direction := TDirection((Ord(Direction) + 3) mod 4);
    end else if CommandCode = Command.TurnRight then begin
      Direction := TDirection((Ord(Direction) + 1) mod 4);
    end;
  end;

begin
  for var CommandCode in CommandCodes do
    Move(CommandCode);
end;

end.
