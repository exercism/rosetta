unit uGigasecond;

interface
type
   TGigasecond = class(TObject)
     class function Add(aDatetime:string):string;
   end;
implementation

uses Sysutils, System.Dateutils;

{ TGigasecond }

class function TGigasecond.Add(aDatetime: string): string;
begin
  // 1 - convert string to datetime
  // 2 - increment seconds
  // 3 - convert datetime to Iso8601 string
  // 4 - cut last part (.000Z)
  result := Copy(DateToISO8601(IncSecond(ISO8601ToDate(aDatetime), 1000000000)), 1, 20) ;
end;

end.

