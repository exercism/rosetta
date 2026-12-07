unit uAnagram;

interface

type
  TStrArray = TArray<string>;

  TAnagram = class
  private
    FBase: string;
    function IsAnagram(Str: string): Boolean;
  public
    constructor Create(Base: string); overload;
    function FindAnagram(Strings: TStrArray): TStrArray;
  end;

implementation

uses
  SysUtils;

{ TAnagram }

constructor TAnagram.Create(Base: string);
begin
  Create;
  FBase := Base.ToUpper;
end;

function TAnagram.FindAnagram(Strings: TStrArray): TStrArray;
var
  Str: string;
begin
  Result := [];
  for Str in Strings do
    if IsAnagram(Str) then
      Result := Result + [Str];
end;

function TAnagram.IsAnagram(Str: string): Boolean;
var
  Chr: Char;
begin
  Result := True;

  // Anagrams are case insensitive.
  Str := Str.ToUpper;

  // A word is not an anagram of itself.
  if Str = FBase then
    Exit(False);

  // An anagram of a word must have all the same letters,
  // with the same frequency.
    // Depending on the expected length of Str, this could benefit from tracking
    // which letters have been tested, so none are tested twice. Alternatively,
    // this could loop through A-Z, guaranteeing exactly 26 tests.
  for Chr in Str do
    if (FBase.CountChar(Chr) <> Str.CountChar(Chr)) then
      Exit(False);
end;

end.
