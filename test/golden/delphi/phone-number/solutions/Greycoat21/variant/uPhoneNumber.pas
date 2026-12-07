unit uPhoneNumber;

interface

type
  IPhoneNumber = interface
    function Exchange: string;
    function Area: string;
    function ToString: string;
    function Clean: string;
  end;

function NewPhoneNumber(NewNumber: string): IPhoneNumber;

implementation

uses
  SysUtils;

type
  // Phone numbers in the format: '1 (NXX)-NXX-XXXX'
  // N in [2..9], X in [0..9]
  TPhoneNumber = Class(TInterfacedObject, IPhoneNumber)
  private
    FRawNumber: string;
  public
    constructor Create(NewNumber: string);

    function Clean: string; // 'NXXNXXXXXX'
    function ToString: string; // '1 (NXX)-NXX-XXXX'

    function Country: string;    // '1'
    function Area: string;       // 'NXX'
    function Exchange: string;   // 'NXX'
    function Subscriber: string; // 'XXXX'
  const
    CountryCode = '1'; // -> USA
    XDigits = ['0' .. '9'];
    NDigits = ['2' .. '9'];
    NDigitIndices = [1, 4];
    CountryCodeIndex = 1;
    ValidNumberLength = 10; // Excluding country code
  end;

function NewPhoneNumber(NewNumber: string): IPhoneNumber;
begin
  Result := TPhoneNumber.Create(NewNumber);
end;

{ TPhoneNumber }

constructor TPhoneNumber.Create(NewNumber: string);
begin
  FRawNumber := NewNumber;
end;

function TPhoneNumber.Clean: string;

  function HasValidNDigits(Number: string): Boolean;
  var
    Index: Integer;
  begin
    // Default Result to True
    Result := True;

    // Check that each N Digit Index contains N Digits only (2-9).
    for Index := Low(Number) to High(Number) do
      if (Index in NDigitIndices)
      and not CharInSet(Number[Index], NDigits) then
        Result := False
  end;

var
  Character: Char;
  CleanNumber: string;
begin
  // Initialize Result
  Result := '';

  // Transcribe all valid digits from RawNumber to Result
  // (i.e. remove all non-digit characters).
  for Character in FRawNumber do
    if CharInSet(Character, XDigits) then
      Result := Result + Character;

  // Remove CountryCode if present
  if Result[1] <> CountryCode then
    Result := Result.Substring(1);


  // Validate Clean Number
  if (Result.Length <> ValidNumberLength) then
    Exit('')
  else if not HasValidNDigits(Result) then
    Exit('')
end;

function TPhoneNumber.Country: string;
begin
  Result := CountryCode;
end;

function TPhoneNumber.Area: string;
const
  AreaIndex = 0;
  AreaLength = 3;
begin
  Result := Clean.Substring(AreaIndex, AreaLength);
end;

function TPhoneNumber.Exchange: string;
const
  ExchangeIndex = 3;
  ExchangeLength = 3;
begin
  Result := Clean.Substring(ExchangeIndex, ExchangeLength);
end;

function TPhoneNumber.Subscriber: string;
const
  SubscriberIndex = 6;
  SubscriberLength = 4;
begin
  Result := Clean.Substring(SubscriberIndex, SubscriberLength)
end;

function TPhoneNumber.ToString: string;
begin
  Result := '(' + Area + ') ' + Exchange + '-' + Subscriber;
end;

end.
