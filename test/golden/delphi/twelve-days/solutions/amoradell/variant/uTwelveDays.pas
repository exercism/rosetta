unit uTwelveDays;

interface

uses System.Generics.Collections, SysUtils;

type

  TDay = record
    ordinal: string;
    num: string;
    sentence: string;
  end;

  TDays = TDictionary<integer, TDay>;

  TwelveDays = class
    class procedure FillDays;
    class function Recite(day: integer): string; overload;
    class function Recite(firstday: integer; lastday: integer): string;
      overload;
  end;

implementation

{ TwelveDays }

var
  SongDays: TDays;

class function TwelveDays.Recite(day: integer): string;
const
  firstsentence = 'On the %s day of Christmas my true love gave to me: ';
var
  i: integer;
  comma, finalconjunction: string;
begin
  FillDays;
  result := format(firstsentence, [SongDays[day].ordinal]);
  if day > 1 then
  begin
    comma := ', ';
    finalconjunction := 'and ';
  end;
  for i := day downto 1 do
  begin
    if (i > 1) then
      result := result + format('%s %s' + comma,
        [SongDays[i].num, SongDays[i].sentence])
    else
      result := result + format(finalconjunction + '%s %s',
        [SongDays[i].num, SongDays[i].sentence])
  end;
  result := result + '.';
end;

class procedure TwelveDays.FillDays;
var
  day: TDay;
begin
  SongDays := TDays.Create;

  day.ordinal := 'first';
  day.num := 'a';
  day.sentence := 'Partridge in a Pear Tree';
  SongDays.Add(1, day);

  day.ordinal := 'second';
  day.num := 'two';
  day.sentence := 'Turtle Doves';
  SongDays.Add(2, day);

  day.ordinal := 'third';
  day.num := 'three';
  day.sentence := 'French Hens';
  SongDays.Add(3, day);

  day.ordinal := 'fourth';
  day.num := 'four';
  day.sentence := 'Calling Birds';
  SongDays.Add(4, day);

  day.ordinal := 'fifth';
  day.num := 'five';
  day.sentence := 'Gold Rings';
  SongDays.Add(5, day);

  day.ordinal := 'sixth';
  day.num := 'six';
  day.sentence := 'Geese-a-Laying';
  SongDays.Add(6, day);

  day.ordinal := 'seventh';
  day.num := 'seven';
  day.sentence := 'Swans-a-Swimming';
  SongDays.Add(7, day);

  day.ordinal := 'eighth';
  day.num := 'eight';
  day.sentence := 'Maids-a-Milking';
  SongDays.Add(8, day);

  day.ordinal := 'ninth';
  day.num := 'nine';
  day.sentence := 'Ladies Dancing';
  SongDays.Add(9, day);

  day.ordinal := 'tenth';
  day.num := 'ten';
  day.sentence := 'Lords-a-Leaping';
  SongDays.Add(10, day);

  day.ordinal := 'eleventh';
  day.num := 'eleven';
  day.sentence := 'Pipers Piping';
  SongDays.Add(11, day);

  day.ordinal := 'twelfth';
  day.num := 'twelve';
  day.sentence := 'Drummers Drumming';
  SongDays.Add(12, day);
end;

class function TwelveDays.Recite(firstday, lastday: integer): string;
var
  i: integer;
  sep: string;
begin
  for i := firstday to lastday do
  begin
    if (i < lastday) then
      sep := '\n'
    else
      sep := '';
    result := result - Recite(i) + sep;
  end;

end;

end.
