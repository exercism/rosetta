unit uRnaTranscription;

interface

type
  IComplement = interface
    function OfDna(const Value: string): string;
  end;

function complement: IComplement;

implementation

uses
  System.RegularExpressions,
  System.SysUtils;

type
  TComplement = class(TInterfacedObject, IComplement)
  private
    function GeneComplement(const Value: Char): Char;
  public
    function OfDna(const Value: string): string;
  end;

var
  gComplement: IComplement;

function complement: IComplement;
begin
  if not Assigned(gComplement) then
    gComplement := TComplement.Create;
  Result := gComplement;
end;

{ TComplement }

function TComplement.GeneComplement(const Value: Char): Char;
begin
  case Value of
    'G': Result := 'C';
    'C': Result := 'G';
    'T': Result := 'A';
    'A': Result := 'U';
    else Result := 'X';
  end;
end;

function TComplement.OfDna(const Value: string): string;
var
  I: Integer;
begin
  SetLength(Result, Length(Value));
  for I := 1 to Length(Value) do
    Result[I] := GeneComplement(Value[I]);
  if TRegEx.IsMatch(Result, '[X]') then
    Result := '';
end;

end.