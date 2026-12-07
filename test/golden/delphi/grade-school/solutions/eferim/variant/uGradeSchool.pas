unit uGradeSchool;

interface

uses System.Generics.Collections;

type

  TRoster = TList<string>;

  ISchool = interface
  ['{6BEB5F9D-A004-4DBB-BC33-E217441A0CDC}']
    function Roster : TRoster;
    function Grade(AGrade : integer) : TRoster;
    procedure Add(AName : string; AGrade : integer);
  end;

  function NewSchool : ISchool;

implementation

type
  TSchool = class (TInterfacedObject, ISchool)
  private
    FDic : TObjectDictionary<integer, TRoster>;
  public
    constructor Create;

    function Roster : TRoster;
    function Grade(AGrade : integer) : TRoster;
    procedure Add(AName : string; AGrade : integer);
  end;

function NewSchool : ISchool;
begin
  Result := TSchool.Create;
end;

{ TSchool }

procedure TSchool.Add(AName: string; AGrade: integer);
var LList : TRoster;
    NewIndex : integer;
begin
  if not FDic.ContainsKey(AGrade) then
    FDic.Add(AGrade, TRoster.Create);
  LList := FDic.Items[AGrade];
  LList.BinarySearch(AName, NewIndex);
  LList.Insert(NewIndex, AName);
end;

function TSchool.Grade(AGrade: integer): TRoster;
begin
  if not FDic.ContainsKey(AGrade) then
    FDic.Add(AGrade, TRoster.Create);
  Result := FDic.Items[AGrade];
end;

function TSchool.Roster: TRoster;
var
  i: integer;
  LArr : TArray<integer>;
begin
  Result := TRoster.Create;
  LArr := FDic.Keys.ToArray;
  TArray.Sort<integer>(LArr);
  for i in LArr do
    Result.AddRange(Grade(i).ToArray);
  Result.TrimExcess;
end;

constructor TSchool.Create;
begin
  Inherited Create;
  FDic := TObjectDictionary<integer, TRoster>.Create([doOwnsValues]);
end;

end.
