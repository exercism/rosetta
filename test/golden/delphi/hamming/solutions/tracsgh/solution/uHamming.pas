unit uHamming;

interface

type
  THamming = class sealed
  public
    class function Compute(left, right: string): integer;
  end;

implementation

uses
  System.SysUtils;

{ THamming }

class function THamming.Compute(left, right: string): integer;
var
  i: integer;
begin
  if left.Length <> right.Length then
    raise EArgumentException.Create('todo');

  Result := 0;
  for i := Low(left) to High(left) do
    if left[i] <> right[i] then
      Inc(Result);
end;

end.