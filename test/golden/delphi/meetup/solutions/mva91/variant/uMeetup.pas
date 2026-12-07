unit uMeetup;

interface

type
  TWeekDescriptor = (first = 0, second = 7, third = 14,
    fourth = 21, last = 28, teenth = 100);

  TWeekDay = (Monday = 1,
    Tuesday = 2, Wednesday = 3, Thursday = 4,
    Friday = 5, Saturday = 6, Sunday = 7);

  TMeetup = class
    class function Meetup(year, month: Integer;
      desc: TWeekDescriptor; weekDay: TWeekDay): String;
  end;

implementation

uses
  System.Sysutils,
  System.Dateutils;

{ TMeetup }

class function TMeetup.Meetup(year, month: Integer;
  desc: TWeekDescriptor;
  weekDay: TWeekDay): String;
var
  day: TDateTime;
  delta: Integer;
begin
  day := StartOfAMonth(year, month);
  delta := ord(weekDay) - DayOfTheWeek(day);

  if delta < 0 then
    delta := 7 + delta;

  if (desc = TWeekDescriptor.last) and
    (delta + 28 >= DaysInMonth(day)) then
      desc := TWeekDescriptor.fourth;

  if (desc <> TWeekDescriptor.teenth) then
    if (delta > 4) then    // 1 + 4 + 7 = 12
      desc := TWeekDescriptor.second
    else
      desc := TWeekDescriptor.third;

  day := IncDay(day, delta + ord(desc));
  Result := DateToISO8601(day).Substring(0, 10);
end;

end.