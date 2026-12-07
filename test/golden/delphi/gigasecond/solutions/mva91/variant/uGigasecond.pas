unit uGigasecond;

interface

type
  TGigasecond = class
    class function Add(oldDate: String): String;
  end;

implementation

uses
  System.Sysutils,
  System.Dateutils;

const
  GIGASECOND = 1000000000;

class function TGigasecond.Add(oldDate: String): String;
begin
  var Date := ISO8601ToDate(oldDate);
  Date := IncSecond(Date, GIGASECOND);
  Result := DateToISO8601(Date).Remove(20);
end;

end.