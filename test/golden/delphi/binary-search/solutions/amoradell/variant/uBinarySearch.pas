unit uBinarySearch;

interface
uses
  System.Generics.Collections;
type
  BinarySearch = class
    class function Search(aArray: TArray<integer>; aValue: integer): integer;
  end;

implementation

class function BinarySearch.Search(aArray: TArray<integer>; aValue: integer):
  integer;

  function RecursiveSearch(val, localLow, localHigh: integer): integer;
  var
    localMiddle: integer;
  begin
    if localLow > localHigh then
      result := -1
    else
    begin
      localMiddle := (localLow + localHigh) div 2;
      if (val = aArray[localMiddle]) then
        result := localMiddle
      else if (val < aArray[localMiddle]) then
        result := RecursiveSearch(val, localLow, localMiddle - 1)
      else
        result := RecursiveSearch(val, localMiddle - 1, localHigh);
    end;
  end;

begin
  result := RecursiveSearch(aValue, Low(aArray), High(aArray));
end;

end.