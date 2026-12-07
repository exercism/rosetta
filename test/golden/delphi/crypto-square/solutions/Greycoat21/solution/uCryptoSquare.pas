unit uCryptoSquare;

interface

type
  TCryptoSquare = class
    class function CipherText(Str: string): string;
  end;

implementation

uses
  SysUtils, Character;

type
  TCharArray = array of Char;
  TCharMatrix = array of TCharArray;

{ TCryptoSquare }

function CleanString(Str: string): string;
begin
  Result := '';
  for var Chr in Str.ToLower do
    if Chr.IsLetterOrDigit then
      Result := Result + Chr;
end;

{ x >= y, (x - y) <= 1. }
procedure GetGridSize(const Str: string; var x, y: Integer);
begin
  x := 0;
  y := 0;
  while (x * y) < Str.Length do begin
    Inc(x);
    if (x * y) < Str.Length then
      Inc(y);
  end;
end;

function Build(const Str: string): TCharMatrix;
var
  x, y: Integer;
  Chr: Char;
  Row: TCharArray;
begin
  GetGridSize(Str, x, y);

  Result := [];
  Row := [];
  for var i := Low(Str) to (x * y) do begin

    if i > High(Str) then
      Chr := ' '
    else
      Chr := Str[i];

    Row := Row + [Chr];

    if i mod x = 0 then begin
      Result := Result + [Row];
      Row := [];
    end;
  end;
end;

// This routine assumes Matrix is rectangular.
function FlattenedTranspose(Matrix: TCharMatrix): string;
begin
  Result := '';
  if Length(Matrix) > 0 then begin
    for var y := Low(Matrix[0]) to High(Matrix[0]) do begin
      for var x := Low(Matrix) to High(Matrix) do begin
        Result := Result + Matrix[x, y];
      end;

      if y <> High(Matrix[0]) then begin
        Result := Result + ' ';
      end;
    end;
  end;
end;

class function TCryptoSquare.CipherText(Str: string): string;
var
  CleanStr: string;
  Matrix: TCharMatrix;
begin
  CleanStr := CleanString(Str);
  Matrix := Build(CleanStr);
  Result := FlattenedTranspose(Matrix);
end;

end.