unit uISBNVerifier;

interface

type
  TIsbn = class
  private
    class function CheckFormat(const X: array of Integer): Boolean;
  public
    class function isValid(const avISBN: string): Boolean;
  end;

implementation

uses
  System.SysUtils, System.Types;

{ TYear }

class function TIsbn.CheckFormat(const X: array of Integer): Boolean;
var
  lvSum: Integer;
begin
  lvSum := (X[0] * 10 + X[1] + 9 + X[2] * 8 + X[3] * 7 + X[4] * 6 + X[5] * 5 + X[6] * 4 + X[7] * 3 + X[8] * 2 + X[9] * 1) mod 11;
  Result := lvSum = 0;
end;

//The ISBN-10 format is 9 digits (0 to 9) plus one check character (either a digit or an X only)
class function TIsbn.isValid(const avISBN: string): Boolean;
const 
  VALID_LEN = 10;
var
  I, L, N: Integer;
  lvArr: TIntegerDynArray;
begin
  Result := False;
  L := avISBN.Length;
  I := 1;
  N := 0;
  SetLength(lvArr, VALID_LEN);
  
  while (I <= L) do
  begin
    if N >= VALID_LEN then
    begin
      Exit;
    end;
    
    if avISBN[I] = '-' then
    begin
      Inc(I);
      Continue;
    end
    else if avISBN[I] = 'X' then
    begin
      if N <> (VALID_LEN - 1) then
      begin
        Exit;   //ֻ������һ��У���ַ�ΪX
      end;
      lvArr[N] := 10;
      Inc(N);
    end
    else
    begin
      if not TryStrToInt(avISBN[I], lvArr[N]) then
      begin
        Exit;
      end;
      Inc(N);
    end;
    Inc(I);
  end;

  if N = VALID_LEN then
  begin
    Result := CheckFormat(lvArr);
  end;
end;

end.