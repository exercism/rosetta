unit uWordy;

interface
uses
  System.Sysutils, System.Generics.Collections;

type
  TArithmeticOp = TFunc<integer, integer, integer>;
  TOperatorDict = TDictionary<string, TArithmeticOp>;

  TWordy = class
  private
    class var
      FNbOperands: integer;
      FNbOperators: integer;
      FOperators: TOperatorDict;
      FWords: TArray<string>;
    class procedure BuildOperators;
    class function IsValid(aInput: string): boolean;
  public
    class function Answer(aInput: string): integer;

  end;

  EInvalidProblem = class(Exception);

implementation

class procedure TWordy.BuildOperators;
begin
  FOperators := TOperatorDict.create;
  FOperators.Add('plus',
    function(op1, op2: integer): integer
    begin
      result := op1 + op2
    end);
  FOperators.Add('minus',
    function(op1, op2: integer): integer
    begin
      result := op1 - op2
    end);
  FOperators.Add('multiplied',
    function(op1, op2: integer): integer
    begin
      result := op1 * op2
    end);
  FOperators.Add('divided',
    function(op1, op2: integer): integer
    begin
      result := op1 div op2
    end);
end;

class function TWordy.IsValid(aInput: string): boolean;
var
  i: integer;
begin
  aInput := StringReplace(aInput, ' by ', ' ', [rfReplaceAll]);
  FWords := copy(aInput, 1, length(aInput) - 1).Split([' ']);
  FNbOperands := 0;
  FNbOperators := 0;
  BuildOperators;
  for i := 2 to High(FWords) do
  begin
    if (StrToIntDef(FWords[i], 0) <> 0) then
      inc(FNbOperands)
    else if (FOperators.ContainsKey(FWords[i])) then
      inc(FNbOperators);
  end;
  result := not ((FNbOperands < 2) or (FNbOperators < 1) or (FNbOperands - FNbOperators <> 1));
end;

class function TWordy.Answer(aInput: string): integer;
var
  zFunc, zFunc2: TArithmeticOp;
begin
  if not IsValid(aInput) then
    raise EInvalidProblem.Create('Invalid Problem');

  zFunc := FOperators[FWords[3]];
  if (FNbOperators = 1) then
    result := zFunc(StrToInt(FWords[2]), StrToInt(FWords[4]))
  else
  begin
    zFunc2 := FOperators[FWords[5]];
    result := zFunc2(zFunc(StrToInt(FWords[2]), StrToInt(FWords[4])),
      StrToInt(FWords[6]));
  end;
end;

end.