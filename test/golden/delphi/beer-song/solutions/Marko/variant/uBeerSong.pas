unit uBeerSong;

interface

uses
  system.sysUtils;

type
  Beer = class
  private
    class function SingleLine(aBottles : integer) : string;
  public
    class function Recite(SB, TD : Integer) : string;
 end;

implementation

{ Beer }

class function Beer.Recite(SB, TD: Integer): string;
var i : Integer;
begin
  for i := sb downto (sb - TD + 1) do
    if (sb - i) >= 0 then
      Result := result + '\n' + SingleLine(i)
    else
      result := SingleLine(i);
end;

class function Beer.SingleLine(aBottles : integer) : string;

function Evals(asb : integer) : string;
begin
  result := 's';
  if asb = 1 then
    result := '';
end;

begin
  case aBottles  of
    0 :  result := 'No more bottles of beer on the wall, no more bottles of beer.\n'
                + 'Go to the store and buy some more, 99 bottles of beer on the wall.\n';
    1 : result := Format('%d bottle of beer on the wall, %0:d bottle of beer.\nTake it down and pass it around, no more bottles of beer on the wall.\n',
                        [aBottles]);
  else
    Result := Format('%d bottle%s of beer on the wall, %:0d bottle%s of beer.\nTake one down and pass it around, %d bottle%s of beer on the wall.\n',
                    [aBottles, Evals(aBottles), aBottles - 1, Evals(aBottles - 1)]);
  end;
end;

end.
