unit uParallelLetterFrequency;

interface

uses
  System.Generics.Collections;

type
  TParallelLetterFrequency = class
    class function Calculate(const aInputLetters: string): TDictionary<Char, Integer>;
  end;

implementation

uses
  System.SysUtils, System.Threading, System.Classes, System.Character,
  System.SyncObjs;

{ ParallelLetterFrequency }

class function TParallelLetterFrequency.Calculate(
  const aInputLetters: string): TDictionary<Char, Integer>;
begin
  var r := TDictionary<char, Integer>.Create;
  TParallel.For(1, aInputLetters.Length,
    procedure(Index: Integer)
    begin
      var c := aInputLetters[Index];
      if not c.IsLetter then
        Exit;
      if c.IsUpper then
        c := c.ToLower;
      var count: Integer;
      MonitorEnter(r);
      if r.ContainsKey(c) then
        count := r[c] + 1
      else
        count := 1;
      r.AddOrSetValue(c, count);
      MonitorExit(r)
    end);
  Result := r
end;

end.



