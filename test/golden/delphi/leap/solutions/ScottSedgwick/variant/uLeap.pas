unit uLeap;

interface

type
  TYear = class
  public
    class function IsLeap(const Value: Integer): Boolean;
  end;
implementation

uses
  System.SysUtils;

{ TYear }

class function TYear.IsLeap(const Value: Integer): Boolean;
begin
  Result := (Value mod 400 = 0)
         or ((Value mod 4 = 0) and (Value div 100 <> 0));
end;

end.