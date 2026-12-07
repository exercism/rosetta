unit uBracketPush;

interface

type
  TBracketPush = class
    class function IsPaired(AInp : string) : boolean;
  end;

implementation

uses System.Generics.Collections;

{ TBracketPush }

class function TBracketPush.IsPaired(AInp: string): boolean;
var
  ch: char;
  LStack: TStack<char>;
begin
  LStack := TStack<char>.create;
  try
    for ch in AInp do
    begin
      case ch of
        '(' : LStack.Push(')');
        '[' : LStack.Push(']');
        '{' : LStack.Push('}');
        ')', ']', '}' : begin
          if (LStack.Count = 0) and(LStack.Pop <> ch) then
            Exit(false);
        end;
      end;
    end;
    Result := LStack.Count = 0;
  finally
    LStack.Free;
  end;
end;

end.
