unit uLeap;

interface

type
  TYear = class sealed
  public
    class function IsLeap(year: integer): boolean;
  end;

implementation

{ TYear }

class function TYear.IsLeap(year: integer): boolean;
begin
  // pretty :)
  Result := (((year mod 4) = 0) and ((year mod 100) <> 0)) or ((year mod 400) = 0);
end;

end.