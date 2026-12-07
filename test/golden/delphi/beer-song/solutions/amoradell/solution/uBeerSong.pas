unit uBeerSong;

interface

type
  Beer = class
    class function Recite(iStart, iTakeDown: integer ): string;
    class function Verse(iFirstBottle: integer): string;
  end;

implementation
uses
  System.Sysutils, System.Math;

class function Beer.Verse(iFirstBottle: integer):string;
const moreBottles : string = '%d bottles of beer on the wall, %d bottles of beer.\nTake one down and pass it around, %d bottles of beer on the wall.\n';
const twoBottles : string = '%d bottles of beer on the wall, %d bottles of beer.\nTake one down and pass it around, %d bottle of beer on the wall.\n';
const oneBottle : string = '%d bottle of beer on the wall, %d bottle of beer.\nTake it down and pass it around, no more bottles of beer on the wall.\n';
const buySomeMore : string = 'No more bottles of beer on the wall, no more bottles of beer.\nGo to the store and buy some more, %d bottles of beer on the wall.\n';
begin
  case iFirstBottle of
    0: result := Format(buySomeMore, [99]);
    1: result := Format(oneBottle, [iFirstBottle, iFirstBottle]);
    2: result := Format(twoBottles, [iFirstBottle, iFirstBottle, iFirstBottle - 1]);
  else
    result := Format(moreBottles, [iFirstBottle, iFirstBottle, iFirstBottle - 1]);
  end;
end;

class function Beer.Recite(iStart, iTakeDown:integer):string;
var
  i, iLast: integer;
begin
  result := '';
  iLast := Max(iStart - (iTakeDown - 1), 0);
  for i := iStart downto iLast do
    result := result + Verse(i) + '\n';
  // remove last line feed
  result := Copy(result, 1, Length(result) - 2);
end;

end.