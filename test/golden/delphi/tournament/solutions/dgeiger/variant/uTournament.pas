unit uTournament;

interface

uses
  System.Generics.Collections, System.Generics.Defaults, System.StrUtils,
  System.SysUtils, System.Types;

type
  TTeam = record
    FName: string;
    FMatches: Integer;
    FWins: Integer;
    FDraws: Integer;
    FLosses: Integer;
    FPoints: Integer;
  end;

  TTournament = class
    private
      class var FTeams: TDictionary<String, TTeam>;

      class procedure SaveTeamGame(TeamName: String; Outcome: String);

    public
      class function Tally(Games: TArray<String>): TArray<String>;

      class procedure ParseGame(Game: String);

  end;

implementation

const
  FieldDelimiter = ';';

  Header = 'Team                           | MP |  W |  D |  L |  P';

  Win = 'win';
  WinPoints = 3;

  Draw = 'draw';
  DrawPoints = 1;

  Loss = 'loss';

{ TTournament }

class procedure TTournament.ParseGame(Game: String);
var
  Fields: TStringDynArray;
  Team1, Team2: String;
  Outcome1, Outcome2: String;
begin
  // Split the game into the two teams and the outcome
  Fields := SplitString(Game, FieldDelimiter);

  // Put the array items into separate variables for readability
  Team1    := Fields[0];
  Team2    := Fields[1];
  Outcome1 := Fields[2];

  // If the first team had a draw,
  if Outcome1 = Draw then
    //  so did the second
    Outcome2 := Draw
  else
    // If the first team had a win,
    if Outcome1 <> Win then
      // then the second team had a loss
      OutCome2 := Loss
    else
      // Otherwise, the first team lost and the second team won
      OutCome2 := Win;

  // Save the game results for the first team
  SaveTeamGame(Team1, Outcome1);

  // Save the game results for the second team
  SaveTeamGame(Team2, Outcome2);
end;

class procedure TTournament.SaveTeamGame(TeamName: String; Outcome: String);
var
  Team: TTeam;
begin
  // See if the teams dictionary already has an entry for this team
  if FTeams.ContainsKey(TeamName) then
    // Yes, so get the entry
    Team := FTeams.Items[TeamName]
  else
    // No, so create a new entry
    begin
      // Save the team name, and set the number of matches, wins, draws,
      // and losses to zero, as well as the score.  In a production environment,
      // the losses and points could be omitted to save space, since the losses
      // can be calculated as matches - wins - draws, and the points could be
      // calculated by (wins * 3) + draws.
      Team.FName    := TeamName;
      Team.FMatches := 0;
      Team.FWins    := 0;
      Team.FDraws   := 0;
      Team.FLosses  := 0;
      Team.FPoints  := 0;
    end;

  // Add one to the match count
  Inc(Team.FMatches);

  // Was this a win?
  if Outcome = Win then
    begin
      //Yes, so increment the wins
      Inc(Team.FWins);

      // and add the points for a win
      Inc(Team.FPoints, WinPoints);
    end
  else
    // Not a win. Was this a draw?
    if Outcome = Draw then
      begin
        // Yes, so increment the draws
        Inc(Team.FDraws);

        // and add the points for a draw
        Inc(Team.FPoints, DrawPoints);
      end
    else
      // This wasn't a win or a draw, so increment the losses
      Inc(Team.FLosses);

  // Put the team into the dictionary
  FTeams.AddOrSetValue(TeamName, Team);
end;

class function TTournament.Tally(Games: TArray<String>): TArray<String>;
var
  Index: Integer;
  Team: TTeam;
  Teams: TArray<TTeam>;
begin
  // Start off by setting the size of result to one string - the header
  SetLength(Result, 1);
  Result[0] := Header;

  // If the string is empty,
  if Length(Games) = 0 then
    // leave early
    exit;

  try
    // Create the teams dictionary
    FTeams := TDictionary<String, TTeam>.Create;

    // For every game, parse the results and update the statistics
    for Index := 0 to Length(Games) - 1 do
      ParseGame(Games[Index]);

    // Get rid of any extra dictionary entries
    FTeams.TrimExcess;

    // and convert the teams to an array
    Teams := FTeams.Values.ToArray;

    // Custom sort the teams array, descending on score. If there is a tie
    // on the score, sort the names ascending.
    TArray.Sort<TTeam>(Teams, TComparer<TTeam>.Construct(
        function(const Left, Right: TTeam): Integer
          begin
            // Use Left - Right for ascending, Right - Left for descending
            Result := Right.FPoints - Left.FPoints;

            // If the result is zero, the points match
            if Result = 0 then
              // Use Left - Right for ascending, Right - Left for descending
              if Left.FName < Right.FName then
                // Left's name comes before right's
                Result := -1
              else
                // The names are the same
                if Left.FName = Right.FName then
                  Result := 0
                else
                  // Left's name comes after right's
                  Result := 1;
          end));

    // Set the length for the result - one line for the header, and one
    // for each team.
    SetLength(Result, Length(Teams) + 1);

    // Scan through the sorted array
    for Index := 0 to Length(Teams) - 1 do
      begin
        // This isn't really necessary, but it makes the following code
        // more readable.
        Team := Teams[Index];

        // Format the teams's stats for the result
        Result[Index + 1] := Format('%-30s | %2d | %2d | %2d | %2d | %2d',
                              [Team.FName, Team.FMatches, Team.FWins,
                               Team.FDraws, Team.FLosses, Team.FPoints]);
      end;

  finally
    // Make sure we clean up the dictionary
    FTeams.Destroy;

  end;
end;

end.
