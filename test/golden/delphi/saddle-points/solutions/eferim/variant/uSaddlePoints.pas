unit uSaddlePoints;

interface

uses uSaddlePointsTests;

type
  ISaddlePoints = interface
    function Calculate : TArray<TTuple<integer,integer>>;
  end;

  function newSaddlePoints(values: TArray<TArray<integer>>) : ISaddlePoints;

implementation

uses System.Generics.Collections, System.SysUtils;

type

  TSaddlePoint = class(TInterfacedObject, ISaddlePoints)
  private

  type
    TRow = TArray<integer>;
    TMatrix = TArray<TRow>;
    TLocTuple = TTuple<integer, integer>;
    TTupleList = TList<TLocTuple>;

  var
    FValues : TMatrix;
    FRowMaxes : TTupleList;
    procedure FFindMaxes(ARow : TRow; ArowInd : integer);
    function FIsMin(AEl : TLocTuple) : boolean;
    function FFindSaddles : TArray<TLocTuple>;
  public
    constructor Create(values: TMatrix);
    destructor Destroy; override;
    function Calculate : TArray<TlocTuple>;
  end;

function newSaddlePoints(values: TArray<TArray<integer>>) : ISaddlePoints;
begin
  Result := TSaddlePoint.Create(values);
end;

{ TsaddlePoint }

function TSaddlePoint.Calculate: TArray<TLocTuple>;
var i : integer;
begin
  for I := low(FValues) to High(FValues) do
    FFindMaxes(FValues[i], i);
  result := FFindSaddles;
end;

constructor TSaddlePoint.Create(values: TMatrix);
begin
  inherited Create;
  FValues := values;
  FRowMaxes := TTupleList.Create;
end;

destructor TSaddlePoint.Destroy;
begin
  FRowMaxes.DisposeOf;
  inherited;
end;

procedure TSaddlePoint.FFindMaxes(ARow : TRow; ArowInd : integer);
var
  I, Max: Integer;
  MaxList : TTupleList;
begin
  Max := low(integer);
  MaxList :=  TTupleList.Create;
  try
    for I := Low(ARow) to High(ARow) do
      if ARow[i] >= Max then
      begin
        if ARow[i] > Max then
        begin
          MaxList.Clear;
          Max := ARow[i];
        end;
        MaxList.Add(TLocTuple.Create(ArowInd,I));
      end;
    FRowMaxes.AddRange(MaxList.ToArray);
  finally
    MaxList.DisposeOf;
  end;
end;

function TSaddlePoint.FIsMin(AEl : TLocTuple) : boolean;
var I: Integer;
begin
  Result := true;
  for I := low(FValues) to High(FValues) do
    if FValues[i, AEl.Value2] < FValues[AEl.Value1, AEl.Value2] then
      exit(false);
end;

function TSaddlePoint.FFindSaddles : TArray<TLocTuple>;
var
  I: Integer;
begin
  for i := FRowMaxes.Count + 1 downto 0 do
    if not FIsMin(FRowMaxes.Items[i]) then
      FRowMaxes.Delete(i);
  Result := FRowMaxes.ToArray;
end;

end.
