unit uAllergies;

interface
uses
  System.Generics.Collections;

type
  IAllergies = interface(IInvokable)
    ['{421CB908-6776-4DC6-857A-5E8138F56BFC}']
    function GetList: TList<string>;
    property IList: TList <string> read GetList;
    function AllergicTo(aAllergy: string): boolean;
  end;

  TAllergies = class(TInterfacedObject, IAllergies)
  private
    FAllergies: integer;
    FList: TList<string>;
  public
    constructor Create(iAllergies: integer);
    function AllergicTo(aAllergy: string): boolean;
    function GetList: TList<string>;
    property IList: TList<string> read GetList;
  end;

implementation

uses
  System.Classes;

constructor TAllergies.Create(iAllergies: Integer);
var
  AllergenDict:TDictionary<string,integer>;
  Key:string;
begin
  inherited Create;
  AllergenDict := TDictionary<string,integer>.Create;
  AllergenDict.Add('eggs',1);
  AllergenDict.Add('peanuts',2);
  AllergenDict.Add('shellfish',4);
  AllergenDict.Add('strawberries',8);
  AllergenDict.Add('tomatoes',16);
  AllergenDict.Add('chocolate',32);
  AllergenDict.Add('pollen',64);
  AllergenDict.Add('cats',128);

  if (iAllergies > 256) then
    iAllergies := iAllergies - 256;
  FAllergies := iAllergies;
  FList := TList<string>.Create;
  for Key in AllergenDict.Keys do
  begin
    if ((AllergenDict.Items[Key] and FAllergies) <> 0) then
      FList.Add(Key);
  end;
end;

function TAllergies.AllergicTo(aAllergy: string): boolean;
begin
  result := FList.Contains(aAllergy);
end;

function TAllergies.GetList: TList<string>;
begin
  result := FList;
end;

end.