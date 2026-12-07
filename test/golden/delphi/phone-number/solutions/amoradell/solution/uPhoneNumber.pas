unit uPhoneNumber;

interface

type
  IPhoneNumber = interface(IInvokable)
    ['{D8A772BE-A35A-432A-84AF-A99A90BAB930}']
    function Clean:string;
    function Area:string;
    function Exchange:string;
    function Formatted:string;
  end;

  function NewPhoneNumber(aDirtyPhoneNumber:string):IPhoneNumber;

implementation
uses
  System.Sysutils;

type
  TPhoneNumber = class(TInterfacedObject, IPhoneNumber)
  private
    FPhoneNumber:string;
    FValid : boolean;
    FDigits:integer;
    constructor Create(AValue:string);
    function Clean:string;
    function Area:string;
    function Exchange:string;
    function Formatted:string;
  end;

function NewPhoneNumber(aDirtyPhoneNumber:string):IPhoneNumber;
begin
  result := TPhoneNumber.Create(aDirtyPhoneNumber);
end;

constructor TPhoneNumber.Create(AValue:string);
var cleanedPhone:string;
  phoneCar: Char;
begin
  inherited Create;
  cleanedPhone := '';
  // special case with country code
  if (Copy(AValue,1,2) = '+1') then
    AValue := Copy(AValue, 2, 20);
  aValue := Lowercase(AValue);
  FValid := True;
  for phoneCar in AValue do
  begin
    if (CharInSet(phoneCar, ['0'..'9']) then
    begin
      cleanedPhone := cleanedPhone + phoneCar;
      inc(FDigits);
    end
    else if (CharInSet(phoneCar, ['a'..'z']) then
      FValid := False;
  end;
  FPhoneNumber := cleanedPhone;
end;

function TPhoneNumber.Clean:string;
begin
  result := '';
  if (FValid) then
  begin
    if ((Length(FPhoneNumber) > 10) and (FPhoneNumber[1] = '1') and (FDigits = 11)) then
      FPhoneNumber := copy(FPhoneNumber,2,10)
    else if not (CharInSet(FPhoneNumber[1], ['2'..'9'])) then
      FValid := False
    else if not (CharInSet(FPhoneNumber[4], ['2'..'9'])) then
      FValid := False
    else if ((Length(FPhoneNumber) > 10) and (FPhoneNumber[1] <> '1')) then
      FValid := False
    else if (Length(FPhoneNumber) < 10) then
      FValid := False;
  end;
  if (FValid) then
    result := FPhoneNumber;
end;

function TPhoneNumber.Area: string;
begin
  result := copy(Clean, 1, 3);
end;

function TPhoneNumber.Exchange: string;
begin
  result := copy(Clean, 4, 3);
end;

function TPhoneNumber.Formatted: string;
begin
  result := Format('(%s) %s-%s', [Area, Exchange, copy(Clean, 7, 4)]);
end;


end.