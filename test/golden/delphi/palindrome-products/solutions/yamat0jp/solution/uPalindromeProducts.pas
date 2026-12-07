unit uPalindromeProducts;

interface

uses
  System.SysUtils;

type
  TPalindromeResult = TArray<TArray<TArray<integer>>>;

  TPalindromeProduct = class
    class function Largest(const digit1, digit2: integer): TPalindromeResult;
    class function Smallest(const digit1, digit2: integer): TPalindromeResult;
  end;

implementation

uses System.Math, System.StrUtils;

type
  TFunc = reference to function(dig1, dig2: Int64): Boolean;

  { TPalindromeProduct }

function check(const digit: integer): Boolean;
var
  chars: string;
begin
  chars := digit.ToString;
  result := chars = ReverseString(chars);
end;

function main(const digit1, digit2: integer; const minmax: Int64; func: TFunc)
  : TPalindromeResult;
var
  int, tmp: Int64;
  mem: TArray<TArray<integer>>;
begin
  if digit1 > digit2 then
    raise EArgumentException.Create('min must be <= max');
  result := [];
  int := minmax;
  for var i := digit1 to digit2 do
    for var j := i to digit2 do
    begin
      tmp := i * j;
      if check(tmp) then
      begin
        if int = tmp then
          mem := mem + [[i, j]]
        else if func(int, tmp) then
        begin
          int := tmp;
          mem := [[i, j]];
          result := [[[tmp]]];
        end;
      end;
    end;
  if Length(result) > 0 then
    result := result + [mem];
end;

class function TPalindromeProduct.Largest(const digit1, digit2: integer)
  : TPalindromeResult;
begin
  result := main(digit1, digit2, 0,
    function(dig1, dig2: Int64): Boolean
    begin
      result := dig1 < dig2;
    end);
end;

class function TPalindromeProduct.Smallest(const digit1, digit2: integer)
  : TPalindromeResult;
begin
  result := main(digit1, digit2, 10_0000_0000,
    function(dig1, dig2: Int64): Boolean
    begin
      result := dig1 > dig2;
    end);
end;

end.
