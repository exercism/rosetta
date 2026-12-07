unit uSeries;

interface

uses System.Generics.Collections;

type
  TSlice = class
  private
    FSeries : string;
    FMaxLength:integer;
  public
    constructor Create(aSeries :string);
    function slices(aLength:integer):TArray<string>;
  end;

implementation
uses SysUtils;
{ TSlice }

constructor TSlice.Create(aSeries :string);
begin
  FSeries := aSeries;
  FMaxLength := Length(aSeries);
end;

function TSlice.slices(aLength: integer): TArray<string>;
var I, MaxSlices:integer;
    aSlices:TArray<string>;
begin
  // edge cases
  if(FSeries = '') then
    raise EArgumentException.Create('series cannot be empty');
  if (aLength > FMaxLength) then
    raise EArgumentOutOfRangeException.Create('slice length cannot be greater than series length');
  if (aLength = 0) then
    raise EArgumentOutOfRangeException.Create('slice length cannot be zero');
  if (aLength<=0) then
    raise EArgumentOutOfRangeException.Create('slice length cannot be negative');

  // General formula to get
  MaxSlices := (FMaxLength - aLength) + 1;
  SetLength(aSlices, MaxSlices);

  for I := 1 to MaxSlices do
    aSlices[i-1] := copy(FSeries, i, aLength);

  result := aSlices;
end;

end.
