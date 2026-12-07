unit uMatrix;

interface

type
  TMatrix =class
  private
    FData:TArray<TArray<Integer>>;
  public
    constructor Create(const AString:string);
    function Row(AnIndex:Integer):TArray<Integer>;
    function Column(AnIndex:Integer):TArray<Integer>;
  end;

implementation
uses
  SysUtils, Classes;

{function Split(const AString:string; const Delimiter:string): TArray<string>;
var
  sScan:string;
  iDelimiterPos:Integer;
  iDelimiterLength: Integer;
begin
  iDelimiterLength := Length(Delimiter);
  Result := [];
  sScan := Copy(AString, 1, MAXINT);

  iDelimiterPos := AnsiPos(Delimiter, sScan);
  while iDelimiterPos <> 0 do begin
    Result := Result + [Copy(sScan, 1, iDelimiterPos-1)];
    Delete(sScan, 1, iDelimiterPos + iDelimiterLength-1);
    iDelimiterPos := AnsiPos(Delimiter, sScan);
  end;
  Result := Result + [sScan];

end;}

{ TMatrix }

function TMatrix.Column(AnIndex: Integer): TArray<Integer>;
var
  iRow: Integer;
  iNRows, iNColumns: Integer;
begin
  iNRows := Length(FData);
  if iNRows > 0 then
    iNColumns := Length(FData[0])
  else
   iNColumns := 0;
  if (AnIndex <= 0) or (AnIndex > iNColumns) then
    raise ERangeError.Create(Format('%d is out of range', [AnIndex]));

  for iRow := 1 to iNRows do
    Result := Result + [FData[iRow-1][AnIndex-1]];

end;

constructor TMatrix.Create(const AString: string);
var
  sArrLines, sArrNumbers:TArray<string>;
  sLine, sNumber:string;
  iRow, iColumn:Integer;
begin
  inherited Create();

  // load string into an array of array of integers (i.e. FData)
  sArrLines := AString.Split(['\n']);
  SetLength(FData, Length(sArrLines));
  iRow := 0;
  for sLine in sArrLines do begin
    sArrNumbers := sLine.Split([' ']);
    SetLength(FData[iRow], Length(sArrNumbers));
    iColumn := 0;
    for sNumber in sArrNumbers do begin
      FData[iRow][iColumn] := sNumber.ToInteger();
      Inc(iColumn);
    end;
    Inc(iRow);
  end;
end;

function TMatrix.Row(AnIndex: Integer): TArray<Integer>;
begin
  if (AnIndex > 0) and (AnIndex <= Length(FData)) then
    Result := FData[AnIndex - 1]
  else
    raise ERangeError.Create(Format('%d is out of range', [AnIndex]));
end;

end.