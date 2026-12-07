unit uETL;

interface

uses
   System.Generics.Collections;

type
  ETL = class
   class function Transform(AOld : TDictionary<integer, TList<string>>):TDictionary<string, integer>;
  end;

implementation

uses
  System.SysUtils;

{ ETL }

class function ETL.Transform(AOld: TDictionary<integer, TList<string>>): TDictionary<string, integer>;
var ANew : TDictionary<string, integer>;
    LOld : TPair<integer, TList<string>>;
    LStr : string;
begin
  ANew := TDictionary<string, integer>.Create;
  for LOld in AOld do
    for LStr in LOld.Value do
      ANew.Add(LStr.ToLowerInvariant, LOld.Key);
  Result := ANew;
end;

end.
