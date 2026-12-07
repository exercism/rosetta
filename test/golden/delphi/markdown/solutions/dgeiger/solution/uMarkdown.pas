unit uMarkdown;

interface

type
  TMarkdown = class
    private
      class function ProcessEmphasizedMarkup(var Line: String): Boolean;
      class function ProcessHeaderMarkup(var Line: String): Boolean;
      class function ProcessListItemMarkup(var Line: String): Boolean;
      class function ProcessStrongMarkup(var Line: String): Boolean;

    public
      class function Parse(input: String): String;

  end;

implementation

uses
  System.Sysutils, RegularExpressions;

const
  EmphasizePattern = '\_(.)+\_';
  EmphasizeChar    = '_';
  EmphasizeOpen    = '<em>';
  EmphasizeClose   = '</em>';

  HeaderChar       = '#';
  HeaderOpen       = '<h%0:d>';
  HeaderClose      = '</h%0:d>';

  ListItemChar     = '*';
  ListItemOpen     = '<li>';
  ListItemClose    = '</li>';

  ListPattern      = '<li>.*?<\/li>(?!<li>)';
  ListTagPattern   = '<ul>$0</ul>';

  ParagraphOpen    = '<p>';
  ParagraphClose   = '</p>';

  StrongPattern    = '\_\_(.)+\_\_';
  StrongChar       = '__';
  StrongOpen       = '<strong>';
  StrongClose      = '</strong>';

class function TMarkdown.ProcessEmphasizedMarkup(var Line: String): Boolean;
begin
  // Assume that this line isn't emphasized
  Result := False;

  // Search for the emphasize pattern
  while TRegEx.IsMatch(Line, EmphasizePattern) do
    begin
      // Signal that the line contained an emphasis
      Result := True;

      // Convert the first emphasize characters to the emphasize opening tag
      Line := Line.Replace(EmphasizeChar, EmphasizeOpen, []);

      // Convert the second emphasize characters to the emphasize closing tag
      Line := Line.Replace(EmphasizeChar, EmphasizeClose, []);
    end;
end;

class function TMarkdown.ProcessHeaderMarkup(var Line: String): Boolean;
var
  HeaderLevel: integer;
  ch: char;
begin
  // Assume that this line isn't a header
  Result := False;

  // Since this isn't a header (yet), set the level to zero
  HeaderLevel := 0;

  // Scan through the characters for leading header characters
  for ch in Line do
    // Is the current character a header character?
    if ch = HeaderChar then
      // Yes, increment the header level
      inc(HeaderLevel)
    else
      // No, so stop scanning for header characters
      break;

  // Was a header found?
  if (HeaderLevel > 0) then
    begin
      // Yes, signal that it was
      Result := True;

      // and add the appropriate opening and closing tags to the line
      Line := Format(HeaderOpen + Line.Remove(0, HeaderLevel).TrimLeft +
                     HeaderClose, [HeaderLevel]);
    end;
end;

class function TMarkdown.ProcessListItemMarkup(var Line: String): Boolean;
begin
  // Assume that this line isn't a list item
  Result := False;

  // Search for the list item character at the beginning of the line
  if Line.TrimLeft.StartsWith(ListItemChar) then
    begin
      // Signal that this was a list item
      Result := True;

      // It was found, so add the opening and closing tags after removing
      // the leading list item character and leading spaces
      Line := ListItemOpen +  Trim(Line.Remove(0, 1)) + ListItemClose;
    end;
end;

class function TMarkdown.ProcessStrongMarkup(var Line: String): Boolean;
begin
  // Assume that this line isn't a strong markup
  Result := False;

  // Search for the strong markup pattern
  while TRegEx.IsMatch(Line, StrongPattern) do
    begin
      // It was found, so signal that this is a strong markup
      Result := True;

      // Replace the first strong markup character with the opening tab
      Line := Line.Replace(StrongChar, StrongOpen, []);

      // Replace the second strong markup character with the closing tab
      Line := Line.Replace(StrongChar, StrongClose, []);
    end;
end;

class function TMarkdown.Parse(input: String): String;
var
  Lines: TArray<String>;
  Line: String;
  NewLine: String;
  IsNormalText: Boolean;
begin
  // Split the input string into a string array, using \n as the delimiter
  Lines := input.Split(['\n'], TStringSplitOptions.ExcludeEmpty);

  // Scan through the lines array
  for Line in Lines do
    begin
      // Get the current line into a form we can pass to the functions and
      // have it return a possibly changed value.
      NewLine := Line;

      // Assume that the line doesn't have any special markups
      IsNormalText := True;

      // Check this line for the strong markup, and, if it does, add the tags
      ProcessStrongMarkup(NewLine);

      // Check this line for the emphasized markup, and, if it does, add the tags
      ProcessEmphasizedMarkup(NewLine);

      // Check this line for the header markup, and, if it does, add the tags and
      // make sure that it isn't processed as normal text.
      IsNormalText := IsNormalText and not ProcessHeaderMarkup(NewLine);

      // Check this line for the list item markup, and, if it does, add the tags and
      // make sure that it isn't processed as normal text.
      IsNormalText := IsNormalText and not ProcessListItemMarkup(NewLine);

      // Does the current line contain a header or a list item?
      if IsNormalText then
        // No, so add paragraph opening and closing tags and the line to the result
        Result := Result + ParagraphOpen + NewLine + ParagraphClose
      else
        // Yes, so just add the current line to the result
        Result := Result + NewLine;
    end;

  Result := TRegEx.Replace(Result, ListPattern, ListTagPattern);
end;

{
class function TMarkdown.Parse(input: String): String;
var
  isNormalText: Boolean;
  Lines: TArray<String>;
  i: integer;
  HeaderLevel: integer;
  ch: char;
  LiTrue: boolean;
begin
  Lines := input.Split(['\n'], TStringSplitOptions.ExcludeEmpty);

  for i := Low(Lines) to High(Lines) do
  begin
    isNormalText := True;
    while TRegEx.IsMatch(Lines[i], '\_\_(.)+\_\_') do
    begin
      Lines[i] := Lines[i].Replace('__', '<strong>', []);
      Lines[i] := Lines[i].Replace('__', '</strong>', []);
    end;
    while TRegEx.IsMatch(Lines[i], '\_(.)+\_') do
    begin
      Lines[i] := Lines[i].Replace('_', '<em>', []);
      Lines[i] := Lines[i].Replace('_', '</em>', []);
    end;
    HeaderLevel := 0;
    for ch in Lines[i] do
      if ch = '#' then
        inc(HeaderLevel)
      else
        break;
    if (HeaderLevel = 0) then
      isNormalText := true
    else
    begin
      Lines[i] := Format('<h%0:d>' + Lines[i].Remove(0, HeaderLevel).TrimLeft +
        '</h%0:d>', [HeaderLevel]);
      isNormalText := false;
    end;
    LiTrue := False;
    if Lines[i].TrimLeft.StartsWith('*') then
    begin
      LiTrue := True;
      Lines[i] := Lines[i].TrimLeft.Remove(0, 1);
      Lines[i] := '<li>' + Lines[i].Trim + '</li>';
    end;
    isNormalText := not LiTrue and isNormalText;
    if isNormalText then
      Result := Result + '<p>' + Lines[i] + '</p>'
    else
      Result := Result + Lines[i];
  end;
  Result := TRegEx.Replace(Result, '<li>.*?<\/li>(?!<li>)', '<ul>$0</ul>');
end;

}
end.
