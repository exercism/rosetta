unit uHamming;

interface

type
  THamming = class
  public
    class function Distance(const avSrc, avDest: string): Integer;
  end;

implementation

uses
  System.SysUtils;

{ THamming }

class function THamming.Distance(const avSrc, avDest: string): Integer;
const
  LENERROR = 'error: left and right strands must be of equal length';
var
  I: Integer;
begin
  Result := 0;
  if avSrc.Length = avDest.Length then
  begin
    for I := 0 to avSrc.Length - 1 do
    begin
      if avSrc.Chars[I] <> avDest.Chars[I] then
      begin
        Inc(Result);
      end;
    end;
  end
  else
  begin
    raise EArgumentException.Create(LENERROR);
  end;
end;

end.