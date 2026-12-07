unit uAllergies;

interface

uses
  System.Generics.Collections, System.SysUtils, System.Math, Vcl.Dialogs;

type TAllergyEnum =
  (none, eggs, peanuts, shellfish, strawberries, tomatoes, chocolate, pollen, cats);

const AllergyNames : Array[Low(TAllergyEnum)..High(TAllergyEnum)] of String =
  ('none', 'eggs', 'peanuts', 'shellfish', 'strawberries', 'tomatoes', 'chocolate', 'pollen', 'cats');

type
  IAllergies = Interface
    function AllergicTo(AllergyName : String) : Boolean;
    function list : TList<String>;
  end;

  TAllergies = class(TInterfacedObject, IAllergies)
  private
    FAllergyValue : Integer;
    FList : TList<String>;
  public
    function AllergicTo(AllergyName : String) : Boolean;
    function list : TList<String>;
    constructor Create(AllergyValue : Integer);
    destructor Destroy; override;
  end;

function GetAllergyValue(Allergy : TAllergyEnum) : Integer;
function GetAllergyEnumFromName(AllergyName : String) : TAllergyEnum;

implementation

function GetAllergyValue(Allergy : TAllergyEnum) : Integer;
begin
  Result := Trunc(Power(Integer(Allergy), 2));
end;

function GetAllergyEnumFromName(AllergyName : String) : TAllergyEnum;
begin
  Result := TAllergyEnum.none;
  for var Iter := Low(TAllergyEnum) to High(TAllergyEnum) do
    if AllergyNames[Iter] = AllergyName then
    begin
      Result := Iter;
      Exit;
    end;
end;

{ TAllergies }

function TAllergies.AllergicTo(AllergyName: String): Boolean;
var
  AllergyEnum : TAllergyEnum;
begin
  AllergyEnum := GetAllergyEnumFromName(AllergyName);
  Result := (FAllergyValue and (1 shl (integer(AllergyEnum)-1))) <> 0;
end;

constructor TAllergies.Create(AllergyValue: Integer);
var
  i : TAllergyEnum;
begin
  FAllergyValue := AllergyValue;
  FList := TList<String>.create;
  for i := Low(TAllergyEnum) to High(TAllergyEnum) do
  begin
    if (AllergyValue and (1 shl (integer(i)-1))) <> 0 then
      FList.Add(AllergyNames[i]);
  end;
end;

destructor TAllergies.Destroy;
begin
  if Assigned(FList) then
    FreeAndNil(FList);
  inherited;
end;

function TAllergies.list: TList<String>;
begin
  Result := FList;
end;

end.
