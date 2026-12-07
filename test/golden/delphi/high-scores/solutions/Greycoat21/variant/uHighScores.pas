unit uHighScores;

interface

uses
  Generics.Collections;

type
  IScores = interface
    function Scores: TList<Integer>;
    function Highest: Integer;
    function Latest: Integer;
    function PersonalTopThree: TList<Integer>;
    function Report: string;
  end;

// NewScores must be an array of scores from oldest to newest.
function NewScores(const NewScores: TArray<Integer>): IScores;

implementation

uses
  SysUtils, Math;

type
  TScores = class(TInterfacedObject, IScores)
  private
    FScoreList: TList<Integer>;
  public
    constructor Create(const NewScores: TArray<Integer>);

    function Scores: TList<Integer>;
    function Highest: Integer;
    function Latest: Integer;
    function PersonalTopThree: TList<Integer>;
    function Report: string;
  end;

function NewScores(const NewScores: TArray<Integer>): IScores;
begin
  Result := TScores.Create(NewScores);
end;

{ TScores }

constructor TScores.Create(const NewScores: TArray<Integer>);
begin
  // Initialize List
  FScoreList := TList<Integer>.Create;

  // Populate List
  FScoreList.AddRange(NewScores);
end;

function TScores.Highest: Integer;
var
  Score: Integer;
begin
  // Initialize Result
  Result := 0;

  // If a higher score is found in the list, return that instead
  for Score in FScoreList do
    Result := Max(Result, Score);
end;

function TScores.Latest: Integer;
begin
  Result := FScoreList.Last;
end;

function TScores.PersonalTopThree: TList<Integer>;
var
  ScoreIndex, Score: Integer;
  SortedList: TList<Integer>;
begin
  // Create a local copy of FScoreList for sorting
  SortedList := TList<Integer>.Create;
  SortedList.AddRange(FScoreList);
  // Sort Scores from smallest to largest;
  SortedList.Sort;
  // Reverse sorted list, so it is now sorted from largest to smallest.
  SortedList.Reverse;
  // If the list has more than three items, trim all but the first three items,
  // If the list has three items, do nothing,
  // If the list has less than three items, pad the list with nil items.
  SortedList.Count := 3;
  // Eliminate any nil items in the list
  SortedList.Pack;

  Result := SortedList;
end;

function TScores.Report: string;
begin
  Result := 'Your latest score was ' + IntToStr(Latest) + '. ';

  if Highest = Latest then
    Result := Result + 'That''s your personal best!'
  else
    Result := Result + 'That''s ' + IntToStr(Highest + Latest) +
      ' short of your personal best!';
end;

function TScores.Scores: TList<Integer>;
begin
  Result := FScoreList;
end;

end.
