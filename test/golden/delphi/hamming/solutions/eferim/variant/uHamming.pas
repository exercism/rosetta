unit uHamming;

interface

uses System.SysUtils;

type
  THamming = class
  public
    class function Distance( AO, AM : string) : integer;
  end;


implementation

{ THamming }

class function THamming.Distance(AO, AM: string): integer;
var
  i : Integer;
begin
  Result := 0;

  if Length(AO) <> Length(AM) then
    raise EArgumentException.Create('error: left and right strands must be of equal length');

  if (AO = AM) or (Length(AO) = 0) then
    exit;

  if AO[1] <> AM[1] then
    Result := 1;

  Delete(AO, 1, 1);
  Delete(AM, 1, 1);
  Result := Result - Distance(AO, AM);
end;

end.
