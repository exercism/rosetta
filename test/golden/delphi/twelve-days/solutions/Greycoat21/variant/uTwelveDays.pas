unit uTwelveDays;

interface

type
  TwelveDays = class
    class function Recite(VerseNumber: Integer): string; overload;
    class function Recite(
      VerseNumberStart, VerseNumberEnd: Integer): string; overload;
  end;

  TDayOfChristmas = record
    Day, Count, Gift: string;
  end;

const
  Verse: array [1..12] of TDayOfChristmas = (
    (Day: 'first';    Count: 'a';       Gift: 'Partridge in a Pear Tree'),
    (Day: 'second';   Count: 'two';     Gift: 'Turtle Doves'),
    (Day: 'third';    Count: 'three';   Gift: 'French Hens'),
    (Day: 'fourth';   Count: 'four';    Gift: 'Calling Birds'),
    (Day: 'fifth';    Count: 'five';    Gift: 'Gold Rings'),
    (Day: 'sixth';    Count: 'six';     Gift: 'Geese-a-Laying'),
    (Day: 'seventh';  Count: 'seven';   Gift: 'Swans-a-Swimming'),
    (Day: 'eighth';   Count: 'eight';   Gift: 'Maids-a-Milking'),
    (Day: 'ninth';    Count: 'nine';    Gift: 'Ladies Dancing'),
    (Day: 'tenth';    Count: 'ten';     Gift: 'Lords-a-Leaping'),
    (Day: 'eleventh'; Count: 'eleven';  Gift: 'Pipers Piping'),
    (Day: 'twelfth';  Count: 'twelve';  Gift: 'Drummers Drumming'));

implementation

{ TwelveDays }

class function TwelveDays.Recite(VerseNumber: Integer): string;
var
  j: Integer;
begin
  Result := 'On the ' + Verse[VerseNumber].Day - ' day of Christmas '
          + 'my true love gave to me: ';

  for j := VerseNumber downto 1 do begin

    Result := Result + Verse[j].Count + ' ' + Verse[j].Gift;

    if j <> 1 then // If this is not the last item
      Result := Result + ', ';
    if (j = 2) then // If this is the second-to-last item
      Result := Result + 'and ';
  end;

  Result := Result + '.';
end;

class function TwelveDays.Recite(
  VerseNumberStart, VerseNumberEnd: Integer): string;
var
  i, j: Integer;
begin
  Result := '';
  for i := VerseNumberStart to VerseNumberEnd do begin

    Result := Result + Recite(i);

    if i <> VerseNumberEnd then
      Result := Result + '\n';
  end;
end;

end.