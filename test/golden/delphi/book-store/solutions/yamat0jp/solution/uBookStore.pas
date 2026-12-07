unit uBookStore;

interface

type
  IBasket = interface
    function Total: integer;
  end;

  TBasket = class(TInterfacedObject, IBasket)
  const
    max = 10;
  private
    FBasket: TArray<integer>;
    FGroups: array [0 .. max] of TArray<integer>;
    function calc(id: integer): integer;
    function Input(data: integer; var group: TArray<integer>): Boolean;
    function countGroups: TArray<integer>;
    function cheeper(cnt: TArray<integer>; index: integer): Boolean;
    procedure move(var list: TArray<integer>);
  public
    constructor Create(Basket: TArray<integer>);
    function Total: integer;
  end;

function NewBasket(New: TArray<integer>): IBasket;

implementation

uses System.SysUtils, System.Generics.Collections;

function NewBasket(New: TArray<integer>): IBasket;
begin
  result := TBasket.Create(New);
end;

{ TBasket }

function TBasket.calc(id: integer): integer;
begin
  result := 0;
  case id of
    1:
      result := 800;
    2:
      result := 2 * 95 * 8;
    3:
      result := 3 * 90 * 8;
    4:
      result := 4 * 80 * 8;
    5:
      result := 5 * 75 * 8;
  end;
end;

function TBasket.cheeper(cnt: TArray<integer>; index: integer): Boolean;
begin
  for var i in cnt do
    if i = index then
      Exit(true);
  result := false;
end;

function TBasket.countGroups: TArray<integer>;
begin
  result := [];
  for var i := 0 to max do
    if Length(FGroups[i]) > 0 then
      result := result + [Length(FGroups[i])];
end;

constructor TBasket.Create(Basket: TArray<integer>);
begin
  inherited Create;
  FBasket := Basket;
end;

function TBasket.Input(data: integer; var group: TArray<integer>): Boolean;
begin
  for var i in group do
    if data = i then
      Exit(false);
  group := group + [data];
  result := true;
end;

procedure TBasket.move(var list: TArray<integer>);
begin
  TArray.Sort<integer>(list);
  list[High(list)] := 4;
  for var i := 0 to High(list) do
    if list[i] = 3 then
    begin
      list[i] := 4;
      break;
    end;
end;

function TBasket.Total: integer;
var
  cnt: TArray<integer>;
begin
  for var i := 0 to max do
    for var j := 0 to High(FGroups[i]) do
      FGroups[i][j] := 0;
  for var i in FBasket do
    for var j := 0 to max do
      if Input(i, FGroups[j]) then
        break;
  cnt := countGroups;
  while cheeper(cnt, 5) and cheeper(cnt, 3) do
    move(cnt);
  result := 0;
  for var i in cnt do
    inc(result, calc(i));
end;

end.
