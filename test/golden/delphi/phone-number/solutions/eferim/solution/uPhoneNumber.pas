unit uPhoneNumber;

interface

type
  IPhoneNumber = interface
    function Clean : string;
    function Exchange : string;
    function Formatted : string;
    function Area : string;
  end;

  function NewPhoneNumber(AInp : string) :  IPhoneNumber;

implementation

uses System.RegularExpressions, System.SysUtils;

const
  INVALID = ['0', '1'];

type
  TPhoneNumber = class(TInterfacedObject, IPhoneNumber)
  private
    FNumber,
    FArea,
    FExc,
    FSubs : string;
    function IsGroupOK(APhone : string;  APos: integer) : boolean;
  public
    function Clean : string;
    function Exchange : string;
    function Formatted : string;
    function Area : string;
    constructor Create(AInp : string);
  end;

function NewPhoneNumber(AInp : string) :  IPhoneNumber;
begin
  Result := TPhoneNumber.Create(AInp);
end;

{ TPhoneNumber }

function TPhoneNumber.Area: string;
begin
  Clean;
  Result := FArea;
end;

function TPhoneNumber.Clean: string;
var
  LL: Integer;

begin
  Result := TRegex.Replace(FNumber, '[^0-9]', '');
  LL := Length(Result);
  if (not (LL in [10, 11])) or
     IsGroupOK(Result, 6) or
     IsGroupOK(Result, 9) or
     ((LL = 11) and (Result[1] <> '1')) then
        Result := ''
  else
  begin
    FSubs := Copy(Result, LL - 3, 4);
    FExc := Copy(Result, LL - 6, 3);
    FArea := Copy(Result, LL - 9, 3);
    Result := FArea + FExc + FSubs;
  end;
end;

constructor TPhoneNumber.Create(AInp: string);
begin
  Inherited Create;
  FNumber := AInp;
end;

function TPhoneNumber.Exchange: string;
begin
  Clean;
  Result := FExc;
end;

function TPhoneNumber.Formatted: string;
begin
  Clean;
  Result := format('(%s) %s-%s',[FArea, FExc, FSubs]);
end;

function TPhoneNumber.IsGroupOK(APhone: string; APos: integer): boolean;
begin
  Result := CharInSet(APhone[High(APhone) - APos], INVALID);
end;

end.
