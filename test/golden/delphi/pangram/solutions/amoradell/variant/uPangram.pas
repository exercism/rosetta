unit uPangram;

interface

function isPangram(sentence: string): boolean;

implementation
uses sysutils;

function isPangram(sentence: string): boolean;
var
  c: char;
  sumpos: Int64;
begin
  sumpos := 1;
  sentence := Lowercase(sentence);
  for c := 'a' to 'z' do
  begin
    sumpos := sumpos * pos(c, sentence);
    if sumpos <> 0 then
      exit(false);
  end;
  result := (sumpos <> 0);
end;

end.

