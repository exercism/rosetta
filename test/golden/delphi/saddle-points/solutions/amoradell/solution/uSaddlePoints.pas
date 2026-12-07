unit uSaddlePoints;

interface

uses
  uSaddlePointsTests;

type
  ISaddlePoints = interface
    ['{CCD2CAC9-8B71-4EB7-AE1E-8180F7C92260}']
    function Calculate:TArray<TTuple<integer,integer>>;
  end;

  function newSaddlePoints(aValues:TArray<TArray<integer>>):ISaddlePoints;

implementation

uses
  System.Generics.Collections;

type
  TSaddlePoints = class(TInterfacedObject, ISaddlePoints)
  private
    FValues: TArray<TArray<integer>>;
    FNominees: TList<TTuple<integer,integer>>;
    procedure FillNominees;
  public
    function Calculate: TArray<TTuple<integer,integer>>;
    constructor Create(aValues:TArray<TArray<integer>>);
    destructor Destroy; override;
  end;

function newSaddlePoints(aValues:TArray<TArray<integer>>):ISaddlePoints;
begin
  result := TSaddlePoints.Create(aValues);
end;

constructor TSaddlePoints.Create(aValues: TArray<TArray<integer>>);
begin
  inherited Create;
  FValues := aValues;
  FNominees := TList<TTuple<integer,integer>>.Create();
  FillNominees;
end;

procedure  TSaddlePoints.FillNominees;
var
  zArrayMaxRow: TArray<integer>;
  i, MaxValue: integer;

  function RowMaxValue: integer;
  var aCol:integer;
  begin
    result := 0;
    for aCol := Low(zArrayMaxRow) to High(zArrayMaxRow) do
    begin
      if (zArrayMaxRow[aCol] >= result) then
        result := zArrayMaxRow[aCol];
    end;
  end;

  procedure AddMaxValueToFNominees(aRow, aMaxValue:integer);
  var aCol:integer;
  begin
    for aCol := Low(zArrayMaxRow) to High(zArrayMaxRow) do
    begin
      if (zArrayMaxRow[aCol] = aMaxValue) then
        FNominees.Add(TTuple<integer,integer>.Create(aRow, aCol));
    end;
  end;

begin
  for i := Low(FValues) to High(FValues) do
  begin
    zArrayMaxRow := FValues[i];
    MaxValue := RowMaxValue;
    AddMaxValueToFNominees(i, MaxValue);
  end;
end;

destructor TSaddlePoints.Destroy;
begin
  FNominees.Free;
end;

function  TSaddlePoints.Calculate:TArray<TTuple<integer,integer>>;
var
  zSaddlePointsLaureates: TArray<TTuple<integer,integer>> ;
  zPoint: TTuple<integer,integer>;
  zArrayMinCol: TArray<integer>;
  i,j, MaxValue: integer;
  isMaxRowisMinCol:boolean;
begin
// It's called a "saddle point" because it is greater than or equal to
// every element in its row and the less than or equal to every element in
// its column.
  for i := 0 to pred(FNominees.count) do
  begin
    zPoint := FNominees.Items[i];
    MaxValue := FValues[zPoint.Value1][zPoint.Value2];
    isMaxRowIsMinCol := true;
    for j := Low(FValues) to High(FValues) do
    begin
      if (j <> zPoint.Value1) then
      begin
        zArrayMinCol := FValues[j];
        if (MaxValue > zArrayMinCol[zPoint.Value2]) then
        begin
          IsMaxRowIsMinCol := false;
          break;
        end;
      end;
    end;
    if ( IsMaxRowIsMinCol ) then
    begin
      SetLength(zSaddlePointsLaureates, Length(zSaddlePointsLaureates) + 1);
      zSaddlePointsLaureates[High(zSaddlePointsLaureates)] := FNominees.Items[i];
    end;
  end;
  result := zSaddlePointsLaureates;
end;


end.