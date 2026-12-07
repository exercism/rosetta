unit uSpaceAge;

interface

type
  ISpaceAge = interface
  ['{4EA1F2EB-4C4D-46DC-A7DD-568D8402B15A}']
   function OnMercury : double;
   function OnVenus : double;
   function OnEarth : double;
   function OnMars : double;
   function OnJupiter : double;
   function OnSaturn : double;
   function OnUranus : double;
   function OnNeptune : double;
  end;

  function NewSpaceAge(ASec : double) : ISpaceAge;

implementation

uses System.Math;

const
  EARTH_YEAR_SECONDS = 31557600;
  MERCURY_YEAR = 0.2408467;
  VENUS_YEAR = 0.61519726;
  MARS_YEAR = 1.8808158;
  JUPITER_YEAR = 11.862615;
  SATURN_YEAR = 29.447498;
  URAN_YEAR = 84.016846;
  NEPTUNE_YEAR = 164.79132;

type
  TspaceAge = class(TInterfacedObject, ISpaceAge)
  private
    FSec : extended;
    function FPlanetYear(APlanet : double = 1) : double;
  public
    function OnMercury : double;
    function OnVenus : double;
    function OnEarth : double;
    function OnMars : double;
    function OnJupiter : double;
    function OnSaturn : double;
    function OnUranus : double;
    function OnNeptune : double;
    constructor Create(ASec: double);
  end;

function NewSpaceAge(ASec : double) : ISpaceAge;
  begin
    Result := TspaceAge.Create(ASec);
  end;

{ TspaceAge }

constructor TspaceAge.Create(ASec: double);
begin
  FSec := ASec;
end;

function TspaceAge.FPlanetYear(APlanet : double = 1) : double;
begin
  Result := RoundTo(FSec / EARTH_YEAR_SECONDS / APlanet, -2);
end;

function TspaceAge.OnEarth: double;
begin
  Result := FPlanetYear;
end;

function TspaceAge.OnJupiter: double;
begin
  Result := FPlanetYear(JUPITER_YEAR);
end;

function TspaceAge.OnMars: double;
begin
  Result := FPlanetYear(MARS_YEAR);
end;

function TspaceAge.OnMercury: double;
begin
  Result := FPlanetYear(MERCURY_YEAR);
end;

function TspaceAge.OnNeptune: double;
begin
  Result := FPlanetYear(NEPTUNE_YEAR);
end;

function TspaceAge.OnSaturn: double;
begin
  Result := FPlanetYear(SATURN_YEAR);
end;

function TspaceAge.OnUranus: double;
begin
  Result := FPlanetYear(URAN_YEAR);
end;

function TspaceAge.OnVenus: double;
begin
  Result := FPlanetYear(VENUS_YEAR);
end;

end.
