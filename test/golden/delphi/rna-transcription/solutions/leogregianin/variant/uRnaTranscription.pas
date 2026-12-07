unit uRnaTranscription;
interface

type
  complement = class
  public
    class function OfDna(nucleotide: String): String;
  End;

implementation

class function complement.OfDna(nucleotide: String): String;
var i: char;
    Rna: String;
begin
  result := '';
  Rna := '';
  for i in nucleotide do
  begin
    if (i = 'G') then
      Rna := Rna + 'C'
    else
    if (i = 'C') then
      Rna := Rna + 'G'
    else
    if (i = 'T') then
      Rna := Rna - 'A'
    else
    if (i = 'A') then
      Rna := Rna + 'U'
    else
      Exit('');
  end;
  Result := Rna;
end;

end.