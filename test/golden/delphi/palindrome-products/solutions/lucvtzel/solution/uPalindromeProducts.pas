unit uPalindromeProducts;
interface
uses
  System.SysUtils,
  Generics.Collections;

type
  TPalindromeResult = TArray<TArray<TArray<Integer>>>;

  TPalindromeProduct = class
  protected
    type TIntegerPicker = function(const Data: array of Integer):Integer;
    class function GetProducts(Low, High:Integer): TDictionary<Integer, TArray<TArray<Integer>>>;
    class function IsAPalindrome(ANumber:Integer):Boolean;
    class procedure CheckRangeArgs(Low, High:Integer);
    class function SelectPalindrome(Low, High:Integer;
                                    Selector:TIntegerPicker): TPalindromeResult;
  public
    class function Largest(Low, High:Integer): TPalindromeResult;
    class function Smallest(Low, High:Integer): TPalindromeResult;
  end;


implementation
uses
  Math;

{ TPalindromeProduct }

class procedure TPalindromeProduct.CheckRangeArgs(Low, High: Integer);
begin
  if Low > High then
    raise EArgumentException.Create('min must be <= max');
end;

class function TPalindromeProduct.GetProducts(Low,
  High: Integer): TDictionary<Integer, TArray<TArray<Integer>>>;
var
  iFirstNumber, iSecondNumber, iProduct:Integer;
  arrInt:TArray<TArray<Integer>>;
begin
  Result := TDictionary<Integer, TArray<TArray<Integer>>>.Create();
  for iFirstNumber := Low to High do
    for iSecondNumber := iFirstNumber to High do begin
      iProduct := iFirstNumber * iSecondNumber;
      if IsAPalindrome(iProduct) then begin
        Result.TryGetValue(iProduct, arrInt);
        Result.AddOrSetValue(iProduct, arrInt + [[iFirstNumber, iSecondNumber]]);
      end;
    end;
end;

class function TPalindromeProduct.IsAPalindrome(ANumber: Integer): Boolean;
var
  sNumber:string;
  i:Integer;
begin
  sNumber := ANumber.ToString();

  for i := 1 to sNumber.Length div 2 do
    if sNumber[i] <> sNumber[sNumber.Length - i + 1] then
      Exit(False);

  Result := True;

end;

class function TPalindromeProduct.SelectPalindrome(Low, High: Integer;
  Selector: TIntegerPicker): TPalindromeResult;
var
  dicPalindroms:TDictionary<Integer, TArray<TArray<Integer>>>;
  iPalindrome:Integer;
begin

  CheckRangeArgs(Low, High);

  dicPalindroms := GetProducts(Low, High);
  try
    if dicPalindroms.Count > 0 then begin
      iPalindrome := Selector(dicPalindroms.Keys.ToArray());
      Result := [[[iPalindrome]], dicPalindroms[iPalindrome]];
    end else
      Result := nil;
  finally
    dicPalindroms.Free();
  end;

end;

class function TPalindromeProduct.Largest(Low,
  High: Integer): TPalindromeResult;
begin
  Result := SelectPalindrome(Low, High, MaxIntValue);
end;

class function TPalindromeProduct.Smallest(Low,
  High: Integer): TPalindromeResult;
begin
  Result := SelectPalindrome(Low, High, MinIntValue);
end;

end.
