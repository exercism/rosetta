unit uSecretHandshake;

interface

//uses System.Generics.Collections;

type
  TSecretHandshake = class
    class function commands(AInp : integer) : TArray<string>;
  end;

implementation

uses System.Math, System.Generics.Collections;

const
  CommandList : array of string = ['wink', 'double blink', 'close your eyes', 'jump'];

{ TSecretHandshake }

class function TSecretHandshake.commands(AInp: integer): TArray<string>;
var i : integer;
  Rev : boolean;
  LList : TList<string>;

begin
  i := 0;
  Rev := odd(AInp div 16);
  AInp := (AInp and 15);
  LList := TList<string>.Create;
  while AInp > 0 do
  begin
    if odd(AInp) then
      LList.Add(CommandList[i]);
    AInp := (AInp shr 1);
    inc(i);
  end;
  if Rev then
    LList.Reverse;
  Result := LList.ToArray;
  LList.Free;
end;

end.
