unit uSay;

interface

// Convert integers [zero, one trillion) to the full English number.
function Say(Int: Int64): string;

implementation

uses
  SysUtils, TypInfo;

type
  // The order of the items in these enumerations is critical.
  TDigit = (zero, one, two, three, four, five, six, seven, eight, nine);
  TTeens = (ten, eleven, twelve, thirteen, fourteen, fifteen, sixteen,
    seventeen, eighteen, ninteen);
  TTens = (ten_x_0, ten_x_1, twenty, thirty, forty, fifty, sixty, seventy,
    eighty, ninety);
  Te3 = (zero_e3, thousand, million, billion, trillion);

  TIntArray = TArray<Integer>;

  TEnum<T> = class
    class function Name(Int: Integer): string;
  end;

procedure Validate(Int: Int64);
begin
  // Only accept numbers [zero, one trillion).
  if (Int < 0) or (Int > 1000000000000 - 1) then
    raise EArgumentOutOfRangeException.Create('input out of range');
end;

function ChunkNumber(Int: Int64): TIntArray;
begin
  Result := [];
  repeat
    var Chunk := Int mod 1000;
    Result := Result + [Chunk];
    Int := Int div 1000;
  until Int = 0;
end;

function AddStr(Str1, Str2: string): string;
begin
  Result := Trim(Str1 + ' ' + Str2);
end;

function Process(Int: Integer): string;
begin
  var Ones     := Int mod 10;
  var Tens     := (Int mod 100) div 10;
  var Hundreds := Int div 100;

  Result := '';

  // Handle Hundreds
  if (Hundreds <> 0) then begin
    Result := TEnum<TDigit>.Name(Hundreds) + ' hundred';
    if (Tens = 0) and (Ones = 0) then
      Exit;
  end;

  // Handle 0..99
  case (Int mod 100) of
    0..9: Result := AddStr(Result, TEnum<TDigit>.Name(Ones));
    10..19: Result := AddStr(Result, TEnum<TTeens>.Name(Ones));
    20, 30, 40, 50, 60, 70, 80, 90:
      Result := AddStr(Result, TEnum<TTens>.Name(Tens));
  else
    Result := AddStr(Result,
      TEnum<TTens>.Name(Tens) + '-' + TEnum<TDigit>.Name(Ones));
  end;
end;

function Say(Int: Int64): string;
begin
  Validate(Int);

  var Chunks := ChunkNumber(Int);

  for var i := High(Chunks) downto Low(Chunks) do begin
    // Skip intermediate chunks of zero to avoid chunks like "zero million".
    if (Result.Length = 0) or (Chunks[i] <> 0) then begin

      Result := AddStr(Result, Process(Chunks[i]));

      // Add an e3 qualifier (e.g. thousand, million, etc.) to all processed
      // chunks other than the last one.
      if i <> Low(Chunks) then
         Result := AddStr(Result, TEnum<Te3>.Name(i));
    end;
  end;
end;

{ TEnum<T> }

class function TEnum<T>.Name(Int: Integer): string;
begin
   Result := GetEnumName(TypeInfo(T), Int);
end;

end.
