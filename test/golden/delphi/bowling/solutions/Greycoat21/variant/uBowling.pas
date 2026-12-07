unit uBowling;

interface

type
  IBowlingGame = interface
    function Roll(Pins: Integer): Boolean;
    function Score: Integer;
  end;

function NewBowlingGame: IBowlingGame;

implementation

uses
  Generics.Collections;

type
  { fsBonus frames have their scores ignored, they are only used for 
      determing any bonus points in the event that bonus rolls are earned on 
      the last frame.
    fsNormal frames are the regular 10 frames of a bowling game whose points 
      are totaled for the final game score. 
    fsError frames are any frames with bad/invalid rolls such rolls 
      'knocking down' either negative pins, or more pins than are available in 
      the lane. }
  TFrameStatus = (fsBonus, fsNormal, fsError);

  TFrame = class
  private const
    kPinsPerFrame = 10;
    kNormalRollsPerFrame = 2;
  private var
    FScore, FPinsRemaining, FRollsRemaining, FBonusRollsRemaining: Integer;
    FFrameStatus: TFrameStatus;
  public
    function Roll(Pins: Integer): Boolean;
    function AddBonus(Pins: Integer): Boolean;
    constructor Create(FrameStatus: TFrameStatus = fsNormal);
  end;

  TBowlingGame = class(TInterfacedObject, IBowlingGame)
  public
    function Roll(Pins: Integer): Boolean;
    function Score: Integer;
    constructor Create;
  private const
    kFramesPerGame = 10;   
  var
    FFramesRemaining: Integer;
    // Frames with Pending Bonus Rolls
    FBonusFrames: TList<TFrame>;
    // Frames Rolled, including 'bonus' end-of-game frames for processing
    FFrames: TList<TFrame>;
  private
    function AddBonusPins(Pins: Integer): Boolean;
    function CurrentFrame: TFrame;
    procedure SetUpPins;
  end;

function NewBowlingGame: IBowlingGame;
begin
  Result := TBowlingGame.Create;
end;

{ TBowlingGame }

procedure TBowlingGame.SetUpPins;
begin      
  if FFrames.Count < kFramesPerGame then 
    FFrames.Add(TFrame.Create)
  else if (CurrentFrame.FPinsRemaining = 0) then
    FFrames.Add(TFrame.Create(fsBonus));
end;

constructor TBowlingGame.Create;
begin
  FFramesRemaining := kFramesPerGame;
  FBonusFrames := TList<TFrame>.Create;
  FFrames := TList<TFrame>.Create;
  SetUpPins;
end;

function TBowlingGame.AddBonusPins(Pins: Integer): Boolean;
var
  i: Integer;
  Frame: TFrame;
begin
  Result := False;
  // Add any bonus points to any frames with known outstanding bonus rolls.
  for i := 0 to FBonusFrames.Count - 1 do begin
    Frame := FBonusFrames[i];
    Result := Frame.AddBonus(Pins);
    // Remove any frames whose last bonus rolls have just been rolled.
    if Frame.FBonusRollsRemaining = 0 then
      Frame := nil;      
  end;
  FBonusFrames.Pack;
end;

function TBowlingGame.CurrentFrame: TFrame;
begin
  Result := FFrames.Last;
end;

function TBowlingGame.Roll(Pins: Integer): Boolean;
begin
  Result := CurrentFrame.Roll(Pins) and AddBonusPins(Pins);

  if (CurrentFrame.FRollsRemaining = 0) then begin

    if CurrentFrame.FBonusRollsRemaining > 0 then
      FBonusFrames.Add(CurrentFrame);

    SetUpPins;
  end;  
end;

function TBowlingGame.Score: Integer;
var
  Frame: TFrame;
  NormalFrameCount: Integer;
begin
  Result := 0;
  NormalFrameCount := 0;
  for Frame in FFrames do begin
    if (Frame.FFrameStatus <> fsError)
    or (Frame.FBonusRollsRemaining > 0) then
      Exit(-1)
    else if Frame.FFrameStatus = fsNormal then begin
      Inc(Result, Frame.FScore);
      Inc(NormalFrameCount);
    end;
  end;

  if NormalFrameCount <> kFramesPerGame then
    Exit(-1);
end;         

{ TFrame }

constructor TFrame.Create(FrameStatus: TFrameStatus = fsNormal);
begin
  FFrameStatus := FrameStatus;
  FScore := 0;
  FBonusRollsRemaining := 0;
  FRollsRemaining := kNormalRollsPerFrame;
  FPinsRemaining := kPinsPerFrame;
end;

function TFrame.AddBonus(Pins: Integer): Boolean;
begin
  Result := FBonusRollsRemaining > 0;
  if Result then begin
    Inc(FScore, Pins);
    Dec(FBonusRollsRemaining);
  end;
end;

function TFrame.Roll(Pins: Integer): Boolean;
begin
  Result := (FRollsRemaining > 0) and (FPinsRemaining >= Pins) and (Pins >= 0);
    
  if (FPinsRemaining < Pins) or (Pins < 0) then
    FFrameStatus := fsError;
    
  if Result then begin

    Inc(FScore, Pins);

    Dec(FRollsRemaining);
    Dec(FPinsRemaining, Pins);

    if FPinsRemaining = 0 then begin
      FRollsRemaining := 0;
    end;

    if (FFrameStatus <> fsBonus) then begin
      // Spare or Strike
      if FPinsRemaining = 0 then begin
        Inc(FBonusRollsRemaining);
      end;
      if Pins = kPinsPerFrame then begin
        Inc(FBonusRollsRemaining);
      end;
    end;
  end;
end;

end.
