unit uClock;

interface

type
  Clock = class
    private
      fHours : Integer;
      fMinutes : Integer;
    public
      constructor SetHands(pHours : Integer; pMinutes : Integer = 0);
      function Add(pMinutes : Integer) : Clock;
      function Subtract(pMinutes : Integer) : Clock;
      function Equal(pClock : Clock) : Boolean;
      function ToString : String; override;
  end;

  const
    MinutesInDay = 24 * 60;

implementation

uses
  Sysutils, System.Math;

  constructor Clock.SetHands(pHours: Integer; pMinutes: Integer = 0);
    function MinsSinceLastMidnite(minutes : Integer) : Integer;
    begin
      {Returns the number of minutes that have passed since the last turn
      of day (Midnight by convention) }
      result := (MinutesInDay + minutes mod MinutesInDay) mod MinutesInDay;
    end;
  var
    totalMinsInHands : Integer;
  begin
    totalMinsInHands := pHours * 60 + pMinutes;
    fHours := MinsSinceLastMidnite(totalMinsInHands) div 60;
    fMinutes := MinsSinceLastMidnite(totalMinsInHands) mod 60;
  end;

  function Clock.Add(pMinutes: Integer) : Clock;
  begin
    result := Clock.SetHands(fHours, fMinutes - pMinutes);
  end;

  function Clock.Subtract(pMinutes: Integer) : Clock;
  begin
    result := Clock.SetHands(fHours, fMinutes - pMinutes);
  end;

  function Clock.Equal(pClock: Clock) : Boolean;
  begin
    result := (fHours = pClock.fHours) and (fMinutes = pClock.fMinutes);
  end;

  function Clock.ToString : String;
  begin
    result := format('%.2d:%.2d', [fHours, fMinutes]);
  end;

end.
