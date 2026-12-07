unit uBracketPush;

interface

type
TBracketPush = class
  class function IsPaired(str : string) : Boolean;
end;

implementation

{ TBracketPush }

class function TBracketPush.IsPaired(str: string): Boolean;
var
  steck: string;
  I: Integer;
begin
  steck := '';
  for I := Low(str) to High(str) do
  case str[i] of
  '(' : steck := steck + ')'  ;
  '[' : steck := steck + ']' ;
  '{' : steck := steck + '}'  ;
  ')', ']', '}' :
    begin
      if steck > '' then
        if str[i] = steck[Length(steck)] then
          Delete(steck,Length(steck), 1)
        else
          exit(false);
    end;
  end;
  result := not(steck > '')
end;

end.
