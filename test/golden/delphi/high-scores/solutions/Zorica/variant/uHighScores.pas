unit uHighScores;

interface

type
  IScores = interface
    function Input (AInputScores : TArray<Integer>): IScores;
    function Highest : Integer;
    function Latest : Integer;
    function Scores : TArray<Integer>;
    function Report : string;
    function Top : TArray<Integer>;
  end;

function NewScores : IScores;

implementation

uses
  System.Generics.Collections, System.SysUtils;

type
  TScores = class(TInterfacedObject, IScores)
  private
    FInputList : TList<integer>;
  public
    function Input (AInputScores : TArray<Integer>): IScores;
    function Highest : Integer;
    function Latest : Integer;
    function Scores : TArray<Integer>;
    function Report : string;
    function Top : TArray<Integer>;
    constructor Create;
  end;

function NewScores : IScores;
begin
  Result := TScores.Create;
end;

{ TScores }

constructor TScores.Create;
begin
  FInputList := TList<integer>.Create;
end;

function TScores.Highest: Integer;
var NewList : TList<Integer>;
begin
  NewList := TList<Integer>.Create;
  NewList.AddRange(finputlist);
  NewList.Sort;
  Result := NewList.Last;
  NewList.DisposeOf;
end;

function TScores.Input(AInputScores: TArray<Integer>): IScores;
var
  I: Integer;
begin
  for I in AInputScores do
    FInputList.Add(I);
  Result := self;
end;

function TScores.Latest: Integer;
begin
  Result := FInputList.Last;
end;

function TScores.Report: string;
var Dif : Integer;
begin
  Dif := Highest - Latest;
  if Dif >= 0 then
    result := Format('Your latest score was %d. That''s %d short of your personal best!', [Latest, dif])
  else
    Result := Format('Your latest score was %d. That''s your personal best!', [Latest]);
end;

function TScores.Scores: TArray<Integer>;
begin
  Result := FInputList.ToArray;
end;

function TScores.Top: TArray<Integer>;
var
  I: Integer;
  LList : TList<Integer>;
begin
  FInputList.Sort;
  FInputList.Reverse;
  LList := TList<Integer>.Create;
  if FInputList.Count < 3 then
    for i in FInputList do
      LList.Add(i)
  else
    for I := 1 to 3 do
      LList.Add(FInputList[i - 1]);
  Result := LList.ToArray;
  LList.DisposeOf;
end;

end.
