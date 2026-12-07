unit uGigasecond;

interface

type

TGigaSecond = class
  class function Add(ADate : string) : string;
end;

implementation

{ TGigaSecond }

uses
  System.SysUtils, System.DateUtils;

class function TGigaSecond.Add(ADate: string): string;
var gs : extended;
begin
  gs := 1000000000 / 24 / 60 / 60;
  result := FormatDateTime('yyyy-mm-dd''T''HH:mm:ss', ISO8601ToDate(ADate) + gs);
end;

end.
