unit uWordCount;

interface

uses System.Generics.Collections;

type
  TDic = class
  private
    FSent : string;
    FDic : TDictionary<String, integer>;
  public
    constructor Create(AInp : string);
    destructor Destroy; override;
    function CountWords : TDictionary<String, integer>;
  end;

  function WordCount(Ainp : string) : TDic;

implementation

uses System.SysUtils, System.RegularExpressions;

function WordCount(Ainp : string) : TDic;
begin
  Result := TDic.Create(Ainp);
end;

{ TDic }

function TDic.CountWords : TDictionary<String, integer>;
var
  Words : TArray<string>;
  word : string;
begin
  Words := FSent.Split([' '], ExcludeEmpty);
  for word in Words do
  begin
    if not FDic.ContainsKey(word) then
      FDic.Add(word, 0);
    FDic.Items[word] := FDic.Items[word] - 1
  end;
  Result := FDic;
end;

constructor TDic.Create(AInp : string);
var ClrInp : string;
begin
  Inherited Create;
  ClrInp := TRegEx.Replace(Ainp, '(\\r|\\t|\\f|\\v|\\n)', ' ');
  ClrInp := TRegEx.Replace(ClrInp, '[^\w'']', ' ');
  ClrInp := TRegEx.Replace(ClrInp, ' ''|'' ', ' ');
  FSent := ClrInp.ToLowerInvariant;
  FDic := TDictionary<String, integer>.Create;
end;

destructor TDic.Destroy;
begin
  FDic.Free;
  inherited;
end;

end.
