unit uAnagram;

interface

type
  TAnagram = class
  private
    FAnagram : string;
    function fchekAnagram (str : string): Boolean;
  public
    constructor Create(str : string);
    function FindAnagram(strings : TArray<string>) : TArray<string>;
  end;

implementation

uses
  system.SysUtils;

{ TAnagram }

constructor TAnagram.Create(str: string);
begin
  inherited Create;
  FAnagram := str.ToLowerInvariant;
end;

function TAnagram.fchekAnagram(str: string): Boolean;
var
  c: char;
begin
  if FAnagram = str then exit(false);
  for c in FAnagram do
    if str.Contains(c) then
      str := str.Replace(c,'', [rfIgnoreCase])
    else
      Exit(false);
  Result := str <> '';
end;

function TAnagram.FindAnagram(strings: TArray<string>): TArray<string>;
var
  str: string;
begin
  for str in strings do
    if fchekAnagram(str.ToLowerInvariant) then
    begin
      SetLength(Result, length(result) + 1);
      Result[High(Result)] := str;
    end;
end;

end.
