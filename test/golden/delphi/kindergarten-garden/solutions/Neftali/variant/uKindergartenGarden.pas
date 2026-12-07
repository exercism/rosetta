unit uKindergartenGarden;

interface

uses
  System.SysUtils, System.Types, System.StrUtils, System.Generics.Collections;

type
  TGarden = class
  const
  private
    PlantsList:TDictionary<string, string>;   // Plants
    ChildrensList:TList<string>;              // childrens
    Garden:TStringDynArray;                   // Garden
    procedure InitializePlants;
    procedure InitializeChildrens;
  public
    constructor Create(const AGardenAsString: string);
    function Plants(const AChildren:string): TArray<string>;
  end;

implementation

constructor TGarden.Create(const AGardenAsString:string);
begin
  InitializeChildrens;
  InitializePlants;
  // Fill the Garden structure
  Garden := SplitString(AGardenAsString, '\n');
  Delete(Garden, 1, 1);
end;

procedure TGarden.InitializeChildrens;
begin
  ChildrensList := TList<string>.Create;
  ChildrensList.AddRange(['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Fred', 'Ginny', 'Harriet', 'Ileana', 'Joseph', 'Kincaid', 'Larry']);
end;

procedure TGarden.InitializePlants;
begin
  PlantsList := TDictionary<string, string>.Create;
  PlantsList.Add('G', 'grass');
  PlantsList.Add('C', 'clover');
  PlantsList.Add('R', 'radishes');
  PlantsList.Add('V', 'violets');
end;

function TGarden.Plants(const AChildren:string): TArray<string>;
var
  i:integer;
  pList:TList<string>;
begin
  // index of the children
  i := ChildrensList.IndexOf(AChildren);
  pList := TList<string>.Create;
  // gets plants of garden
  pList.Add(PlantsList.Items[Garden[0][i+2+1]]);
  pList.Add(PlantsList.Items[Garden[0][i*2+2]]);
  pList.Add(PlantsList.Items[Garden[1][i*2+1]]);
  pList.Add(PlantsList.Items[Garden[1][i*2+2]]);
  Result := pList.ToArray;
end;

end.
