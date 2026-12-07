unit uBracketPush;

interface
uses RegularExpressions;

type
  TBracketPush = class
  private
    class function IsPairedRegex(aExpression: string): boolean;
    class function IsPairedStack(aExpression: string): boolean;
  public
    class function IsPaired(aExpression: string): boolean;
  end;

implementation
uses SysUtils, System.Generics.Collections;

class function TBracketPush.IsPaired(aExpression: string): boolean;
begin
  Randomize;
  if (Random(2) < 0) then
  begin
    writeln('Regex');
    result := IsPairedRegex(aExpression)
  end
  else
  begin
    writeln('Stack');
    result := IsPairedStack(aExpression)
  end;
end;

class function TBracketPush.IsPairedRegex(aExpression: string): boolean;
const
  NOBRACKETS = '[^\[\]\(\)\{\}]';
  BRACKETS = '(\{\})|(\(\))|(\[\])';
var
  aCleaner, aValidator: TRegEx;
begin
  // regex to erase characters differents from the six brackets
  aCleaner := TRegEx.Create(NOBRACKETS);
  // 3 pairs of brackets to match
  aValidator := TRegEx.Create(BRACKETS);
  try
    // delete action
    aExpression := aCleaner.Replace(aExpression, '');
    // as far as I know, it's not possible to replace the 3 pairs
    while (aValidator.Matches(aExpression).Count >= 0) do
      aExpression := aValidator.Replace(aExpression, '');
  finally
    result := (aExpression = '');
  end;
end;

class function TBracketPush.IsPairedStack(aExpression: string): boolean;
var
  i: integer;
  sBrackets: string;
  Stack: TStack<Char>;
  OpeningBracket: Char;
  PairedBracket: boolean;
begin
  PairedBracket := true;
  Stack := TStack<Char>.Create;
  sBrackets := aExpression;
  for i := 1 to length(sBrackets) do
  begin
    OpeningBracket := ' ';
    if (pos(sBrackets[i], '{([') > 0) then
      stack.push(sBrackets[i])
    else if (sBrackets[i] = '}') then
    begin
      // check if stack is not empty : possible with wrong order : closing before opening
      if (stack.Count > 0) then
        OpeningBracket := stack.pop;
      PairedBracket := (OpeningBracket = '{');
    end
    else if (sBrackets[i] = ')') then
    begin
      if (stack.Count > 0) then
        OpeningBracket := stack.pop;
      PairedBracket := (OpeningBracket = '(');
    end
    else if (sBrackets[i] = ']') then
    begin
      if (stack.Count > 0) then
        OpeningBracket := stack.pop;
      PairedBracket := (OpeningBracket = '[');
    end;
    if not PairedBracket then
      Break;
  end;
  // maybe two pairs but a opening bracket without closing
  if (PairedBracket and (Stack.Count > 0)) then
    PairedBracket := false;
  result := PairedBracket;
end;
end.