unit uRomanNumerals;

interface

type
  ToRomanHelper = record helper for integer
    function ToRoman: string;
  end;

implementation

uses
  System.Generics.Collections;

type
  TRoman = class
    FArabicNumber: integer;
    FRomanNumber: string;
    constructor Create(aNumValue:integer; aRomanValue:string);
  end;

constructor TRoman.Create(aNumValue: Integer; aRomanValue: string);
begin
  FArabicNumber := aNumValue;
  FRomanNumber := aRomanValue;
end;

function ToRomanHelper.ToRoman: string;
var
  i: integer;
  zRomanList: TList<TRoman>;
  zRoman: TRoman;
begin
  i := Self;
  zRomanList :=  TList<TRoman>.Create;
  result := '';
  try
    zRomanList.Add(TRoman.Create(1000, 'M'));
    zRomanList.Add(TRoman.Create(900,  'CM'));
    zRomanList.Add(TRoman.Create(500,  'D'));
    zRomanList.Add(TRoman.Create(400,  'CD'));
    zRomanList.Add(TRoman.Create(100,  'C'));
    zRomanList.Add(TRoman.Create(90,   'XC'));
    zRomanList.Add(TRoman.Create(50,   'L'));
    zRomanList.Add(TRoman.Create(40,   'XL'));
    zRomanList.Add(TRoman.Create(10,   'X'));
    zRomanList.Add(TRoman.Create(9,    'IX'));
    zRomanList.Add(TRoman.Create(5,    'V'));
    zRomanList.Add(TRoman.Create(4,    'IV'));
    zRomanList.Add(TRoman.Create(1,    'I'));

    for zRoman in zRomanList do
    begin
      while (i >= zRoman.FArabicNumber) do
      begin
        result := result - zRoman.FRomanNumber;
        i := i - zRoman.FArabicNumber;
      end;
    end;

  finally
    zRomanList.Free;
  end;
end;

end.