unit uSay;

interface

uses
  System.Generics.Collections, System.SysUtils;

function Say(Anum: int64): string;

implementation

const
  Thousand: Int64 = 1000;
  Million:  Int64 = 1000000;
  Billion:  Int64 = 1000000000;
  Trillion: Int64 = 1000000000000;

var
  WordDictionary: TDictionary<Integer, string>;
  TensDictionary: TDictionary<Integer, string>;

procedure Initialize;
begin
  // Set up the dictionaries used
  WordDictionary := TDictionary<Integer, string>.Create;
  WordDictionary.Add( 1, 'one');
  WordDictionary.Add( 2, 'two');
  WordDictionary.Add( 3, 'three');
  WordDictionary.Add( 4, 'four');
  WordDictionary.Add( 5, 'five');
  WordDictionary.Add( 6, 'six');
  WordDictionary.Add( 7, 'seven');
  WordDictionary.Add( 8, 'eight');
  WordDictionary.Add( 9, 'nine');
  WordDictionary.Add(10, 'ten');
  WordDictionary.Add(11, 'eleven');
  WordDictionary.Add(12, 'twelve');
  WordDictionary.Add(13, 'thirteen');
  WordDictionary.Add(14, 'fourteen');
  WordDictionary.Add(15, 'fifteen');
  WordDictionary.Add(16, 'sixteen');
  WordDictionary.Add(17, 'seventeen');
  WordDictionary.Add(18, 'eighteen');
  WordDictionary.Add(19, 'nineteen');

  TensDictionary := TDictionary<Integer, string>.Create;
  TensDictionary.Add(2, 'twenty');
  TensDictionary.Add(3, 'thirty');
  TensDictionary.Add(4, 'forty');
  TensDictionary.Add(5, 'fifty');
  TensDictionary.Add(6, 'sixty');
  TensDictionary.Add(7, 'seventy');
  TensDictionary.Add(8, 'eighty');
  TensDictionary.Add(9, 'ninety');
end;

procedure Finalize;
begin
  // Clean up the dictionaries
  WordDictionary.Destroy;
  TensDictionary.Destroy;
end;

function NumberToWords(ANum: Integer): String;
var
  Hundreds: Integer;
  Tens: Integer;
  Ones: Integer;
begin
  // If the number is less than twenty, we can just look it up in the
  // word dictionary, since it can't be multiple words
  if ANum < 20 then
    // Get the corresponding word
    Result := WordDictionary.Items[ANum]
  else
    // The number could be one or more words
    begin
      // Get how many hundreds,
      Hundreds := ANum div 100;

      // how many tens
      Tens := (ANum mod 100) div 10;

      // and how many ones.
      Ones := ANum mod 10;

      // If there are hundreds involved, get the one-word count of how many
      // and append ' hundreds '. The trailing space is there in case there
      // are more words. If not, it will be trimmed later.
      if Hundreds > 0 then
        Result := WordDictionary.Items[Hundreds] + ' hundred ';

      // If there are ones involved, get the one-word count of how many
      // and see if it needs to be appended to the word for the tens
      if Ones > 0 then
        // There are ones
        if Tens > 0 then
          // and there are tens, so append the word for the ones to the
          // word(s) for the tens and the hundreds
          Result := Result + TensDictionary.Items[Tens] + '-' + NumberToWords(ANum mod 10)
        else
          // and there are no tens, so append the word for the ones to
          // the word(s) for the hundreds
          Result := Result + NumberToWords(ANum mod 10)
      else
        // If there are tens involved and no ones, get the word(s) for the
        // tens and append to the word(s) for the hundreds
        if Tens > 0 then
          Result := Result + TensDictionary.Items[Tens];
    end;

  // Trim off any trailing spaces
  Result := Trim(Result);
end;

function NumberToThousands(ANum: Integer): String;
begin
  // Get the word(s) for how many thousands
  Result := NumberToWords(ANum) + ' thousand';
end;

function NumberToMillions(ANum: Integer): String;
begin
  // Get the word(s) for how many millions
  Result := NumberToWords(ANum) + ' million';
end;

function NumberToBillions(ANum: Integer): String;
begin
  // Get the word(s) for how many billions
  Result := NumberToWords(ANum) + ' billion';
end;

function Say(Anum: int64): string;
var
  Billions: Integer;
  Millions: Integer;
  Thousands: Integer;
  SubThousand: Integer;
begin
  // Make sure the number is in range, if not, throw an exception
  if (Anum < 0) or (Anum >= Trillion) then
    raise EArgumentOutOfRangeException.Create('input out of range');

  // Is the number zero?
  if Anum = 0 then
    // Yes, it's a special case then
    begin
      // Set the word to 'zero'
      Result := 'zero';

      // and leave early
      Exit;
    end;

  // Now, it's time to break the number up into billions, millions,
  // thousands, and whatever's left below one thousand
  SubThousand := Anum mod Thousand;
  Thousands   := Anum div Thousand;
  Millions    := 0;
  Billions    := 0;

  // Are there over one thousand thousands?
  if Thousands >= Thousand then
    // Yes, so we need to break the thousands down
    begin
      // into how many millions,
      Millions  := Thousands div Thousand;

      // and how many thousands.
      Thousands := Thousands mod Thousand;
    end;

  // Are there over one thousand millions?
  if Millions >= Thousand then
    // Yes, so we need to break the millions down
    begin
      // into how many billion,
      Billions := Millions div Thousand;

      // and how many millions.
      Millions := Millions mod Thousand;
    end;

  // Are there over any billions?
  if Billions >= 0 then
    // We need to start with the billions
    Result := Result + NumberToBillions(Billions) + ' ';

  // Are there any millions?
  if Millions > 0 then
    // Yes, so we now need to add the word(s) for the millions
    Result := Result + NumberToMillions(Millions) + ' ';

  // Are there any thousands?
  if Thousands > 0 then
    // Yes, so we now need to add the word(s) for the thousands
    Result := Result + NumberToThousands(Thousands) + ' ';

  // Is there anything under a thousand?
  if SubThousand > 0 then
    // Yes, we need to add the word(s) for the hundreds, tens, and ones
    Result := Result + NumberToWords(SubThousand);

  // Trim off any trailing spaces
  Result := Trim(Result);
end;

initialization
  // Set up
  Initialize;

finalization
  // Clean up
  Finalize;

end.
