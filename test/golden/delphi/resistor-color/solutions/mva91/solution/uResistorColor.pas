unit uResistorColor;

interface


uses
  System.Generics.Collections;

type
  TResistor = class
  private
    class var FColors: TList<String>;
    class constructor Create;
    class destructor Destroy;
  public
    class function ColorCode(strColor: String): Integer;
    class function Colors: TArray<String>;
  end;

implementation

{Colors
Black: 0
Brown: 1
Red: 2
Orange: 3
Yellow: 4
Green: 5
Blue: 6
Violet: 7
Grey: 8
White: 9}


class constructor TResistor.Create;
begin
  FColors := TList<String>.Create;
  FColors.AddRange(['black', 'brown', 'red', 'orange', 'yellow', 'green',
    'blue', 'violet', 'grey', 'white']);
end;

class destructor TResistor.Destroy;
begin
  FColors.Free;
end;

class function TResistor.ColorCode(strColor: String): Integer;
begin
  Result := FColors.IndexOf(strColor);
end;

class function TResistor.Colors: TArray<String>;
begin
  Result := FColors.ToArray;
end;

end.