unit uRobotName;

interface

uses
  System.Generics.Collections;

type
  TRobot = class
  private
    class var FListOfNames : TList<string>;
    FName : string;
    procedure GenerateName;
    function IsUnique: Boolean;
    class constructor Create;
    class destructor Destroy;
  Public
    function Name : string;
    procedure Reset;
    constructor Create;
    destructor Destroy; override;
    const
      MaxNum = 675999;
  end;

implementation

uses
  System.SysUtils;
{ TRobot }

function TRobot.IsUnique: Boolean;
begin
  Result := not FListOfNames.Contains(FName);
end;

function TRobot.Name: string;
begin
  Result := FName;
end;

constructor TRobot.Create;

begin
  GenerateName;
  while not IsUnique do
    GenerateName;
  FListOfNames.Add(FName);
end;

class destructor TRobot.Destroy;
begin
  FListOfNames.DisposeOf;
end;

class constructor TRobot.Create;
begin
  FListOfNames := TList<string>.create;
end;

destructor TRobot.Destroy;
begin
  inherited;
end;

procedure TRobot.GenerateName;
var LNum, LAlpha : integer;

begin
  LNum := Random(MaxNum + 1);
  LAlpha := LNum div 1000;
  Fname :=  format('%s%s%.3d', [Char (LAlpha div 26 + 65), Char(LAlpha mod 26 + 65), (LNum mod 1000)]);
end;


procedure TRobot.Reset;
begin
  while not IsUnique do
    GenerateName;
  if IsUnique then
    FListOfNames.Add(FName);
end;

initialization

Randomize;

end.
