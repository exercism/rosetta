unit uBinarySearch;

interface

type
  BinarySearch = class
  public
    class function Search(AInput : TArray<Integer>; AVal : integer) : integer;
  end;

implementation

{ BinarySearch }



class function BinarySearch.Search(AInput: TArray<Integer>;
  AVal: integer): integer;

  function FFind(AUpBnd, ALowBnd : integer): integer;
  var LNewBnd : integer;
  begin
    if AUpBnd - ALowBnd < 2 then
    begin
      Result := -1;
      if aval = Ainput[AUpBnd] then
        Result := AUpBnd;
      if aval = Ainput[ALowBnd] then
        Result := ALowBnd;
    end
    else
    begin
      LNewBnd := ALowBnd + (AUpBnd - ALowBnd) div 2;
      if (Aval < Ainput[LNewBnd]) then
        Result := FFind(LNewBnd, ALowBnd)
      else
        Result := FFind(AUpBnd, LNewBnd);
    end;
  end;
begin
  if Length(AInput) = 0 then
    Result := -1
  else
    Result := FFind(High(AInput), Low(AInput));
end;

end.
