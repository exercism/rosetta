unit uAllergies;


interface


uses System.Generics.Collections;


type
  IAllergies = interface
    function AllergicTo(Aname : string) : boolean;
    function IList : TList<string>;
  end;
  TAllergies = class(TInterfacedObject, IAllergies)
  private
    FList : TList<string>;
  public
    function IList : TList<string>;
    function AllergicTo(Aname : string) : boolean;
    constructor Create(AInp : integer);
    destructor Destroy; override;
  end;


implementation


{ TAlergies }


function TAllergies.AllergicTo(Aname: string): boolean;
begin
  Result := FList.Contains(Aname);
end;

constructor TAllergies.Create(AInp: integer);
const
  ALGS : array of string = ['eggs', 'peanuts', 'shellfish', 'strawberries', 'tomatoes', 'chocolate', 'pollen', 'cats'];
var
  AlgCnt: Integer;
begin
  inherited Create;
  FList := TList<string>.Create;
  AlgCnt := 0;
  AInp := AInp mod 256;
  while AInp > 0 do
  begin
    if odd(AInp) then
      FList.Add(ALGS[AlgCnt]);
    inc(AlgCnt);
    AInp := AInp shr 1;
  end;
end;

destructor TAllergies.Destroy;
begin
   FList.DisposeOf;
  inherited;
end;

function TAllergies.IList: TList<string>;
begin
  Result := FList;
end;

end.
