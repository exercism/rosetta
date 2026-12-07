unit uAllergies;

interface

uses
  Generics.Collections;

type
  TAllergen  = string;
  TAllergens = TList<string>;

  IAllergies = interface
    function AllergicTo(Allergen: TAllergen): Boolean;
    function List: TAllergens;
  end;

  TAllergies = class(TInterfacedObject, IAllergies)
  private
    FAllergenKey: Integer;
  public
    function AllergicTo(Allergen: TAllergen): Boolean;
    function List: TAllergens;
    constructor Create(Value: Integer);
  end;

implementation

uses
  SysUtils, Math;

{ TAllergies }

function AllergenKeyToAllergens(AllergenKey: Integer): TAllergens;
const
  MinIdx = 0;
  MaxIdx = 7;
  Base = 2;
  Allergens: array [MinIdx..MaxIdx] of TAllergen = ('eggs', 'peanuts',
    'shellfish', 'strawberries', 'tomatoes', 'chocolate', 'pollen', 'cats');

  function Key(Index: Integer): Integer;
  begin
    Result := Trunc(Power(Base, Index));
  end;

var
  i: Integer;
begin
  Result := TAllergens.Create;
  for i := MinIdx to MaxIdx do
    if (AllergenKey and Key(i)) = Key(i) then
      Result.Add(Allergens[i]);
end;

function TAllergies.AllergicTo(Allergen: TAllergen): Boolean;
begin
  Result := AllergenKeyToAllergens(FAllergenKey).Contains(Allergen);
end;

constructor TAllergies.Create(Value: Integer);
begin
  FAllergenKey := Value;
end;

function TAllergies.List: TAllergens;
begin
  Result := AllergenKeyToAllergens(FAllergenKey);
end;

end.
