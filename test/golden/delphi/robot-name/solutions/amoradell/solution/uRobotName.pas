unit uRobotName;

interface

type
  TRobot = class
  private
    FName: string;
    class var PrecName: string;
    function NewName: string;
  public
    property Name: string read FName write FName;
    procedure Reset;
    constructor Create;
    destructor Destroy; override;
  end;

implementation

uses Sysutils, System.Classes;

var
  RobotNames: TStringList;

constructor TRobot.Create;
begin
  FName := NewName;
end;

destructor TRobot.Destroy;
begin

  inherited;
end;

function TRobot.NewName: string;
var
  zName: string;
  zDigits: integer;
begin
  Randomize;
  repeat
    zName := chr(ord('A') + random(26)) + chr(ord('Z') - random(26));
    zName := zName + format('%.3d', [random(1000)]);
  until (RobotNames.IndexOf(zName) = -1);
  RobotNames.Add(zName);
  result := zName;
end;

procedure TRobot.Reset;
begin
  RobotNames.Delete(RobotNames.IndexOf(FName));
  FName := NewName;
end;

initialization

RobotNames := TStringList.Create;
RobotNames.Sorted := True;

finalization

RobotNames.Clear;
RobotNames.Free;

end.
