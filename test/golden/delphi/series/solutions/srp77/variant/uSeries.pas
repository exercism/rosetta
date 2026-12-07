unit uSeries;

interface
uses
    sysutils;

Type TSlice= class
  Private
     FStringDigits:string;
  Public
  constructor Create(AStringDigits:string);
  function slices(ANoOfSlice:Integer):Tarray<string>;
end;

implementation

{ TSlice }

function TSlice.slices(ANoOfSlice: Integer): Tarray<string>;
Var  i  : Integer;
     iCurrentPos: Integer;
begin
   if (FStringDigits.Trim=EmptyStr)then
     raise EArgumentException.Create('series cannot be empty');
   if (ANoOfSlice=0)  then
     raise EArgumentOutOfRangeException.Create('slice length cannot be zero');
   if (ANoOfSlice<0)  then
     raise EArgumentOutOfRangeException.Create('slice length cannot be negative');
   if (ANoOfSlice>FStringDigits.Length) then  raise EArgumentOutOfRangeException.Create('slice length cannot be greater than series length');

   iCurrentPos:= 0;
   Result:= [];

   while ((iCurrentPos-ANoOfSlice)<=FStringDigits.Length)  do
   begin
      Result:= Result+[FStringDigits.Substring(iCurrentPos,ANoOfSlice)];
      Inc(iCurrentPos);
   end;
end;


{ TSlice }

constructor TSlice.Create(AStringDigits: string);
begin
  inherited Create();
  FStringDigits:= AStringDigits;
end;

end.
