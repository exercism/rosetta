unit uClock;

interface

type
  Clock = class
  private
    FTime : TTime;
    function FMinsToClock(AMins: integer) : integer;
  public
    class function SetHands(AHrs: integer; AMins : integer = 0) : Clock;
    function ToString : string; reintroduce;
    function Add(AMins : integer) : Clock;
    function Subtract(AMins : integer) : Clock;
    function Equal(AClock : Clock) : boolean;
    constructor Create(AHrs: integer; AMins : integer);
  end;

implementation

uses System.SysUtils;

const
  MINUTES = 60;
  HOURS = 24;
  DAY_MINS = HOURS * MINUTES;

{ Clock }

class function Clock.SetHands(AHrs, AMins: integer): Clock;
begin

  Result := Clock.Create(AHrs, AMins);
end;

function Clock.Add(AMins: integer): Clock;
var LM : integer;
begin
  LM := FMinsToClock(AMins);
  FTime := FTime + EncodeTime(LM div MINUTES, LM mod MINUTES, 0, 0);
  Result := self;
end;

constructor Clock.Create(AHrs, AMins: integer);
var LT : integer;
begin
  inherited Create;
  LT := FMinsToClock(AHrs * MINUTES + AMins);
  FTime := EncodeTime(LT div MINUTES, LT mod MINUTES, 0, 0);
end;

function Clock.Equal(AClock: Clock): boolean;
begin
  Result := FTime = AClock.FTime;
end;

function Clock.FMinsToClock(AMins: integer): integer;
begin
  Result := (DAY_MINS +  AMins mod DAY_MINS) mod DAY_MINS;
end;

function Clock.Subtract(AMins: integer): Clock;
begin
  Result := add(-AMins);
end;

function Clock.ToString: string;
begin
  DateTimeToString(Result, 'hh:mm', FTime);
end;

end.
