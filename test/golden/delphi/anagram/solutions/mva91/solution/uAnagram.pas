unit uAnagram;

interface

uses
  System.Sysutils;

type
  TAnagram = class
  private
    fWord: String;
    function isAnagram(candidate: String): Boolean;
  public
    constructor Create(input: String);
    function findAnagram(candidates: TArray<String>): TArray<String>;
  end;

implementation

constructor TAnagram.Create(input: string);
begin
  inherited Create;
  fWord := input.ToLowerInvariant;
end;

function TAnagram.isAnagram(candidate: string): Boolean;

  function CheckSymbol(symbol: Char; var text: String): Boolean;
  begin
    if pos(symbol, text) > 0 then
    begin
      delete(text, pos(symbol, text), 1);
      Result := True;
    end
    else
      Result := False;
  end;

begin
  var worker := fWord;
  for var chr in candidate.ToLowerInvariant do
    if not CheckSymbol(chr, worker) then exit(False);
  Result := True;
end;

function TAnagram.findAnagram(candidates: TArray<System.string>): TArray<String>;
begin
  SetLength(Result, 0);
  for var candidate in candidates do
  begin
    if (candidate.ToLowerInvariant = fWord)
    or (candidate.Length <> fWord.Length) then
      continue;
    if isAnagram(candidate) then
      Result := Result + [candidate];
  end;
end;


end.
