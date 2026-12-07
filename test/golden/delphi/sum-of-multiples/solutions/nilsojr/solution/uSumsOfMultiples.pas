unit uSumsOfMultiples;

interface

uses
  System.Generics.Collections;

type
  TMultiplesOf = class
  private
    class function Contains(AList: array of Integer; ANumber: Integer): boolean;
  public
    class function Sum(AMax: Integer; ANumbers: array of integer): Integer;
    class var IntList: TArray<Integer>;
  end;

implementation

uses
  System.Math;

{ TMultiplesOf }

class function TMultiplesOf.Contains(AList: array of Integer;
  ANumber: Integer): boolean;
var
  I: Integer;
begin
  Result := False;
  for I := Low(AList) to High(AList) do
    if AList[I] = ANumber then
    begin
      Result := True;
      Break;
    end;
end;

class function TMultiplesOf.Sum(AMax: Integer;
  ANumbers: array of integer): Integer;
var
  LItem: Integer;
  I: Integer;
  LLista: array of Integer;
begin
  Result := 0;
  for LItem in ANumbers do
  begin
    if LItem > 0 then
    begin
      for I := 1 to AMax - 1 do
        if (I mod LItem = 0) and not(Contains(LLista, I)) then
          Insert(I, LLista, High(LLista));
    end;
  end;
  Result := SumInt(LLista);
end;

end.
