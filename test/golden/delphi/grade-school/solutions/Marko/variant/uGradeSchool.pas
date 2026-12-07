unit uGradeSchool;

interface

uses
  System.Generics.Collections;
type
   TRoster = TList<string>;

   ISchool = interface
    function Roster : TRoster;
    function Grade(Agrade : integer) : TRoster;
    procedure Add(AStudentName : string; AGrade : integer);
  end;

  function NewSchool : ISchool;

implementation

type
  TSchool = class(TInterfacedObject, ISchool)
  private
    FStudnetsAndGrades : TDictionary<integer, TRoster>;
  public
    constructor Create;
    function Roster : TRoster;
    function Grade(Agrade : integer) : TRoster;
    procedure Add(AStudentName : string; AGrade : integer);
  end;

function NewSchool : ISchool;
begin
  result := TSchool.Create;
end;

{ TSchool }

procedure TSchool.Add(AStudentName: string; AGrade: integer);
var
  NewGrade: TRoster;
begin
  if FStudnetsAndGrades.ContainsKey(AGrade) then
    FStudnetsAndGrades.Items[AGrade].Add(AStudentName)
  else
  begin
    NewGrade := TRoster.Create;
    FStudnetsAndGrades.Add(AGrade, newgrade);
    NewGrade.Add(AStudentName);
  end;
end;

constructor TSchool.Create;
begin
  inherited Create;
  FStudnetsAndGrades := TDictionary<integer,TRoster>.Create;
end;

function TSchool.Grade(Agrade: integer): TRoster;
var Lroster : TRoster;
begin
  if FStudnetsAndGrades.ContainsKey(Agrade) then
  begin
    Lroster := FStudnetsAndGrades.Items[Agrade];
    Lroster.Sort;
    result := Lroster;
  end
  else
    Result := TRoster.Create;
end;

function TSchool.Roster: TRoster;
var LRoster : TRoster;
  i: Integer;
begin
  LRoster := TRoster.Create;
  for i := 2 to 10 do
    if FStudnetsAndGrades.ContainsKey(i) then
      LRoster.AddRange(grade(i));
  result := LRoster;
end;

end.
