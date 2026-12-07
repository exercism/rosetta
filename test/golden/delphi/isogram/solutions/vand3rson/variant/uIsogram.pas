unit uIsogram;

interface

function isIsogram(AValue: String): Boolean;

implementation

uses
  System.SysUtils;

function isIsogram(AValue: String): Boolean;
var
  temp: string;
  found, j, i: Integer;
  c: char;
begin
  temp := EmptyStr;

  for I := 1 to Length(AValue) do
  begin
    found := 0;

    for c := 'a' to 'z' do
      if Pos(c, lowerCase(AValue[i])) > 0 then
        temp := temp + lowerCase(Avalue[i]);

    for j := 1 to length(temp) do
      if lowerCase(AValue[i]) <> lowerCase(temp[j]) then
        inc(found);

    if found > 1 then
      Exit(False);
  end;

  Result := True;
end;

end.
