unit uSpaceAge;

interface

type
  ISpaceAge = interface(IInvokable)
    ['{40DC75E9-C780-4E2A-9196-5A25164DBD81}']
    function OnEarth: double;
    function OnJupiter: double;
    function OnMars: double;
    function OnMercury: double;
    function OnNeptune: double;
    function OnSaturn: double;
    function OnUranus: double;
    function OnVenus: double;
  end;

function NewSpaceAge(iSeconds: double): ISpaceAge;

implementation
uses
  System.Math;

type
  TSpaceAge = class(TInterfacedObject, ISpaceAge)
  private
    const
      EarthYearSeconds: double = 31557600.0;
      EarthYear: double = 1.0;
      JupiterYear: double = 11.862615;
      MarsYear: double = 1.8808158;
      MercuryYear: double = 0.2408467;
      NeptuneYear: double = 164.79132;
      SaturnYear: double = 29.447498;
      UranusYear: double = 84.016846;
      VenusYear: double = 0.61519726;
    var
      FSeconds: double;
  public
    constructor Create(iSeconds: double);
    function OnEarth: double;
    function OnJupiter: double;
    function OnMars: double;
    function OnMercury: double;
    function OnNeptune: double;
    function OnSaturn: double;
    function OnUranus: double;
    function OnVenus: double;
    function AgeOnSolarPlanet(PlanetYear: double): double;
  end;

function NewSpaceAge(iSeconds: double): ISpaceAge;
begin
  result := TSpaceAge.Create(iSeconds);
end;

constructor TSpaceAge.Create(iSeconds: double);
begin
  FSeconds := iSeconds;
end;

function TSpaceAge.AgeOnSolarPlanet(PlanetYear: double): double;
begin
  result := RoundTo(FSeconds / EarthYearSeconds / PlanetYear, -2);
end;

function TSpaceAge.OnEarth: double;
begin
  result := AgeOnSolarPlanet(EarthYear);
end;

function TSpaceAge.OnJupiter: double;
begin
  result := AgeOnSolarPlanet(JupiterYear);
end;

function TSpaceAge.OnMars: double;
begin
  result := AgeOnSolarPlanet(MarsYear);
end;

function TSpaceAge.OnMercury: double;
begin
  result := AgeOnSolarPlanet(MercuryYear);
end;

function TSpaceAge.OnNeptune: double;
begin
  result := AgeOnSolarPlanet(NeptuneYear);
end;

function TSpaceAge.OnSaturn: double;
begin
  result := AgeOnSolarPlanet(SaturnYear);
end;

function TSpaceAge.OnUranus: double;
begin
  result := AgeOnSolarPlanet(UranusYear);
end;

function TSpaceAge.OnVenus: double;
begin
  result := AgeOnSolarPlanet(VenusYear);
end;

end.