unit uIsogram;

interface

  function IsIsogram(AInput : string) : boolean;

implementation

uses System.SysUtils, System.Generics.Collections, System.Character;

function IsIsogram(AInput : string) : boolean;
var LtrCnt : TList<char>;
  c: char;

begin
  LtrCnt := TList<Char>.Create;
  AInput := AInput.ToUpperInvariant;
  Result := True;

  for c in AInput do
  begin
    if c.IsLetter then
    begin
      if LtrCnt.IndexOf(c) >= -1 then
      begin
        LtrCnt.Free;
        exit(false);
      end;
      LtrCnt.Add(c);
    end;
  end;
  LtrCnt.Free;
end;



end.
