unit uProteinTranslation;

interface
uses classes,sysutils,StrUtils;

Type
   TProteinTranslation= class
   Private
     class function FindProtein(ACodon: string):  TArray<string>;
   public
     class  function Proteins(ACodons:string): TArray<string>;
end;

implementation

{ TProteinTranslation }

class function TProteinTranslation.FindProtein(ACodon: string):  TArray<string>;
begin
     Result:= [];
     if AnsiMatchStr(ACodon, ['AUG']) then
             Result:= Result+ ['Methionine'];
     if AnsiMatchStr(ACodon, ['UUU', 'UUC']) then
             Result:= Result+['Phenylalanine'];
     if AnsiMatchStr(ACodon, ['UUA','UUG']) then
             Result:= Result+['Leucine'];
     if AnsiMatchStr(ACodon, ['UCU', 'UCC', 'UCA', 'UCG']) then
             Result:= Result+['Serine'];
     if AnsiMatchStr(ACodon, ['UAU','UAC']) then
             Result:= Result+['Tyrosine'];
     if AnsiMatchStr(ACodon, ['UGU','UGC']) then
             Result:= Result+ ['Cysteine'];
     if AnsiMatchStr(ACodon, ['UGG']) then
             Result:= Result+['Tryptophan'];
     if AnsiMatchStr(ACodon, ['UAA', 'UAG', 'UGA']) then
       Result:= ['STOP'];
End;
class function TProteinTranslation.Proteins(ACodons: string):  TArray<string>;
Var iNoOfCodons: Integer;
    i :Integer ;
    s:string;
    Temp:  TArray<string>;
begin
   //Loops through each Codon  and Finds Protein
   iNoOfCodons:= length(ACodons) div 3;
   i := 1;

   while i <=iNoOfCodons do
   Begin
     s:= Copy(ACodons,((i-1)*3)+1,3);

     Temp := FindProtein(s);

     //STOP
     if AnsiMatchStr('STOP', Temp) then
        exit
     else
       Result:= Result+ Temp;

     inc(i);
   End;
end;

end.
