unit uPrimeFactors;

interface
  uses sysutils;
Type
    TPrimeFactors= class
      class Function Factors(ANumber : int64):TArray<Int64>;

    end;
implementation

{ TPrimeFactors }

class function TPrimeFactors.factors(ANumber: int64): TArray<Int64>;
Var  iDivisor  : Int64;
     iDividend :Int64;
     function IsFactor(ADividend,ADivisor:Int64):Boolean;
     Begin
        Result:= (ADividend mod ADivisor=0);
     End;
begin

   iDividend:= ANumber;
   if iDividend =1 then exit;

   for iDivisor :=  2 to  iDividend  do
   Begin
     if  IsFactor(iDividend,iDivisor) then
     Begin
         Result:= Result+[iDivisor];
         iDividend:= iDividend mod iDivisor;

         result:= Result+ Factors(iDividend);
         exit;
     End
   End
end;

end.
