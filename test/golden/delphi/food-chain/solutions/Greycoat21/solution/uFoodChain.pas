unit uFoodChain;

interface

type
  TFoodChain = class
    class function Recite(StartVerse, EndVerse: Integer): string; overload;
    strict private class function Recite(Verse: Integer): string; overload;
  end;

implementation

{ TFoodChain }

type
  TCritterInfo = record
    Name, InitialComment, SeriesComment: string;
    IsPoisonous: Boolean;
  end;
  TCritter = (fly, spider, bird, cat, dog, goat, cow, horse);

const
  Critter: array [TCritter] of TCritterInfo = (
    (Name: 'fly';
     InitialComment: 'I don''t know why she swallowed the fly. Perhaps she''ll die.';
     SeriesComment: '.\nI don''t know why she swallowed the fly. Perhaps she''ll die'),
    (Name: 'spider';
     InitialComment: 'It wriggled and jiggled and tickled inside her.';
     SeriesComment: ' that wriggled and jiggled and tickled inside her'),
    (Name: 'bird';
     InitialComment: 'How absurd to swallow a bird!'),
    (Name: 'cat';
     InitialComment: 'Imagine that, to swallow a cat!'),
    (Name: 'dog';
     InitialComment: 'What a hog, to swallow a dog!'),
    (Name: 'goat';
     InitialComment: 'Just opened her throat and swallowed a goat!'),
    (Name: 'cow';
     InitialComment: 'I don''t know how she swallowed a cow!'),
    (Name: 'horse';
     InitialComment: 'She''s dead, of course!';
     IsPoisonous: True)
  );

class function TFoodChain.Recite(Verse: Integer): string;
begin
  var Animal := Critter[TCritter(Verse)];
  Result := 'I know an old lady who swallowed a ' + Animal.Name + '.'
    + '\n' + Animal.InitialComment;

  if Animal.IsPoisonous then
    Exit;

  if Verse > 0 then
    for var i := Verse downto 1 do begin
      Animal         := Critter[TCritter(i)];
      var PrevAnimal := Critter[TCritter(i-1)];
      Result := Result + '\n' + 'She swallowed the ' + Animal.Name
        + ' to catch the ' + PrevAnimal.Name
        + PrevAnimal.SeriesComment + '.';
    end;
end;

class function TFoodChain.Recite(StartVerse, EndVerse: Integer): string;
const
  VerseSeparator = '\n\n';
begin
  for var i := StartVerse to EndVerse do begin

    if i <> StartVerse then
      Result := Result + VerseSeparator;

    Result := Result + Recite(i-1);

  end;
end;

end.