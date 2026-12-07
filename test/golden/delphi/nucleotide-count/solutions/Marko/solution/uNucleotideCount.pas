unit uNucleotideCount;

interface

uses
   System.Generics.Collections, System.SysUtils;

type

  EInvalidNucleotideException = class(Exception);

  TDna = class
  private
    FSentence : string;
    FDic : TDictionary<char, integer>;
  public
    constructor Create(str: string);
    destructor Destroy;   override;
    function NucleotideCounts :  TDictionary<char, integer>;
    function Count(c : char) : integer;
  end;

implementation

{ TDna }

function TDna.Count(c: char): integer;
begin
  if not FDic.ContainsKey(c) then
    raise EInvalidNucleotideException.Create('Invalid nucleotide in strand');
  result := FDic.Items[c];

end;

constructor TDna.Create(str: string);
begin
  inherited Create;
  FSentence := str;
  Fdic := TDictionary<char, integer>.Create;
  Fdic.Add('A',0);
  Fdic.Add('T',0);
  Fdic.Add('C',0);
  Fdic.Add('G',0);
end;

destructor TDna.Destroy;
begin
  Fdic.Free;
  inherited;
end;

function TDna.NucleotideCounts : TDictionary<char, integer>;
var c : char;
begin
  for c in FSentence do
  begin
    if FDic.ContainsKey(c) then
      FDic.Items[c] := FDic.Items[c] + 1;
  end;
  result := fdic;
end;

end.
