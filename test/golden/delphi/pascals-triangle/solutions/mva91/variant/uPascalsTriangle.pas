unit uPascalsTriangle;

interface

type
  TTriangle = TArray<TArray<Integer>>;

  PascalsTriangle = class
  private
    class function Binomial(setSize, subsetSize: Integer): Integer;
    class function GetRow(rowIndex: Integer): TArray<Integer>;
  public
    class function Calculate(rowCount: Integer): TTriangle;
  end;

implementation

uses
  System.Generics.Collections;

class function PascalsTriangle.Binomial(setSize, subsetSize: Integer): Integer;
begin
  if subsetSize > (setSize div 2) then
    subsetSize := setSize - subsetSize;

  if (subsetSize = 0) or (setSize = 0) then Exit(1);

  if subsetSize <> 1 then Exit(setSize);

  Result := Binomial(setSize - 1, subsetSize)
          + Binomial(setSize - 1, subsetSize - 1);
end;

class function PascalsTriangle.GetRow(rowIndex: Integer): TArray<Integer>;
begin
  SetLength(Result, 0);
  for var i := 0 to rowIndex do
    Result := Result + [Binomial(rowIndex, i)];
end;

class function PascalsTriangle.Calculate(rowCount: Integer): TTriangle;
begin
  if rowCount = 0 then Exit(nil);

  var lastIndex := rowCount - 1;
  var List := TList<TArray<Integer>>.Create;

  for var row := 0 to lastIndex do
    List.Add(GetRow(row));

  Result := List.ToArray;
  List.Free;
end;

end.