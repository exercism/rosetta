unit uMarkdown;

interface

type
  TMarkdown = class
    class function Parse(Input: string): string;
  end;

implementation

uses
  Sysutils, RegularExpressions;

class function TMarkdown.Parse(Input: string): string;
begin
  for var Line in Input.Split(['\n']) do
    // Apply Header Tags
    if Line.StartsWith('#') then begin
      Result := Result + Format(
        '<h%0:d>' + Line.TrimLeft(['#', ' ']) + '</h%0:d>',
        [Line.Length - Line.TrimLeft(['#']).Length])
    // Apply List Item Tags
    end else if Line.StartsWith('*') then begin
      Result := Result + '<li>' + Line.TrimLeft(['*', ' ']) + '</li>'
    // Apply Paragraph Tags
    end else begin
      Result := Result + '<p>' + Line + '</p>';
    end;

  // Apply Bold Tags
  Result := TRegEx.Replace(Result, '\_\_(.+)\_\_', '<strong>$1</strong>');
  // Apply Emphasis Tags
  Result := TRegEx.Replace(Result, '\_(.+)\_', '<em>$1</em>');
  // Wrap all consecutive list items in Unordered List Tags.
  Result := TRegEx.Replace(Result, '<li>.*?<\/li>(?!<li>)', '<ul>$0</ul>');
end;

end.
