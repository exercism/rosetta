unit uMarkdown;

interface

uses
  System.Sysutils, RegularExpressions;

type
  TMarkdown = class
    class function Parse(input: String): String;
  end;

implementation

class function TMarkdown.Parse(input: String): String;
var
  isNormalText: Boolean;
  Lines: TArray<String>;
  HeaderLevel: integer;
  str: string;
begin
  Lines := input.Split(['\n'], TStringSplitOptions.ExcludeEmpty);

  for var i := Low(Lines) to High(Lines) do
  begin
    Lines[i] := TRegEx.Replace(Lines[i], '\_\_(.+)\_\_', '<strong>$1</strong>');
    Lines[i] := TRegEx.Replace(Lines[i], '\_(.+)\_', '<em>$1</em>');

    HeaderLevel := 0;
    for var ch in Lines[i] do
      if ch = '#' then
        inc(HeaderLevel)
      else
        break;
    if (HeaderLevel = 0) then
      isNormalText := True
    else
    begin
      str := Lines[i].Remove(0, HeaderLevel).Trim;
      Lines[i] := Format('<h%0:d>%s</h%0:d>', [HeaderLevel, str, HeaderLevel]);
      isNormalText := false;
    end;

    if Lines[i].TrimLeft.StartsWith('*') then
    begin
      str := Lines[i].TrimLeft.Remove(0, 1);
      result := result + '<li>' + str.Trim + '</li>';
    end
    else if isNormalText then
      result := result + '<p>' + Lines[i] + '</p>'
    else
      result := result + Lines[i];
  end;
  result := TRegEx.Replace(result, '<li>.*?</li>(?!<li>)', '<ul>$0</ul>');
end;

end.
