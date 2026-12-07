unit uHighScores;

interface

uses System.Generics.Collections;

type

  IScores = interface(IInvokable)
    ['{02F32B1D-ADC7-453A-9865-AD9D769E1DB2}']
    function Input(aScores: TArray<integer>): IScores;
    function Highest: integer;
    function Latest: integer;
    function Report: string;
    function PersonalTopThree: TArray<integer>;
    function Scores: TArray<integer>;
  end;

function NewScores: IScores;

implementation

uses Sysutils, Generics.Defaults, math;

{ TScores }
type
  TScores = class(TInterfacedObject, IScores)
    FScores: TArray<integer>;
    FLatest: integer;
    FHighest: integer;
    function Input(aScores: TArray<integer>): IScores;
    function Highest: integer;
    function Latest: integer;
    function Report: string;
    function Scores: TArray<integer>;
    function PersonalTopThree: TArray<integer>;
    function CopyArray(aSource, aDest:TArray<integer>):TArray<integer>;
    constructor Create;
  end;

{ TIntDescComparer }
TIntDescComparer = class(TComparer<integer>)
  public
    function Compare(const Left, Right: integer): integer; override;
  end;

function TIntDescComparer.Compare(const Left, Right: integer): integer;
begin
  // descending index
  result := Right - Left;
end;

constructor TScores.Create;
begin
  FLatest := 0;
  FHighest := 0;
end;

function NewScores: IScores;
begin
  result := TScores.Create;
end;

function TScores.Scores: TArray<integer>;
begin
  result := FScores;
end;

function TScores.Highest: integer;
begin
  result := FHighest;
end;

function TScores.CopyArray(aSource, aDest: TArray<integer>): TArray<integer>;
begin
  SetLength(aDest, Length(aSource));
  TArray.Copy<integer>(aSource, aDest, Length(aSource));
  result := ADest;
end;

function TScores.Input(aScores: TArray<integer>): IScores;
begin
  FScores := CopyArray(aScores, FScores);
  FLatest := FScores[High(FScores)];
  TArray.Sort<integer>(aScores);
  FHighest := aScores[High(aScores)];
  result := self;
end;

function TScores.Latest: integer;
begin
  result := FLatest;
end;

function TScores.PersonalTopThree: TArray<integer>;
var
  IntDescCmp: TIntDescComparer;
  PTT:TArray<integer>;
begin
  IntDescCmp := TIntDescComparer.Create;
  PTT := TArray<integer>.Create();
  PTT := CopyArray(FScores, PTT);
  TArray.Sort<integer>(PTT, IntDescCmp);
  SetLength(PTT, Min(3, Length(PTT)));
  result := PTT;
end;

function TScores.Report: string;
const
  LatestNotBest = 'Your latest score was %d. That''s %d short of your personal best!';
  LatestNewBest = 'Your latest score was %d. That''s your personal best!';
begin
  if (FLatest = FHighest) then
    result := format(LatestNewBest, [FHighest])
  else
    result := format(LatestNotBest, [FLatest, FHighest - FLatest]);
end;

end.
