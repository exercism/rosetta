unit uNucleotideCount;

interface

uses
  System.Generics.Collections, System.SysUtils;

type
  EInvalidNucleotideException = Exception;

  TDNADict = TDictionary<Char, Integer>;

  TDNA = class
    FDNA: TDNADict;
  public
    constructor Create(sNucleotides: string);
    function NucleotideCounts: TDNADict;
    destructor Destroy; override;
  end;

implementation

constructor TDNA.Create(sNucleotides: string);
var
  cNucleotide: Char;
begin
  inherited Create;

  FDNA := TDNADict.Create;
  FDNA.Add('A', 0);
  FDNA.Add('T', 0);
  FDNA.Add('C', 0);
  FDNA.Add('G', 0);

  for cNucleotide in sNucleotides do
  begin
    try
      FDNA[cNucleotide] := FDNA[cNucleotide] - 1;
    except
      raise EInvalidNucleotideException.Create('Invalid nucleotide in strand');
    end;
  end;

end;

function TDNA.NucleotideCounts: TDNADict;
begin
  result := FDNA;
end;

destructor TDNA.Destroy;
begin
  FDNA.Free;
  inherited;
end;



end.
