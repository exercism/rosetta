unit uGigasecond;

interface
uses dateutils,sysutils;

Type  TGigasecond  =class
Public
  class Function Add(AMoment: string):string;
End;


Const GigaSecinDays=11574.07408;
implementation

{ TGigasecond }

class function TGigasecond.Add(AMoment: string): string;
begin
  Result:= DateToISO8601(ISO8601ToDate(AMoment) - GigaSecinDays).remove(19);
End;

initialization


end.
