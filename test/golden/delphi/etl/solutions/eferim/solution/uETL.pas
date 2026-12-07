unit uETL;

interface

uses System.Generics.Collections;

type
  ETL = class
  public
    class function Transform(AOld : TDictionary<integer, TList<string>>) : TDictionary<string, integer>;
  end;

implementation

uses System.SysUtils;

{ ETL }

class function ETL.Transform(AOld: TDictionary<integer, TList<string>>): TDictionary<string, integer>;
var OldVal : string;
    LPair : TPair<integer, TList<string>>;
begin
  Result := TDictionary<string, integer>.Create;
  for LPair in AOld do
    for OldVal in LPair.Value do
      Result.Add(OldVal.ToLowerInvariant , LPair.Key);
end;

end.
