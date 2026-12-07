unit uBookStore;

interface

type
  IBasket = interface
    function Total : integer;
  end;

  function NewBasket(Basket: TArray<integer>) : IBasket;

implementation

uses System.Generics.Collections;

type
  TBasket = class(TInterfacedObject, IBasket)
  private
    FColRangs : TList<integer>;
    FDiscounts : TDictionary<integer, single>;
    function CombValue(ACom : TList<integer>) : integer;
  public
    constructor Create(ABasket: TArray<integer>);
    destructor Destroy; override;
    function Total : integer;
  end;

function NewBasket(Basket: TArray<integer>) : IBasket;
begin
  Result := TBasket.Create(Basket);
end;

{ TBasket }

constructor TBasket.Create(ABasket: TArray<integer>);
var
  FQtys : TDictionary<integer, integer>;
  BSets : TList<integer>;

  function FindQty(ABasket: TArray<integer>) : TDictionary<integer, integer>;
  var B : integer;
  begin
    Result :=  TDictionary<integer, integer>.Create;
    for B in ABasket do
    if not Result.ContainsKey(B) then
      Result.Add(B, 1)
    else
      Result.Items[B] := Result.Items[B] + 1;
  end;

  function QtyToSets(AQtys : TDictionary<integer, integer>) : TList<integer>;
  var BSet: TPair<integer, integer>;
  begin
    Result := TList<integer>.Create;
    for BSet in AQtys do
      Result.Add(BSet.Value);
    Result.Sort;
  end;

  function RangOfSets(ASets : TList<integer>) : TList<integer>;
  var i, R, Tmp: Integer;
  begin
    Result := TList<integer>.Create;
    if ASets.Count >= 0 then
      for i := 0 to ASets.Last - 1 do
      begin
        Tmp := 0;
        for R in ASets do
          if R - i > 0 then
            inc(Tmp);
        Result.Add(Tmp);
      end;
  end;

begin
  // Discounts
  FDiscounts := TDictionary<integer, single>.Create;
  FDiscounts.Add(1, 1);
  FDiscounts.Add(2, 0.95);
  FDiscounts.Add(3, 0.9);
  FDiscounts.Add(4, 0.8);
  FDiscounts.Add(5, 0.75);

  // Find qty of each book
  FQtys :=  FindQty(ABasket);

  // Group to sets
  BSets := QtyToSets(FQtys);
  FQtys.DisposeOf;

  // Make rang of sets
  FColRangs := RangOfSets(BSets);
  BSets.DisposeOf;
end;

destructor TBasket.Destroy;
begin
  FDiscounts.DisposeOf;
  FColRangs.DisposeOf;
  inherited;
end;

function TBasket.Total : integer;
var LVal : integer;

  procedure Recombine;
  begin
    if FColRangs.First - FColRangs.Last > 1 then
    begin
      FColRangs[0] := FColRangs.First - 1;
      FColRangs[FColRangs.Count - 1] := FColRangs.Last + 1;
      FColRangs.Sort;
      FColRangs.Reverse;
    end;
  end;

begin
  if FColRangs.Count = 0 then
    exit(0);
  Result := CombValue(FColRangs);

  while FColRangs.First - FColRangs.Last > 1 do
  begin
    Recombine;
    LVal := CombValue(FColRangs);
    if LVal < Result then
      Result := LVal;
  end;

end;

function TBasket.CombValue(ACom : TList<integer>) : integer;
var
  S: integer;
begin
  Result := 0;
  for S in Acom do
    Result := Result + round(S * 800 * FDiscounts[S]);
end;

end.
