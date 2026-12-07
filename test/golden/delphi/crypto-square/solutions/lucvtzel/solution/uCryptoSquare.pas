unit uCryptoSquare;

interface
type
  TCryptoSquare = class

  protected
    class function Normalize(const AText:string):string;
    class procedure GetRectangleSize(StringLength:Integer;
                                     var R:Integer; var C:Integer);
    class function Wrap(const AText:string): TArray<string>;
    class function InnerCipher(const AStringArray: TArray<string>):string;

  public
    class function ciphertext(const AText:string):string;

  end;

implementation

uses
  SysUtils, StrUtils, Math,
  Character;  // <- for the IsLetterOrDigit method

{ TCryptoSquare }

class function TCryptoSquare.ciphertext(const AText: string): string;
var
  sArr: TArray<string>;
begin
  Result := Normalize(AText);
  sArr := Wrap(Result);
  Result := InnerCipher(sArr);
end;

class procedure TCryptoSquare.GetRectangleSize(StringLength:Integer; var R, C: Integer);
begin
  C := Math.Ceil(Sqrt(StringLength));
  if C * (C - 1) < StringLength then
    R := C
  else
    R := C - 1;
end;

class function TCryptoSquare.InnerCipher(
  const AStringArray: TArray<string>): string;
var
  iR, iC: Integer;
  iRows, iColumns: Integer;
  S:string;
begin
  Result := '';
  iRows := Length(AStringArray);
  if iRows > 0 then
    iColumns := Length(AStringArray[0])
  else
    Exit();

  for iC := 0 to iColumns - 1 do begin
    S := '';
    for iR := 0 to iRows - 1 do
      S := S + AStringArray[iR][iC+1];
    Result := Result + S + ' ';
  end;
  // remove last space
  Delete(Result, Length(Result), 1);
end;

class function TCryptoSquare.Normalize(const AText:string): string;
var
  C:Char;
  sText: string;
begin
  sText := AText.ToLower();
  for C in sText do
//    if not (Ord(C) in StrUtils.WordDelimiters) then
//    if C.IsLetterOrDigit then
    if CharInSet(C, ['0'..'9','A'..'Z','a'..'z']) then
      Result := Result + C;
end;

class function TCryptoSquare.Wrap(const AText: string): TArray<string>;
var
  iRows, iColumns, iLength:Integer;
  iR, iC: Integer;
  iMod: Integer;
  S:string;
begin
  iLength := AText.Length;
  if iLength = 0 then
    Exit();

  S := '';
  GetRectangleSize(iLength, iRows, iColumns);
  SetLength(Result, iRows);

  for iR := 0 to iRows - 2 do begin
    for iC := 0 to iColumns - 1 do
      S := S + AText[iR*iColumns + iC + 1];
    Result[iR] := S;
    S := '';
  end;

  // fill the last row
  iR := iRows - 1;
  iMod := Length(AText) mod iColumns;
  if iMod = 0 then iMod := iColumns;
  for iC := 0 to iMod - 1 do
    S := S + AText[iR*iColumns + iC + 1];
  for iC := iMod to iColumns - 1 do
    S := S + ' ';

  Result[iR] := S;

end;

end.