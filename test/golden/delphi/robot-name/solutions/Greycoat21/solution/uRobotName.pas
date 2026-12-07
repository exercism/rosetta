unit uRobotName;

interface

uses
  Generics.Collections;

type
  TRobot = class
  private
    class var GNames: TList<Integer>;
    FNameSeed: Integer;
    function NewNameSeed: Integer;
    class constructor Create;
    class destructor Destroy;
  public
    constructor Create;
    function Name: string;
    procedure Reset;
  end;

implementation

uses
  SysUtils;

type
  ENoRemainingNames = class(Exception);

{ TRobot }

const
  NameDomainSize = 676000-1; // 26 * 26 * 1000 - 1

constructor TRobot.Create;
begin
  inherited;
  FNameSeed := NewNameSeed;
end;

class constructor TRobot.Create;
var
  i: Integer;
begin
  GNames := TList<Integer>.Create;
  for i := 0 to NameDomainSize do
    GNames.Add(i);
end;

class destructor TRobot.Destroy;
begin
  GNames.Destroy;
end;

function TRobot.Name: string;

  function NewLetter(Value: Integer): string;
  const
    ASCIILetterStartIndex = 65;
  begin
    Result := Chr(Value + ASCIILetterStartIndex);
  end;

var
  Digits, Letters, FirstLetter, SecondLetter: Integer;
  DigitStr: string;
begin
  Digits := FNameSeed mod 1000;
  DigitStr := IntToStr(Digits);
  DigitStr := DigitStr.PadLeft(3, '0');

  Letters := FNameSeed div 1000;
  FirstLetter  := Letters mod 26;
  SecondLetter := Letters div 26;

  Result := NewLetter(FirstLetter) + NewLetter(SecondLetter) + DigitStr;
end;

function TRobot.NewNameSeed: Integer;
var
  Index: Integer;
begin
  if GNames.Count > 0 then begin
    Index  := Random(GNames.Count - 1);
    Result := GNames[Index];

    // "Delete" shifts all list items over to fill in the hole where the deleted
    // item was. Calling "Exchange" first, minimizes the number of elements that
    // need to be shifted.
    GNames.Exchange(Index, GNames.Count - 1);
    GNames.Delete(GNames.Count - 1);
  end else
    raise ENoRemainingNames.Create('No Remaining Names.');
end;

procedure TRobot.Reset;
var
  OldName: Integer;
begin
  OldName   := FNameSeed;
  FNameSeed := NewNameSeed;
  GNames.Add(OldName);
end;

end.
