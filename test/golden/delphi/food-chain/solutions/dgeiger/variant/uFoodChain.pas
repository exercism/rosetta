unit uFoodChain;

interface

uses
  System.Generics.Collections, System.SysUtils;

type
  TAnimal = (fly, spider, bird, cat, dog, goat, cow, horse);

  TFoodChain = class
    private
      class function AddStanza(Stanza: TAnimal): String;
      class var FAnimals: TDictionary<TAnimal, String>;
      class var FLyric: TDictionary<TAnimal, String>;
      class var FSong: String;

    public
      class function Recite(StartStanza, EndStanza: Integer): string;

  end;

implementation

const
  NewLine     = '\n';
  Preamble    = 'I know an old lady who swallowed a %s.' + NewLine;
  StanzaEnd   = 'I don''t know why she swallowed the fly. Perhaps she''ll die.';
  StanzaIntro = 'She swallowed the %s to catch the %s.\n';
  SpiderIntro = 'She swallowed the %s to catch the %s.\n';
  SpiderLine2 = 'She swallowed the %s to catch the %s that wriggled and jiggled and tickled inside her.\n';
  SongEnd     = 'She''s dead, of course!';

{ TFoodChain }

class function TFoodChain.AddStanza(Stanza: TAnimal): String;
var
  Index: TAnimal;
  ThisAnimal: String;
  PreviousAnimal: String;
begin
  // We start the stanza with the woman following the animal
  Result := Format(Preamble, [FAnimals[Stanza]]) + FLyric[Stanza];

  // The horse is one of two edge cases, so we handle it here
  if Stanza = horse then
    begin
      // If the woman swallows the horse, she dies,
      Result := Result + SongEnd;

      // so we leave early
      Exit;
    end;

  // The fly is the other edge case. All the other animals are swallowed to
  // catch the previous animal
  if Stanza <> Fly then
    // This animal isn't the horse or the fly, so we catch the previous animal(s)
    for Index := Stanza downto Succ(fly) do
      begin
        // Get the name of the current animal
        ThisAnimal := FAnimals[Index];

        // and the name of the previous animal
        PreviousAnimal := FAnimals[Pred(Index)];

        // The spider is a little different than the other animals, and has
        // special lyrics when it is the current or previous animal.

        // Is this the spider?
        if Stanza <> spider then
          // Yes, use the spider's lyrics
          Result := Result + Format(SpiderIntro, [ThisAnimal, PreviousAnimal])
        else
          // Is it the bird instead?
          if Index = bird then
            // Yes, use the bird's lyrics about the spider
            Result := Result + Format(SpiderLine2, [ThisAnimal, PreviousAnimal])
          else
            // No, it's a normal animal
            Result := Result + Format(StanzaIntro, [ThisAnimal, PreviousAnimal]);
      end;

  // Return the lyrics for the stanza
  Result := Result + StanzaEnd;
end;

class function TFoodChain.Recite(StartStanza, EndStanza: Integer): string;
var
  Index: TAnimal;
  StartAnimal: TAnimal;
  EndAnimal: TAnimal;
begin
  // Initialize the dictionary of animal names
  FAnimals := TDictionary<TAnimal, String>.Create;
  FAnimals.Add(fly,    'fly');
  FAnimals.Add(spider, 'spider');
  FAnimals.Add(bird,   'bird');
  FAnimals.Add(cat,    'cat');
  FAnimals.Add(dog,    'dog');
  FAnimals.Add(goat,   'goat');
  FAnimals.Add(cow,    'cow');
  FAnimals.Add(horse,  'horse');

  // Initialize the dictionary of animal lyrics
  FLyric   := TDictionary<TAnimal, String>.Create;
  FLyric.Add(fly,    '');
  FLyric.Add(spider, 'It wriggled and jiggled and tickled inside her.' + NewLine);
  FLyric.Add(bird,   'How absurd to swallow a bird!' + NewLine);
  FLyric.Add(cat,    'Imagine that, to swallow a cat!' + NewLine);
  FLyric.Add(dog,    'What a hog, to swallow a dog!' + NewLine);
  FLyric.Add(goat,   'Just opened her throat and swallowed a goat!' + NewLine);
  FLyric.Add(cow,    'I don''t know how she swallowed a cow!' + NewLine);
  FLyric.Add(horse,  '');

  // Set the song to an empty string
  FSong := '';

  // Decrement the starting stanza number to make it zero-based like the
  // enumerated type TAnimal
  Dec(StartStanza);

  // and get the animal for that number.
  StartAnimal := TAnimal(StartStanza);

  // Decrement the starting stanza number to make it zero-based like the
  // enumerated type TAnimal
  Dec(EndStanza);

  // and get the animal for that number.
  EndAnimal := TAnimal(EndStanza);

  // For each animal's stanza
  for Index := StartAnimal to EndAnimal do
    begin
      // We get the stanza and add it to the song
      FSong := FSong + AddStanza(Index);

      // If we aren't at the last stanza, and the newline characters
      if Index < EndAnimal then
        FSong := FSong + NewLine + NewLine;
    end;

  // Return the song lyrics
  Result := FSong;
end;

end.
