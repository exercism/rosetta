unit uSecretHandshake;

interface

type
  TSecretHandshake = class(TObject)
    class function commands(Operations:integer):TArray<string>;
  end;


implementation
uses
  System.Classes, System.Generics.Collections;

{*
 1      1 = wink
 2     10 = double blink
 4    100 = close your eyes
 8   1000 = jump
16  10000 = Reverse the order of the operations in the secret handshake.
*}

const
  OperationsMap: Array[0..3] Of TIdentMapEntry = (
   (Value:1; Name:'wink'),
   (Value:2; Name:'double blink'),
   (Value:4; Name:'close your eyes'),
   (Value:8; Name:'jump')
  );

class function TSecretHandshake.commands(Operations: Integer):TArray<string>;
var Reversed: boolean;
  Operation:TIdentMapEntry;
  FList : TList<String>;
begin
  Reversed := (Operations > 16);
  FList := TList<String>.Create;
  for Operation in OperationsMap do
  begin
    if ((Operation.Value and Operations) <> 0) then
      FList.Add(Operation.Name);
  end;
  if (Reversed) then
    FList.Reverse;
  result := FList.ToArray;
end;

end.