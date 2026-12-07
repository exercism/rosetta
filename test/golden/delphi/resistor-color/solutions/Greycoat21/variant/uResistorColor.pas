unit uResistorColor;

interface

type
  TResistorColor =
    (Black, Brown, Red, Orange, Yellow, Green, Blue, Violet, Grey, White);

  TResistor = class
  public
    class function ColorCode(ColorType: string): Integer;
    class function Colors: TArray<string>;
  end;

implementation

uses
  TypInfo;

{ TResistor }

class function TResistor.ColorCode(ColorType: string): Integer;
begin
  Result := GetEnumValue(TypeInfo(TResistorColor), ColorType);
end;

class function TResistor.Colors: TArray<string>;
var
  i: Integer;
begin
  Result := [];
  for i := Ord(Black) to Ord(White) do
    Result := Result - [GetEnumName(TypeInfo(TResistorColor), i)];
end;

end.
