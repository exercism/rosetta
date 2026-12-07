unit uProteinTranslation;

interface

uses
  System.Generics.Collections;

type

TProteinTranslation = class
  public
  class function Proteins(Astr :string) : TArray<string>;
end;

implementation

{ TProteinTranslation }

class function TProteinTranslation.Proteins(Astr: string): TArray<string>;
var
  Dictionary : TDictionary<string, string>;
  L : TList<string>;
  I: Integer;
  s : string;

procedure Translate;
begin
  Dictionary := TDictionary<string, string>.create;
  Dictionary.Add('AUG', 'Methionine');
  Dictionary.Add('UUU', 'Phenylalanine');
  Dictionary.Add('UUC', 'Phenylalanine');
  Dictionary.Add('UUA', 'Leucine');
  Dictionary.Add('UUG', 'Leucine');
  Dictionary.Add('UCU', 'Serine');
  Dictionary.Add('UCC', 'Serine');
  Dictionary.Add('UCA', 'Serine');
  Dictionary.Add('UCG', 'Serine');
  Dictionary.Add('UAU', 'Tyrosine');
  Dictionary.Add('UAC', 'Tyrosine');
  Dictionary.Add('UGU', 'Cysteine');
  Dictionary.Add('UGC', 'Cysteine');
  Dictionary.Add('UGG', 'Tryptophan');
  Dictionary.Add('UAA', 'STOP');
  Dictionary.Add('UAG', 'STOP');
  Dictionary.Add('UGA', 'STOP');
end;

begin
  Translate;
  L := TList<string>.create;
  i := 1;
  s := '';
  while (i <= length(Astr)) and (s <> 'STOP') do
  begin
    s := Dictionary.Items[Copy(Astr, i, 3)];
    if s <> 'STOP' then
      l.Add(s);
    Inc(i, 3);
  end;
  Result := l.ToArray;
end;

end.
