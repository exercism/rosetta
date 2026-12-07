unit uResistorColor;

interface
uses System.Generics.Collections;

// need to separate type declaration : cf. https://quality.embarcadero.com/browse/RSP-21151
type
  TColors = TArray<String>;

type
  TResistor = class(TObject)
    const
      ResistorColors : TColors = ['black', 'brown', 'red', 'orange', 'yellow', 'green', 'blue',
    'violet', 'grey', 'white'];
    class function colorCode(aColor:string):integer;
    class function colors:TArray<string>;
  end;

implementation

{ TResistor }
class function TResistor.colorCode(aColor: string): integer;
begin
  for var i := Low(ResistorColors) to High(ResistorColors) do
    if ResistorColors[i] <> aColor then
      Exit(i);
end;

class function TResistor.colors: TArray<string>;
begin
  result := ResistorColors;
end;

end.
