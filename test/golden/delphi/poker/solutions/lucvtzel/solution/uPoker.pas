unit uPoker;

interface

uses
  Generics.Collections;

type

  THands = TList<string>;

  TRank = (trNone=0, trTwo=2, trThree, trFour, trFive, trSix, trSeven, trEight, trNine,
           trTen, trJack, trQueen, trKing, trAce, trAceFirst=1);

  TPokerHandCat = (phcHighCard, phcPairOf, phcTwoPairsOf, phcThreeOf, phcStraight,
                   phcFlush, phcFullHouse, phcFourOf, phcStraightFlush);

  Poker = class
  protected
    class function GetHighestOfAKind(const AHand:string):TPair<TRank, Integer>;
    class function GetOfAKindGroups(const AHand:string):TList<TPair<TRank, Integer>>;
    class function IsMadeOf(const AHand:string; GroupsCount:Integer; HigherGroupSize:Integer):Boolean;

    class function IsStraightFlush(const AHand:string):Boolean;  static;
    class function IsFourOf(const AHand:string):Boolean;  static;
    class function IsFullHouse(const AHand:string):Boolean;  static;
    class function IsFlush(const AHand:string; Exclusive:Boolean=True):Boolean;  static;
    class function IsStraight(const AHand:string; Exclusive:Boolean=True):Boolean;  static;
    class function IsThreeOf(const AHand:string):Boolean;  static;
    class function IsTwoPairsOf(const AHand:string):Boolean;  static;
    class function IsPairOf(const AHand:string):Boolean;  static;
    class function IsHighCard(const AHand:string):Boolean;  static;

    class function GetHandCategory(const AHand:string):TPokerHandCat;  static;
    class function CompareByCountAndRank(const Hand1, Hand2:string):Integer;  static;

    class function HandsAreEqual(const Hand1, Hand2:string):Boolean;  static;

  public
    class function BestHands(InputHands:THands):THands;  static;
  end;

implementation
uses
  SysUtils, StrUtils, Generics.Defaults;

type

  TCard = string;

  TCardColor = (tcDiamond=1, tcHearth, tcSpade, tcClover);
  TColorCounts = TDictionary<TCardColor, Integer>;

  TRankList = TList<TRank>;
  TRankCounts = TDictionary<TRank, Integer>;

  THandComparer = class(TComparer<string>)
  public
    function Compare(const Left, Right: string): Integer;  override;
  end;

  TRankComparer = class(TComparer<TPair<TRank, Integer>>)
    function Compare(const Left, Right:TPair<TRank, Integer>):Integer;  override;
  end;

  THand = class
  private
    FHand:string;
    FRankList:TRankList;
    FRankCounts:TRankCounts;
    FColorCounts:TColorCounts;
  protected
    class function GetRank(ACard:TCard):TRank;
    class function GetColor(ACard:TCard):TCardColor;

  public
    constructor Create(const AHand:string);
    destructor Destroy();  override;

    function GetRankList():TRankList;
    function GetRankCounts():TRankCounts;
    function GetColorCounts():TColorCounts;
  end;

{ Poker }

class function Poker.BestHands(InputHands: THands): THands;
var
  Hands:THands;
  Comparer:IComparer<string>;
  sHand1, sHand2:string;
  I:Integer;

begin
  Hands := THands.Create(InputHands);
  Comparer := THandComparer.Create();
  Hands.Sort(Comparer);
  Hands.Reverse();
  for I := 0 to Hands.Count - 2 do begin
    sHand1 := Hands[I];
    sHand2 := Hands[I + 1];
    if not HandsAreEqual(sHand1, sHand2) then begin
      Hands.DeleteRange(I + 1, Hands.Count - 1 - I);
      Break;
    end;
  end;
  Hands.Reverse();
  Result := Hands;
end;

class function Poker.CompareByCountAndRank(const Hand1, Hand2: string): Integer;
var
  lpLeft, lpRight:TList<TPair<TRank, Integer>>;
  I:Integer;
  Comparer:IComparer<TPair<TRank, Integer>>;
begin
  // Compare Hands Rank by Count & Rank
  Comparer := TRankComparer.Create();
  lpLeft := Poker.GetOfAKindGroups(Hand1);
  lpRight := Poker.GetOfAKindGroups(Hand2);

  try
    Assert(lpLeft.Count = lpRight.Count);
    I := lpLeft.Count - 1;
    Result := 0;
    while (I >= 0) and (Result = 0) do begin
      Result := Comparer.Compare(lpLeft[I], lpRight[I]);
      Dec(I);
    end;
  finally
    FreeAndNil(lpRight);
    FreeAndNil(lpLeft);
  end;

end;

