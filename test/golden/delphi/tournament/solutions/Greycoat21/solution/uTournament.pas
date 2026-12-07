unit uTournament;

interface

type
  TStrArray = TArray<string>;
  TTally = TStrArray;
  TTournament = class
  public
    // CAUTION: This method does not clean or validate its input.
    class function Tally(Games: TStrArray): TTally;
  end;

implementation

uses
  SysUtils, Generics.Collections, TypInfo, Classes;

type
  TTeamName = string;
  TTeamNames = TArray<TTeamName>;
  TOutcomeCount = Integer;
  TOutcome = (Win, Draw, Loss);
  TOutcomeCounts = array [TOutcome] of TOutcomeCount;
  TTeamOutcomes = class(TDictionary<TTeamName, TOutcomeCounts>)
    procedure IncOutcome(TeamName: TTeamName; Outcome: TOutcome);
  end;

  TTournamentHelper = class helper for TTournament
  private const
    WinPts  = 3;
    DrawPts = 1;
    LossPts = 0;
  private
    class function CalculateTeamOutcomes(Games: TStrArray): TTeamOutcomes;
    class function Points(OutcomeCount: TOutcomeCounts): Integer;
    class function SortedTeamNames(TeamOutcomes: TTeamOutcomes): TTeamNames;
    class function FormatTeamOutcomes(TeamOutcomes: TTeamOutcomes): TTally;
  end;

  TGame = record
    HomeTeam, AwayTeam: TTeamName;
    Outcome: TOutcome;
    class operator Implicit(Str: string): TGame;
  end;

{ TTournament }

class function TTournament.Tally(Games: TStrArray): TTally;
begin
  Result := FormatTeamOutcomes(
    CalculateTeamOutcomes(Games));
end;

{ TTournamentHelper }

class function TTournamentHelper.Points(OutcomeCount: TOutcomeCounts): Integer;
begin
  Result := ((OutcomeCount[Win]  * WinPts)
           + (OutcomeCount[Draw] * DrawPts)
           + (OutcomeCount[Loss] * LossPts));
end;

class function TTournamentHelper.FormatTeamOutcomes(
  TeamOutcomes: TTeamOutcomes): TTally;

  function MatchesPlayed(OutcomeCount: TOutcomeCounts): Integer;
  begin
    Result := OutcomeCount[Win] + OutcomeCount[Draw] + OutcomeCount[Loss];
  end;
  function PaddedName(Name: string): string;
  begin
    Result := Name.PadRight(30, ' ');
  end;

var
  OutcomeCounts: TOutcomeCounts;
begin
  // Add header
  Result := [Format('%s | MP |  W |  D |  L |  P', [PaddedName('Team')])];
  // Add formatted score rows
  for var TeamName in SortedTeamNames(TeamOutcomes) do begin
    TeamOutcomes.TryGetValue(TeamName, OutcomeCounts);
    Result := Result
      + [Format('%s |  %d |  %d |  %d |  %d |  %d',
          [PaddedName(TeamName),
           MatchesPlayed(OutcomeCounts),
           OutcomeCounts[Win],
           OutcomeCounts[Draw],
           OutcomeCounts[Loss],
           Points(OutcomeCounts)])];
  end;
end;

class function TTournamentHelper.SortedTeamNames(
  TeamOutcomes: TTeamOutcomes): TTeamNames;
var
  OutcomeCounts: TOutcomeCounts;
  TeamSorter: TStringList;
begin
  TeamSorter := TStringList.Create;
  for var TeamName in TeamOutcomes.Keys do begin
    TeamOutcomes.TryGetValue(TeamName, OutcomeCounts);
    TeamSorter.AddPair(
      // Facilitate a sort by points desc
        // (use multiplicative inverse adjusted to prevent division by zero),
      // then by team name asc
      (1 / (1 + Points(OutcomeCounts))).ToString + TeamName,
      TeamName);
  end;

  TeamSorter.Sort;

  for var i := 0 to TeamSorter.Count - 1 do begin
    var TeamName := TeamSorter.Values[TeamSorter.Names[i]];
    Result := Result + [TeamName];
  end;
end;

class function TTournamentHelper.CalculateTeamOutcomes(
  Games: TStrArray): TTeamOutcomes;
var
  Game: TGame;
begin
  Result := TTeamOutcomes.Create;
  for Game in Games do begin
    // Map team name to Win, Loss, Draw counts.
    // Outcome is from the perspective of the HomeTeam.
    if Game.Outcome = Win then begin
      Result.IncOutcome(Game.HomeTeam, Win);
      Result.IncOutcome(Game.AwayTeam, Loss);
    end else if Game.Outcome = Draw then begin
      Result.IncOutcome(Game.HomeTeam, Draw);
      Result.IncOutcome(Game.AwayTeam, Draw);
    end else if Game.Outcome = Loss then begin
      Result.IncOutcome(Game.HomeTeam, Loss);
      Result.IncOutcome(Game.AwayTeam, Win);
    end;
  end;
end;

{ TTeamOutcomes }

procedure TTeamOutcomes.IncOutcome(TeamName: TTeamName; Outcome: TOutcome);
var
  OutcomeCounts: TOutcomeCounts;
begin
  Self.TryGetValue(TeamName, OutcomeCounts);
  Inc(OutcomeCounts[Outcome]);
  Self.AddOrSetValue(TeamName, OutcomeCounts);
end;

{ TGame }

class operator TGame.Implicit(Str: string): TGame;

  function StrToEnum(x: string): TOutcome;
  begin
    PByte(@Result)^ := GetEnumValue(TypeInfo(TOutcome), x);
  end;

var
  GameArr: TStrArray;
begin
  GameArr := Str.Split([';']);
  Result.HomeTeam := GameArr[0];
  Result.AwayTeam := GameArr[1];
  Result.Outcome  := StrToEnum(GameArr[2]);
end;

end.
