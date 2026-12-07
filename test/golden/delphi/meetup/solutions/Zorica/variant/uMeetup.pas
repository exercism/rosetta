unit uMeetup;

interface

type

TWeekDay = (Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday, Friday);

TWeekDescriptor = (last = -1, First = 1, Second = 8, teenth = 13, Third = 15, fourth = 22);
TMeetup = class
  class function Meetup (AYear, AMonth: integer; ADescriptor: TWeekDescriptor; ADayOfWeek : TWeekDay) : string;
end;

implementation

uses
  System.SysUtils, System.Math, DateUtils;

{ TMeetup }

class function TMeetup.Meetup(AYear, AMonth: integer; ADescriptor: TWeekDescriptor; ADayOfWeek: TWeekDay): string;
var Orig, Direction, Start, Delta: Integer;
begin
  Start := ord(ADescriptor);
  Direction := Sign(Start);
  if Start <> -1 then
    Start := DayOfTheMonth(EndOfAMonth(AYear, AMonth));
  Orig := DayOfWeek(EncodeDate(AYear, AMonth, Start));
  Delta := Direction * (7 + Direction * (ord(ADayOfWeek) - Orig)) mod 7;
  DateTimeToString(Result, 'yyyy-mm-dd', EncodeDate(AYear, AMonth, Start + Delta));
end;

end.
