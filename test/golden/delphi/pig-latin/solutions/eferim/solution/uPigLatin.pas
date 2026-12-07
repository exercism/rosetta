
unit uPigLatin;

interface

type
  TPigLatin = class
  private
    class function Rotate(AWord: string) : string;
    class function PigWord(AWord : string) : string;
  public
    class function Translate(AInp : string) : string;
  end;

implementation

{ TPigLatin }

uses System.SysUtils;

class function TPigLatin.PigWord(AWord: string): string;

  function ConsGrp(AWord : string) : string;
  begin
    if AWord.StartsWith('xr') or (AWord[1] in ['a', 'e', 'i', 'o', 'u', 'y'])  then
      exit(AWord);
    if (AWord[1] = 'q') and (AWord[2] = 'u')then
      exit(Rotate(Rotate(AWord)));
    Result := ConsGrp(Rotate(AWord));
  end;

begin
  if (AWord[1] = 'y') and  not AWord.StartsWith('yt') then
    AWord := Rotate(AWord);
  Result := ConsGrp(AWord);
end;

class function TPigLatin.Rotate(AWord: string): string;
begin
  Result := (AWord + AWord[1]).Remove(0,1);
end;

class function TPigLatin.Translate(AInp: string): string;
var sa : TArray<String>;
s : string;
begin
  Result := '';
  sa := AInp.Split([' ']);
  for s in sa do
    Result := TrimLeft(Result + ' ' +  PigWord(s.ToLowerInvariant) + 'ay');
end;

end.
