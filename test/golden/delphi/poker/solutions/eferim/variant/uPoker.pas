unit uPoker;

interface

uses System.Generics.Collections, System.Generics.Defaults;

type

  TPokerComparer = class(TComparer<string>)
    function Compare(const ALeft, ARight : string) : integer; override;
  end;

  TArray = class(System.Generics.Collections.TArray)
  public
    class function IndexOf<T>(const AArr: array of T; const AItem: T): Integer;
  end;

  Poker = class
  private
    class function CalcHand(AHand : TArray<string>) : single;
  public
    class function BestHands(inputHands : TList<string>) : TList<string>; static;
  end;

implementation

{ Poker }

uses System.SysUtils, System.Math;

const RangValues : TArray<string> = ['2', '3', '4', '5', '6', '7', '8', '9', '10', 'J', 'Q', 'K', 'A'];

class function Poker.CalcHand(AHand : TArray<string>) : single;
var Suites, Rangs: TDictionary<string, integer>;
    LHandList : TList<string>;
  card: string;

  procedure AddToDic(ADic : TDictionary<string, integer>; Aval : string);
  begin
    if ADic.ContainsKey(Aval) then
      ADic.Items[Aval] := ADic.Items[Aval] + 1
    else
      ADic.Add(Aval, 1);
  end;

  function DoCalc : single;
  const SuiteValues : TArray<string> = ['S', 'D', 'H', 'C'];
  var C,S, Prev, Ind, Str, PN : integer;
    r: string;
    Val, CN : single;
    AceHigh, T: Boolean;

  begin
    Result := 0;
    CN := 1;
    PN := 0;
    Prev := -1;
    Str := 0;
    AceHigh := false;
    T := false;
    for r in LHandList do
    begin
      C := Rangs.Items[r.Remove(r.Length - 1)];
      Ind := TArray.IndexOf(RangValues, r.Remove(r.Length - 1));
      Val := Ind / 100;
      case C of
        1:begin
            if (Prev = -1) or (Prev + 1 = ind) or ((prev = 12) and (ind = 3))  then
            begin
              if ((prev = 12) and (ind = 3)) then
                AceHigh := true;
              Prev := ind;
              inc(Str);
            end;

            Result := Result + Val * CN;
            CN := CN / 13;
        end;
        2:begin

          Result := Result + Val * 3 + PN div 2;
          PN := PN + 1;
        end;

        3:begin
          T := true;
          Result := Result + Val * 3 + 4;
        end;

        4: Result := Result + Val + 8;
      end;
    end;

    if Str = 5 then
    begin
      if AceHigh then
        Result := Result - 12/100;
      Result := Result + 14;
    end;

    If Suites.Items[r[r.Length]] = 5 then
      Result := Result + 15;

    if t and (PN > 0)  then
      Result := Result + 16;

    if (Str = 5) and (Suites.Items[r[r.Length]] = 5) then
      Result := Result + 4;
  end;


begin
  Rangs := TDictionary<string, integer>.Create;
  Suites := TDictionary<string, integer>.Create;

  LHandList := TList<string>.Create(TPokerComparer.Create);
  LHandList.AddRange(AHand);
  LHandList.Sort;
  LHandList.Reverse;

  for card in LHandList do
  begin
    AddToDic(Rangs, card.Remove(card.Length - 1));
    AddToDic(Suites, card[card.Length]);
  end;

  Result := DoCalc;
  Rangs.DisposeOf;
  Suites.DisposeOf
end;

class function Poker.BestHands(inputHands: TList<string>): TList<string>;
var
  H: string;
  BestHand, Act : single;
  Cards : TArray<string>;

begin
  Result := TList<string>.Create;
  BestHand := 0;
  for H in inputHands do
  begin
    Cards := H.split([' ']);
    Act := CalcHand(Cards);
    if BestHand = Act  then
      Result.Add(H);
    if BestHand < Act then
    begin
      BestHand := Act;
      Result.Clear;
      Result.Add(H);
    end;
  end;
end;

{ TArray }

class function TArray.IndexOf<T>(const AArr: array of T;
  const AItem: T): Integer;
var
  Ind: Integer;
begin
  Result := -1;
  for Ind := 0 to high(AArr) do
    if TEqualityComparer<T>.Default.Equals(AArr[Ind], AItem) then
      exit(Ind);
end;

{ TCardsComparer }

function TPokerComparer.Compare(const ALeft, ARight: string): integer;
var
  Lval, RVal : integer;

begin
  LVal := TArray.IndexOf(RangValues, ALeft.Remove(ALeft.Length - 1));
  RVal := TArray.IndexOf(RangValues, ARight.Remove(ARight.Length - 1));
  Result := Sign(Lval - RVal);
end;

end.
