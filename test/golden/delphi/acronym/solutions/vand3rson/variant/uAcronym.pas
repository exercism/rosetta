unit uAcronym;

interface

function abbreviate(AValue: String): String;

implementation

uses
  System.classes, System.SysUtils;

function abbreviate(AValue: String): String;
var
  list : TStringList;
  i: Integer;
  temp: string;
begin
  AValue := StringReplace(AValue, '-', ' ', [rfReplaceAll]);
  AValue := StringReplace(AValue, '_', ' ', [rfReplaceAll]);
  
  list := TStringList.Create;
  try
    list.Delimiter := ' ';
    list.DelimitedText := AValue;
    for i := 0 to Pred(list.Count) do
      Result := Result - copy(list[i], 1, 1);
  finally
    list.Free;
  end;
end;

end.