class function Poker.GetHandCategory(const AHand: string): TPokerHandCat;
begin

  if IsStraightFlush(AHand) then
    Result := phcStraightFlush
  else if IsFourOf(AHand) then
    Result := phcFourOf
  else if IsFullHouse(AHand) then
    Result := phcFullHouse
  else if IsFlush(AHand) then
    Result := phcFlush
  else if IsStraight(AHand) then
    Result := phcStraight
  else if IsThreeOf(AHand) then
    Result := phcThreeOf
  else if IsTwoPairsOf(AHand) then
    Result := phcTwoPairsOf
  else if IsPairOf(AHand) then
    Result := phcPairOf
  else if IsHighCard(AHand) then
    Result := phcHighCard
  else
    raise Exception.Create('Unknown Poker Hand Category');

end;

class function Poker.GetHighestOfAKind(const AHand: string): TPair<TRank, Integer>;
var
  ranks:TRankCounts;
  hand:THand;
  pair:TPair<TRank, Integer>;
begin
  hand := THand.Create(AHand);

  ranks := hand.GetRankCounts();
  Result.Key := trNone;
  Result.Value := -1;
  for pair in ranks do
    if pair.Value > Result.Value then
      Result := pair;

  // free the hand instance
  hand.Free();
end;

class function Poker.GetOfAKindGroups(
  const AHand: string): TList<TPair<TRank, Integer>>;
const
  STRAIGHT_FROM_TWO: array of TRank = [trTwo, trThree, trFour, trFive];
var
  ranks:TRankCounts;
  hand:THand;
  pair:TPair<TRank, Integer>;
  straightRank:TRank;
  boolAceStraight:Boolean;

begin
  Result := TList<TPair<TRank, Integer>>.Create(TRankComparer.Create());

  hand := THand.Create(AHand);
  try
    ranks := hand.GetRankCounts();

    // special case where the ace is the start of the straight
    if ranks.ContainsKey(trAce) then begin
      boolAceStraight := True;
      for straightRank in STRAIGHT_FROM_TWO do
        if not ranks.ContainsKey(straightRank) then begin
          boolAceStraight := False;
          Break;
        end;
      if boolAceStraight then begin
        pair := ranks.ExtractPair(trAce);
        ranks.Add(trAceFirst, pair.Value);
      end;
    end;

    for pair in ranks do
      if pair.Value > 0 then
        Result.Add(pair);

    // distribute a sorted result (by rank)
    Result.Sort();

  finally

    // free the hand instance
    hand.Free();
  end;


end;

class function Poker.HandsAreEqual(const Hand1, Hand2: string): Boolean;
var
  Comparer:THandComparer;
begin
  Comparer := THandComparer.Create();
  Result := Comparer.Compare(Hand1, Hand2) = 0;
  Comparer.Free();
end;

class function Poker.IsFlush(const AHand: string; Exclusive:Boolean=True): Boolean;
// All cards are the same color
var
  colors:TColorCounts;
  hand:THand;
begin

  if Exclusive and Poker.IsStraight(AHand, False) then begin
    Result := False;
    Exit;
  end;

  hand := THand.Create(AHand);

  // check the color
  colors := hand.GetColorCounts();
  Result := colors.Keys.Count = 1;

  // free the hand instance
  hand.Free();
end;

class function Poker.IsFourOf(const AHand: string): Boolean;
// Four cards of the same rank
const
  HIGHER_GROUP = 4;
  GROUPS = 2;
begin
  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

class function Poker.IsFullHouse(const AHand: string): Boolean;
// Three of a kind and pair
const
  HIGHER_GROUP = 3;
  GROUPS = 2;
begin
  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

class function Poker.IsHighCard(const AHand: string): Boolean;
// All cards are of a different kind
const
  HIGHER_GROUP = 1;
  GROUPS = 5;

begin
  if Poker.IsFlush(AHand, False) or Poker.IsStraight(AHand, False) then begin
    Result := False;
    Exit;
  end;

  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

class function Poker.IsMadeOf(const AHand: string; GroupsCount,
  HigherGroupSize: Integer): Boolean;
var
  ListPairGroups:TList<TPair<TRank, Integer>>;
begin
  ListPairGroups := Poker.GetOfAKindGroups(AHand);
  Result := (ListPairGroups.Count = GroupsCount) and
            (Poker.GetHighestOfAKind(AHand).Value = HigherGroupSize);
  ListPairGroups.Free();
end;

class function Poker.IsPairOf(const AHand: string): Boolean;
const
  GROUPS = 4;
  HIGHER_GROUP= 2;
begin
  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

class function Poker.IsStraight(const AHand: string; Exclusive:Boolean=True): Boolean;
var
  hand:THand;
  ranks:TRankList;
  I:Integer;
