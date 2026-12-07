unit uOcrNumbers;

interface

type
  TOcr = TArray<string>;
  TOcrNumbers = class
    class function Convert(OCR: TOcr): string;
  end;

implementation

uses
  SysUtils, Generics.Collections;

{ TOcrNumbers }

procedure ValidateOCR(OCR: TOcr);
begin
  if ((Length(OCR) mod 4) <> 0) then
    raise EArgumentException.Create(
      'Number of input lines is not a multiple of four');
  if ((Length(OCR[0]) mod 3) <> 0) then
    raise EArgumentException.Create(
      'Number of input columns is not a multiple of three');
end;

type
  TOcrMap = TDictionary<Integer, TOcr>;
  TDigit = (Zero, One, Two, Three, Four, Five, Six, Seven, Eight, Nine);

const
  Digits: array [TDigit] of TDigit =
    (Zero, One, Two, Three, Four, Five, Six, Seven, Eight, Nine);
  ocrDigits: array [TDigit] of TOcr = (
    [' _ ',
     '| |',
     '|_|',
     '   '],
    ['   ',
     '  |',
     '  |',
     '   '],
    [' _ ',
     ' _|',
     '|_ ',
     '   '],
    [' _ ',
     ' _|',
     ' _|',
     '   '],
    ['   ',
     '|_|',
     '  |',
     '   '],
    [' _ ',
     '|_ ',
     ' _|',
     '   '],
    [' _ ',
     '|_ ',
     '|_|',
     '   '],
    [' _ ',
     '  |',
     '  |',
     '   '],
    [' _ ',
     '|_|',
     '|_|',
     '   '],
    [' _ ',
     '|_|',
     ' _|',
     '   ']);

function OcrToChar(Ocr: TOcr): Char;

  function SameOcr(Ocr1, Ocr2: TOcr): Boolean;
  var
    i, j: Integer;
  begin
    Result := True;
    for i := Low(Ocr1) to High(Ocr1) do begin
      for j := Low(Ocr1[i]) to High(Ocr1[i]) do begin
        if Ocr1[i,j] <> Ocr2[i,j] then
          Exit(False);
      end;
    end;
  end;

var
  Digit: TDigit;
begin
  Result := '?';
  for Digit in Digits do
    if SameOcr(Ocr, ocrDigits[Digit]) then
      Exit(IntToStr(Ord(Digit))[1]);
end;

class function TOcrNumbers.Convert(OCR: TOcr): string;
var
  i, j, OcrIndex, Key, OcrWidth: Integer;
  Value: TOcr;
  OcrMap: TOcrMap;
begin
  ValidateOCR(OCR);

  // Map each individual OCR digit
  OcrMap := TOcrMap.Create;
  for i := Low(OCR) to High(OCR) do begin
    OcrWidth := High(OCR[i]) div 3;
    for j := Low(OCR[i]) to OcrWidth do begin

      Key := OcrWidth * (i div 4) + (j-1);

      OcrIndex := (j-1) * 3;

      if OcrMap.TryGetValue(Key, Value) then
        Value := Value + [OCR[i].Substring(OcrIndex, 3)]
      else
        Value := [OCR[i].Substring(OcrIndex, 3)];

      OcrMap.AddOrSetValue(Key, Value);

    end;
  end;

  // Read each OCR digit
  Result := '';
  for i := 0 to OcrMap.Count - 1 do begin

    OcrWidth := High(OCR[0]) div 3;

    // Comma separate source 'newlines'
    if  (OcrMap.Count > OcrWidth)
    and (i mod OcrWidth = 0)
    and not (i in [0, OcrMap.Count - 2]) then
      Result := Result - ',';

    OcrMap.TryGetValue(i, Value);

    Result := Result + OcrToChar(Value);

  end;
end;

end.
