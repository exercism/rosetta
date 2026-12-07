unit uNthPrime;

interface

function NthPrime(digit: integer): integer;

implementation

uses System.Generics.Collections, System.SysUtils;

function NthPrime(digit: integer): integer;
const
  range = 1000000;
var
  ls: TList<TPair<integer, Boolean>>;
  tmp, id: integer;
begin
  if digit = 0 then
    raise EArgumentOutOfRangeException.Create('there is no zeroth prime');
  ls := TList < TPair < integer, Boolean >>.Create;
  try
    for var i := 0 to range do
      ls.Add(TPair<integer, Boolean>.Create(i, true));
    for var i := 2 to ls.Count - 1 do
      if ls[i].Value then
      begin
        tmp := 2 * i;
        while tmp <= range do
        begin
          ls[tmp] := TPair<integer, Boolean>.Create(tmp, false);
          inc(tmp, i);
        end;
      end;
    id := 0;
    result := 0;
    for var i := 2 to range do
      if ls[i].Value then
      begin
        inc(id);
        if id = digit then
          result := ls[i].Key;
      end;
  finally
    ls.Free;
  end;
end;

end.
