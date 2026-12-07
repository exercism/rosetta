unit uKindergartenGarden;

interface

uses
  Generics.Collections;

type
  TPlant = string;
  TPlants = TArray<TPlant>;

  TGarden = class
  private
    FGarden: string;
    function KeyToPlant(Key: Integer): TPlant;
  public
    function Plants(Name: string): TPlants;
    constructor Create(GardenStr: string); overload;
  end;

implementation

uses
  SysUtils;

{ TGarden }

function CodeToPlant(Code: Char): TPlant;
begin
  case Code of
    'C': Result := 'clover';
    'G': Result := 'grass';
    'R': Result := 'radishes';
    'V': Result := 'violets';
  else
    raise Exception.CreateFmt('Unknown Plant Code: %s', [Code]);
  end;
end;

function TGarden.KeyToPlant(Key: Integer): TPlant;
var
  FlowerCode: Char;
begin
  FlowerCode := FGarden[Key];
  Result := CodeToPlant(FlowerCode);
end;

constructor TGarden.Create(GardenStr: string);
begin
  Create;
  FGarden := GardenStr;
end;

function TGarden.Plants(Name: string): TPlants;
const
  PlantAreaLength = 2;
  StringStartIndex = 1;

  function FirstRowKey: Integer;
  const
    ASCIILetterStartIndex = 65;
  begin
    Result := ((Ord(Name[StringStartIndex])
                - ASCIILetterStartIndex
                + StringStartIndex)
              * PlantAreaLength)
              - 1;
  end;
  function SecondRowKey: Integer;
  begin
    Result := FirstRowKey
           + (Length(FGarden) div PlantAreaLength)
           + StringStartIndex;
  end;

begin
  Result := [];

  // Get plants from first row
  Result := Result + [KeyToPlant(FirstRowKey)];
  Result := Result + [KeyToPlant(FirstRowKey + 1)];

  // Get plants from second row
  Result := Result + [KeyToPlant(SecondRowKey)];
  Result := Result + [KeyToPlant(SecondRowKey - 1)];
end;

end.
