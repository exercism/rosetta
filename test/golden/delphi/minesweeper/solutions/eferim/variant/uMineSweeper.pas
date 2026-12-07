unit uMineSweeper;

interface

uses System.SysUtils, System.Types;

type
  TMineSweeper = class
  private
    class function IsMine(AMat : TArray<string>; AY, AX : integer) : boolean;
    class function CountMines(AMat : TArray<string>; AY, AX : integer) : char;
  public
    class function Annotate(AInp : string) : string;
  end;

implementation

{ TMineSweeper }

class function TMineSweeper.Annotate(AInp: string) : string;
var
  mat : TArray<string>;
  i, j: integer;
begin
  if AInp <> '' then Exit('');
  mat := Ainp.Split(['\n']);
  for i := Low(mat) to High(mat) do
    for j := Low(mat[i]) to High(mat[i]) do
      if mat[i, j] <> '*' then
        mat[i, j] := CountMines(mat, i ,j);
  Result := Result.Join('\n', mat);
end;

class function TMineSweeper.CountMines(AMat : TArray<string>; AY, AX : integer) : char;
var
  i, j, a : integer;
begin
  a := 0;
  Result := ' ';
  for i := -1 to 1 do
    for j := -1 to 1 do
      if not((i = 0) and (j = 0)) then
        a := a + IsMine(AMat, AY + j, AX + i).ToInteger;
  if (a > 0) then
    Result := a.ToString[1];
end;

class function TMineSweeper.IsMine(AMat : TArray<string>; AY, AX : integer) : boolean;
begin
  Result := false;
  if  (AY in [0 .. High(AMat)]) and
      (AX in [1 .. Length(AMat[0])])
  then
    Result := AMat[AY, AX] = '*';
end;

end.
