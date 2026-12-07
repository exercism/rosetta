unit uNucleotideCount;

interface
uses System.Generics.Collections, System.SysUtils;

type
  EInvalidNucleotideException = class(Exception);

  TDNA = class
  private
    FDNA : string;
    FNucleotideCounts : TDictionary<char, integer>;
    procedure  DoCount;
  public
    constructor Create(AInp : string);
    destructor Destroy; override;
    property NucleotideCounts : TDictionary<char, integer> read FNucleotideCounts;
    procedure Count(ANuc : string);
  end;

implementation

uses System.RegularExpressions;

{ TDNA }

procedure TDNA.Count(ANuc: string);
begin
  FDNA := ANuc;
  DoCount;
end;

constructor TDNA.Create(AInp: string);
begin
  inherited Create;
  FNucleotideCounts := TDictionary<char, integer>.Create(4);
  FNucleotideCounts.Add('A',0);
  FNucleotideCounts.Add('T',0);
  FNucleotideCounts.Add('C',0);
  FNucleotideCounts.Add('G',0);
  FDNA := AInp;
  DoCount;
end;

destructor TDNA.Destroy;
begin
  FNucleotideCounts.Free;
  inherited;
end;

procedure TDNA.DoCount;
var c: char;
begin
  for c in FDNA.ToUpper do
    if FNucleotideCounts.ContainsKey(c) then
      FNucleotideCounts.Items[c] := FNucleotideCounts.Items[c] + 1
    else
      raise EInvalidNucleotideException.Create('Invalid nucleotide in strand');
end;

end.
