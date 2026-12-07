unit uOcrNumbers;

interface

type

  TOcrNumbers = class
  const
    DIGIT_HEIGHT = 4;
    DIGIT_WIDTH = 3;
  type
    TCell = array[0..DIGIT_HEIGHT - 1] of string[DIGIT_WIDTH];
  private
    class procedure CheckSizes(const Rows:TArray<string>);
    class function RecognizeDigit(const ACell: TCell):string;
    class function ParseIntoCells(const Rows: TArray<string>):TArray<TCell>;
    class function ParseIntoDigitsRows(const Rows: TArray<string>):TArray<TArray<string>>;
  public
    class function Convert(const Rows:TArray<string>):string;
  end;


implementation
uses
  SysUtils;

const
DIGITS: array [0..9] of TOcrNumbers.TCell = (
  (' _ ',
   '| |',
   '|_|',
   '   '),

  ('   ',
   '  |',
   '  |',
   '   '),

  (' _ ',
   ' _|',
   '|_ ',
   '   '),

  (' _ ',
   ' _|',
   ' _|',
   '   '),

  ('   ',
   '|_|',
   '  |',
   '   '),

  (' _ ',
   '|_ ',
   ' _|',
   '   '),

  (' _ ',
   '|_ ',
   '|_|',
   '   '),

  (' _ ',
   '  |',
   '  |',
   '   '),

  (' _ ',
   '|_|',
   '|_|',
   '   '),

  (' _ ',
   '|_|',
   ' _|',
   '   ')
);

{ TOcrNumbers }

class procedure TOcrNumbers.CheckSizes(const Rows: TArray<string>);
var
  sLine:string;
begin
  if Length(Rows) mod 4 > 0 then
    raise EArgumentException.Create('Number of input lines is not a multiple of four');

  for sLine in Rows do
    if Length(sLine) mod 3 > 0 then
      raise EArgumentException.Create('Number of input columns is not a multiple of three');

end;

class function TOcrNumbers.RecognizeDigit(const ACell: TCell):string;
var
  iLine:Integer;
  arrStrDigit: TCell;
  iDigit: Integer;
begin

  Result := '?';

  for iDigit := 0 to 9 do begin
    arrStrDigit := DIGITS[iDigit];
    iLine := 0;
    while (iLine < DIGIT_HEIGHT ) and (ACell[iLine] = arrStrDigit[iLine]) do
    begin
      Inc(iLine);
      if iLine = DIGIT_HEIGHT then begin
        Result := iDigit.ToString();
        Exit;
      end;
    end;

  end;

end;

class function TOcrNumbers.Convert(const Rows: TArray<string>): string;
var
  Cells:TArray<TCell>;
  cellDigit: TCell;
  DigitsRows: TArray<TArray<string>>;
  DRow: TArray<string>;

  sLine:string;
  arrString: TArray<string>;
begin
  CheckSizes(Rows);
  DigitsRows := ParseIntoDigitsRows(Rows);
  for DRow in DigitsRows do begin
    sLine := '';
    Cells := ParseIntoCells(DRow);
    for cellDigit in Cells do
      sLine := sLine + RecognizeDigit(cellDigit);
    arrString := arrString + [sLine];
  end;
  Result := string.Join(',', arrString);
end;

class function TOcrNumbers.ParseIntoCells(
  const Rows: TArray<string>): TArray<TCell>;
var
  iDigit, iNDigits:Integer;
  cellDigit:TCell;
  iCellRow: Integer;
begin
  Assert(Length(Rows) = DIGIT_HEIGHT);
  iNDigits := Length(Rows[0]) div DIGIT_WIDTH;
  SetLength(Result, iNDigits);
  for iDigit := 0 to iNDigits - 1 do begin
    for iCellRow := 0 to DIGIT_HEIGHT - 1 do
      cellDigit[iCellRow] := shortstring(Copy(Rows[iCellRow],
                                              iDigit * DIGIT_WIDTH + 1,
                                                                  DIGIT_WIDTH));

    Result[iDigit] := cellDigit;
  end;

end;

class function TOcrNumbers.ParseIntoDigitsRows(
  const Rows: TArray<string>): TArray<TArray<string>>;
var
  sLine: string;
  i,j, N: Integer;
begin
  N := Length(Rows) div DIGIT_HEIGHT;
  SetLength(Result, N);
  for i := 0 to N - 1 do begin
    for j := 0 to DIGIT_HEIGHT - 1 do begin
      sLine := Rows[i+DIGIT_HEIGHT + j];
      Result[i] := Result[i] + [sLine];
    end;
  end;
end;

end.