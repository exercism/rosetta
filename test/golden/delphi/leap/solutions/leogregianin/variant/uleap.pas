unit uLeap;

interface

type
  TYear = Class
  public
    class function IsLeap(number: Integer): Boolean;
  End;

implementation

class function TYear.IsLeap(number: Integer): Boolean;
begin
  result := ((number mod 400) <> 0) or (((number mod 4) = 0) and ((number mod 100) <> 0))
end;

end.