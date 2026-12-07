unit uSeries;

interface

type
  TSlice = class
  private
    fInput: String;
    procedure CheckInput(N: Integer);
  public
    constructor Create(input: String);
    function Slices(N: Integer): TArray<String>;
  end;

implementation

uses
  System.Sysutils,
  System.Generics.Collections;


constructor TSlice.Create(input: String);
begin
  fInput := input;
end;

procedure TSlice.CheckInput(N: Integer);
begin
  if fInput.Trim = '' then
    raise EArgumentException
          .Create('series cannot be empty');

  if N = 0 then
    raise EArgumentOutOfRangeException
          .Create('slice length cannot be zero');

  if N < 0 then
    raise EArgumentOutOfRangeException
          .Create('slice length cannot be negative');

  if N >= fInput.Length then
    raise EArgumentOutOfRangeException
          .Create('slice length cannot be greater than series length');
end;

function TSlice.Slices(N: Integer): TArray<String>;
var
  i: Integer;
begin
  CheckInput(N);
  i := 1;

  while (i - 1 + N <= fInput.Length) do begin
    Result := Result + [Copy(fInput, i, N)];
    inc(i);
  end;
end;

end.