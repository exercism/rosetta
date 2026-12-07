unit uParallelLetterFrequency;

interface

uses
  System.Generics.Collections;

type
  TDict = TDictionary<Char, Integer>;
  TParallelLetterFrequency = class
    class function Calculate(
      const InputLetters: string): TDict;
  end;

implementation

uses
  SysUtils, Threading, Character;

{ ParallelLetterFrequency }

class function TParallelLetterFrequency.Calculate(
  const InputLetters: string): TDict;
var
  Dict: TDict;
  Lower: string;
begin
  Dict := TDict.Create;

  Lower := InputLetters.ToLower;
  TParallel.For(Low(Lower), High(Lower),
    procedure (i: Int64)
    var
      Key: Char;
      Value: Integer;
    begin
      Key := Lower[i];
      if Key.IsLetter then begin
        TMonitor.Enter(Dict);
        try
          if Dict.TryGetValue(Key, Value) then
            Dict.AddOrSetValue(Key, Value + 1)
          else
            Dict.Add(Key, 1);
        finally
          TMonitor.Exit(Dict);
        end;
      end;
    end);

  Result := Dict;
end;

end.