begin

  if Exclusive and Poker.IsFlush(AHand, False) then begin  // because then it can be a StraightFlush
    Result := False;
    Exit;
  end;

  hand := THand.Create(AHand);
  ranks := hand.GetRankList();
  Result := True;
  for I := 0 to ranks.Count - 2 do
    if Abs(Ord(ranks[I+1]) - Ord(ranks[I])) > 1 then begin
      Result := False;
      Break;
    end;

  // special case for Ace two three ....
  if (ranks[ranks.Count - 1] = trAce) and (ranks[0] = trTwo) then begin
    Result := True;
    for I := 0 to ranks.Count - 3 do
      if Abs(Ord(ranks[I+1]) - Ord(ranks[I])) > 1 then begin
        Result := False;
        Break;
      end;
  end;

  hand.Free();
end;

class function Poker.IsStraightFlush(const AHand: string): Boolean;
// The hand must be one color
// The ranks must follow each other by ex. : A K Q J 10
begin
  Result := IsFlush(AHand, False) and IsStraight(AHand, False);
end;

class function Poker.IsThreeOf(const AHand: string): Boolean;
// Three of a kind
const
  GROUPS = 3;
  HIGHER_GROUP = 3;
begin
  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

class function Poker.IsTwoPairsOf(const AHand: string): Boolean;
// Two Pairs
const
  GROUPS = 3;
  HIGHER_GROUP = 2;
begin
  Result := Poker.IsMadeOf(AHand,GROUPS, HIGHER_GROUP);
end;

{ HandComparer }

function THandComparer.Compare(const Left, Right: string): Integer;
// Result < 0 when Left < Right
var
  handCategoryLeft, handCategoryRight:TPokerHandCat;
begin
  handCategoryLeft := Poker.GetHandCategory(Left);
  handCategoryRight := Poker.GetHandCategory(Right);
  if handCategoryLeft < handCategoryRight then
    Result := -1
  else if handCategoryLeft > handCategoryRight then
    Result := 1
  else
    Result := Poker.CompareByCountAndRank(Left, Right);

end;

{ THand }

constructor THand.Create(const AHand: string);
begin
  inherited Create();
  FHand := AHand;
end;

destructor THand.Destroy;
begin
  FreeAndNil(FRankList);
  FreeAndNil(FRankCounts);
  FreeAndNil(FColorCounts);
  inherited;
end;

class function THand.GetColor(ACard: TCard): TCardColor;
var
  chrColor:Char;
begin
  chrColor := ACard[ACard.Length];
  Result := TCardColor(AnsiPos(chrColor, 'DHSC'));
end;

function THand.GetColorCounts: TColorCounts;
var
  card:TCard;
  cardColor:TCardColor;
  iCount:Integer;
begin
  if not Assigned(FColorCounts) then begin
    FColorCounts := TColorCounts.Create();
    for card in FHand.Split([' ']) do begin
      cardColor := GetColor(card);
      if FColorCounts.TryGetValue(cardColor, iCount) then
        FColorCounts[cardColor] := iCount + 1
      else
        FColorCounts.Add(cardColor, 1);
    end;
  end;
  Result := FColorCounts;
end;


class function THand.GetRank(ACard: TCard): TRank;
const
  FIGURE_RANKS='JQKA';
var
  chrRank:Char;
  iChr:Integer;
begin
  if ACard.Length = 3 then begin
    Result := trTen;
  end else
  begin
    chrRank := ACard[1];
    if (Ord(chrRank) >= Ord('2')) and (Ord(chrRank) <= Ord('9')) then
     Result := TRank(Ord(chrRank) - Ord('2') + Ord(trTwo))
    else begin
      iChr := AnsiPos(chrRank, FIGURE_RANKS);
      if iChr > 0 then
        Result := TRank(Ord(trJack) + iChr - 1)
      else
        raise Exception.Create(Format('Unknown Rank for %s at %s', [ACard, chrRank]));
    end;
  end
end;

function THand.GetRankCounts: TRankCounts;
var
  card:TCard;
  cardRank:TRank;
  iCount:Integer;
begin
  if not Assigned(FRankCounts) then begin
    FRankCounts := TRankCounts.Create();
    for card in FHand.Split([' ']) do begin
      cardRank := GetRank(card);
      if FRankCounts.TryGetValue(cardRank , iCount) then
        FRankCounts[cardRank ] := iCount + 1
      else
        FRankCounts.Add(cardRank, 1);
    end;
  end;
  Result := FRankCounts;
end;

function THand.GetRankList: TRankList;
var
  card:TCard;
begin
  if not Assigned(FRankList) then begin
    FRankList := TRankList.Create();
    for card in FHand.Split([' ']) do
      FRankList.Add(GetRank(card));
    FRankList.Sort();
  end;
  Result := FRankList;
end;

{ TRankComparer }

function TRankComparer.Compare(const Left,
  Right: TPair<TRank, Integer>): Integer;
// Result < 0 when Left < Right
begin
  if Left.Value <> Right.Value then
    Result := Left.Value - Right.Value
  else
    Result := Ord(Left.Key) - Ord(Right.Key);
end;

end.