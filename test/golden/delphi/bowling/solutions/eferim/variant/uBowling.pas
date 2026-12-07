unit uBowling;

interface

type
  IBowlingGame = interface
    function Roll(ARoll : integer) : boolean;
    function Score : integer;
  end;

  function NewBowlingGame : IBowlingGame;

implementation

type
  TNewBowlingGame = class(TInterfacedObject,IBowlingGame)
  private
    Fir, Sec : integer;
    FullFrame, Complete : boolean;
    FrameCounter, State, Sum, Additional, Additional2 : Integer;
    procedure AddBonus(ARoll : integer);
    function CheckRoll(ARoll : integer) : boolean;
    function CheckFinal(ARoll : integer) : boolean;
  public
    function Roll(ARoll : integer) : boolean;
    function Score : integer;
  end;

{$REGION 'TNewBowlingGame' }

procedure TNewBowlingGame.AddBonus(ARoll: integer);
begin
  inc(Sum, ARoll + ARoll * Additional );
  Additional := Additional2;
  Additional2 := 0;
end;

function TNewBowlingGame.CheckFinal(ARoll: integer): boolean;
begin
  Result := true;
  case state of
    0 : Fir := ARoll;
    1 : begin
      Sec := ARoll;
      if Fir + Sec < 10  then Complete := true;
    end;
    2 : begin
      Result := (Fir + Sec = 10) or ((Fir + Sec > 10) and ((sec + ARoll <= 10) or (Sec = 10)));
      Complete := Result;
    end
  else
    Result:= false;
  end;
  inc(State);
  if Result then
    AddBonus(ARoll);
end;

function TNewBowlingGame.CheckRoll(ARoll: integer): boolean;
begin
  Result := true;
  AddBonus(ARoll);
  if not FullFrame then
  begin
    Fir := ARoll;
    FullFrame := Fir < 10;
    if not FullFrame then
    begin
      inc(Additional);
      inc(Additional2);
    end;
  end
  else
  begin
    if Fir + ARoll >= 10 then
      exit(false);
    if Fir + ARoll = 10 then
      inc(Additional);
    FullFrame := false;
  end;
  if not FullFrame then
    inc(FrameCounter);
end;

function TNewBowlingGame.Roll(ARoll: integer): boolean;
begin
  if not (ARoll in [0 .. 10]) then
    exit(false);
  if FrameCounter < 9 then
    Result := CheckRoll(ARoll)
  else
    Result := CheckFinal(ARoll);
end;

function TNewBowlingGame.Score: integer;
begin
  Result := -1;
  if Complete then
    Result := Sum;
end;

function NewBowlingGame : IBowlingGame;
begin
  Result := TNewBowlingGame.Create;
end;

end.
