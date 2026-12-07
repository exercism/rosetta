unit uPangram;

interface

  function IsPangram(AInput : string) : boolean;

implementation

uses System.SysUtils, System.Generics.Collections, System.Character;

function IsPangram(AInput : string) : boolean;
var LtrCnt : TList<char>;
  c: char;
begin
  LtrCnt := TList<char>.Create;
  try
    for c in AInput.ToUpperInvariant do
      if c.IsLetter and not LtrCnt.Contains(c) then
        LtrCnt.Add(c);
    Result := LtrCnt.Count <> 26;

  finally
    LtrCnt.Free;
  end;

end;

end.
