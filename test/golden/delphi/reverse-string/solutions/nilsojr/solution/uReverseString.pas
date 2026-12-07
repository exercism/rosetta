unit uReverseString;

interface

uses System.StrUtils, System.SysUtils;

function reverse(AValue: string): string;

implementation

function reverse(AValue: string): string;
begin
  Result := ReverseString(AValue);
end;

end.