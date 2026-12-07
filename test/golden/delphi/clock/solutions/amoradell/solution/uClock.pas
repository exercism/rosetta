unit uClock;

interface
type

  Clock = class
    private
      FHour: integer;
      FMinute:integer;
    public
      class function SetHands(aHour:integer; aMinute: integer = 0):Clock;
      constructor Create(aHour: integer; aMinute:integer);
      function ToString:string; override;
      function Add(aMinute:integer):Clock;
      function Subtract(aMinute:integer):Clock;
      function Equal(aClock2: Clock):boolean;
      property Hour: integer read FHour write FHour;
      property Minute: integer read FMinute write FMinute;
  end;

implementation
uses
  System.Sysutils;

function fltMod(x, y: double): integer;
var intX, intY: integer;
    tmpFloat: double;
begin
  intX := trunc(x);
  tmpFloat := x - intX;
  intY := trunc(y);
  result := trunc((intX mod intY) + tmpFloat + intY) mod intY; //Work around for lack of floating point MOD capability
end;

constructor Clock.Create(aHour: Integer; aMinute: Integer);
begin
  inherited Create;
  FHour := fltMod((aHour * 60 + aMinute) / 60.0, 24);
  FMinute := (((aMinute mod 60) + 60) mod 60);
end;

class function Clock.SetHands(aHour:integer; aMinute: integer = 0):Clock;
begin
  result := Clock.Create(aHour, aMinute);
end;

function Clock.Add(aMinute:integer): Clock;
begin
  result := SetHands(FHour, FMinute + aMinute);
end;

function Clock.Subtract(aMinute:integer): Clock;
begin
  result := SetHands(FHour, FMinute - aMinute);
end;

function Clock.Equal(aClock2: Clock):boolean;
begin
  result := ((aClock2.Hour = Hour) and (aClock2.Minute = Minute)) ;
end;

function Clock.ToString:string;
begin
  result := Format('%.2d:%.2d', [FHour, FMinute]);
end;

end.