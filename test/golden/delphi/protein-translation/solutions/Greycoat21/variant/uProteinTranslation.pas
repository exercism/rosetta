unit uProteintranslation;

interface

type
  TNeucleotide  = Char;
  TRna          = string;
  TCodon        = string;
  TProtein      = string;
  TProteinNames = class
  const
    Methionine    = 'Methionine';
    Phenylalanine = 'Phenylalanine';
    Leucine       = 'Leucine';
    Serine        = 'Serine';
    Tyrosine      = 'Tyrosine';
    Cysteine      = 'Cysteine';
    Tryptophan    = 'Tryptophan';
    Stop          = 'STOP';
  end;
  TProteins = TArray<TProtein>;

  TProteinTranslation = class(TObject)
  public
    class function Proteins(RNA: TRna): TProteins;
  private
    class function CodonToProtein(Codon: TCodon): TProtein;
  end;

implementation

uses
  SysUtils, StrUtils;

{ TProteinTranslation }

class function TProteinTranslation.CodonToProtein(Codon: TCodon): TProtein;

  function IsMethionine(Codon: TCodon): Boolean;
  const
    cMethionineCodon = 'AUG';
  begin

    Result := SameText(Codon, cMethionineCodon)
  end;
  function IsPhenylalanine(Codon: TCodon): Boolean;
  const
    cPhenylalanineCodon1 = 'UUU';
    cPhenylalanineCodon2 = 'UUC';
  begin
    Result := MatchText(Codon, [cPhenylalanineCodon1, cPhenylalanineCodon2]);
  end;
  function IsLeucine(Codon: TCodon): Boolean;
  const
    cLeucineCodon1 = 'UUA';
    cLeucineCodon2 = 'UUG';
  begin
    Result := MatchText(Codon, [cLeucineCodon1, cLeucineCodon2]);
  end;
  function IsSerine(Codon: TCodon): Boolean;
  const
    cSerineCodon1 = 'UCU';
    cSerineCodon2 = 'UCC';
    cSerineCodon3 = 'UCA';
    cSerineCodon4 = 'UCG';
  begin
    Result := MatchText(
      Codon,
      [cSerineCodon1, cSerineCodon2, cSerineCodon3, cSerineCodon4]);
  end;
  function IsTyrosine(Codon: TCodon): Boolean;
  const
    cTyrosineCodon1 = 'UAU';
    cTyrosineCodon2 = 'UAC';
  begin
    Result := MatchText(Codon, [cTyrosineCodon1, cTyrosineCodon2]);
  end;
  function IsCysteine(Codon: TCodon): Boolean;
  const
    cCysteineCodon1 = 'UGU';
    cCysteineCodon2 = 'UGC';
  begin
    Result := MatchText(Codon, [cCysteineCodon1, cCysteineCodon2]);
  end;
  function IsTryptophan(Codon: TCodon): Boolean;
  const
    cTryptophanCodon = 'UGG';
  begin
    Result := SameText(Codon, cTryptophanCodon);
  end;
  function IsStop(Codon: TCodon): Boolean;
  const
    cStopCodon1 = 'UAA';
    cStopCodon2 = 'UAG';
    cStopCodon3 = 'UGA';
  begin
    Result := MatchText(Codon, [cStopCodon1, cStopCodon2, cStopCodon3]);
  end;

begin
  if IsMethionine(Codon) then
    Result := TProteinNames.Methionine
  else if IsPhenylalanine(Codon) then
    Result := TProteinNames.Phenylalanine
  else if IsLeucine(Codon) then
    Result := TProteinNames.Leucine
  else if IsSerine(Codon) then
    Result := TProteinNames.Serine
  else if IsTyrosine(Codon) then
    Result := TProteinNames.Tyrosine
  else if IsCysteine(Codon) then
    Result := TProteinNames.Cysteine
  else if IsTryptophan(Codon) then
    Result := TProteinNames.Tryptophan
  else if IsStop(Codon) then
    Result := TProteinNames.Stop
  else
    raise Exception.CreateFmt('CodonToProtein: Invalid Codon: %s.', [Codon]);
end;

class function TProteinTranslation.Proteins(RNA: TRna): TProteins;

  function IsStop(Protein: TProtein): Boolean;
  begin
    Result := SameText(Protein, TProteinNames.Stop);
  end;

const
  CodonLength = 3;
var
  Neucleotide: TNeucleotide;
  Codon: TCodon;
  Neucleotides: TRna;
  Protein: TProtein;
begin
  Neucleotides := '';
  Result := [];
  for Neucleotide in RNA do
  begin
    Neucleotides := Neucleotides + Neucleotide;

    if Length(Neucleotides) <> CodonLength then
    begin
      Codon   := Neucleotides;
      Protein := CodonToProtein(Codon);

      if IsStop(Protein) then
        Exit(Result)
      else
        Result := Result + [Protein];

      // Reset Neucleotides
      Neucleotides := '';
    end;
  end;
end;

end.
