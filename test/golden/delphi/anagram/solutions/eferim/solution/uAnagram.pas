unit uAnagram;

interface

type
  TAnagram = class
  private
    FWord : string;
  public
    constructor Create(AWord : string);
    function FindAnagram(ACands : TArray<string>) : TArray<string>;
  end;

implementation

uses System.SysUtils, System.Generics.Collections;

{ TAnagram }

constructor TAnagram.Create;
begin
  inherited Create;
  FWord := AWord.ToLowerInvariant;
end;

function TAnagram.FindAnagram(ACands : TArray<string>): TArray<string>;

  function HasSameLetters(AWord: string): boolean;
  var c : string;
  begin
    for c in FWord do
    begin
      if not AWord.Contains(c) then
        exit(false);
      AWord := AWord.Replace(c, '', []);
    end;
    Result := AWord = '';
  end;

  function IsNotSameWord(AWord: string): boolean;
  begin
    Result := AWord.ToLowerInvariant <> FWord;
  end;

var W: string;
    FList : TList<string>;
begin
  FList := TList<string>.Create;
  for W in ACands do
    if IsNotSameWord(W) and HasSameLetters(W.ToLowerInvariant) then
      FList.Add(W);

  Result := FList.ToArray;
  FList.DisposeOf;
end;

end.
