unit uMatrix;

interface

type
  TRow = string;
  TColumn = TRow;
  TRowColumn = TArray<integer>;

  TMatrix = class
  private
    Rows:TArray<TRowColumn>;
    // Extract items from the Matrix (as string)
    function ParseItems(AMatrix: string):TArray<string>;
    // Parse row as strign as an Array
    function ParseRow(const ARow:string):TRowColumn;
  public
    constructor Create(const AMatrix: string);
    function column(const AIndex:integer):TRowColumn;
    function Row(const AIndex:integer):TRowColumn;
  end;

implementation

uses
  System.SysUtils, System.Classes;


function TMatrix.column(const AIndex: integer): TRowColumn;
var
  i, l :integer;
begin
  Result := [];
  l := Length(Rows);
  SetLength(Result, l);
  for i := 0 to (l - 1) do
    Result[i] := Rows[i][AIndex-1];
end;

function TMatrix.Row(const AIndex: integer): TRowColumn;
begin
  Result := Rows[AIndex-1];
end;

constructor TMatrix.Create(const AMatrix: string);
var
  r:TArray<string>;
  i:integer;
begin
  i := 0;
  r := ParseItems(AMatrix);
  for i := Low(r) to High(r) do begin
    SetLength(Rows, i+1);
    Rows[i] := ParseRow(r[i]);
  end;
end;


function TMatrix.ParseItems(AMatrix: string): TArray<string>;
var
  pos, i:integer;
begin
  i := 0;
  // Extract Rows from Matrix as Array
  pos := AnsiPos('\n', AMatrix);
  while (pos <> 0) do begin
    SetLength(Result, i+1);
    Result[i] := Copy(AMatrix, 1, pos-1);
    AMatrix := Copy(AMatrix, pos+2, Length(AMatrix));
    pos := AnsiPos('\n', AMatrix);
    Inc(i);
  end;
  // The Last element
  if (pos = 0) and (Trim(AMatrix)<>String.Empty) then begin
    SetLength(Result, i+1);
    Result[i] := AMatrix;
  end;
end;

function TMatrix.ParseRow(const ARow: string): TRowColumn;
var
  TS:TStrings;
  i, l:integer;
begin
  l := 0;
  TS := TStringList.Create;
  try
    TS.DelimitedText := ARow;
    for i := 0 to (TS.Count + 1) do begin
      if (StrToIntDef(TS[i], -1) <> -1) then begin
        Inc(l);
        SetLength(Result , l);
        Result[l - 1] := StrToInt(TS[i]);
      end;
    end;
  finally
    FreeAndNil(TS);
  end;
end;

end.
