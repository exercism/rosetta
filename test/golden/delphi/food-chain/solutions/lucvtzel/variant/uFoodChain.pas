unit uFoodChain;

interface

type
  TFoodChain = class
  public
    class function Recite(FirstVerse:Integer; LastVerse:Integer):string;
  end;

  TAnimal = class
  private
    FShallowed:TAnimal;
  protected
    class function GetName():string;
    class function GetFirstVerse():string;
    function GetCustomVerse():string;  virtual;
    function GetShallowedVerse():string; virtual;
  public
    constructor Create(AnAnimal:TAnimal=nil);
    destructor Destroy();  override;
    function MakeVerse():string;
  end;

  TAnimalClass = class of TAnimal;

  TFly = class(TAnimal)

  end;

  TSpider = class(TAnimal)
  protected
    function GetCustomVerse():string;  override;
  end;

  TBird = class(TAnimal)
  protected
    function GetCustomVerse():string;  override;
    function GetShallowedVerse():string; override;
  end;

  TCat = class(TAnimal)
  protected
    function GetCustomVerse():string; override;
  end;

  TDog = class(TAnimal)
  protected
    function GetCustomVerse():string; override;
  end;

  TGoat = class (TAnimal)
  protected
    function GetCustomVerse():string; override;
  end;

  TCow = class (TAnimal)
  protected
    function GetCustomVerse():string; override;
  end;

  THorse = class (TAnimal)
  protected
    function GetCustomVerse():string; override;
    function GetShallowedVerse(): string; override;
  end;

implementation

uses
  SysUtils;

{ TFoodChain }

class function TFoodChain.Recite(FirstVerse, LastVerse: Integer): string;
const
  Animals : array of TAnimalClass = [TFly, TSpider, TBird, TCat, TDog, TGoat,
                                     TCow, THorse];
var
  Animal:TAnimal;
  I: Integer;
  arrStr: TArray<string>;
begin

  if (FirstVerse - 1 <= 0) or (LastVerse > Length(Animals)) then
    raise EArgumentOutOfRangeException.Create('Verse out of range');

  Animal := nil;
  for I := Low(Animals) to High(Animals) do begin
    Animal := Animals[I].Create(Animal);
    arrStr := arrStr + [Animal.MakeVerse()];
  end;

  Result := string.Join('\n\n', Copy(arrStr, FirstVerse - 1, LastVerse - FirstVerse + 1));

  FreeAndNil(Animal);

end;

{ TAnimal }

constructor TAnimal.Create(AnAnimal: TAnimal);
begin
  inherited Create();
  FShallowed := AnAnimal;
end;

destructor TAnimal.Destroy;
begin
  if Assigned(FShallowed) then
    FShallowed.Free();
  inherited;
end;

function TAnimal.GetCustomVerse: string;
begin
  Result := '';
end;

class function TAnimal.GetFirstVerse: string;
var
  sAnimal:string;
begin
  sAnimal := GetName();
  Result := Format('I know an old lady who swallowed a %s.', [sAnimal]);
end;

class function TAnimal.GetName: string;
var
  sClassName:string;
begin
  sClassName := ClassName();
  Result := Copy(sClassName, 2, sClassName.Length - 1).ToLower();
end;

function TAnimal.GetShallowedVerse: string;
begin
  if Assigned(FShallowed) then begin
    Result := Format('She swallowed the %s to catch the %s.\n',
                   [GetName(), FShallowed.GetName()]);
    Result := Result + FShallowed.GetShallowedVerse();
  end
  else
    Result := Format('I don''t know why she swallowed the %s. Perhaps she''ll die.', [GetName()]);;
end;

function TAnimal.MakeVerse: string;
var
  sVerse: string;
  arrStr: TArray<string>;
begin

  arrStr := [GetFirstVerse()];

  sVerse := GetCustomVerse();
  if sVerse.Length > 0 then
    arrStr := arrStr + [sVerse];

  sVerse := GetShallowedVerse();
  if sVerse.Length > 0 then
    arrStr := arrStr + [sVerse];

  Result := string.Join('\n', arrStr);
end;

{ TSpider }

function TSpider.GetCustomVerse: string;
begin
  Result := 'It wriggled and jiggled and tickled inside her.'
end;

{ TBird }

function TBird.GetCustomVerse: string;
begin
  Result := 'How absurd to swallow a bird!';
end;

function TBird.GetShallowedVerse: string;
begin
  if Assigned(FShallowed) then begin
    Result := Format('She swallowed the %s to catch the %s %s\n',
                   [GetName(), FShallowed.GetName(), FShallowed.GetCustomVerse()]);
    Result := Result.Replace(' It ', ' that ');
    Result := Result + FShallowed.GetShallowedVerse();
  end
  else
    Result := Format('I don''t know why she swallowed the %s. Perhaps she''ll die.', [GetName()]);;
end;

{ THorse }

function THorse.GetCustomVerse: string;
begin
  Result := '';
end;

function THorse.GetShallowedVerse: string;
begin
  Result := 'She''s dead, of course!';
end;

{ TCat }

function TCat.GetCustomVerse: string;
begin
  Result := 'Imagine that, to swallow a cat!';
end;

{ TDog }

function TDog.GetCustomVerse: string;
begin
  Result := 'What a hog, to swallow a dog!';
end;

{ TGoat }

function TGoat.GetCustomVerse: string;
begin
  Result := 'Just opened her throat and swallowed a goat!';
end;

{ TCow }

function TCow.GetCustomVerse: string;
begin
  Result := 'I don''t know how she swallowed a cow!';
end;

end.