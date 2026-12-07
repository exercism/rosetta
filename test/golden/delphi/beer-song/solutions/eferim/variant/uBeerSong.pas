unit uBeerSong;

interface

type
  Beer = class
  public
    class function Recite(startBottles,takeDown : integer) : string;
  end;

implementation

uses System.Classes, System.SysUtils, System.Generics.Collections;

type
  TRegular = class
  protected
    class function Rhyme : string; overload; virtual; abstract;
    class function Rhyme(ANum : integer) : string; overload; virtual;
  end;

  TSecond = class (TRegular)
  protected
    class function Rhyme : string; override;
  end;

  TFirst = class (TRegular)
  protected
    class function Rhyme : string; override;
  end;

  TZero = class (TRegular)
  protected
    class function Rhyme : string; override;
  end;

{ Beer }

class function Beer.Recite(startBottles, takeDown : integer): string;
var
  i: Integer;
  Lines : TList<string>;
  s: string;
begin
  Lines := TList<string>.Create;
  try
    Result := '';
    I := startBottles;
    while i >= startBottles - takeDown do
    begin
      if Lines.Count > 0 then
        lines.add('');
      case i of
        3 .. MaxInt: lines.Add(TRegular.Rhyme(i));
        2: lines.Add(TSecond.Rhyme);
        1: lines.Add(TFirst.Rhyme);
        0: lines.Add(TZero.Rhyme);
      end;
      dec(i);
    end;

    for s in Lines do
      Result := Result + s + '\n';
  finally
    Lines.DisposeOf;
  end;


end;

{ TRegular }

class function TRegular.Rhyme(ANum : integer) : string;
begin
  Result := format('%0:d bottles of beer on the wall, %0:d bottles of beer.\nTake one down and pass it around, %1:d bottles of beer on the wall.',
                   [ANum, Anum - 1]);
end;

{ TSecond }

class function TSecond.Rhyme: string;
const RHM = '2 bottles of beer on the wall, 2 bottles of beer.\nTake one down and pass it around, 1 bottle of beer on the wall.';
begin
  Result := RHM;
end;

{ TFirst }

class function TFirst.Rhyme: string;
 const RHM = '1 bottle of beer on the wall, 1 bottle of beer.\nTake it down and pass it around, no more bottles of beer on the wall.';
begin
  Result := RHM;
end;

{ TZero }

class function TZero.Rhyme: string;
const RHM = 'No more bottles of beer on the wall, no more bottles of beer.\nGo to the store and buy some more, 99 bottles of beer on the wall.';
begin
  Result := RHM;
end;

end.
