unit uBob;

interface

type
  TBob = Class
  private
    class function IsSilence(Text: string): Boolean; static;
    class function IsYelling(Text: string): Boolean; static;
    class function IsQuestion(Text: string): Boolean; static;
  public
    class function Hey(Text: string): string; static;
  End;

implementation

uses System.SysUtils, System.StrUtils, System.Character;

class function TBob.IsSilence(Text: string): Boolean;
begin
  result := System.SysUtils.Trim(Text) = '';
end;

class function TBob.IsYelling(Text: string): Boolean;
var i, letters: Integer;
begin
  letters := 0;
  for i := 1 to Length(Text) do
    if System.Character.IsLetter(Text[i]) then
      Inc(letters);

  result := (System.SysUtils.UpperCase(Text) <> Text) and (letters > 0);
end;

class function TBob.IsQuestion(Text: string): Boolean;
begin
  result := System.StrUtils.EndsText('?', trim(Text));
end;

class function TBob.Hey(Text: string): string;
begin
  if IsSilence(Text) then
    result := 'Fine.  Be that way!'
  else
  if IsYelling(Text) then
    result := 'Whoa, chill out!'
  else
  if IsQuestion(Text) then
    result := 'Sure.'
  else
    result := 'Whatever.';
end;

end.