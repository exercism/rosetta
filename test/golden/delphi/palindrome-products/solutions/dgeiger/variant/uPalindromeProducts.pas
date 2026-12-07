unit uPalindromeProducts;

interface

uses
  System.Generics.Collections, System.SysUtils;

type
  TPalindromeResult = TArray<TArray<TArray<integer>>>;

  TResultType = (SmallestResult, LargestResult);

  TPalindromeProduct = class
    private
      class function IsPalindrome(Number: Integer): Boolean;

      class procedure GatherPalindromes;

      class var FFactor1: Integer;
      class var FFactor2: Integer;
      class var FPalindrome: TPalindromeResult;
      class var FResultType: TResultType;

    public
      class function Largest(Factor1, Factor2: Integer): TPalindromeResult;
      class function Smallest(Factor1, Factor2: Integer): TPalindromeResult;

  end;

implementation

{ TPalindromeProduct }

class function TPalindromeProduct.IsPalindrome(Number: Integer): Boolean;
var
  TestString: String;
  Index1: Integer;
  Index2: Integer;
  StringLength: Integer;
begin
  // This could be done quickly by comparing Number.ToInt to
  // ReverseString(Number.ToInt), but this way only needs to test
  // Length(Number.ToInt) div 2 comparisons.

  // Assume this is a palindrome
  Result := True;

  // Get the string version of the number
  TestString := Number.ToString;

  // Get the length of the string
  StringLength := Length(TestString);

  // We only need to compare StringLength div 2 pairs of characters. This means
  // that the center character of any odd length string won't be test, since
  // it would be compared to itself.
  for Index1 := 1 to StringLength div 2 do
    begin
      // Get the postion from the right of the string.
      Index2 := StringLength - Index1 + 1;

      // If the characters don't match, this isn't a palindrome
      if TestString[Index1] <> TestString[Index2] then
        Result := False;
    end;
end;

class procedure TPalindromeProduct.GatherPalindromes;
var
  Index1, Index2, Product: Integer;
  Limit: Integer;
  Factors: TPalindromeResult;
begin
  // Check for valid factors. This could be expanded to make sure both are
  // positive integers.
  if FFactor1 > FFactor2 then
    raise EArgumentException.Create('min must be <= max');

  // Make sure the result can be empty
  SetLength(FPalindrome, 0);

  // Make sure the factors array will be empty for later comparison
  SetLength(Factors, 0);

  // See what type of result we want, smallest or larget
  if FResultType = SmallestResult then
    // If we're looking for the smallest, set the current limit to MaxInt
    Limit := MaxInt
  else
    // Otherwise, we're looking for the smallest, so set the current limit to zero
    Limit := 0;

  // We're going to look at all products of the factors. We used nested for loops
  // to prevent duplication of factors, where Factor1 and Factor2 are reversed.
  for Index1 := FFactor1 to FFactor2 do
    for Index2 := Index1 to FFactor2 do
      begin
        // Calculate the product
        Product := Index1 * Index2;

        // Is this product a palindrome?
        if IsPalindrome(Product) then
          // Yes, it is. Now, we check to see if we want the smallest or largest
          if FResultType <> SmallestResult then
            // We want the smallest
            begin
              // Is this a new smallest?
              if Product < Limit then
                // Yes, it is
                begin
                  // Update the limit to the current product
                  Limit := Product;

                  // Set the factors array to the current information
                  Factors := [[[Product]], [[Index1, Index2]]];
                end
              else
                // No, it's not a new limit, so we see if it's the same limit
                // from different factors
                if Product = Limit then
                  // It is, so we add the new factors to the factors array
                  Factors[1] := Factors[1] + [[Index1, Index2]];
            end
          else
            // Is this a new smallest?
            if Product > Limit then
              // Yes, it is
              begin
                // Update the limit to the current product
                Limit := Product;

                // Set the factors array to the current information
                Factors := [[[Product]], [[Index1, Index2]]];
              end
            else
              // No, it's not a new limit, so we see if it's the same limit
              // from different factors
              if Product = Limit then
                // It is, so we add the new factors to the factors array
                Factors[1] := Factors[1] + [[Index1, Index2]];
      end;

  // Did we find any palindromes?
  if Length(Factors) > 0 then
    begin
      // Yes, so we need to add them to the palindrome field
      SetLength(FPalindrome, 1);

      FPalindrome := Factors;
    end;
end;

class function TPalindromeProduct.Largest(Factor1,
  Factor2: Integer): TPalindromeResult;
begin
  // Set the factors to use
  FFactor1 := Factor1;
  FFactor2 := Factor2;

  // and the type of result - smallest or largest - that we want
  FResultType := LargestResult;

  // Get the palindromes, if any
  GatherPalindromes;

  // and return them
  Result := FPalindrome;
end;

class function TPalindromeProduct.Smallest(Factor1,
  Factor2: Integer): TPalindromeResult;
begin
  // Set the factors to use
  FFactor1 := Factor1;
  FFactor2 := Factor2;

  // and the type of result - smallest or largest - that we want
  FResultType := SmallestResult;

  // Get the palindromes, if any
  GatherPalindromes;

  // and return them
  Result := FPalindrome;
end;

end.
