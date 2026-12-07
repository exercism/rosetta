unit uPoker;

interface

uses
  Generics.Collections;

type
  TRawHand = string; { '4D 5S 6S 8D 3C' }
  TRawHands = TList<TRawHand>;
  Poker = class
    class function BestHands(HandStrs: TRawHands): TRawHands;
  end;

implementation

uses
  SysUtils, Character;

type
  TCardValue = (lowAce=1,two=2,three=3,four=4,five=5,six=6,seven=7,eight=8,
    nine=9,ten=10,jack=11,queen=12,king=13,highAce=14);
  TSuit = (Hearts, Diamonds, Spades, Clubs);
  TCardMatrix = array [TSuit] of array [TCardValue] of Boolean;

  THandKind = (HighCard, Pair, TwoPair, ThreeOfAKind, Straight, Flush,
    FullHouse, FourOfAKind, StraightFlush);
  TCardRank = TCardValue;

  THand = record
    Kind: THandKind;
    Ranks: TArray<TCardRank>;
    Kickers: TArray<TCardRank>;
  end;  
  THands = TList<THand>;

{ Poker }

function GetSuit(Card: string): TSuit;
begin
  var SuitChar := Card[Card.Length];
  case SuitChar of
    'D': Result := Diamonds;
    'H': Result := Hearts;
    'S': Result := Spades;
    'C': Result := Clubs;
  else
    raise Exception.Create('Unknown Suit: ' + SuitChar);
  end;
end;

function KeepDigits(Str: string): string;
begin
  for var Chr in Str do
    if Chr.IsDigit then
      Result := Result + Chr;
end;

function GetValue(Card: string): TCardValue;
begin
  var CardValue := KeepDigits(Card);
  var Value: Integer;
  if not TryStrToInt(CardValue, Value) then begin
    case Card[1] of
      'J': Value := 11;
      'Q': Value := 12;
      'K': Value := 13;
      'A': Value := 14;
    else
      raise Exception.Create('Unknown Card: ' + Card);
    end;
  end;

  Result := TCardValue(Value);
end;

function HighestCard(Hands: TRawHands): TRawHands;
begin
  Result := TRawHands.Create;
  var Highest := 0;
  for var Hand in Hands do begin

  end;
end;

function InitializeCardMatrix: TCardMatrix;
begin
  for var Suit := Low(TSuit) to High(TSuit) do begin
    for var Value := Low(TCardValue) to High(TCardValue) do begin
      Result[Suit, Value] := False;
    end;
  end;
end;

function GetCards(HandStr: string): TCardMatrix;
begin
  Result := InitializeCardMatrix;

  var CardStrs := HandStr.Split([' ']);  
  for var CardStr in CardStrs do begin
    var Suit := GetSuit(CardStr);
    var Value := GetValue(CardStr);
    
    Result[Suit, Value] := True;

    { Keep Low/High Ace in Sync }
    if Value = highAce then
      Result[Suit, lowAce] := True;
  end;
end;

function GetSuitCount(Suit: TSuit; Cards: TCardMatrix): Integer;
begin
  Result := 0;
  for var i := lowAce to king do
    if Cards[Suit, i] then
      Inc(Result);
end;

function GetValueCount(Value: TCardValue; Cards: TCardMatrix): Integer;
begin
  Result := 0;
  for var Suit := Low(TCardMatrix) to High(TCardMatrix) do
    if Cards[Suit, Value] then    
      Inc(Result);
end;

function IsFlush(Cards: TCardMatrix): Boolean;
begin
  Result := False;
  for var Suit := Low(TCardMatrix) to High(TCardMatrix) do begin

    var SuitCount := GetSuitCount(Suit, Cards);
  
    if SuitCount = 5 then
      Exit(True);
  end;
end;

function GetHand(HandStr: string): THand;
begin
  var Cards := GetCards(HandStr);

  { Set Hand Kind Default }
  Result.Kind := HighCard;
  
  var ConsecutiveCount := 0;
  var PairCount := 0;
  var TrioCount := 0;

  if IsFlush(Cards) then begin
    Result.Kind := Flush;
  end;

  for var Value := Low(TCardValue) to High(TCardValue) do begin

    var ValueCount := GetValueCount(Value, Cards);
    
    { Reset Consecutive Count }
    if ValueCount = 0 then
      ConsecutiveCount := 0;

    case ValueCount of
      1: begin 
        Inc(ConsecutiveCount);
        if (ConsecutiveCount = 5) then begin
          if (Result.Kind = Flush) then
            Result.Kind := StraightFlush
          else
            Result.Kind := Straight;

          Result.Ranks := [Value];
        end else begin
          Result.Kickers := Result.Kickers + [Value];
        end;
      end;
      2: begin 
        Inc(PairCount);
        if PairCount = 2 then begin
          Result.Kind := TwoPair;
          Result.Ranks := Result.Ranks + [Value];
        end else if TrioCount = 1 then begin
          Result.Kind := FullHouse;
          Result.Ranks := [Value] + Result.Ranks;
        end else begin
          Result.Kind := Pair;
          Result.Ranks := Result.Ranks + [Value];
        end;
      end;
      3: begin
        Inc(TrioCount);
        if PairCount = 1 then
          Result.Kind := FullHouse
        else
          Result.Kind := ThreeOfAKind;

        Result.Ranks := Result.Ranks + [Value];
      end;
      4: begin
        Result.Kind := FourOfAKind;
        
        Result.Ranks := [Value];
      end;
    end;
  end;
end;

function Same(Values1, Values2: TArray<TCardValue>): Boolean;
begin
  Result := True;
  for var i := High(Values1) downto Low(Values1) do
    if Values1[i] <> Values2[i] then
      Exit(False);
end;

function IsSameHand(Hand1, Hand2: THand): Boolean;
begin
  Result := Ord(Hand1.Kind) = Ord(Hand2.Kind); 

  if Result then
    Result := Same(Hand1.Ranks, Hand2.Ranks);
  if Result then
    Result := Same(Hand1.Kickers, Hand2.Kickers);
end;

function Greater(Values1, Values2: TArray<TCardValue>): Boolean;
begin
  Result := False;
  for var i := High(Values1) downto Low(Values1) do
    if Values1[i] > Values2[i] then
      Exit(True)
    else if Values1[i] < Values2[i] then
      Exit;
end;

function IsBetterHand(Hand1, Hand2: THand): Boolean;
begin
  Result := Ord(Hand1.Kind) >= Ord(Hand2.Kind);

  if Ord(Hand1.Kind) = Ord(Hand2.Kind) then begin
    Result := Greater(Hand1.Ranks, Hand2.Ranks);
    if Same(Hand1.Ranks, Hand2.Ranks) then
      Result := Greater(Hand1.Kickers, Hand2.Kickers);
  end;
end;

class function Poker.BestHands(HandStrs: TRawHands): TRawHands;
begin

  Result := TRawHands.Create;  
    
  for var HandStr in HandStrs do begin

    { Assume First Hand Is Best }
    if Result.Count = 0 then begin
      Result.Add(HandStr); 
      Continue;
    end;

    var CurrentHand := GetHand(HandStr);
    var CurrentBestHand := GetHand(Result.First);

    { If An Equivalent Hand Is Found, Add To Best }
    if IsSameHand(CurrentHand, CurrentBestHand) then begin
    
      Result.Add(HandStr);  

    { If A Better Hand Is Found, Replace Best Hand }  
    end else if IsBetterHand(CurrentHand, CurrentBestHand) then begin
    
      Result.Clear;
      Result.Add(HandStr);  

    end;
  end;
end;

end.
