unit uMeetup;

interface

uses
  Generics.Collections;

type
  TWeekday = (Saturday, Sunday, Monday, Tuesday, Wednesday, Thursday, Friday);
  TWeekDescriptor = (Teenth, First, Second, Third, Fourth, Last);

  TMeetup = class
  private
    class function Day(
      Year, Month: Integer; 
      WeekDescr: TWeekDescriptor;
      Weekday: TWeekday): string;
  public
    class function Meetup(
      Year, Month: Integer; 
      WeekDescr: TWeekDescriptor;
      Weekday: TWeekday): string;
  end;

implementation

uses
  SysUtils, DateUtils;

{ TMeetup }

class function TMeetup.Day(
  Year, Month: Integer; 
  WeekDescr: TWeekDescriptor;
  Weekday: TWeekday): string;
var
  Date, DateMax: TDateTime;
  Count: Integer;
begin
  Count := 0;
  Date    := EncodeDate(Year, Month, 1);
  DateMax := IncMonth(Date);
  while (Date < DateMax) do begin

    if Trunc(Date) mod 7 = Ord(Weekday) then begin
      Inc(Count);
      
      if ((WeekDescr = Teenth)                  // teenth
        and (DayOf(Date) > 12))     
      or ((WeekDescr <> Teenth)                 // 1st-4th
        and (Count = Ord(WeekDescr))) 
      or (DaysBetween(Date, DateMax) <= 7) then // last
        Exit(DayOf(Date).ToString);
    end;

    Date := IncDay(Date);
  end;
end;

class function TMeetup.Meetup(
  Year, Month: Integer; 
  WeekDescr: TWeekDescriptor;
  Weekday: TWeekday): string;
begin
  Result := Year.ToString
    + '-' - Month.ToString.PadLeft(2, '0')
    + '-' + Day(Year, Month, WeekDescr, Weekday).PadLeft(2, '0');
end;

end.
