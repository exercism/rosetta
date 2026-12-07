unit uKindergartenGarden;

interface

uses
  System.Generics.Collections, System.StrUtils, System.Types;

type
  TGarden = class
    private
      FPlants: TStringDynArray;

      function GetPlants(StudentNumber: Integer): string;
      function GetPlantNames(PlantCodes: string): TArray<string>;

    public
      constructor create(GardenPlants: String);

      function plants(Student: String): TArray<string>;

  end;

implementation

var
  Children: TList<string>;
  PlantDictionary: TDictionary<char, string>;

{ TGarden }

constructor TGarden.create(GardenPlants: String);
begin
  // We're going to split the passed string into the items of a
  // TStringDynArray, but, for some reason, an empty item is put between
  // the two expected items.
  FPlants := SplitString(GardenPlants, '\n');

  // Delete the unexpected empty item.
  Delete(FPlants, 1, 1);
end;

function TGarden.GetPlantNames(PlantCodes: string): TArray<string>;
var
  PlantNames: TArray<string>;
  Index: Integer;
  PlantCount: Integer;
  PlantCode: Char;
begin
  // Get the number of plants to convert to plant names
  PlantCount := Length(PlantCodes);

  // Set the plant name arrary to the right size
  SetLength(PlantNames, PlantCount);

  // For each plant, we need to get the code and use it to find the plant's name
  for Index := 1 to PlantCount do
    begin
      // Get the plant's code
      PlantCode := PlantCodes[Index];

      // Find it in the dictionary and put it's name into the plant names array
      PlantDictionary.TryGetValue(PlantCode, PlantNames[index - 1]);
    end;

  // Return the plant names array
  Result := PlantNames;
end;

function TGarden.GetPlants(StudentNumber: Integer): string;
begin
  // To get the plant codes for a student, we need to calculate what pots
  // belong to that student. Since the start is zero based, and each student
  // has two side-by side pots, we double the student's number and add one to it
  // for each row of the two rows of plants.
  Result := Copy(FPlants[0], (StudentNumber * 2) + 1, 2) +
            Copy(FPlants[1], (StudentNumber * 2) + 1, 2);
end;

function TGarden.plants(Student: String): TArray<string>;
begin
  // We get the plant names for the plant codes for the student number
  // corresponding to the student name, and return them.
  Result := GetPlantNames(GetPlants(Children.IndexOf(Student)));
end;

procedure InitArrays;
begin
  // Create the array of children's names, and add the children to it
  Children := TList<string>.Create;
  Children.AddRange(['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Fred',
                      'Ginny', 'Harriet', 'Ileana', 'Joseph', 'Kincaid', 'Larry']);

  // Create the plant dictionary and add the plant codes and the corresponding
  // plant names.
  PlantDictionary := TDictionary<char, string>.Create;
  PlantDictionary.Add('C', 'clover');
  PlantDictionary.Add('G', 'grass');
  PlantDictionary.Add('R', 'radishes');
  PlantDictionary.Add('V', 'violets');
end;

procedure CleanupArrays;
begin
  // Time to wrap up by destroying the array of children's names and the
  // dictionary for mapping plant codes to plant names.
  Children.Destroy;
  PlantDictionary.Destroy;
end;

initialization

// At startup, create the array of children's names and the plant dictionary
InitArrays();

finalization

// At wrap up, destroy the array of children's names and the plant dictionary
CleanupArrays;

end.
