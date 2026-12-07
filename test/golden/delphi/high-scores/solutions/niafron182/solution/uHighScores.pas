unit uHighScores;

interface

uses
  System.Generics.Collections;

type
  TScoreList = TList<Integer>;

  IScores = interface
    function GetHighest: Integer;
    function GetLatest: Integer;
    function GetScores: TScoreList;
    function GetPersonalTopThree: TScoreList;
    function GetReport: String;

    property Highest: Integer read GetHighest;
    property Latest: Integer read GetLatest;
    property Scores: TScoreList read GetScores;
    property PersonalTopThree: TScoreList read GetPersonalTopThree;
    property Report: String read GetReport;
  end;

  function NewScores(AScores: array of integer): IScores;

implementation

uses
  System.SysUtils,
  System.Generics.Defaults;

type
  TScores = class(TInterfacedObject, IScores)
  private
    FScores: TScoreList;
    FPersonalTopThree: TScoreList;

    function GetHighest: Integer;
    function GetLatest: Integer;
    function GetScores: TScoreList;
    function GetPersonalTopThree: TScoreList;
    function GetReport: String;
  public
    constructor Create(AScores: array of Integer);
    destructor Destroy; override;

    property Highest: Integer read GetHighest;
    property Latest: Integer read GetLatest;
    property Scores: TScoreList read GetScores;
    property PersonalTopThree: TScoreList read GetPersonalTopThree;
    property Report: String read GetReport;
  end;

function NewScores(AScores: array of Integer): IScores;
begin
  Result := TScores.Create(AScores);
end;

{ TScores }

constructor TScores.Create(AScores: array of Integer);
begin
  FScores := TScoreList.Create;
  FScores.AddRange(AScores);

  FPersonalTopThree := TScoreList.Create;
end;

destructor TScores.Destroy;
begin
  FreeAndNil(FPersonalTopThree);
  FreeAndNil(FScores);
  inherited;
end;

function TScores.GetHighest: Integer;
var
  LScore: Integer;
begin
  Result := -1;
  for LScore in FScores do
    if LScore > Result then
      Result := LScore;
end;

//function TScores.GetHighest: Integer;
//var
//  LScoreList: TScoreList;
//begin
//  LScoreList := TScoreList.Create;
//  try
//    LScoreList.AddRange(FScores);
//    LScoreList.Sort;
//    if LScoreList.Count > 0 then
//      Result := LScoreList.Last
//    else
//      Result := -1;
//  finally
//    FreeAndNil(LScoreList);
//  end;
//end;
//
function TScores.GetLatest: Integer;
begin
  if FScores.Count > 0 then
    Result := FScores.Last
  else
    Result := -1;
end;

function TScores.GetPersonalTopThree: TScoreList;
const
  TOP_COUNT = 3;
begin
  FPersonalTopThree.Clear;
  FPersonalTopThree.AddRange(FScores);
  FPersonalTopThree.Sort;
  FPersonalTopThree.Reverse;

  if FPersonalTopThree.Count > TOP_COUNT then
    FPersonalTopThree.DeleteRange(TOP_COUNT, FPersonalTopThree.Count - TOP_COUNT);

  Result := FPersonalTopThree;
end;

//function TScores.GetPersonalTopThree: TScoreList;
//const
//  TOP_COUNT = 3;
//begin
//  FPersonalTopThree.Clear;
//  FPersonalTopThree.AddRange(FScores);
//  FPersonalTopThree.Sort(
//   TComparer<Integer>.Construct(
//     function (const ALeft, ARight: Integer): Integer
//     begin
//       Result := ARight - ALeft
//     end
//   ));
//
//  if FPersonalTopThree.Count > TOP_COUNT then
//    FPersonalTopThree.DeleteRange(TOP_COUNT, FPersonalTopThree.Count - TOP_COUNT);
//
//  Result := FPersonalTopThree;
//end;

function TScores.GetReport: String;
var
  LHighest, LLatest: Integer;
begin
  LHighest := GetHighest;
  LLatest := GetLatest;

  Result := Format('Your latest score was %d.', [LLatest]);
  if LLatest = LHighest then
    Result := Result + ' That''s your personal best!'
  else
    Result := Result + Format(' That''s %d short of your personal best!', [LHighest - LLatest]);
end;

function TScores.GetScores: TScoreList;
begin
  Result := FScores;
end;

end.
